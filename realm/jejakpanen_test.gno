// Tests for the JejakPanen realm (INTERFACE.md FROZEN v1).
//
// Harness notes (Gno v1.8.1, verified by probe + CORE-BUILDER reproduction):
//
//   - Crossing tests receive `cur realm` and call mutators as
//     Fn(cross(cur), ...). The caller is staged with
//     testing.SetRealm(testing.NewUserRealm(addr)) INLINE in the test body
//     before each call; staging inside a helper does not reliably apply
//     (per-frame recording), so this file stages inline everywhere and
//     keeps helpers pure (assertions/parsing only).
//   - A panic inside a crossing call aborts across the realm boundary and
//     CANNOT be caught by defer/recover; the test-mode builtin revive(fn)
//     is the only catcher (gno-interrealm-v2 §9). Plain read functions
//     (GetBatch/GetTimeline) panic in-realm and need defer/recover;
//     revive does not catch those. Both patterns are used, deliberately.
//   - revive does not roll back state mutated before the panic, so the
//     rejection tests also assert state is unchanged after an abort —
//     proving the realm validates before it mutates.
//   - In `gno test`, init's cur.Previous() is empty, so `deployer` starts
//     as "". On-chain, MsgAddPackage init sees the real deployer. The
//     SeedDemo test therefore assigns the package-level `deployer` var
//     (same-package test) to simulate deployment, then exercises the real
//     SeedDemo code path. No production code exists only for tests.
//   - Realm state is shared across tests in declaration order, so every
//     test uses unique batch codes and relative BatchCount deltas.
//   - Chain time: `gno test` defaults block time to 2009-02-13
//     (unix 1234567890) and resets it per test. Since QC-M3, CreateBatch
//     rejects harvest dates after chain today (UTC) + 1 day, so every
//     test first calls setChainTime() to move block time to
//     2026-12-15 12:00 UTC — after every fixture harvest date. The
//     helper works from a plain function (probed: the staged time
//     survives later SetRealm calls in the same test), unlike SetRealm
//     staging, which must stay inline.
package jejakpanen

import (
	"chain"
	"crypto/sha256"
	"encoding/hex"
	"strconv"
	"strings"
	"testing"
	"time"
)

// Test actors: valid g1 bech32 addresses, generated with the
// gno.land/p/nt/testutils/v0 TestAddress("jp-<role>") algorithm and
// inlined as literals so `gno test .` needs no network/module download
// (importing testutils made the toolchain try to fetch it from
// rpc.gno.land and fail the run despite all tests passing).
var (
	tOrganizer   = address("g1dfcz6mmjvasku6t6v4e97h6lta047h6l07g46d") // jp-organizer
	tFarmer      = address("g1dfcz6enpwfkk2ujlta047h6lta047h6l7zhvrd") // jp-farmer
	tCooperative = address("g1dfcz6cm0dacx2unpw35hve2lta047h6leqp4np") // jp-cooperative
	tProcessor   = address("g1dfcz6urjda3k2umndae97h6lta047h6layealt") // jp-processor
	tRoaster     = address("g1dfcz6un0v9ehgetjta047h6lta047h6le0g6ly") // jp-roaster
	tStranger    = address("g1dfcz6um5wfskuem9wf047h6lta047h6l4qdjms") // jp-stranger
	tDeployer    = address("g1dfcz6er9wpkx77t9wf047h6lta047h6lq3w4rg") // jp-deployer
)

// Distinct, valid doc hashes per use.
var (
	hashBatch = repeatStr("a", 64)
	hashStage = [4]string{
		repeatStr("b", 64), repeatStr("c", 64),
		repeatStr("d", 64), repeatStr("e", 64),
	}
)

// --- pure helpers (no staging, no crossing calls) ---------------------------

func repeatStr(s string, n int) string {
	out := ""
	for i := 0; i < n; i++ {
		out += s
	}
	return out
}

func mustContain(t *testing.T, label, haystack, needle string) {
	t.Helper()
	if !strings.Contains(haystack, needle) {
		t.Errorf("%s: expected to contain %q, got:\n%s", label, needle, haystack)
	}
}

func mustNotContain(t *testing.T, label, haystack, needle string) {
	t.Helper()
	if strings.Contains(haystack, needle) {
		t.Errorf("%s: expected NOT to contain %q, got:\n%s", label, needle, haystack)
	}
}

func eqStr(t *testing.T, label, want, got string) {
	t.Helper()
	if want != got {
		t.Errorf("%s: want %q, got %q", label, want, got)
	}
}

// batchField parses GetBatch's pipe-delimited summary:
// 0 code, 1 name, 2 region, 3 variety, 4 harvestDate, 5 weightKg,
// 6 docHash, 7 organizer, 8..11 actors, 12 status, 13 custody,
// 14 nextStage, 15 headHash, 16 createdAt, 17 createdHeight,
// 18 recalled, 19 recallReason, 20 demo.
func batchField(t *testing.T, code string, idx int) string {
	t.Helper()
	parts := strings.Split(GetBatch(code), "|")
	if len(parts) != 21 {
		t.Fatalf("GetBatch(%s): want 21 fields, got %d: %q", code, len(parts), GetBatch(code))
	}
	return parts[idx]
}

func isHex64(s string) bool {
	if len(s) != 64 {
		return false
	}
	for i := 0; i < len(s); i++ {
		c := s[i]
		if !(c >= '0' && c <= '9' || c >= 'a' && c <= 'f') {
			return false
		}
	}
	return true
}

// didPanic is for PLAIN (non-crossing) calls only; crossing aborts need
// revive. See harness notes at the top of this file.
func didPanic(fn func()) (did bool) {
	defer func() {
		if recover() != nil {
			did = true
		}
	}()
	fn()
	return false
}

// sha256HexIndependent recomputes a hash without using the realm's own
// helper, so the manual-recompute test is an independent implementation
// of the INTERFACE.md formula.
func sha256HexIndependent(s string) string {
	sum := sha256.Sum256([]byte(s))
	return hex.EncodeToString(sum[:])
}

// setChainTime moves block time to 2026-12-15 12:00 UTC for the rest of
// the current test (see harness notes: the default is 2009, which would
// make every 2026 fixture harvest date "future" under QC-M3). Other
// context fields are preserved; SetRealm afterwards keeps the time.
func setChainTime() {
	ctx := testing.GetContext()
	ctx.Time = time.Date(2026, 12, 15, 12, 0, 0, 0, time.UTC)
	testing.SetContext(ctx)
}

// --- SeedDemo: deployer only, once, idempotent, demo chain verifies --------
// Declared first: it owns the one-shot seeding transition. Later tests
// that need demo data check DemoSeeded() and seed only if still unseeded.

