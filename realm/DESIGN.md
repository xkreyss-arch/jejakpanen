# JejakPanen Realm — Design Notes (CORE-LEAD)

Implements `INTERFACE.md` FROZEN v1 including the PM revision of 15 Dec 2026
after QC-M1 (genesis hash binds ALL recorded batch fields; see below).
Package `jejakpanen`, no `std` package, no escrow, no edit/delete of
history. This file is the architecture record + CORE-LEAD review log; the
code is `jejakpanen.gno` (CORE-BUILDER/CORE-FIX), tests are `*_test.gno`
(CORE-TEST). Updated by DOCS-FIX integration, 15 Dec 2026, to match the
post-QC-fix code (QC-M1/M2/M3, QC-L1); deployment is still pending the
Onyx faucet, so nothing here claims a live realm.

## State layout

Package-level realm state only (persisted by GnoVM):

- `deployer address` — recorded once in `init(cur realm)` from
  `cur.Previous().Address()`; the only `SeedDemo` caller.
- `demoSeeded bool` — one-shot flag for `SeedDemo`.
- `batches map[string]*Batch` — keyed by unique batch code; O(1) lookup.
- `codes []string` — creation order for deterministic listing/render.
  Invariant: `len(codes) == len(batches)`, every code in `codes` is a key.

`Batch`: code, name, region, variety, harvestDate, weightKg, docHash,
organizer, `Actors [4]address` (farmer, cooperative, processor, roaster),
createdAt/createdHeight, `NextStage int` (0..4), recalled flag + reason +
time, `HeadHash`, `Demo bool`, `Attestations []Attestation` (max 4 by
construction — `Attest` panics once `NextStage == 4`).

`Attestation`: stage, actor, location, note, docHash, prevHash, hash,
timestamp (chain time, `time.Now().Unix()`), height (`runtime.ChainHeight()`).

Status is derived, never stored: NextStage 0 `awaiting_farmer`, 1
`registered`, 2 `in_transit`, 3 `processing`, 4 `verified` (render also says
"roasted and verified"); `recalled` overlays any stage. Custody = next
expected actor, or the roaster once verified. No stored status field means
status can never disagree with the attestation count.

## Hash chain — why it is safe, and its honest limits

Formulas are frozen in INTERFACE.md (genesis as revised by PM after QC-M1,
15 Dec 2026 — the original v1 genesis bound only code/organizer/docHash/
createdAt, which QC proved left name/region/variety/harvestDate/weightKg/
actors undetectable if rewritten; that formula is gone):

- Genesis: `sha256("jejakpanen/genesis|<code>|<name>|<region>|<variety>|<harvestDate>|<weightKg>|<organizer>|<farmer>|<cooperative>|<processor>|<roaster>|<docHash>|<createdAt>")`
  — binds **every** recorded batch field: code, name, region, variety,
  harvest date, weight, organizer, all four designated actors, document
  hash, and creation time. Even a designated actor who has not attested
  yet is bound, so swapping e.g. the roaster before stage 3 breaks
  `VerifyChain` through the genesis preimage alone (tested).
- Attestation: `sha256("<prevHash>|<code>|<stage>|<actor>|<location>|<note>|<docHash>|<timestamp>")`

Safety properties:

1. **Linkage**: each attestation hashes the previous head, so altering,
   reordering, inserting, or dropping any earlier record changes every
   later recomputed hash and the head. `VerifyChain`/`renderVerify`
   recompute genesis + all links and also check stage order 0..n-1,
   actor == designated actor per stage, prev-hash linkage,
   `NextStage == len(Attestations)`, and final head equality.
2. **Unambiguous preimages**: user strings may not contain `|` or control
   characters (rejected at input in `requireClean`), and code/docHash/
   address/timestamp fields have fixed charsets. Field boundaries in the
   `|`-joined preimage therefore cannot be shifted by crafted input
   (no "a|b" + "c" vs "a" + "b|c" collision).
3. **Domain separation**: genesis uses the `jejakpanen/genesis` prefix;
   demo doc hashes use `jejakpanen/demo/<CODE>/<stage>`. A genesis hash
   can never be reinterpreted as an attestation or document hash.
4. **Public recomputation**: the verify page prints each exact preimage
   in a code fence; anyone can re-hash off-chain (`printf %s … | sha256sum`)
   without trusting this realm's `VerifyChain`.
