# JejakPanen

**From Indonesian coffee farms to your cup — every handoff, attested on-chain.**

## Judge path — verify in 60 seconds (no wallet)

1. **Open the [live frontend deep link](https://xkreyss-arch.github.io/jejakpanen/?code=GAYO-2026-01).**
   On load it verifies the non-demo batch `GAYO-2026-01` against the Gno.land
   **mainnet** chain (RPC `vm/qeval` → `VerifyChain` + `GetBatch`; no wallet, no
   account). Expect a green MATCH verdict and status `verified` (4/4 stages).
2. **Cross-check on-chain (mainnet):** open the batch's
   [timeline](https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/GAYO-2026-01)
   (four attestations in order: farmer, cooperative, processor, roaster) and its
   [verify page](https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/GAYO-2026-01)
   (every hash-bound field recomputed from its exact preimage, so you can re-hash
   it yourself).
3. **Negative test:** type `NOPE-404` into the frontend's verify form. Expect an
   honest "not found" (`VerifyChain` returns false) — the page never invents a
   verdict for a batch that does not exist. (Wrong-actor, out-of-order, and
   coin-attached attestations are likewise rejected by the realm; those need a
   signing key, so they are covered by the test suite below instead of this path.)

**Trust model, stated first and plainly:**

- **Self-attestation.** The chain proves that the designated accounts attested
  specific claims in a specific order and that no hash-bound field was altered
  afterwards. It does not prove the claims are true, or that the physical coffee
  in a bag is the coffee that was attested.
- **The non-demo batch is a team exercise.** `GAYO-2026-01` is registered by the
  team to exercise the live flow: the organizer is the deployer, and all four
  actor keys are held and were funded by the team. The three `DEMO-` batches
  (`DEMO-GAYO-01`, `DEMO-TORAJA-01`, `DEMO-BALI-01`) are seeded demo data,
  labeled **DEMO DATA** on mainnet and testnet alike. **Independent adoption
  is zero** — no non-team farmer, cooperative, processor, or roaster has
  attested on JejakPanen yet, and we claim no adoption beyond this team
  exercise.
- **Mainnet is the final version.** JejakPanen is live on Gno.land mainnet
  (GPAS passed, enabling 2026-12-16T14:16:07Z; deployment link below) — judges
  should verify against mainnet. The Onyx testnet realm remains available as
  a labeled archive only.
- **A document hash does not prove document contents.** Only SHA-256 hashes are
  stored; a hash proves a presented document matches what was recorded, not that
  the document is truthful or complete.
- **Recall is organizer-only.** Only the batch organizer can recall, with a
  mandatory reason; it is irreversible and permanently visible, and the recall
  overlay (like the demo label and block heights) is deliberately not hash-bound.
  The organizer also designates the four actors without their on-chain consent
  and could in principle control all four keys — always compare the organizer
  and actor addresses shown on the batch page before trusting a trail.
- **Frontend verdicts trust one RPC endpoint.** The frontend reads an unsigned
  `vm/qeval` response from the mainnet RPC and does not recompute hashes locally;
  step 2 above (the realm's own gnoweb verify page, with open preimages) is the
  independent cross-check.

**Test evidence (only what we have actually run):**

| Evidence | Result | Where |
|---|---|---|
| Realm test suite (`gno test`, `gno fmt`/`gno lint` clean) | 19/19 PASS | `realm/TEST-EVIDENCE.md` |
| QC probe of the hosted frontend verdict functions | 40/40 PASS | `docs/qc-report.md` |
| QC exhaustive sweep of frontend verdict combinations (chain × status × stage × recalled) | 180 combinations, exactly 1 green | `docs/qc-report.md` |
| Mainnet deployment (`addpkg`, same deployer key as testnet; organizer GNOT batch of 50 GNOT received) | Live, height 2326461, tx `DIkAh8fiY/VQyWfgBLjIY4M/jbEVsEYpMGleMfHF4BI=` | [Mainnet realm](https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen) |
| GPAS approval on Gno.land mainnet | Passed (enabling 2026-12-16T14:16:07Z) | Mainnet realm link above |
| Post-deploy smoke test on mainnet (RPC, GPAS, package metadata, renders, `VerifyChain`, deployer) | 7/7 PASS | `ops/smoke-test.sh`, `STATUS.md` |
| Post-deploy smoke test on Onyx testnet (RPC, GPAS, package metadata, renders, `VerifyChain`, deployer) | 7/7 PASS (testnet) | `ops/` smoke script, `STATUS.md` |
| GPAS approval on Onyx testnet | Passed (testnet) | Testnet archive link below |

### ▶ [Live realm on Gno.land mainnet](https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen) · [Live frontend](https://xkreyss-arch.github.io/jejakpanen/) · [Demo video](https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4) · [Onyx testnet realm (archive)](https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen)

JejakPanen is a coffee provenance registry on [Gno.land](https://gno.land). A batch of
coffee is registered once, then four actors — farmer, cooperative, processor, and
roaster — each attest, in strict order, that the batch passed through their hands.
Every attestation is linked to the previous one with a SHA-256 hash chain, so anyone
can verify the full journey of a bag of coffee from a single public page or QR code,
and tampering with any hash-bound field of the recorded history breaks the chain.

> **Status: LIVE on Gno.land mainnet** (GPAS passed, enabling
> 2026-12-16T14:16:07Z). Built for the Gnome Tavern Hackathon; mainnet is the
> final version judges should verify against.
> Mainnet deployment link: https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
> Mainnet realm or package path: `gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen`
> Mainnet `addpkg` tx `DIkAh8fiY/VQyWfgBLjIY4M/jbEVsEYpMGleMfHF4BI=` at height
> 2326461, deployed with the same key as testnet after the organizer's
> 50 GNOT batch arrived.
> Testnet (archive): https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
> Repository: https://github.com/xkreyss-arch/jejakpanen
>
> **Honest status note:** `SeedDemo` seeded the three labeled `DEMO-`
> batches on mainnet (tx `Fv5TDmZa5G4zdJ/SYl9MgRU2tU6AYhBbLzz1yBbe0fo=`,
> height 2327408) and the non-demo batch `GAYO-2026-01` was replicated on
> mainnet through the normal registration + attestation flow (CreateBatch
> tx `HLeh2IaA/10Lc+Iu+F2SD70FuXjqq4W7KCkIAvZJC6s=`, height 2327422; four
> attestations heights 2327427-2327431; `VerifyChain` true; mainnet smoke
> test 7/7 PASS). `GAYO-2026-01` is a **team exercise**, not an independent
> cooperative's harvest: the organizer is the deployer and the four actor
> keys are held and funded by the team. It proves the live flow works
> end-to-end; it does not prove independent adoption, which is **zero**.
> Mainnet batch/verify pages:
> [batch page](https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/GAYO-2026-01) ·
> [verify page](https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/GAYO-2026-01).
> The frontend at https://xkreyss-arch.github.io/jejakpanen/ is mainnet-first
> (mainnet verdicts primary, testnet only as a labeled archive fallback;
> hosted publish verified by PM);
> the demo video is being re-cut from real mainnet screen recordings and
> will replace the file at the same URL
> (https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4) — until the
> re-cut is published, the hosted video is the previous cut.
---

## The problem

Indonesia is one of the world's great coffee origins — Gayo, Toraja, Kintamani,
Flores, and dozens more — yet the story of a specific harvest rarely survives the
supply chain intact:

- **Provenance is claimed, not proven.** A bag can say "single-origin Gayo, 1,400 m"
  with nothing behind the label but a printed sticker. Buyers, roasters, and
  consumers have no way to check who actually handled the coffee.
- **Records are fragmented and editable.** Each actor keeps their own spreadsheet,
  chat log, or paper receipt. When a dispute arises — wrong region, substituted
  beans, a recalled lot — there is no single, tamper-evident record to settle it.
- **Smallholders capture the least value.** Farmers and cooperatives do the hardest
  work but cannot prove the quality and origin story that specialty buyers pay a
  premium for, because their evidence disappears into the chain.

Trust today rests on intermediaries' word. JejakPanen replaces that with a public,
append-only record that each actor signs with their own account.

## The solution

JejakPanen registers each coffee batch on-chain and walks it through four
attestation stages. No stage can be skipped, repeated, or performed by anyone other
than the actor assigned to it at registration.

```text
  Organizer registers batch
  (code, origin, variety, harvest date, weight, document hash,
   and the four actor addresses)
            │
            ▼
  ┌─────────────┐   ┌──────────────┐   ┌───────────────┐   ┌─────────────┐
  │  0 FARMER   │──▶│ 1 COOPERATIVE│──▶│ 2 PROCESSOR   │──▶│  3 ROASTER  │
  │  registered │   │  in_transit  │   │  processing   │   │  verified   │
  └─────────────┘   └──────────────┘   └───────────────┘   └─────────────┘
    each step: location + note + document hash, signed by that actor's account
    each step: hash = SHA-256(prevHash | code | stage | actor | location |
                              note | docHash | timestamp)
            │
            ▼
  Anyone opens the batch page (or scans the QR on the bag)
  and sees the full timeline + a chain-validity check.
```

Key properties:

- **Hash-chained history.** The genesis hash binds **every hash-bound batch
  field** — code, name, region, variety, harvest date, weight, organizer, all
  four designated actors, document hash, and creation time. Each attestation
  hash binds the previous hash plus the attestation's stage, actor, location,
  note, document hash, and timestamp. Rewriting any hash-bound field after the
  fact changes the recomputed hash and invalidates the chain — detectable by
  anyone via the exported `VerifyChain(code)` function or the public verify
  page, which prints each exact preimage for off-chain recomputation. (Three
  recorded items are deliberately not hash-bound — the recall overlay, the
  demo label, and block heights; see Honest limits.)
- **Actor-bound attestations.** The four actor addresses are fixed at registration,
  must be distinct, valid bech32 addresses (checksum-checked via
  `address.IsValid()` — empty, zero, and typo'd-checksum addresses are
  rejected), and may not be the realm's own address, so a batch can never be
  frozen at a stage nobody can sign. Only `Actors[NextStage]` can attest
  next. A roaster cannot fake the farmer's step; a farmer cannot attest twice.
  The harvest date must be a real calendar date and not in the future
  (chain today UTC + 1 day timezone tolerance for Indonesia).
- **Documents stay off-chain, fingerprints go on-chain.** Photos, receipts, and
  cupping sheets live wherever the actors already keep them; their SHA-256 hash
  (64 lowercase hex characters) is recorded, so a presented document can be checked
  against what was attested at the time.
- **Recall without rewriting history.** If a batch must be recalled, the organizer
  can flag it with a public reason. The recall is a permanent, visible overlay —
  the original timeline stays readable. Nothing is ever deleted or edited.
- **No money moves.** JejakPanen is a provenance registry, not a marketplace or
  escrow. Every mutator rejects attached coins, so funds can never get stuck in
  the realm.

## Features

- **Batch registration** with a unique human-readable code (`A-Z`, `0-9`, `-`;
  4–24 characters) — the code printed on the bag is the code you verify.
- **Four-stage attestation** (farmer → cooperative → processor → roaster) with
  location, note, and document hash at each step, enforced in strict order.
- **Public batch pages** via the realm's `Render` function: a home page listing
  batches, a full timeline per batch (`batch/<CODE>`), and a verification summary
  (`verify/<CODE>`) showing chain status.
- **Machine-readable reads** — `GetBatch`, `GetTimeline`, `VerifyChain`,
  `BatchCount`, `ListCodes` — so cafés, marketplaces, or auditors can integrate
  without scraping HTML.
- **Live verification in the browser, no wallet.** The static frontend is
  mainnet-first: it calls the Gno.land mainnet RPC directly (`abci_query`,
  `vm/qeval`) to run the realm's
  `VerifyChain(code)` and `GetBatch(code)` and shows the live verdict — no
  wallet, no account, no server of ours in between; if the RPC cannot be
  reached, the page says so instead of guessing. It also builds the shareable
  verification link for any batch code — the same link a QR code on a coffee
  bag points to (see [Verifying a batch](#verifying-a-batch)). The Onyx
  testnet is reachable only as a clearly labeled archive fallback, never as
  the default verdict.
- **Clearly labeled demo data.** Three demo batches (codes prefixed `DEMO-`, a
  reserved prefix non-demo batches can never use) are seeded via `SeedDemo`
  with full timelines and a
  visible **DEMO DATA** label, so judges and first-time users can explore the
  whole flow without a wallet. Demo data can never masquerade as a non-demo batch.
  The exact demo batches (fictional people/cooperatives; real regions,
  varieties, and processes — see `docs/seed-story.md`):

  | Code | Name | Region | Variety | Harvest | Weight |
  |---|---|---|---|---|---|
  | `DEMO-GAYO-01` | Gayo Highlands Wet-Hulled Lot (Demo) | Takengon, Central Aceh, Sumatra | Arabica Gayo 1 | 2026-10-18 | 420 kg |
  | `DEMO-TORAJA-01` | Toraja Sapan Washed Lot (Demo) | Sapan, Tana Toraja, South Sulawesi | Arabica S795 | 2026-09-27 | 310 kg |
  | `DEMO-BALI-01` | Kintamani Citrus Washed Lot (Demo) | Kintamani, Bangli, Bali | Arabica Kintamani | 2026-08-16 | 260 kg |
- **Zero-dependency frontend.** `web/index.html` is a single static file with no
  build step and no external CDN dependencies; its only network call is the
  read-only RPC `vm/qeval` verification above.

## Why Gno.land — architecture

JejakPanen is a single realm (package `jejakpanen`) plus a static frontend. Three
Gno properties are load-bearing for this design, not incidental:

1. **Public `Render` pages.** The realm itself serves human-readable pages through
   gnoweb — batch list, timeline, verification summary. There is no separate
   backend or indexer to trust or keep alive: the page a consumer reads is
   rendered directly from on-chain state by the same code that enforces the rules.
   A QR code on a bag can point straight at the realm.
2. **Persistent, transparent state.** Batches, attestations, and hash-chain heads
   live in realm state that anyone can inspect. The registry's history is as
   public as its verification pages, which is exactly the trust model provenance
   needs.
3. **Caller authentication via crossing functions.** Mutators use the Gno
   crossing-function style — `func Attest(cur realm, ...)` — where the caller is
   `cur.Previous().Address()` and every mutator requires
   `cur.Previous().IsUserCall()`. "Only the assigned cooperative can attest stage
   1" is enforced by the runtime's authenticated caller, not by a password, an
   API key, or an admin's goodwill.

```text
┌────────────────────────────┐        ┌──────────────────────────────────┐
│  web/index.html (static)   │        │  Realm: jejakpanen               │
│  hero · how it works ·     │ RPC    │                                  │
│  demo cards · live verify  │─qeval─▶│  CreateBatch / Attest / Recall   │
│  (VerifyChain+GetBatch,    │ + link │                                  │
│   no wallet) + link builder│───────▶│                                  │
└────────────────────────────┘        │  SeedDemo (deployer-only, once)  │
                                      │  Render / GetBatch / GetTimeline │
  Farmer · Cooperative ·              │  VerifyChain / BatchCount        │
  Processor · Roaster                 │  state: batches + hash chains    │
  (each signs with own account) ─────▶│                                  │
                                      └──────────────────────────────────┘
        Consumer scans QR / opens link ──▶ gnoweb Render page (public)
```

### Data model (summary)

A **batch** records its code, name, region, variety, harvest date (`YYYY-MM-DD`),
weight in kg, document hash, organizer, the four actor addresses, creation time
and block height, next stage, recall flag/reason, current hash-chain head, and up
to four attestations. An **attestation** records stage, actor, location, note,
document hash, previous hash, its own hash, timestamp, and block height.

Hash-chain rule:

```text
genesis     = SHA-256("jejakpanen/genesis|" + code + "|" + name + "|" + region
                      + "|" + variety + "|" + harvestDate + "|" + weightKg + "|"
                      + organizer + "|" + farmer + "|" + cooperative + "|"
                      + processor + "|" + roaster + "|" + docHash + "|" + createdAt)
attestation = SHA-256(prevHash + "|" + code + "|" + stage + "|" + actor + "|"
                      + location + "|" + note + "|" + docHash + "|" + timestamp)
```

`VerifyChain(code)` recomputes the genesis hash and every attestation hash from
stored fields and compares them against the recorded chain. The genesis hash
therefore binds all of those hash-bound batch fields — including a designated
actor who has not attested yet — and the verify page lists those fields next
to the exact preimage so anyone can re-hash it with any SHA-256 tool.

## Security and trust model

- **No escrow, no funds.** All mutators reject attached coins. The realm never
  holds money, so there is nothing to drain and nothing to get stuck.
- **No admin edit or delete.** There is no function — for the organizer, the
  deployer, or anyone — that modifies or removes a batch or an attestation.
  The only post-registration overlay is `Recall`, which is organizer-only,
  requires a reason, is irreversible, and leaves the full history readable.
- **Authenticated, assigned actors.** Every mutator requires a direct user call;
  `Attest` additionally requires the caller to be exactly the actor assigned to
  the next stage. Stages cannot be skipped or repeated; a completed or recalled
  batch accepts no further attestations.
- **Demo data cannot impersonate non-demo data.** Demo batches are created once, by
  the realm deployer only, carry `Demo=true`, render with a visible DEMO DATA
  label, and use the reserved `DEMO-` code prefix that non-demo registrations are
  rejected for using.
- **Bounded inputs.** Strict caps everywhere (code 4–24 chars from a safe charset;
  name ≤ 80, region/variety ≤ 60, location ≤ 80, note and recall reason ≤ 280
  characters; weight 1–100,000 kg; document hash exactly 64 lowercase hex;
  maximum 500 batches), and all user strings are markdown-escaped at render time.
- **Honest limits.** JejakPanen proves that specific accounts attested specific
  claims in a specific order, and that no hash-bound field of the record was
  altered afterwards. Exactly three recorded items are **not** hash-bound: the
  recall overlay (flag, reason, time — organizer-only, one-shot, irreversible,
  permanently visible, but `VerifyChain` says nothing about it), the demo
  label (enforced instead by the reserved `DEMO-` prefix and deployer-only
  one-shot seeding), and block heights (recorded and rendered; timestamps
  *are* hash-bound). It also cannot prove the physical coffee in a bag is the
  coffee that was attested — that last mile still needs honest actors, seals,
  and spot checks. What it removes is the ability to quietly rewrite the
  hash-bound story later.
- **Trust model, stated plainly.** The organizer designates the four actors
  without their on-chain consent and could in principle control all four keys;
  batch codes are first-come, so a code could be squatted. That is why batch
  and verify pages always show the full organizer and actor addresses:
  compare them against the cooperative's official addresses before trusting a
  trail. The chain makes claims attributable and tamper-evident; it does not
  make an unknown organizer trustworthy.
- **Adversarially tested.** The realm ships with 19 named tests (wrong-actor /
  skip / repeat rejection, duplicate and reserved-prefix rejection, input
  bounds, future-harvest rejection, actor checksum/zero/realm-address
  rejection, coin rejection on all mutators, recall irreversibility, and
  16 white-box tamper mutations across every hash-bound field), all passing
  under `gno test` with `gno fmt`/`gno lint` clean — inventory and exact
  commands in `realm/TEST-EVIDENCE.md`, design rationale in
  `realm/DESIGN.md`.

## Verifying a batch

1. Take the batch code printed on the bag (for example, `DEMO-GAYO-01`,
   `DEMO-TORAJA-01`, or `DEMO-BALI-01` from the demo cards).
2. Open the verification page on the live Gno.land **mainnet** realm
   (`g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh`):

   ```text
   https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/<CODE>
   ```

   Live examples (mainnet) — the non-demo batch registered by the team
   (team exercise, see the status note at the top)
   [verify `GAYO-2026-01`](https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/GAYO-2026-01), and the labeled demo batches:
   [verify `DEMO-GAYO-01`](https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/DEMO-GAYO-01) ·
   [verify `DEMO-TORAJA-01`](https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/DEMO-TORAJA-01) ·
   [verify `DEMO-BALI-01`](https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/DEMO-BALI-01)

   Testnet archive (same realm path, for comparison only):
   [verify `GAYO-2026-01` on Onyx testnet](https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/GAYO-2026-01)

   Or use the verify-by-code form on the [live frontend](https://xkreyss-arch.github.io/jejakpanen/)
   (source: `web/index.html`): it verifies the code live against the chain via
   RPC `vm/qeval` (`VerifyChain` + `GetBatch`, no wallet needed) and builds
   this link for you.
3. Read the timeline: who attested each stage, where, when, and with which
   document hash — plus the chain-validity result. A `verified` status means all
   four stages attested in order and the hash chain recomputes cleanly.

**QR codes:** the mainnet verification URL above is the QR target for bag
labels and café counter cards — one static link per batch, no app required
to check it (e.g.
`https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/DEMO-GAYO-01`).
The QR asset in `assets/qr-verify.png` / `assets/qr-verify.svg` encodes
that mainnet `DEMO-GAYO-01` verify URL (regenerated for mainnet 16 Dec 2026;
a phone scan-test is still required before print use — see
`assets/README.md`).

## Two-minute demo

1. **(0:00)** Open the [live frontend](https://xkreyss-arch.github.io/jejakpanen/?code=GAYO-2026-01) — the problem in one line,
   three demo batch cards with full four-stage timelines, and a live mainnet
   on-chain verification verdict (RPC `vm/qeval`, no wallet) for the non-demo
   batch registered by the team (team exercise),
   `GAYO-2026-01`, which runs automatically on page load.
2. **(0:30)** Click a demo batch (e.g. `DEMO-GAYO-01`). Walk the timeline: farmer registers the harvest,
   cooperative receives it, processor processes it, roaster completes the chain —
   each step attributed to a different designated actor, each linked by hash.
   (Demo batches are seeded once by the deployer with fictional actors;
   non-demo batches are attested by each designated actor signing with their
   own account — for `GAYO-2026-01` those were team-held keys, see the status
   note at the top.)
3. **(1:15)** Open the `verify/<CODE>` page: chain verdict MATCH, every
   hash-bound field recomputed from its exact preimage. Point out the DEMO
   DATA label and the reserved `DEMO-` prefix.
4. **(1:40)** Show what cannot happen: attest out of order, attest as the wrong
   actor, edit history, attach coins — each is rejected by the realm.
5. **(2:00)** Close on the QR flow: this link is what goes on a real bag.

**Demo video:** [https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4](https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4)
(served as `video/mp4`, opens without login). The video is being re-cut from
real mainnet screen recordings and replaces the file at this same URL; until
the re-cut is published, the hosted file is the previous (testnet-era) cut.

## Running locally

Toolchain is pinned to **Gno v1.8.1** (the Onyx testnet runs v1.8.1-rc.1, same
commit). Install the `gno` and `gnokey` tools from the official
[gnolang/gno](https://github.com/gnolang/gno) releases / installer, then:

```bash
git clone https://github.com/xkreyss-arch/jejakpanen
cd jejakpanen/realm

gno fmt -diff .               # formatting (must print nothing)
gno lint .                    # lint
gno test -v .                 # realm tests: 19/19 PASS
```

(If your `gno` binary cannot find its stdlibs, point `GNOROOT` at a Gno
v1.8.1 source tree first — exact recipe and test inventory in
`realm/TEST-EVIDENCE.md`.)

To explore the frontend, open the [live site](https://xkreyss-arch.github.io/jejakpanen/) or
`web/index.html` in any browser — it is a single static file with no build
step. Its live verification calls the mainnet RPC (`abci_query` · `vm/qeval`)
for `VerifyChain`/`GetBatch` (testnet only as a labeled archive fallback),
and its verification links point at the realm address configured in the
single `REALM_ADDR` constant in the file.

Mainnet reference:

- Network: Gno.land mainnet (`gnoland-1`)
- RPC: `https://rpc.gno.land`
- gnoweb: `https://gno.land`

Testnet reference (archive):

- Network: Onyx (`onyx-1`)
- RPC: `https://rpc.onyx.testnets.gno.land:443`
- gnoweb: `https://onyx.testnets.gno.land`

## Deployment

| What | Link |
|---|---|
| GitHub repository | https://github.com/xkreyss-arch/jejakpanen |
| **Gno.land mainnet realm** | **LIVE** (GPAS passed, enabling 2026-12-16T14:16:07Z; `addpkg` tx `DIkAh8fiY/VQyWfgBLjIY4M/jbEVsEYpMGleMfHF4BI=`, height 2326461) — https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen |
| Mainnet realm or package path | `gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen` |
| Non-demo batch (team exercise) `GAYO-2026-01`, mainnet | https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/GAYO-2026-01 · verify: https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/GAYO-2026-01 (replicated on mainnet by the team after GPAS enabling; see the status note at the top) |
| Demo batch page example, mainnet | https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/DEMO-GAYO-01 |
| Demo verify page example, mainnet | https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/DEMO-GAYO-01 |
| Onyx testnet realm (archive) | https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen (GPAS passed on testnet, verified 15 Dec 2026) |
| Testnet realm path (archive) | `gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen` |
| Frontend | https://xkreyss-arch.github.io/jejakpanen/ — mainnet-first build ready (live mainnet on-chain verification via RPC `vm/qeval`, no wallet, deep link `?code=<CODE>`, testnet only as labeled archive fallback; source: `web/index.html`); hosted publish verified by PM |
| Demo video | https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4 (`video/mp4`; mainnet re-cut replaces the file at this same URL — until published, the hosted file is the previous cut) |
| DoraHacks submission | Submitted 15 Dec 2026 — https://dorahacks.io/build/54584 (mainnet update with deployment link + judge path prepared in `docs/dorahacks-mainnet-update.md`) |

Mainnet is the final version; verify against mainnet. The Onyx testnet realm
stays up as a labeled archive for comparison. Mainnet smoke-test results are
recorded in `STATUS.md` once the post-enabling run completes — no mainnet
smoke PASS is claimed before then.
## Roadmap — retention, realistically

Provenance only matters if batches keep flowing through it after the hackathon.
Our plan is deliberately small and physical-world first:

- **Pilot with one coffee cooperative.** Target: a single Indonesian cooperative
  registering its real lots on mainnet for one harvest season — on the order of 20–50
  batches — with the four actor accounts held by the actual farmer group,
  cooperative, processor, and a partner roaster. Success is measured in batches
  that reach `verified`, not registrations.
- **Roasters and cafés as the demand side.** A QR on the bag or counter card gives
  the roaster a story they can sell and the consumer a check they can run in ten
  seconds. Each café that prints the QR becomes a recurring verification surface
  and a reason for the next batch to be registered.
- **Community before scale.** Indonesian specialty-coffee communities (home
  brewers, roaster collectives, origin-story content creators) are the natural
  first audience: they already trade origin details and will stress-test the
  verification flow for free. Honest early targets: dozens of active actor
  accounts and hundreds of verifications in the pilot season — not thousands of
  speculative users.
- **Then, and only then:** document-hosting helpers (hash a
  photo in the browser before attesting), printable QR label sheets for
  cooperatives, and read APIs for marketplaces that want a "verified origin"
  badge. No token, no escrow, no marketplace fees are planned — the registry
  stays neutral infrastructure.

## Repository layout

```text
realm/    Gno realm (jejakpanen.gno) and its tests
web/      static frontend (index.html, no build step, no CDN)
assets/   thumbnail and QR/print assets
docs/     submission and QA documents
ops/      deployment notes (no secrets)
video/    demo video materials
```

## Attribution

Realm API patterns used here — crossing functions with `cur realm` caller
authentication and public `Render` pages — follow the official Gno documentation
and examples from the [gnolang/gno](https://github.com/gnolang/gno) project.
JejakPanen's batch model, hash-chain design, and code are original to this
project.

## License

MIT — see the [`LICENSE`](LICENSE) file in this repository.