func TestSeedDemoDeployerOnlyIdempotentAndVerifies(cur realm, t *testing.T) {
	setChainTime()
	// Simulate deployment: on-chain init records the MsgAddPackage sender;
	// under `gno test` that value is empty (see harness notes).
	deployer = tDeployer
	eqStr(t, "Deployer()", tDeployer.String(), Deployer().String())

	wasSeeded := DemoSeeded()
	before := BatchCount()

	// Non-deployer is rejected, before and after seeding alike (the
	// caller check runs before the idempotency check).
	testing.SetRealm(testing.NewUserRealm(tStranger))
	if ex := revive(func() { SeedDemo(cross(cur)) }); ex == nil {
		t.Error("SeedDemo by stranger: expected abort, got success")
	}
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	if ex := revive(func() { SeedDemo(cross(cur)) }); ex == nil {
		t.Error("SeedDemo by non-deployer organizer: expected abort, got success")
	}
	if BatchCount() != before {
		t.Errorf("rejected SeedDemo changed BatchCount: %d -> %d", before, BatchCount())
	}

	// Deployer seeds (or, if an earlier -run subset already seeded,
	// observes the idempotent path).
	testing.SetRealm(testing.NewUserRealm(tDeployer))
	got := SeedDemo(cross(cur))
	if !wasSeeded {
		mustContain(t, "first SeedDemo return", got, "seeded:")
		if BatchCount() != before+3 {
			t.Errorf("SeedDemo: want BatchCount %d, got %d", before+3, BatchCount())
		}
	} else {
		mustContain(t, "repeat SeedDemo return", got, "already-seeded:")
	}
	if !DemoSeeded() {
		t.Error("DemoSeeded() = false after SeedDemo")
	}

	// Idempotent: a second deployer call changes nothing.
	countAfterSeed := BatchCount()
	testing.SetRealm(testing.NewUserRealm(tDeployer))
	got2 := SeedDemo(cross(cur))
	mustContain(t, "second SeedDemo return", got2, "already-seeded:")
	if BatchCount() != countAfterSeed {
		t.Errorf("second SeedDemo changed BatchCount: %d -> %d", countAfterSeed, BatchCount())
	}

	// Every demo batch: complete, verified, labelled, chain intact.
	for _, code := range []string{"DEMO-GAYO-01", "DEMO-TORAJA-01", "DEMO-BALI-01"} {
		mustContain(t, "SeedDemo return lists "+code, got, code)
		eqStr(t, code+" status", "verified", batchField(t, code, 12))
		eqStr(t, code+" nextStage", "4", batchField(t, code, 14))
		eqStr(t, code+" demo flag", "true", batchField(t, code, 20))
		eqStr(t, code+" recalled", "false", batchField(t, code, 18))
		if !VerifyChain(code) {
			t.Errorf("VerifyChain(%s) = false, want true", code)
		}
		if lines := strings.Split(GetTimeline(code), "\n"); len(lines) != 4 {
			t.Errorf("GetTimeline(%s): want 4 lines, got %d", code, len(lines))
		}
		// Demo actors are distinct and non-zero.
		seen := map[string]bool{}
		for i := 8; i <= 11; i++ {
			a := batchField(t, code, i)
			if a == "" || seen[a] {
				t.Errorf("%s actor field %d = %q (empty or duplicate)", code, i, a)
			}
			seen[a] = true
		}
		mustContain(t, "Render batch "+code, Render("batch/"+code), "DEMO DATA")
		mustContain(t, "Render verify "+code, Render("verify/"+code), "Chain verdict: MATCH")
	}
}

// --- Happy path: four stages in order to verified ---------------------------

func TestHappyPathFourStagesToVerified(cur realm, t *testing.T) {
	setChainTime()
	code := "GAYO-2026-001"
	before := BatchCount()

	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	if got := CreateBatch(cross(cur), code, "Gayo Highlands Lot 1",
		"Takengon, Central Aceh", "Arabica Gayo 1", "2026-10-18", 420,
		hashBatch, tFarmer, tCooperative, tProcessor, tRoaster); got != code {
		t.Fatalf("CreateBatch returned %q, want %q", got, code)
	}
	if BatchCount() != before+1 {
		t.Errorf("BatchCount: want %d, got %d", before+1, BatchCount())
	}
	eqStr(t, "initial status", "awaiting_farmer", batchField(t, code, 12))
	eqStr(t, "initial custody is farmer", tFarmer.String(), batchField(t, code, 13))
	eqStr(t, "initial nextStage", "0", batchField(t, code, 14))
	eqStr(t, "organizer", tOrganizer.String(), batchField(t, code, 7))
	eqStr(t, "demo flag", "false", batchField(t, code, 20))
	head := batchField(t, code, 15)
	if !isHex64(head) {
		t.Fatalf("genesis head hash %q is not hex64", head)
	}
	if !VerifyChain(code) {
		t.Error("VerifyChain with zero attestations = false, want true")
	}
	eqStr(t, "empty timeline", "", GetTimeline(code))

	stages := []struct {
		actor    address
		location string
		note     string
		status   string
		custody  address
	}{
		{tFarmer, "Takengon farm", "Ripe cherries picked", "registered", tCooperative},
		{tCooperative, "Takengon collection point", "420 kg received and sealed", "in_transit", tProcessor},
		{tProcessor, "Takengon wet mill", "Wet-hulled, dried to 12%", "processing", tRoaster},
		{tRoaster, "Jakarta roastery", "Sealed sacks checked, first roast logged", "verified", tRoaster},
	}
	for i, st := range stages {
		testing.SetRealm(testing.NewUserRealm(st.actor))
		newHead := Attest(cross(cur), code, st.location, st.note, hashStage[i])
		if !isHex64(newHead) {
			t.Errorf("stage %d: Attest returned non-hex64 head %q", i, newHead)
		}
		if newHead == head {
			t.Errorf("stage %d: head hash did not change", i)
		}
		head = newHead
		eqStr(t, "head after stage "+strconv.Itoa(i), head, batchField(t, code, 15))
		eqStr(t, "status after stage "+strconv.Itoa(i), st.status, batchField(t, code, 12))
		eqStr(t, "custody after stage "+strconv.Itoa(i), st.custody.String(), batchField(t, code, 13))
		eqStr(t, "nextStage after stage "+strconv.Itoa(i), strconv.Itoa(i+1), batchField(t, code, 14))
		if !VerifyChain(code) {
			t.Errorf("VerifyChain after stage %d = false, want true", i)
		}
		if lines := strings.Split(GetTimeline(code), "\n"); len(lines) != i+1 {
			t.Errorf("timeline after stage %d: want %d lines, got %d", i, i+1, len(lines))
		}
	}

	// Timeline rows carry stage, actor, location and hash linkage.
	rows := strings.Split(GetTimeline(code), "\n")
	prevHash := ""
	for i, row := range rows {
		f := strings.Split(row, "|")
		if len(f) != 10 {
			t.Fatalf("timeline row %d: want 10 fields, got %d: %q", i, len(f), row)
		}
		eqStr(t, "row stage", strconv.Itoa(i), f[0])
		eqStr(t, "row actor", stages[i].actor.String(), f[2])
		eqStr(t, "row location", stages[i].location, f[3])
		if i > 0 && f[6] != prevHash {
			t.Errorf("row %d prevHash %q != previous hash %q", i, f[6], prevHash)
		}
		prevHash = f[7]
	}
	eqStr(t, "final timeline hash is head", head, prevHash)

	// A complete chain accepts no fifth attestation, from anyone.
	testing.SetRealm(testing.NewUserRealm(tRoaster))
	if ex := revive(func() { Attest(cross(cur), code, "Again", "repeat", hashStage[3]) }); ex == nil {
		t.Error("Attest after verified: expected abort, got success")
	}
	eqStr(t, "status stays verified", "verified", batchField(t, code, 12))

	page := Render("batch/" + code)
	mustContain(t, "batch page", page, "Roasted and verified")
	mustContain(t, "batch page", page, "Takengon farm")
	mustContain(t, "batch page", page, "Jakarta roastery")
	mustNotContain(t, "real batch page has no demo banner", page, "DEMO DATA")
}

// --- Wrong actor / skip / repeat are rejected, state unchanged --------------

