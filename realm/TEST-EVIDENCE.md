# JejakPanen Realm — Test Evidence (CORE-TEST)

Adversarial test suite for `jejakpanen.gno` against `INTERFACE.md` FROZEN v1.
The tests are written to be read by judges: every security claim the realm
makes (strict actor order, no skip/repeat, duplicate & reserved-prefix
rejection, recall irreversibility, coin rejection, hash-chain tamper
detection) has a named test that tries to break it and asserts both the
rejection **and** that state did not change.

**Result: 19/19 tests PASS, `gno fmt -diff` clean, `gno lint` clean**
(15 Dec 2026; re-run and verified by DOCS-FIX integration after the
QC-M1/M2/M3/L1 fixes landed — `gno test -v .` → 19 PASS, `ok . 3.29s` —
re-runnable with the exact commands below). The original 16 tests are
unchanged in intent; 3 tests were added for the QC fixes (rows 17–19),
and the hash-chain test now also tampers every genesis-bound batch
field.

## Toolchain (exact)

- `gno version` → `v1.8.1` (binaries in `~/.gno/bin`, not on PATH)
- **GNOROOT must be set**: the release binary bakes in a CI GNOROOT
  (`/__w/gno/gno`) that does not exist locally. Point it at the extracted
  v1.8.1 source tree (stdlibs + `gnovm/tests/stdlibs`, where the `testing`
  package lives, + examples). Full extraction recipe: `DESIGN.md`
  §Toolchain. Without this, every command fails to load stdlibs — that is
  an environment issue, not a code issue.

```bash
export PATH="$HOME/.gno/bin:$PATH" GNOROOT="$HOME/.gno/gno-v1.8.1"
cd ~/workspace/gnome-tavern/jejakpanen/realm
gno fmt -diff .    # exit 0, no output
gno lint .         # exit 0, no output
gno test -v .      # 19/19 PASS, ok . 3.29s (DOCS-FIX re-run, 15 Dec 2026)
```

No network is needed: the test file imports only stdlib (`chain`,
`crypto/sha256`, `encoding/hex`, `strconv`, `strings`, `testing`). Test
actor addresses are inlined g1 literals (generated with the
`p/nt/testutils` TestAddress algorithm) because importing testutils made
the toolchain try to download it from rpc.gno.land and fail the whole run
even though all tests passed — found and fixed during this sprint.

## The 19 tests