5. **Append-only by construction**: there is no mutator that edits or
   deletes a batch/attestation. `Recall` only sets a terminal overlay
   (flag + reason + time); it does not touch hashes, so a recalled
   batch's trail stays verifiable. The overlay itself is deliberately
   **not** hash-bound (see honest limits).

Honest limits (say these to judges before they find them):

- What is **not** hash-bound, exactly: (a) the **recall overlay**
  (recalled flag, reason, recalled-at time) — `Recall` sets it without
  extending the chain, so `VerifyChain` says nothing about whether a
  recall happened; the overlay is organizer-only, one-shot, irreversible,
  and permanently rendered, but it is not tamper-evident via the chain;
  (b) the **demo label** (`Demo` flag) — demo-ness is enforced by the
  reserved `DEMO-` prefix + deployer-only one-shot `SeedDemo`, not by a
  hash; (c) **block heights** (`createdHeight` and each attestation's
  height) — recorded and rendered, but excluded from both preimages
  (timestamps *are* bound). Everything else recorded — all genesis
  fields listed above and each attestation's stage/actor/location/note/
  docHash/timestamp — is hash-bound: rewriting any of it flips
  `VerifyChain` to false (16 white-box tamper mutations tested).
- The chain proves *who claimed what, when, in what order* and that the
  record was not altered after the fact. It does not prove the physical
  coffee matches the claim — that is what docHash (off-chain
  document/photo) and the four independent signers are for.
- Timestamps are chain time at attestation, not claimed real-world event
  times. Demo notes carry their fictional timeline dates as text and are
  labelled DEMO DATA; demo timestamps are real seed time, never backdated.

## Authorization pattern

Every mutator (`CreateBatch`, `Attest`, `Recall`, `SeedDemo`) is a crossing
function `func F(cur realm, …)` and starts with `requireUserCallNoCoins(cur)`:

```gno
if !cur.Previous().IsUserCall() { panic(…) }   // direct EOA MsgCall only
if !unsafe.OriginSend().IsZero() { panic(…) }  // reject attached coins
caller := cur.Previous().Address()
```

- `IsUserCall()` rejects calls routed through another realm and MsgRun,
  so `cur.Previous().Address()` is always the signing user — no
  intermediary realm can impersonate an actor or consume a coin envelope
  after the check. This is exactly the pairing `chain/runtime/unsafe`
  documents for safe `OriginSend()` use (same pattern as the official
  `examples/gno.land/r/demo/defi/atomicswap` realm, gnolang/gno v1.8.1).
- Role checks after that: `Attest` requires `caller == Actors[NextStage]`
  (strict order, no skip/repeat — `NextStage` only moves forward);
  `Recall` requires `caller == Organizer`; `SeedDemo` requires
  `caller == deployer` and runs once (`demoSeeded` flag; repeat calls are
  a no-op returning existing codes, so retries are safe).
- `CreateBatch` makes the caller the organizer. The four actors must be
  pairwise distinct **and actually able to sign** (QC-M2 fix in
  `validateActors`): each must pass `address.IsValid()` — full bech32
  checksum validation, not a shape check — and the empty address, the
  bech32 zero address (`g1qqq…`), typo'd-checksum addresses, and this
  realm's own address (`cur.Address()`, passed into `newBatch`) are all
  rejected. Any of those would otherwise freeze the batch forever at a
  stage nobody can attest (no key exists, or a realm cannot make the
  direct user call `Attest` requires) with the code held hostage.
  SeedDemo's derived sub-addresses pass: valid checksum, distinct, and
  not the realm address itself. The organizer may also be one of the
  actors (interface does not forbid it); the four stage keys are still
  distinct from each other.
- `harvestDate` must be a real calendar date (leap years enforced, year
  1990–2100) **and not in the future** (QC-M3 fix in
  `validateHarvestDate`): a date after chain today (UTC) + 1 day is
  rejected. The +1 day is timezone tolerance — Indonesia (UTC+7..+9)
  enters its next calendar day before UTC does, so a batch harvested
  "today" in Aceh in the early morning may legitimately carry
  tomorrow's UTC date; anything beyond that is fiction, not provenance.
  The comparison uses chain (block) time captured in `newBatch`, the
  same value every validator sees, so it is deterministic.