func TestWrongActorSkipAndRepeatAttestRejected(cur realm, t *testing.T) {
	setChainTime()
	code := "ORDER-2026-01"
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	CreateBatch(cross(cur), code, "Order Test Lot", "Sapan, Toraja",
		"Arabica S795", "2026-09-27", 310, hashBatch,
		tFarmer, tCooperative, tProcessor, tRoaster)
	genesisHead := batchField(t, code, 15)

	// Stage 0 belongs to the farmer: skipping ahead (cooperative,
	// processor, roaster), the organizer, and a stranger all abort.
	for _, bad := range []address{tCooperative, tProcessor, tRoaster, tOrganizer, tStranger} {
		testing.SetRealm(testing.NewUserRealm(bad))
		if ex := revive(func() { Attest(cross(cur), code, "Wrong place", "skip", hashStage[0]) }); ex == nil {
			t.Errorf("Attest stage 0 by %s: expected abort, got success", bad)
		}
	}
	eqStr(t, "nextStage unchanged after wrong actors", "0", batchField(t, code, 14))
	eqStr(t, "head unchanged after wrong actors", genesisHead, batchField(t, code, 15))
	eqStr(t, "timeline still empty", "", GetTimeline(code))

	// Farmer attests; repeating stage 0 and skipping to processor abort.
	testing.SetRealm(testing.NewUserRealm(tFarmer))
	Attest(cross(cur), code, "Sapan farm", "picked", hashStage[0])
	head1 := batchField(t, code, 15)
	for _, bad := range []address{tFarmer, tProcessor, tRoaster, tStranger} {
		testing.SetRealm(testing.NewUserRealm(bad))
		if ex := revive(func() { Attest(cross(cur), code, "Wrong place", "repeat/skip", hashStage[1]) }); ex == nil {
			t.Errorf("Attest stage 1 by %s: expected abort, got success", bad)
		}
	}
	eqStr(t, "nextStage still 1", "1", batchField(t, code, 14))
	eqStr(t, "head still stage-0 hash", head1, batchField(t, code, 15))
	if !VerifyChain(code) {
		t.Error("VerifyChain after rejected attests = false, want true")
	}

	// The rightful cooperative can still attest: rejections do not
	// poison the batch.
	testing.SetRealm(testing.NewUserRealm(tCooperative))
	Attest(cross(cur), code, "Sapan collection point", "received", hashStage[1])
	eqStr(t, "status after cooperative", "in_transit", batchField(t, code, 12))
}

// --- Duplicate code and reserved DEMO- prefix --------------------------------

func TestDuplicateCodeAndDemoPrefixRejected(cur realm, t *testing.T) {
	setChainTime()
	code := "DUP-2026-001"
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	CreateBatch(cross(cur), code, "First Lot", "Kintamani, Bali",
		"Arabica Kintamani", "2026-08-16", 260, hashBatch,
		tFarmer, tCooperative, tProcessor, tRoaster)
	before := BatchCount()

	// Same code again: same organizer and a different organizer alike.
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	if ex := revive(func() {
		CreateBatch(cross(cur), code, "Second Lot", "Kintamani, Bali",
			"Arabica Kintamani", "2026-08-16", 100, hashBatch,
			tFarmer, tCooperative, tProcessor, tRoaster)
	}); ex == nil {
		t.Error("duplicate code by same organizer: expected abort")
	}
	testing.SetRealm(testing.NewUserRealm(tStranger))
	if ex := revive(func() {
		CreateBatch(cross(cur), code, "Hijack Lot", "Kintamani, Bali",
			"Arabica Kintamani", "2026-08-16", 100, hashBatch,
			tFarmer, tCooperative, tProcessor, tRoaster)
	}); ex == nil {
		t.Error("duplicate code by stranger: expected abort")
	}

	// Real batches may never use the reserved DEMO- prefix, including
	// codes that collide with seeded demo batches.
	for _, demoCode := range []string{"DEMO-FAKE-01", "DEMO-GAYO-01", "DEMO-1"} {
		testing.SetRealm(testing.NewUserRealm(tOrganizer))
		if ex := revive(func() {
			CreateBatch(cross(cur), demoCode, "Fake Demo", "Kintamani, Bali",
				"Arabica Kintamani", "2026-08-16", 100, hashBatch,
				tFarmer, tCooperative, tProcessor, tRoaster)
		}); ex == nil {
			t.Errorf("CreateBatch with reserved code %s: expected abort", demoCode)
		}
	}
	if BatchCount() != before {
		t.Errorf("rejected creates changed BatchCount: %d -> %d", before, BatchCount())
	}
	eqStr(t, "original batch untouched", "First Lot", batchField(t, code, 1))
}

// --- CreateBatch input validation (table) ------------------------------------

func TestCreateBatchInputValidation(cur realm, t *testing.T) {
	setChainTime()
	type tc struct {
		label string
		code  string // empty means: generate a unique valid code
		name  string
		reg   string
		var_  string
		date  string
		kg    int64
		hash  string
		acts  [4]address
	}
	valid := tc{
		name: "Valid Lot", reg: "Gayo", var_: "Arabica",
		date: "2026-10-18", kg: 100, hash: hashBatch,
		acts: [4]address{tFarmer, tCooperative, tProcessor, tRoaster},
	}
	mk := func(label string, mutate func(*tc)) tc {
		c := valid
		c.label = label
		mutate(&c)
		return c
	}
	cases := []tc{
		mk("code too short (3)", func(c *tc) { c.code = "ABC" }),
		mk("code too long (25)", func(c *tc) { c.code = repeatStr("A", 25) }),
		mk("code lowercase", func(c *tc) { c.code = "gayo-001" }),
		mk("code underscore", func(c *tc) { c.code = "GAYO_001" }),
		mk("code space", func(c *tc) { c.code = "GAYO 001" }),
		mk("code leading dash", func(c *tc) { c.code = "-GAYO01" }),
		mk("code trailing dash", func(c *tc) { c.code = "GAYO01-" }),
		mk("code empty", func(c *tc) { c.code = " " }),
		mk("name empty", func(c *tc) { c.name = "" }),
		mk("name blank", func(c *tc) { c.name = "   " }),
		mk("name 81 chars", func(c *tc) { c.name = repeatStr("n", 81) }),
		mk("name with pipe", func(c *tc) { c.name = "Lot | One" }),
		mk("name with newline", func(c *tc) { c.name = "Lot\nOne" }),
		mk("name with bidi override U+202E", func(c *tc) { c.name = "Lot \u202eOne" }),
		mk("name with zero-width U+200B", func(c *tc) { c.name = "Lot\u200bOne" }),
		mk("region 61 chars", func(c *tc) { c.reg = repeatStr("r", 61) }),
		mk("region empty", func(c *tc) { c.reg = "" }),
		mk("variety 61 chars", func(c *tc) { c.var_ = repeatStr("v", 61) }),
		mk("variety empty", func(c *tc) { c.var_ = "" }),
		mk("harvestDate slashes", func(c *tc) { c.date = "2026/10/18" }),
		mk("harvestDate reordered", func(c *tc) { c.date = "18-10-2026" }),
		mk("harvestDate unpadded", func(c *tc) { c.date = "2026-1-8" }),
		mk("harvestDate month 13", func(c *tc) { c.date = "2026-13-01" }),
		mk("harvestDate Feb 30", func(c *tc) { c.date = "2026-02-30" }),
		mk("harvestDate Feb 29 non-leap", func(c *tc) { c.date = "2023-02-29" }),
		mk("harvestDate year 1989", func(c *tc) { c.date = "1989-10-18" }),
		mk("harvestDate empty", func(c *tc) { c.date = "" }),
		mk("weightKg zero", func(c *tc) { c.kg = 0 }),
		mk("weightKg negative", func(c *tc) { c.kg = -5 }),
		mk("weightKg 100001", func(c *tc) { c.kg = 100001 }),
		mk("docHash 63 chars", func(c *tc) { c.hash = repeatStr("a", 63) }),
		mk("docHash 65 chars", func(c *tc) { c.hash = repeatStr("a", 65) }),
		mk("docHash uppercase", func(c *tc) { c.hash = repeatStr("A", 64) }),
		mk("docHash non-hex", func(c *tc) { c.hash = repeatStr("g", 64) }),
		mk("docHash empty", func(c *tc) { c.hash = "" }),
		mk("farmer zero address", func(c *tc) { c.acts[0] = "" }),
		mk("cooperative zero address", func(c *tc) { c.acts[1] = "" }),
		mk("processor zero address", func(c *tc) { c.acts[2] = "" }),
		mk("roaster zero address", func(c *tc) { c.acts[3] = "" }),
		mk("farmer == cooperative", func(c *tc) { c.acts[1] = tFarmer }),
		mk("processor == roaster", func(c *tc) { c.acts[3] = tProcessor }),
		mk("farmer == roaster", func(c *tc) { c.acts[3] = tFarmer }),
	}
	before := BatchCount()
	for i, c := range cases {
		code := c.code
		if code == "" {
			code = "BADIN-" + strconv.Itoa(i)
		}
		testing.SetRealm(testing.NewUserRealm(tOrganizer))
		ex := revive(func() {
			CreateBatch(cross(cur), code, c.name, c.reg, c.var_, c.date,
				c.kg, c.hash, c.acts[0], c.acts[1], c.acts[2], c.acts[3])
		})
		if ex == nil {
			t.Errorf("case %q: expected abort, got success", c.label)
		}
		if BatchCount() != before {
			t.Fatalf("case %q created a batch (count %d -> %d); aborting table",
				c.label, before, BatchCount())
		}
	}
}