| # | Test | What it proves (adversarial cases in bold) |
|---|---|---|
| 1 | `TestSeedDemoDeployerOnlyIdempotentAndVerifies` | **SeedDemo by stranger/non-deployer aborts**; deployer seeds 3 DEMO batches; second call is idempotent no-op (`already-seeded:`, count unchanged); each demo batch verified, 4-stage timeline, distinct non-zero actors, `VerifyChain` true, DEMO DATA label on batch+verify pages |
| 2 | `TestHappyPathFourStagesToVerified` | Full trail farmer→cooperative→processor→roaster; status transitions `awaiting_farmer→registered→in_transit→processing→verified`; custody moves to next signer; head hash changes every stage and equals `Attest` return; timeline prev-hash linkage; **5th attestation after verified aborts**; real batch page has no DEMO banner |
| 3 | `TestWrongActorSkipAndRepeatAttestRejected` | **Skip** (cooperative/processor/roaster at stage 0), **wrong actor** (organizer, stranger), **repeat** (farmer again at stage 1) all abort; nextStage/head/timeline provably unchanged after each abort; rightful actor still succeeds afterwards |
| 4 | `TestDuplicateCodeAndDemoPrefixRejected` | **Duplicate code** by same and by different organizer aborts; **reserved `DEMO-` prefix** (`DEMO-FAKE-01`, colliding `DEMO-GAYO-01`) aborts for real batches; original batch untouched |
| 5 | `TestCreateBatchInputValidation` | 42-case table, each must abort with zero state change: code too short/long/lowercase/underscore/space/leading/trailing dash; name/region/variety empty, over cap, containing `\|`, newline, **bidi-override U+202E or zero-width U+200B** (render-spoofing rejected at input, CORE-LEAD R1); harvestDate wrong shape, month 13, Feb 30, **Feb 29 on a non-leap year**, year out of range; weightKg 0 / negative / 100001; docHash 63/65 chars, uppercase, non-hex, empty; **zero actor in each of the 4 positions; duplicate actor pairs** |
| 6 | `TestBoundaryValuesAccepted` | The other side of the caps: 4-char and 24-char codes, 1 kg and 100000 kg, 80/60/60-char strings, **leap-day 2024-02-29**, 80-char location, 280-char note, empty note — all accepted |
| 7 | `TestAttestInputValidation` | Location empty/81/`\|`, note 281/`\|`/newline, docHash short/uppercase/non-hex abort; stage does not advance; valid attest then succeeds |
| 8 | `TestRecallOrganizerOnlyIrreversibleHistoryReadable` | **Recall by any actor/stranger aborts**; empty/281-char reason aborts; organizer recall works; **second recall aborts (irreversible)**, original reason stands; **attest after recall aborts** even by rightful actor; timeline + `VerifyChain` + RECALLED banner remain readable; recall also overlays a verified batch without breaking its chain |
| 9 | `TestHashChainManualRecomputeAndTamperDetection` | **Independent recomputation**: genesis + all 4 attestation hashes rebuilt in the test from the public `GetBatch`/`GetTimeline` API using the INTERFACE.md formulas verbatim (not the realm's helpers) — genesis preimage binds code\|name\|region\|variety\|harvestDate\|weightKg\|organizer\|farmer\|cooperative\|processor\|roaster\|docHash\|createdAt (PM revision after QC-M1); all match, head matches. Altered-note preimage hashes differently. **Tamper (16 mutations)**: white-box mutation of attestation note/location/docHash/timestamp/actor, batch docHash, **batch name/region/variety/harvestDate/weightKg/organizer/designated roaster/designated farmer (all genesis-bound since QC-M1)**, headHash, and nextStage each flips `VerifyChain` to false and the verify page to `MISMATCH`; restoring flips both back to `MATCH` |
| 10 | `TestUnknownBatchHandling` | `VerifyChain(unknown)` = false; `GetBatch`/`GetTimeline(unknown)` panic; `Attest`/`Recall(unknown)` abort; Render shows friendly not-found (never panics on a mistyped bag code); unknown path handled |
| 11 | `TestAttachedCoinsRejectedOnAllMutators` | **1 ugnot attached** (`testing.SetOriginSend`) makes CreateBatch, Attest, Recall **and** SeedDemo abort with no state change (no escrow, funds can never stick); clean calls work afterwards |
| 12 | `TestNonUserCallRejected` | **Call routed through another realm** (`testing.NewCodeRealm`) aborts — no intermediary realm can impersonate an actor (`IsUserCall` gate) |
| 13 | `TestRenderHomeBatchVerifyAndDemoLabel` | Home: title, how-to-verify, demo batch listed + labelled + linked; batch page: all 4 stage labels, locations, "Roasted and verified"; verify page: `MATCH` verdict, genesis step, stored vs recomputed hashes, exact preimage, exactly 5 MATCH steps |
| 14 | `TestMarkdownInjectionEscapedInRender` | Name/region/note/recall-reason containing `[x](https://evil.example)`, `<script>`, `<b>`, `# heading` render backslash-escaped on home/batch pages (no live link/HTML); verify page prints the preimage byte-exact **inside a code fence** (required for off-chain recomputation, inert there); **fence-breakout note containing ` ``` ` grows the fence to 4 backticks** |
| 15 | `TestListCodesAndBatchCount` | Count deltas and creation-order listing stay consistent |
| 16 | `TestBatchCapEnforced` | At the 500-batch cap `CreateBatch` aborts and stores nothing; below cap creation still works (white-box padding, see limits) |
| 17 | `TestActorChecksumZeroAndRealmAddressRejected` | **QC-M2**: 6 bad-actor cases abort with zero state change — zero address (`g1qqq…`) as farmer/roaster, **typo'd bech32 checksum** as farmer/processor (same shape, `IsValid()` false — fixture self-checks), and **the realm's own address** as farmer/roaster. Valid actors still work; additionally, rewriting the not-yet-attested roaster breaks `VerifyChain` through the genesis preimage alone (QC-M1) and restoring fixes it |
| 18 | `TestHarvestDateFutureRejected` | **QC-M3**: with chain time staged to 2026-12-15 12:00 UTC, harvest dates 2026-12-17, 2027-01-01, and 2099-01-01 abort and store nothing; boundary side accepted — UTC today (2026-12-15) and UTC today + 1 (2026-12-16, Indonesia timezone tolerance) register and verify |
| 19 | `TestTamperedStageIndexDoesNotPanicReads` | **QC-L1**: white-box tampered attestation stage (99 and -1) — `VerifyChain` false, `GetTimeline` returns an `\|unknown\|` line instead of panicking, `Render("verify/…")` survives to print `Chain verdict: MISMATCH` + `unknown (invalid stage)`; restoring stage 0 flips verdict back to `MATCH` |

Sub-case volume: 42 create-validation cases + 9 attest-validation +
9 wrong-actor/skip/repeat attempts + 16 tamper mutations + 4 coin-rejection
mutators + 6 bad-actor cases + 3 future-harvest rejections (and 2 boundary
acceptances) + 2 tampered-stage-index values, inside the 19 named tests.

## Harness facts that shape these tests (Gno v1.8.1)

- Crossing tests take `cur realm` and call `Fn(cross(cur), ...)`; the
  caller is staged with `testing.SetRealm(testing.NewUserRealm(addr))`
  **inline in the test body** (per-frame recording makes helper staging
  unreliable).
- A panic in a crossing call **aborts across the realm boundary and cannot
  be caught by `recover()`**; the test-mode builtin `revive(fn)` is the
  catcher. Plain read functions panic in-realm and need `defer/recover`.
  Both patterns are used deliberately and commented in the file.
- `revive` does not roll back pre-panic mutations, so rejection tests
  assert unchanged state — proving the realm validates before mutating.
- Under `gno test`, `init`'s `cur.Previous()` is empty, so `deployer`
  starts as `""` (on-chain it is the MsgAddPackage sender). The SeedDemo
  test assigns the package-level `deployer` var to simulate deployment,
  then exercises the real `SeedDemo` path. No production code exists only
  for tests.
- Realm state is shared across tests in declaration order; tests use
  unique codes and relative count deltas, and key tests also pass alone
  via `gno test -run <Name> .` (verified for SeedDemo, Render, HashChain,
  BatchCap).
- **Chain time (`setChainTime` harness)**: `gno test` defaults block time
  to 2009-02-13 (unix 1234567890) and resets it per test. Since QC-M3,
  `CreateBatch` rejects harvest dates after chain today (UTC) + 1 day —
  under the 2009 default every 2026 fixture harvest date would be
  "future" and every creation would abort. So **every test first calls
  `setChainTime()`**, which stages block time to **2026-12-15 12:00 UTC**
  (after every fixture harvest date) via
  `testing.GetContext()` / `ctx.Time = …` / `testing.SetContext(ctx)`,
  preserving other context fields. Unlike `SetRealm` staging, this
  helper works from a plain function — the staged time survives later
  `SetRealm` calls in the same test (probed). The future-date test
  (row 18) relies on exactly this staged date for its boundary cases.

## Honest limits

- `TestBatchCapEnforced` pads the `codes` slice white-box instead of
  creating 500 batches (slow; would poison shared state). It proves the
  cap check and no-store-on-abort, not 500 real creations.
- Tamper tests mutate stored state white-box — that simulates a
  state-level rewrite **no mutator allows**; it proves `VerifyChain`
  detects it, which is the claim. Since the QC-M1 fix the genesis
  formula binds **every** recorded batch field (code, name, region,
  variety, harvestDate, weightKg, organizer, all four actors, docHash,
  createdAt), and the tamper table proves each one. What remains
  deliberately **not** hash-bound — and therefore not covered by these
  tests or by `VerifyChain` — is exactly: the recall overlay
  (flag/reason/time), the demo label (`Demo` flag; enforced instead by
  the reserved `DEMO-` prefix + deployer-only one-shot `SeedDemo`), and
  block heights (`createdHeight`, attestation heights). See DESIGN.md
  honest limits.
- Bidi/zero-width Unicode (CORE-LEAD R1) is rejected at input by the
  builder and covered by two cases in `TestCreateBatchInputValidation`.
- Tests prove realm logic under `gno test`; on-chain behaviour (deploy,
  GPAS, smoke) is covered separately by Deploy & Ops.