- Demo actors are `chain.DerivePkgSubAddr(cur.PkgPath(), "demo-<stage>")`
  sub-addresses: unowned (no key exists), distinct, namespace-independent.
  Nobody can `Attest` a demo batch (it is already complete anyway), and
  `DEMO-` is reserved — `CreateBatch` rejects it — so demo data cannot
  masquerade as real. Demo batches are flagged `Demo=true` and rendered
  with a visible DEMO DATA banner.

## Rejecting attached coins

No escrow, no payments: if `unsafe.OriginSend()` is non-zero the mutator
panics before any state change, so the whole tx aborts and coins never
enter the realm. There is no banker, no balance handling, and no way for
funds to get stuck. Read functions cannot receive coins.

## Markdown-injection defence (Render)

All user strings pass through `esc()` = `chain/markdown.EscapeInline`
(escapes `\ * _ [ ] ( ) ~ > - + . ! ` # < &`) at render time — home table,
batch page, verify page, recall reason, not-found page. Two complements:

- `|` is rejected at input, which covers the one table-active character
  `EscapeInline` intentionally does not escape; table cells cannot break.
- Verify-page preimages are printed raw inside a fence sized by
  `markdown.CodeFence(preimage, 3)` (longest backtick run + 1), so a note
  containing ``` cannot break out of the fence. Raw is required here —
  the preimage must be byte-exact for off-chain recomputation.
- Codes in links (`:batch/<CODE>`) are charset-restricted (A-Z0-9-) at
  creation, so link destinations cannot be injected either.

Bidi/zero-width Unicode (U+202E etc., review finding R1) is rejected at
**input** in `requireClean` (`markdown.StripBidiAndZeroWidth(s) != s`
panics), not merely stripped at render — the verify page prints hash
preimages byte-exact, so a spoofing character must never enter stored
state in the first place.

## Gas / storage bounds

Everything is capped; no mutator loops over all batches.

- Max 500 batches (`len(codes) >= 500` panics in `newBatch`; `SeedDemo`
  pre-checks room for 3). Max 4 attestations per batch by construction.
- String caps (bytes): code 4..24, name 80, region 60, variety 60,
  location 80, note 280, recall reason 280, docHash exactly 64 lower-hex.
- Worst-case storage per batch ≈ 0.6 KB header + 4 × ~0.55 KB
  attestations ≈ 3 KB → 500 batches ≈ 1.5 MB realm state. Bounded.
- Mutators are O(1) (one sha256 + map write); `SeedDemo` is O(3×5 hashes)
  once. `VerifyChain`/verify render: ≤5 hashes. Home render shows the
  latest 50 batches; `ListCodes` is the only O(500) read (≈12 KB output),
  acceptable for a query.
- Events (`chain.Emit`: BatchCreated, Attested, Recalled, DemoSeeded)
  give indexers a trail without extra storage.

## Toolchain — how to run fmt/lint/test (verified 15 Dec ~08:20 WIB)

Binaries: `~/.gno/bin/{gno,gnokey,gnodev}`, `gno version` → `v1.8.1`
(installed by PM's checksum-verified installer; not on PATH).

**GNOROOT trap**: the release binary has a baked-in CI GNOROOT
(`gno env` → `GNOROOT="/__w/gno/gno"`), which does not exist here, so
`gno fmt/lint/test` fail with `unable to load …/gnovm/stdlibs` /
`unknown import path "chain"` until GNOROOT points at a v1.8.1 source
tree. A full `git clone` of gnolang/gno disconnected mid-fetch in this
environment; the working recipe (CORE-LEAD, verified) extracts only the
needed subtrees from the official tag tarball:

```bash
mkdir -p ~/.gno/gno-v1.8.1
curl -fsSL https://codeload.github.com/gnolang/gno/tar.gz/refs/tags/v1.8.1 \
  | tar -xz -C ~/.gno/gno-v1.8.1 --strip-components=1 --wildcards \
      'gno-1.8.1/gnovm/stdlibs/*' \
      'gno-1.8.1/gnovm/tests/stdlibs/*' \
      'gno-1.8.1/examples/*'
export PATH="$HOME/.gno/bin:$PATH" GNOROOT="$HOME/.gno/gno-v1.8.1"
cd ~/workspace/gnome-tavern/jejakpanen/realm
gno fmt -diff .   # must print nothing (exit 0)
gno lint .
gno test -v .
```

`gnovm/tests/stdlibs/*` is required — that is where the `testing` package
lives; without it every `*_test.gno` fails with
`could not import testing (unknown import path "testing")`.
Proof this recipe works: official example
`examples/gno.land/r/demo/counter` → `gno test -v .` PASS (2/2) under it,
and this realm after the QC fixes: `gno fmt -diff .` clean, `gno lint .`
clean, `gno test -v .` **19/19 PASS** (`ok . 3.29s`) — re-run and
verified by DOCS-FIX on 15 Dec 2026 before writing these numbers.
Details: `TEST-EVIDENCE.md`.

Note: `gno fmt` without `-w` prints to stdout; use `-diff` as the CI-style
check, `-w` to apply. Deploy namespace: the deployer address is
`g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh`, so the realm path will be
`gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen`; `gnomod.toml` in the repo still carries
the placeholder module path (`gno.land/r/jejakpanen-dev/jejakpanen`) and
OPS replaces the namespace segment in the deploy staging copy — the code
hard-codes no path. **Deployment is pending the Onyx faucet (hCaptcha);
the realm is not live yet.**

## CORE-LEAD review log

Round 1 — `jejakpanen.gno` (897 lines) vs INTERFACE.md FROZEN v1,
15 Dec ~08:20 WIB. Verdict: **conforms**; no interface deviation found.
All four mutators, all read functions, caps, hash formulas, DEMO rules,
coin rejection, and markdown escaping present as specified.
`gno fmt -diff .` clean, `gno lint .` clean. Tests pending (CORE-TEST).

Findings for CORE-BUILDER (fix in revision loop, none blocking compile).
Status after CORE-BUILDER/CORE-FIX rounds (15 Dec 2026): R1, R2, R3 all
fixed in code and covered by tests (19/19 PASS, re-verified by DOCS-FIX);
QC re-test (R2 round) is QC's to record in `docs/qc-report.md`.

- **R1 (Medium, render spoofing) — FIXED at input**: bidi/zero-width
  Unicode is rejected by `requireClean`, so it never enters stored state
  (stronger than stripping in `esc()`; see Markdown section above).
- **R2 (Low, robustness) — FIXED**: `renderVerify`/`GetTimeline` use
  `stageNameSafe`/`designatedActorSafe` guards; a tampered stage index
  (99, -1) renders a MISMATCH verdict / `unknown` stage instead of
  panicking (QC-L1, `TestTamperedStageIndexDoesNotPanicReads`).
- **R3 (Low, UX/footgun) — FIXED, stronger than proposed**: actor
  addresses must pass `address.IsValid()` (full bech32 checksum) and may
  not be empty, the zero address, or the realm's own address (QC-M2,
  `TestActorChecksumZeroAndRealmAddressRejected`).
- **R4 (Info)**: `GetBatch`/`GetTimeline` panic on unknown code while
  `VerifyChain` returns false and `Render` shows not-found. Acceptable
  and documented in code; keep consistent in README.
- **R5 (Info)**: organizer may equal an actor; demo batches can be
  recalled by the deployer. Both interface-legal; note in README/demo
  script so nobody is surprised live.

Test coverage: the checkpoint list originally written here (happy path,
wrong-actor/skip/repeat, duplicate + DEMO- prefix, input bounds incl.
leap year, coin rejection, non-user-call, recall irreversibility,
SeedDemo deployer-only + idempotent, Render + markdown injection, batch
cap) is implemented and green — **19/19 PASS**, including the three
post-QC tests for actor checksum/zero/realm-address rejection (QC-M2),
future harvestDate rejection (QC-M3), and tampered-stage-index read
robustness (QC-L1), plus genesis-binding tamper mutations for every
batch field (QC-M1). Full inventory + harness notes (`setChainTime`
staging chain time to 2026-12-15 so fixture harvest dates are not
"future" under QC-M3): `TEST-EVIDENCE.md`.

Round 2 — QC R1 findings QC-M1/M2/M3 + QC-L1 fixed by CORE-FIX
(15 Dec 2026): genesis binds all batch fields, `validateActors` enforces
`IsValid()` + zero/realm rejection, `validateHarvestDate` rejects future
dates, read paths guard tampered stage indices. fmt/lint clean, tests
19/19 PASS (DOCS-FIX re-run). Remaining open by design/procedure, not
code: QC-M4 (cap-500 spam — mitigated procedurally by seeding demo
immediately after deploy) and QC-M5 (deployer capture in `init` must be
smoke-verified via `Deployer()` immediately after deploy, before
SeedDemo).