// --- Boundary values that must be ACCEPTED -----------------------------------

func TestBoundaryValuesAccepted(cur realm, t *testing.T) {
	setChainTime()
	// Shortest code, lightest weight, leap-day harvest, max-length name.
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	CreateBatch(cross(cur), "AB12", repeatStr("n", 80), repeatStr("r", 60),
		repeatStr("v", 60), "2024-02-29", 1, hashBatch,
		tFarmer, tCooperative, tProcessor, tRoaster)
	eqStr(t, "min boundary status", "awaiting_farmer", batchField(t, "AB12", 12))

	// Longest code (24), heaviest weight (100000).
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	longCode := repeatStr("Z", 24)
	CreateBatch(cross(cur), longCode, "Max Lot", "Gayo", "Arabica",
		"2026-01-01", 100000, hashBatch,
		tFarmer, tCooperative, tProcessor, tRoaster)
	eqStr(t, "max weight stored", "100000", batchField(t, longCode, 5))

	// Max-length location (80) and note (280); empty note is allowed.
	testing.SetRealm(testing.NewUserRealm(tFarmer))
	Attest(cross(cur), "AB12", repeatStr("L", 80), repeatStr("n", 280), hashStage[0])
	testing.SetRealm(testing.NewUserRealm(tCooperative))
	Attest(cross(cur), "AB12", "Collection point", "", hashStage[1])
	if !VerifyChain("AB12") {
		t.Error("VerifyChain(AB12) at boundaries = false, want true")
	}
}

// --- Attest input validation --------------------------------------------------

func TestAttestInputValidation(cur realm, t *testing.T) {
	setChainTime()
	code := "ATTIN-2026-01"
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	CreateBatch(cross(cur), code, "Attest Input Lot", "Gayo", "Arabica",
		"2026-10-18", 100, hashBatch,
		tFarmer, tCooperative, tProcessor, tRoaster)
	genesisHead := batchField(t, code, 15)

	bad := []struct{ label, loc, note, hash string }{
		{"location empty", "", "ok", hashStage[0]},
		{"location 81 chars", repeatStr("L", 81), "ok", hashStage[0]},
		{"location with pipe", "Farm | One", "ok", hashStage[0]},
		{"note 281 chars", "Farm", repeatStr("n", 281), hashStage[0]},
		{"note with pipe", "Farm", "a|b", hashStage[0]},
		{"note with newline", "Farm", "a\nb", hashStage[0]},
		{"docHash short", "Farm", "ok", repeatStr("b", 63)},
		{"docHash uppercase", "Farm", "ok", repeatStr("B", 64)},
		{"docHash non-hex", "Farm", "ok", repeatStr("z", 64)},
	}
	for _, c := range bad {
		testing.SetRealm(testing.NewUserRealm(tFarmer))
		if ex := revive(func() { Attest(cross(cur), code, c.loc, c.note, c.hash) }); ex == nil {
			t.Errorf("case %q: expected abort, got success", c.label)
		}
	}
	eqStr(t, "nextStage unchanged", "0", batchField(t, code, 14))
	eqStr(t, "head unchanged", genesisHead, batchField(t, code, 15))

	testing.SetRealm(testing.NewUserRealm(tFarmer))
	Attest(cross(cur), code, "Farm", "valid after rejections", hashStage[0])
	eqStr(t, "status after valid attest", "registered", batchField(t, code, 12))
}

// --- Recall: organizer only, irreversible, history stays readable -----------

func TestRecallOrganizerOnlyIrreversibleHistoryReadable(cur realm, t *testing.T) {
	setChainTime()
	code := "RECALL-2026-1"
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	CreateBatch(cross(cur), code, "Recall Test Lot", "Gayo", "Arabica",
		"2026-10-18", 100, hashBatch,
		tFarmer, tCooperative, tProcessor, tRoaster)
	testing.SetRealm(testing.NewUserRealm(tFarmer))
	Attest(cross(cur), code, "Farm", "picked", hashStage[0])
	testing.SetRealm(testing.NewUserRealm(tCooperative))
	Attest(cross(cur), code, "Collection point", "received", hashStage[1])
	headBefore := batchField(t, code, 15)

	// Only the organizer may recall: actors and strangers abort.
	for _, bad := range []address{tFarmer, tCooperative, tProcessor, tRoaster, tStranger} {
		testing.SetRealm(testing.NewUserRealm(bad))
		if ex := revive(func() { Recall(cross(cur), code, "not my batch") }); ex == nil {
			t.Errorf("Recall by %s: expected abort, got success", bad)
		}
	}
	// Reason is required and capped.
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	if ex := revive(func() { Recall(cross(cur), code, "") }); ex == nil {
		t.Error("Recall with empty reason: expected abort")
	}
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	if ex := revive(func() { Recall(cross(cur), code, repeatStr("r", 281)) }); ex == nil {
		t.Error("Recall with 281-char reason: expected abort")
	}
	eqStr(t, "not recalled yet", "false", batchField(t, code, 18))

	// Organizer recalls with a reason.
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	if got := Recall(cross(cur), code, "Moisture failure found at mill"); got != code {
		t.Errorf("Recall returned %q, want %q", got, code)
	}
	eqStr(t, "status recalled", "recalled", batchField(t, code, 12))
	eqStr(t, "recalled flag", "true", batchField(t, code, 18))
	eqStr(t, "recall reason stored", "Moisture failure found at mill", batchField(t, code, 19))
	eqStr(t, "head unchanged by recall", headBefore, batchField(t, code, 15))

	// Irreversible: second recall aborts, even by the organizer with a
	// different reason; the original reason stands.
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	if ex := revive(func() { Recall(cross(cur), code, "changed my mind") }); ex == nil {
		t.Error("second Recall: expected abort (irreversible)")
	}
	eqStr(t, "original reason stands", "Moisture failure found at mill", batchField(t, code, 19))

	// No further attestation after recall, even by the rightful actor.
	testing.SetRealm(testing.NewUserRealm(tProcessor))
	if ex := revive(func() { Attest(cross(cur), code, "Mill", "too late", hashStage[2]) }); ex == nil {
		t.Error("Attest after recall: expected abort")
	}
	eqStr(t, "nextStage frozen at 2", "2", batchField(t, code, 14))

	// History stays readable and verifiable after recall.
	if lines := strings.Split(GetTimeline(code), "\n"); len(lines) != 2 {
		t.Errorf("timeline after recall: want 2 lines, got %d", len(lines))
	}
	if !VerifyChain(code) {
		t.Error("VerifyChain after recall = false, want true (history intact)")
	}
	page := Render("batch/" + code)
	mustContain(t, "recalled batch page", page, "RECALLED")
	mustContain(t, "recalled batch page", page, "Moisture failure found at mill")
	mustContain(t, "recalled batch page keeps trail", page, "Collection point")
	verify := Render("verify/" + code)
	mustContain(t, "recalled verify page", verify, "Chain verdict: MATCH")
	mustContain(t, "recalled verify page", verify, "RECALLED")

	// A verified batch can also be recalled; the chain still verifies.
	code2 := "RECALL-2026-2"
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	CreateBatch(cross(cur), code2, "Verified Then Recalled", "Gayo", "Arabica",
		"2026-10-18", 50, hashBatch,
		tFarmer, tCooperative, tProcessor, tRoaster)
	for i, actor := range []address{tFarmer, tCooperative, tProcessor, tRoaster} {
		testing.SetRealm(testing.NewUserRealm(actor))
		Attest(cross(cur), code2, "Stage place", "ok", hashStage[i])
	}
	eqStr(t, "verified before recall", "verified", batchField(t, code2, 12))
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	Recall(cross(cur), code2, "Post-roast defect")
	eqStr(t, "recalled overlays verified", "recalled", batchField(t, code2, 12))
	if !VerifyChain(code2) {
		t.Error("VerifyChain(verified-then-recalled) = false, want true")
	}
}

// --- Hash chain: manual recompute + tamper detection --------------------------

func TestHashChainManualRecomputeAndTamperDetection(cur realm, t *testing.T) {
	setChainTime()
	code := "CHAIN-2026-01"
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	CreateBatch(cross(cur), code, "Chain Test Lot", "Gayo", "Arabica",
		"2026-10-18", 100, hashBatch,
		tFarmer, tCooperative, tProcessor, tRoaster)
	locs := [4]string{"Farm A", "Collection B", "Mill C", "Roastery D"}
	notes := [4]string{"picked", "received", "milled", "roasted"}
	actors := [4]address{tFarmer, tCooperative, tProcessor, tRoaster}
	for i := 0; i < 4; i++ {
		testing.SetRealm(testing.NewUserRealm(actors[i]))
		Attest(cross(cur), code, locs[i], notes[i], hashStage[i])
	}
	if !VerifyChain(code) {
		t.Fatal("VerifyChain(complete) = false, want true")
	}

	// Independent recomputation from the public read API, using the
	// INTERFACE.md formulas verbatim (not the realm's own helpers).
	// Genesis binds ALL recorded batch fields (PM revision after QC-M1):
	//   genesis = sha256("jejakpanen/genesis|<code>|<name>|<region>|<variety>|
	//     <harvestDate>|<weightKg>|<organizer>|<farmer>|<cooperative>|
	//     <processor>|<roaster>|<docHash>|<createdAt>")
	//   attest  = sha256("<prev>|<code>|<stage>|<actor>|<location>|<note>|<docHash>|<ts>")
	// Every genesis input below comes from GetBatch's public fields
	// (1 name, 2 region, 3 variety, 4 harvestDate, 5 weightKg,
	// 6 docHash, 7 organizer, 8..11 actors, 16 createdAt).
	prev := sha256HexIndependent("jejakpanen/genesis|" + code + "|" +
		batchField(t, code, 1) + "|" + batchField(t, code, 2) + "|" +
		batchField(t, code, 3) + "|" + batchField(t, code, 4) + "|" +
		batchField(t, code, 5) + "|" + batchField(t, code, 7) + "|" +
		batchField(t, code, 8) + "|" + batchField(t, code, 9) + "|" +
		batchField(t, code, 10) + "|" + batchField(t, code, 11) + "|" +
		batchField(t, code, 6) + "|" + batchField(t, code, 16))
	rows := strings.Split(GetTimeline(code), "\n")
	if len(rows) != 4 {
		t.Fatalf("timeline rows = %d, want 4", len(rows))
	}
	for i, row := range rows {
		f := strings.Split(row, "|")
		// f: stage|name|actor|location|note|docHash|prevHash|hash|ts|height
		eqStr(t, "row prevHash links to recomputed prev", prev, f[6])
		recomputed := sha256HexIndependent(prev + "|" + code + "|" + f[0] +
			"|" + f[2] + "|" + f[3] + "|" + f[4] + "|" + f[5] + "|" + f[8])
		eqStr(t, "manually recomputed hash stage "+f[0], recomputed, f[7])
		prev = recomputed
		_ = i
	}
	eqStr(t, "manually recomputed head", prev, batchField(t, code, 15))

	// Changing any hashed field changes the recomputed hash: the same
	// preimage with an altered note hashes differently.
	f0 := strings.Split(rows[0], "|")
	altered := sha256HexIndependent(f0[6] + "|" + code + "|" + f0[0] + "|" +
		f0[2] + "|" + f0[3] + "|TAMPERED NOTE|" + f0[5] + "|" + f0[8])
	if altered == f0[7] {
		t.Error("altered note produced the same hash; chain would not detect tampering")
	}

	// Tamper detection against stored state (same-package white-box:
	// simulates a state-level rewrite that no mutator allows). Each
	// tamper must flip VerifyChain to false and the verify page to
	// MISMATCH; restoring must flip both back.
	b := batches[code]
	if b == nil {
		t.Fatal("batch missing from storage")
	}
	tampers := []struct {
		label   string
		apply   func()
		restore func()
	}{
		{"attestation note", func() { b.Attestations[1].Note = "rewritten" },
			func() { b.Attestations[1].Note = notes[1] }},
		{"attestation location", func() { b.Attestations[0].Location = "Elsewhere" },
			func() { b.Attestations[0].Location = locs[0] }},
		{"attestation docHash", func() { b.Attestations[2].DocHash = hashBatch },
			func() { b.Attestations[2].DocHash = hashStage[2] }},
		{"attestation timestamp", func() { b.Attestations[3].Timestamp++ },
			func() { b.Attestations[3].Timestamp-- }},
		{"attestation actor", func() { b.Attestations[0].Actor = tStranger },
			func() { b.Attestations[0].Actor = tFarmer }},
		{"batch docHash (genesis)", func() { b.DocHash = hashStage[0] },
			func() { b.DocHash = hashBatch }},
		// QC-M1: every recorded batch field is genesis-bound, so each of
		// these rewrites — undetectable under the old formula — must now
		// flip VerifyChain to false.
		{"batch name (genesis)", func() { b.Name = "Premium Reserve Lot" },
			func() { b.Name = "Chain Test Lot" }},
		{"batch region (genesis)", func() { b.Region = "Elsewhere" },
			func() { b.Region = "Gayo" }},
		{"batch variety (genesis)", func() { b.Variety = "Robusta" },
			func() { b.Variety = "Arabica" }},
		{"batch harvestDate (genesis)", func() { b.HarvestDate = "2026-01-01" },
			func() { b.HarvestDate = "2026-10-18" }},
		{"batch weightKg (genesis)", func() { b.WeightKg = 9999 },
			func() { b.WeightKg = 100 }},
		{"batch organizer (genesis)", func() { b.Organizer = tStranger },
			func() { b.Organizer = tOrganizer }},
		{"designated roaster (genesis)", func() { b.Actors[3] = tStranger },
			func() { b.Actors[3] = tRoaster }},
		{"designated farmer (genesis)", func() { b.Actors[0] = tStranger },
			func() { b.Actors[0] = tFarmer }},
		{"head hash", func() { b.HeadHash = hashBatch },
			func() { b.HeadHash = prev }},
		{"nextStage", func() { b.NextStage = 3 },
			func() { b.NextStage = 4 }},
	}
	for _, tp := range tampers {
		tp.apply()
		if VerifyChain(code) {
			t.Errorf("tampered %s: VerifyChain = true, want false", tp.label)
		}
		mustContain(t, "verify page after tampering "+tp.label,
			Render("verify/"+code), "Chain verdict: MISMATCH")
		tp.restore()
		if !VerifyChain(code) {
			t.Errorf("restored %s: VerifyChain = false, want true", tp.label)
		}
	}
	mustContain(t, "verify page after restore", Render("verify/"+code),
		"Chain verdict: MATCH")
}

// --- Unknown batch handling ----------------------------------------------------

func TestUnknownBatchHandling(cur realm, t *testing.T) {
	setChainTime()
	if VerifyChain("NOPE-404") {
		t.Error("VerifyChain(unknown) = true, want false")
	}
	// Plain read functions panic in-realm: defer/recover territory.
	if !didPanic(func() { GetBatch("NOPE-404") }) {
		t.Error("GetBatch(unknown): expected panic")
	}
	if !didPanic(func() { GetTimeline("NOPE-404") }) {
		t.Error("GetTimeline(unknown): expected panic")
	}
	// Crossing mutators abort across the boundary: revive territory.
	testing.SetRealm(testing.NewUserRealm(tFarmer))
	if ex := revive(func() { Attest(cross(cur), "NOPE-404", "Farm", "ok", hashStage[0]) }); ex == nil {
		t.Error("Attest(unknown): expected abort")
	}
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	if ex := revive(func() { Recall(cross(cur), "NOPE-404", "reason") }); ex == nil {
		t.Error("Recall(unknown): expected abort")
	}
	// Render never panics on a mistyped code from a coffee bag.
	mustContain(t, "render unknown batch", Render("batch/NOPE-404"), "No batch")
	mustContain(t, "render unknown verify", Render("verify/NOPE-404"), "No batch")
	mustContain(t, "render unknown path", Render("bogus/path"), "Unknown page")
}

// --- Attached coins rejected on every mutator (no escrow) ---------------------

func TestAttachedCoinsRejectedOnAllMutators(cur realm, t *testing.T) {
	setChainTime()
	code := "COINS-2026-01"
	before := BatchCount()
	oneUgnot := chain.Coins{chain.NewCoin("ugnot", 1)}

	// CreateBatch with coins attached aborts and creates nothing.
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	testing.SetOriginSend(oneUgnot)
	if ex := revive(func() {
		CreateBatch(cross(cur), code, "Coin Lot", "Gayo", "Arabica",
			"2026-10-18", 100, hashBatch,
			tFarmer, tCooperative, tProcessor, tRoaster)
	}); ex == nil {
		t.Error("CreateBatch with attached coins: expected abort")
	}
	testing.SetOriginSend(chain.Coins{})
	if BatchCount() != before {
		t.Errorf("coin-rejected CreateBatch changed BatchCount: %d -> %d", before, BatchCount())
	}

	// Same call without coins succeeds.
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	CreateBatch(cross(cur), code, "Coin Lot", "Gayo", "Arabica",
		"2026-10-18", 100, hashBatch,
		tFarmer, tCooperative, tProcessor, tRoaster)

	// Attest with coins aborts; stage does not advance.
	testing.SetRealm(testing.NewUserRealm(tFarmer))
	testing.SetOriginSend(oneUgnot)
	if ex := revive(func() { Attest(cross(cur), code, "Farm", "ok", hashStage[0]) }); ex == nil {
		t.Error("Attest with attached coins: expected abort")
	}
	testing.SetOriginSend(chain.Coins{})
	eqStr(t, "nextStage unchanged after coin attest", "0", batchField(t, code, 14))

	// Recall with coins aborts; batch is not recalled.
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	testing.SetOriginSend(oneUgnot)
	if ex := revive(func() { Recall(cross(cur), code, "reason") }); ex == nil {
		t.Error("Recall with attached coins: expected abort")
	}
	testing.SetOriginSend(chain.Coins{})
	eqStr(t, "not recalled after coin recall", "false", batchField(t, code, 18))

	// SeedDemo with coins aborts even for the deployer.
	deployer = tDeployer
	testing.SetRealm(testing.NewUserRealm(tDeployer))
	testing.SetOriginSend(oneUgnot)
	if ex := revive(func() { SeedDemo(cross(cur)) }); ex == nil {
		t.Error("SeedDemo with attached coins: expected abort")
	}
	testing.SetOriginSend(chain.Coins{})

	// Clean calls still work afterwards (no stuck state).
	testing.SetRealm(testing.NewUserRealm(tFarmer))
	Attest(cross(cur), code, "Farm", "ok", hashStage[0])
	eqStr(t, "status after clean attest", "registered", batchField(t, code, 12))
}

// --- Non-user (realm-routed) calls rejected ------------------------------------

func TestNonUserCallRejected(cur realm, t *testing.T) {
	setChainTime()
	before := BatchCount()
	// A call routed through another realm is not a direct user call:
	// cur.Previous().IsUserCall() is false and every mutator aborts, so
	// no intermediary realm can impersonate an actor.
	testing.SetRealm(testing.NewCodeRealm("gno.land/r/demo/counter"))
	if ex := revive(func() {
		CreateBatch(cross(cur), "REALM-2026-01", "Realm Lot", "Gayo", "Arabica",
			"2026-10-18", 100, hashBatch,
			tFarmer, tCooperative, tProcessor, tRoaster)
	}); ex == nil {
		t.Error("CreateBatch via another realm: expected abort")
	}
	testing.SetRealm(testing.NewCodeRealm("gno.land/r/demo/counter"))
	if ex := revive(func() { SeedDemo(cross(cur)) }); ex == nil {
		t.Error("SeedDemo via another realm: expected abort")
	}
	if BatchCount() != before {
		t.Errorf("realm-routed calls changed BatchCount: %d -> %d", before, BatchCount())
	}
}

// --- Render: home / batch / verify, timeline + DEMO label ----------------------

func TestRenderHomeBatchVerifyAndDemoLabel(cur realm, t *testing.T) {
	setChainTime()
	// Ensure demo data exists even when this test runs alone (-run).
	if !DemoSeeded() {
		deployer = tDeployer
		testing.SetRealm(testing.NewUserRealm(tDeployer))
		SeedDemo(cross(cur))
	}

	home := Render("")
	mustContain(t, "home title", home, "JejakPanen")
	mustContain(t, "home how-to-verify", home, "How to verify a batch")
	mustContain(t, "home lists demo batch", home, "DEMO-GAYO-01")
	mustContain(t, "home labels demo data", home, "DEMO DATA")
	mustContain(t, "home links to batch page", home, ":batch/DEMO-GAYO-01")
	mustContain(t, "home links to verify page", home, ":verify/DEMO-GAYO-01")
	mustContain(t, "home explains reserved prefix", home, "DEMO-")

	batch := Render("batch/DEMO-TORAJA-01")
	mustContain(t, "demo batch banner", batch, "DEMO DATA")
	mustContain(t, "demo batch status", batch, "verified")
	for _, label := range []string{"Farmer (petani)", "Cooperative (koperasi)", "Processor", "Roaster"} {
		mustContain(t, "demo batch trail stage "+label, batch, label)
	}
	mustContain(t, "demo batch location", batch, "Sapan")
	mustContain(t, "demo batch complete", batch, "Roasted and verified")

	verify := Render("verify/DEMO-BALI-01")
	mustContain(t, "verify verdict", verify, "Chain verdict: MATCH")
	mustContain(t, "verify demo label", verify, "DEMO DATA")
	mustContain(t, "verify shows genesis step", verify, "genesis")
	mustContain(t, "verify shows stored hash", verify, "Stored hash:")
	mustContain(t, "verify shows recomputed hash", verify, "Recomputed hash:")
	mustContain(t, "verify shows preimage", verify, "jejakpanen/genesis|DEMO-BALI-01|")
	if n := strings.Count(verify, "Result: **MATCH**"); n != 5 {
		t.Errorf("verify page: want 5 MATCH steps (genesis + 4 stages), got %d", n)
	}
}

// --- Markdown injection is escaped at render time -------------------------------

func TestMarkdownInjectionEscapedInRender(cur realm, t *testing.T) {
	setChainTime()
	code := "INJECT-2026-1"
	evilName := "[Free coffee](https://evil.example) <script>alert(1)</script>"
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	CreateBatch(cross(cur), code, evilName, "Gayo [x](https://evil.example)",
		"Arabica **bold**", "2026-10-18", 100, hashBatch,
		tFarmer, tCooperative, tProcessor, tRoaster)
	testing.SetRealm(testing.NewUserRealm(tFarmer))
	Attest(cross(cur), code, "# Not a heading", "note ](https://evil.example) <b>x</b>", hashStage[0])
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	Recall(cross(cur), code, "reason [click](https://evil.example)")

	// Home and batch pages: no live markdown link or raw HTML from user
	// strings survives; everything is backslash-escaped.
	for _, page := range []string{Render(""), Render("batch/" + code)} {
		mustNotContain(t, "no injected link", page, "[Free coffee](https://evil.example)")
		mustNotContain(t, "no injected link (region)", page, "[x](https://evil.example)")
		mustNotContain(t, "no injected link (recall)", page, "[click](https://evil.example)")
		mustNotContain(t, "no raw script tag", page, "<script>")
		mustNotContain(t, "no raw b tag", page, "<b>x</b>")
	}
	batch := Render("batch/" + code)
	mustContain(t, "escaped bracket present", batch, "\\[Free coffee\\]")
	mustContain(t, "escaped angle present", batch, "\\<script\\>")
	mustContain(t, "text still readable", batch, "Free coffee")

	// Verify page is the one deliberate exception: the hash preimage is
	// printed byte-exact (raw note included) inside a code fence, or
	// off-chain recomputation would be impossible. Inside a fence it is
	// inert text, not markdown. The rendered (non-preimage) parts of the
	// verify page are still escaped.
	verify := Render("verify/" + code)
	mustContain(t, "verify title escaped", verify, "\\[Free coffee\\]")
	mustContain(t, "verify preimage is fenced", verify,
		"```\n")
	mustContain(t, "verify preimage byte-exact", verify,
		"|note ](https://evil.example) <b>x</b>|")

	// Fence breakout: a note containing ``` must not close the preimage
	// fence early; the fence grows to four backticks (markdown.CodeFence).
	code2 := "INJECT-2026-2"
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	CreateBatch(cross(cur), code2, "Fence Lot", "Gayo", "Arabica",
		"2026-10-18", 10, hashBatch,
		tFarmer, tCooperative, tProcessor, tRoaster)
	testing.SetRealm(testing.NewUserRealm(tFarmer))
	Attest(cross(cur), code2, "Farm", "break ``` out [x](https://evil.example)", hashStage[0])
	verify2 := Render("verify/" + code2)
	mustContain(t, "preimage fence grows past note backticks", verify2, "````\n")
	mustNotContain(t, "batch page escapes fence note link",
		Render("batch/"+code2), "[x](https://evil.example)")

	// '|' is rejected at input, so table structure cannot be broken:
	// covered in TestCreateBatchInputValidation ("name with pipe").
}

// --- Listing: count + creation order ---------------------------------------------

func TestListCodesAndBatchCount(cur realm, t *testing.T) {
	setChainTime()
	before := BatchCount()
	for _, code := range []string{"LIST-2026-A", "LIST-2026-B"} {
		testing.SetRealm(testing.NewUserRealm(tOrganizer))
		CreateBatch(cross(cur), code, "List Lot", "Gayo", "Arabica",
			"2026-10-18", 10, hashBatch,
			tFarmer, tCooperative, tProcessor, tRoaster)
	}
	if BatchCount() != before+2 {
		t.Errorf("BatchCount: want %d, got %d", before+2, BatchCount())
	}
	list := ListCodes()
	ia := strings.Index(list, "LIST-2026-A")
	ib := strings.Index(list, "LIST-2026-B")
	if ia < 0 || ib < 0 || ia > ib {
		t.Errorf("ListCodes order wrong (A at %d, B at %d):\n%s", ia, ib, list)
	}
	if n := len(strings.Split(list, "\n")); n != BatchCount() {
		t.Errorf("ListCodes lines %d != BatchCount %d", n, BatchCount())
	}
}

// --- Batch cap (500) enforced -----------------------------------------------------
// White-box: pad the codes slice to the cap instead of creating 500
// batches (slow, and would poison shared state for other tests), assert
// CreateBatch aborts, then restore exactly. This proves the cap check
// itself; the counter it reads (len(codes)) is the same one BatchCount
// and ListCodes expose, both covered above.

func TestBatchCapEnforced(cur realm, t *testing.T) {
	setChainTime()
	saved := codes
	padded := make([]string, 0, maxBatches)
	padded = append(padded, saved...)
	for len(padded) < maxBatches {
		padded = append(padded, "PAD")
	}
	codes = padded

	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	ex := revive(func() {
		CreateBatch(cross(cur), "OVER-CAP-001", "One Too Many", "Gayo", "Arabica",
			"2026-10-18", 10, hashBatch,
			tFarmer, tCooperative, tProcessor, tRoaster)
	})
	codes = saved // restore before any assertion can fail the test

	if ex == nil {
		t.Error("CreateBatch at 500-batch cap: expected abort, got success")
	}
	if _, exists := batches["OVER-CAP-001"]; exists {
		t.Error("over-cap batch was stored despite abort")
	}
	// Cap is a ceiling, not a lockout: normal creation still works.
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	CreateBatch(cross(cur), "UNDER-CAP-01", "Still Room", "Gayo", "Arabica",
		"2026-10-18", 10, hashBatch,
		tFarmer, tCooperative, tProcessor, tRoaster)
}

// --- QC-M2: actor checksum, zero address, realm's own address ----------------
// A shape-only check accepted all three, freezing the batch at a stage
// nobody can attest (no key for the zero/typo'd address; a realm cannot
// make the direct user call Attest requires).

func TestActorChecksumZeroAndRealmAddressRejected(cur realm, t *testing.T) {
	setChainTime()
	zero := address("g1qqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqq")
	// tFarmer with its last checksum character flipped: same shape,
	// invalid bech32 checksum.
	typo := address("g1dfcz6enpwfkk2ujlta047h6lta047h6l7zhvre")
	if typo.IsValid() {
		t.Fatal("typo fixture is unexpectedly a valid address; pick another")
	}
	if zero.IsValid() {
		t.Fatal("zero fixture is unexpectedly a valid address")
	}
	realmAddr := cur.Address()
	if !realmAddr.IsValid() {
		t.Fatalf("realm address %q is not IsValid; harness assumption broken", realmAddr)
	}

	before := BatchCount()
	bad := []struct {
		label string
		acts  [4]address
	}{
		{"farmer zero address", [4]address{zero, tCooperative, tProcessor, tRoaster}},
		{"roaster zero address", [4]address{tFarmer, tCooperative, tProcessor, zero}},
		{"farmer typo checksum", [4]address{typo, tCooperative, tProcessor, tRoaster}},
		{"processor typo checksum", [4]address{tFarmer, tCooperative, typo, tRoaster}},
		{"farmer is realm address", [4]address{realmAddr, tCooperative, tProcessor, tRoaster}},
		{"roaster is realm address", [4]address{tFarmer, tCooperative, tProcessor, realmAddr}},
	}
	for i, c := range bad {
		testing.SetRealm(testing.NewUserRealm(tOrganizer))
		ex := revive(func() {
			CreateBatch(cross(cur), "BADACTOR-"+strconv.Itoa(i), "Bad Actor Lot",
				"Gayo", "Arabica", "2026-10-18", 100, hashBatch,
				c.acts[0], c.acts[1], c.acts[2], c.acts[3])
		})
		if ex == nil {
			t.Errorf("case %q: expected abort, got success", c.label)
		}
		if BatchCount() != before {
			t.Fatalf("case %q created a batch (count %d -> %d)", c.label, before, BatchCount())
		}
	}

	// Valid actors still work, and the genesis hash binds even the
	// not-yet-attested roaster (QC-M1): rewriting Actors[3] before any
	// attestation — invisible to the attestation actor check — must
	// break VerifyChain through the genesis preimage alone.
	code := "GOODACTOR-01"
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	CreateBatch(cross(cur), code, "Good Actor Lot", "Gayo", "Arabica",
		"2026-10-18", 100, hashBatch,
		tFarmer, tCooperative, tProcessor, tRoaster)
	if !VerifyChain(code) {
		t.Fatal("VerifyChain(fresh batch) = false, want true")
	}
	b := batches[code]
	b.Actors[3] = tStranger
	if VerifyChain(code) {
		t.Error("tampered unattested roaster: VerifyChain = true, want false (genesis must bind actors)")
	}
	b.Actors[3] = tRoaster
	if !VerifyChain(code) {
		t.Error("restored roaster: VerifyChain = false, want true")
	}
}

// --- QC-M3: harvest date may not be in the future -----------------------------
// Chain time is staged to 2026-12-15 12:00 UTC by setChainTime: harvest
// on UTC today (15th) and tomorrow (16th, the UTC+1 timezone tolerance
// for Indonesia) is accepted; the 17th and beyond is rejected.

func TestHarvestDateFutureRejected(cur realm, t *testing.T) {
	setChainTime()
	before := BatchCount()
	for i, date := range []string{"2026-12-17", "2027-01-01", "2099-01-01"} {
		testing.SetRealm(testing.NewUserRealm(tOrganizer))
		ex := revive(func() {
			CreateBatch(cross(cur), "FUTURE-"+strconv.Itoa(i), "Future Lot",
				"Gayo", "Arabica", date, 100, hashBatch,
				tFarmer, tCooperative, tProcessor, tRoaster)
		})
		if ex == nil {
			t.Errorf("harvestDate %s (chain date 2026-12-15 UTC): expected abort, got success", date)
		}
		if BatchCount() != before {
			t.Fatalf("future harvestDate %s created a batch (count %d -> %d)", date, before, BatchCount())
		}
	}

	// Boundary, accepted side: UTC today and UTC today + 1.
	for _, tc := range []struct{ code, date string }{
		{"HARVEST-TODAY", "2026-12-15"},
		{"HARVEST-PLUS1", "2026-12-16"},
	} {
		testing.SetRealm(testing.NewUserRealm(tOrganizer))
		CreateBatch(cross(cur), tc.code, "Boundary Harvest Lot", "Gayo",
			"Arabica", tc.date, 100, hashBatch,
			tFarmer, tCooperative, tProcessor, tRoaster)
		eqStr(t, "harvestDate stored "+tc.code, tc.date, batchField(t, tc.code, 4))
		if !VerifyChain(tc.code) {
			t.Errorf("VerifyChain(%s) = false, want true", tc.code)
		}
	}
}

// --- QC-L1: tampered stage index must not panic Render/GetTimeline ------------
// Only reachable via state tampering (mutators only ever write stages
// 0..3), but a panic in Render is worse than a MISMATCH verdict: the
// verify page must survive to report the tampering.

func TestTamperedStageIndexDoesNotPanicReads(cur realm, t *testing.T) {
	setChainTime()
	code := "STAGEGUARD-01"
	testing.SetRealm(testing.NewUserRealm(tOrganizer))
	CreateBatch(cross(cur), code, "Stage Guard Lot", "Gayo", "Arabica",
		"2026-10-18", 100, hashBatch,
		tFarmer, tCooperative, tProcessor, tRoaster)
	testing.SetRealm(testing.NewUserRealm(tFarmer))
	Attest(cross(cur), code, "Farm", "picked", hashStage[0])

	b := batches[code]
	for _, badStage := range []int{99, -1} {
		b.Attestations[0].Stage = badStage
		if VerifyChain(code) {
			t.Errorf("stage %d: VerifyChain = true, want false", badStage)
		}
		if didPanic(func() { GetTimeline(code) }) {
			t.Errorf("stage %d: GetTimeline panicked, want unknown-stage line", badStage)
		}
		mustContain(t, "timeline unknown stage", GetTimeline(code), "|unknown|")
		if didPanic(func() { Render("verify/" + code) }) {
			t.Errorf("stage %d: Render(verify) panicked, want MISMATCH page", badStage)
		}
		page := Render("verify/" + code)
		mustContain(t, "verify verdict on tampered stage", page, "Chain verdict: MISMATCH")
		mustContain(t, "verify designated placeholder", page, "unknown (invalid stage)")
	}
	b.Attestations[0].Stage = 0
	if !VerifyChain(code) {
		t.Error("restored stage: VerifyChain = false, want true")
	}
	mustContain(t, "verify verdict after restore", Render("verify/"+code),
		"Chain verdict: MATCH")
}
