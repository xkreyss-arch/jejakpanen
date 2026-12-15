# JejakPanen — DoraHacks Submission Pack (paste-ready)

> **Status: DRAFT PACK — DO NOT SUBMIT YET.** Final submission only after PM verdict
> + main-agent verification (QC zero Critical/High, QA pass, Judgement >= 85/100,
> docs/demo >= 14/20). Prepared by SUB-LEAD, 15 Dec 2026; updated by Submission &
> Docs after testnet went live; cleaned in the Judgement R2 revision loop
> (15 Dec 2026). Gate status, honestly: **Judgement R2 = 84/100 — below the
> 85 gate, NOT GO yet** (docs/demo 17/20); QC GO (0 Critical / 0 High);
> QA PASS with conditions. Do not submit on this pack until Judgement
> re-scores >= 85 on new evidence and the PM gives the verdict.
> **Testnet is LIVE** (verified by PM 15 Dec 2026 ~08:35 WIB, GPAS passed):
> https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
> — `SeedDemo` seeded and the live non-demo batch registered by the team,
> `GAYO-2026-01`, verified on-chain (team exercise: organizer = deployer,
> actor keys funded by the deployer; status `verified`, four distinct actor
> accounts, `VerifyChain` true — not an independent cooperative's harvest).
> Frontend and demo video are LIVE on GitHub Pages (verified 15 Dec 2026):
> https://xkreyss-arch.github.io/jejakpanen/ (HTTP 200) ·
> https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4 (`video/mp4`, 115.0 s).
> Remaining `<<PLACEHOLDER>>` values are mainnet only (plus the DoraHacks
> submission itself, which stays a placeholder until submitted); they must be
> replaced with live, verified values before pasting; see §11.
> Internal target: submit **16 Dec 2026 07:00 WIB (00:00 UTC)**.
> Screening cutoff for the final GNOT batch: **16 Dec 2026 01:00 UTC (08:00 WIB)**.
> Official deadline: **18 Dec 2026 01:00 UTC (08:00 WIB)**.

---

## 1. Title / project name

```
JejakPanen
```

Name check: no "Gno" prefix, no branding implying an official Gno.land connection.
"Jejak panen" is Indonesian for "harvest trace / harvest trail".

## 2. Tagline (one line)

```
Follow Indonesian coffee from farmer to roaster — every handover attested on-chain and hash-chained, so rewriting a hash-bound field breaks verification.
```

Shorter alternative (if the form caps characters):

```
Hash-chained coffee provenance on Gno.land: farmer → cooperative → processor → roaster.
```

## 3. Short description (paste into the short-description field)

```
JejakPanen is a coffee provenance registry for Indonesian coffee on Gno.land. Each batch is registered with its region, variety, harvest date, weight, and a hash of its off-chain documents. Then four named actors — farmer, cooperative, processor, roaster — must attest in strict order. Every attestation is hash-chained to the previous one, so any later edit to a hash-bound field breaks verification (the recall overlay, the demo label, and block heights are the only recorded items not hash-bound). Anyone can open the batch page, read the full timeline, and verify the chain — including from our static frontend, which runs VerifyChain and GetBatch live against the chain via RPC (vm/qeval) with no wallet and no server of ours in between. No money is escrowed and no function edits or deletes history — a recall is a permanent, public overlay, never an erasure.
```

## 4. Long description / Details (paste into the Details field)

> **Order matters:** when mainnet is live, the first two lines of Details must be
> exactly the two mainnet lines (official requirement). Mainnet is **not** live
> yet, so the paste block below starts with the live testnet lines. Only after
> the mainnet deployment is verified live, prepend these two lines (and only
> then): `Mainnet deployment link: <<PLACEHOLDER_MAINNET_GNOWEB_URL>>` /
> `Mainnet realm or package path: <<PLACEHOLDER_MAINNET_REALM_PATH>>`.

```
Testnet deployment link: https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
Testnet realm path: gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
Public repository: https://github.com/xkreyss-arch/jejakpanen
Demo video: https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4
Frontend: https://xkreyss-arch.github.io/jejakpanen/

## The problem

Indonesian coffee passes through many hands before it is roasted: a farmer harvests it, a cooperative collects it, a processor mills and dries it, and a roaster finishes it. At every handover, the story of the batch — where it grew, which variety it is, when it was harvested, how much there was — is copied into notebooks, chat messages, and spreadsheets. Any of those copies can be edited later, accidentally or on purpose, and nobody downstream can tell. A buyer who pays a premium for a named origin has no cheap way to check that the chain of custody is the original one.

## What JejakPanen does

JejakPanen puts the chain of custody itself on Gno.land, as a single stateful realm.

1. Register. An organizer creates a batch with a unique code, name, region, variety, harvest date, weight in kilograms, and the SHA-256 hash of the off-chain documents or photos. The organizer also names the four actors who will attest: farmer, cooperative, processor, and roaster. All four must be distinct, checksum-valid bech32 addresses, none of them the realm's own address. A batch code can never be registered twice.

2. Attest, in order. Each actor attests exactly once, in strict stage order — farmer, then cooperative, then processor, then roaster. No stage can be skipped, repeated, or attested by the wrong address. Each attestation records location, a short note, and a document hash.

3. Hash-chain the record. The genesis hash binds every hash-bound batch field: code, name, region, variety, harvest date, weight, organizer, all four designated actors, document hash, and creation time. Every attestation hash includes the previous hash plus the attestation's stage, actor, location, note, document hash, and timestamp. Change any hash-bound field in history and recomputation no longer matches (the recall overlay, the demo label, and block heights are the only recorded items deliberately not hash-bound). The realm exports VerifyChain(code), which recomputes the whole chain from genesis and returns true only if every link is intact, and the verify page prints each exact preimage for off-chain recomputation.

4. Read it like a web page. The realm renders itself in gnoweb: a home page listing batches, a full timeline page per batch (batch/<CODE>), and a verification page (verify/<CODE>) showing chain status. Our static frontend (https://xkreyss-arch.github.io/jejakpanen/) also verifies any batch code live in the browser: it calls the Onyx testnet RPC directly (abci_query, vm/qeval) to run the realm's VerifyChain(code) and GetBatch(code) — no wallet, no account, no server of ours in between — and builds the shareable verification link, for example for a QR code printed on a coffee bag. If the RPC cannot be reached, the page says so instead of guessing.

5. Recall without erasing. If something goes wrong, only the organizer can recall a batch, with a mandatory reason. Recall is irreversible and permanently visible, and the full history stays readable. There is no admin edit and no delete, by design.

## What it deliberately does not do

- No money escrow. Every mutator rejects attached coins, so funds can never get stuck in the realm. JejakPanen is a provenance record, not a marketplace.
- No private data on-chain. Documents and photos stay off-chain; only their SHA-256 hashes are stored, so a document can be checked against the record without publishing it.
- No fake demo data. Demo batches are created only by the deployer, only once, carry codes with the reserved DEMO- prefix (non-demo batches can never use it), and are rendered with a visible DEMO DATA label.

## Why Gno.land

A provenance registry is mostly readable state with a few strict write rules — exactly what a Gno realm is good at. The realm renders its own pages in gnoweb, so verification needs no separate backend, no indexer, and no trust in our server: the page a buyer reads is rendered from the same on-chain state the actors attested to. The code reads like Go, which keeps the rules auditable by the cooperatives and roasters who would actually rely on them.

## Try it

- Open the testnet deployment link above and browse the batch list.
- Open a labeled demo batch timeline (DEMO-GAYO-01, DEMO-TORAJA-01, or DEMO-BALI-01) and read the four attestations in order: https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/DEMO-GAYO-01
- Open its verify page, then call VerifyChain with the batch code and confirm it returns true: https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/DEMO-GAYO-01
- A live non-demo batch registered by the team is also on the realm. Honestly stated, it is a team exercise of the live flow, not an independent cooperative's harvest: the organizer is the deployer, the actor keys were funded by the deployer, and the four attestations landed within seconds in one session. It still went through the normal registration + attestation flow, reached verified status with four distinct actor accounts, and VerifyChain returns true for it: https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/GAYO-2026-01 (verify: https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/GAYO-2026-01)
- Or verify without a wallet on the frontend: open https://xkreyss-arch.github.io/jejakpanen/ — it runs VerifyChain + GetBatch for the live non-demo, team-registered batch GAYO-2026-01 live via RPC vm/qeval on load, and any batch code can be checked the same way.
- Try to attest a batch from the wrong address, or out of order: the realm rejects it.

## Roadmap

- After the hackathon: mainnet operation with real cooperative batches, printable QR bag labels pointing at the verify page, and a read-only integration so roaster storefronts can display a batch timeline next to the product. Retention milestones (unique users, transactions, monthly updates) are tracked against the Builder Retention criteria if the project is awarded.
```

## 5. Category / track (pick the closest option the form offers)

- Primary: **Social / Consumer dApp** (consumer-facing provenance for coffee buyers).
- If offered, also fitting: **Registry / Provenance**, **Real-world assets / supply chain**,
  **Social impact**. Do not pick DeFi or Games — the realm holds no funds and is not a game.
- Themes/tags (if the form has tag fields): `provenance`, `supply-chain`, `coffee`,
  `indonesia`, `registry`, `consumer`, `social-impact`.

## 6. Tech stack (paste-ready)

```
Gno (realm, crossing functions, Render pages in gnoweb) · Gno.land Onyx testnet (onyx-1) · gnokey · SHA-256 hash-chain attestations · static HTML/CSS/JS frontend (single file, no build step, no CDN; live on-chain verification via RPC abci_query/vm/qeval, no wallet) · GitHub
```

(Add "Gno.land mainnet (gnoland-1)" to the paste line only after the mainnet
deployment is verified live — do not claim it before then.)
Toolchain pin: Gno v1.8.1. Realm package name: `jejakpanen`.
Testnet realm path: `gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen`.

## 7. Links (fill only with verified live links)

| Field | Value |
|---|---|
| Public GitHub repository | https://github.com/xkreyss-arch/jejakpanen (PUBLIC; main at commit `de92789`, PM-verified; this docs revision is local until PM pushes it) |
| Testnet deployment (gnoweb) | **LIVE** — https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen (GPAS passed; SeedDemo + live non-demo team-registered batch `GAYO-2026-01` verified) |
| Testnet realm path | `gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen` |
| Live non-demo batch example (team-registered) | https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/GAYO-2026-01 · verify https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/GAYO-2026-01 |
| Demo batch examples | https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/DEMO-GAYO-01 · https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/DEMO-TORAJA-01 · https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/DEMO-BALI-01 |
| Mainnet deployment (gnoweb) | `<<PLACEHOLDER_MAINNET_GNOWEB_URL>>` — not deployed yet; expected form `https://gno.land/r/<addr>/jejakpanen`, only after GNOT batch |
| Mainnet realm/package path | `<<PLACEHOLDER_MAINNET_REALM_PATH>>` — goes at the top of Details once live, see §4 |
| Demo video | **LIVE** — https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4 (`video/mp4`, 115.0 s, opens without login; file also in repo at `video/jejakpanen-demo.mp4`) |
| Static web frontend | **LIVE** — https://xkreyss-arch.github.io/jejakpanen/ (HTTP 200; live on-chain verification via RPC `vm/qeval` — `VerifyChain` + `GetBatch`, no wallet — plus verification-link builder; source `web/index.html` in the repo) |
| DoraHacks hackathon page | https://dorahacks.io/hackathon/gnome-tavern/detail |

**Video + frontend hosting — LIVE via GitHub Pages (enabled on the existing
public repo `xkreyss-arch/jejakpanen`, no new account):** the static frontend
is at https://xkreyss-arch.github.io/jejakpanen/ (verified HTTP 200, 15 Dec 2026) and the demo
video at https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4 (served as `video/mp4`,
115.0 s, plays natively in a browser without login). Repo commit `de92789`
is pushed to GitHub main (PM-verified); this pack revision is local until
the PM pushes it.
**Will DoraHacks accept it?** The official requirements (§9) demand "a demo
video showing the project working" and a link that opens without login; they
do not name a required host. A Pages `.mp4` URL satisfies that as written and
can always go into the Details text and demo-link field. The one unverified
risk is the BUIDL form's dedicated video field: if it validates for a
YouTube/Vimeo-style embed, a GitHub URL may be rejected *in that field* (we
cannot confirm without opening the form — PM checks at submit time). If that
happens, the fallback is an unlisted YouTube upload, which needs an account
decision from Naufal — do not create one unilaterally.

## 8. Answers to common form questions (paste-ready)

**What does your project do?**
See the short description in §3.

**How is Gno / Gno.land used? (genuine Gno component)**

```
The core of JejakPanen is a stateful Gno realm (package jejakpanen). Batch registration, the four ordered stage attestations, the SHA-256 hash chain, recall, chain verification (VerifyChain), and all rendered pages (Render: home, batch/<CODE>, verify/<CODE>) live on-chain in the realm. Mutators are crossing functions that check the caller via cur.Previous(), require a user call, and reject attached coins. The static frontend reads the chain live from the browser — it calls the Onyx RPC (abci_query, vm/qeval) to run VerifyChain(code) and GetBatch(code) with no wallet and no server of ours in between, and builds shareable verification links; removing it would not remove any product logic, because every rule and every verdict lives in the realm.
```

**How can judges test it?**

```
1. Open the frontend https://xkreyss-arch.github.io/jejakpanen/ — it verifies the live non-demo, team-registered batch GAYO-2026-01 live on-chain via RPC vm/qeval (VerifyChain + GetBatch, no wallet) on load; type any batch code to check it the same way. Then open the live testnet realm https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen and browse the batch list (demo batches are labeled DEMO DATA).
2. Open a batch timeline, e.g. https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/DEMO-GAYO-01 or the live non-demo, team-registered batch https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/GAYO-2026-01. 3. Open the matching verify page (https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/DEMO-GAYO-01) and call VerifyChain(code) — it returns true.
4. Negative tests: attest from the wrong address or out of order, re-register an existing code, or attach coins to a mutator — each is rejected. The realm ships 19/19 passing tests (gno fmt/lint clean; inventory in realm/TEST-EVIDENCE.md). Exact codes and commands are in the README.
```

**Is this a new project / when was it built?**

```
Built during the Gnome Tavern Hackathon (December 2026) as an original project. It is not a duplicate, copy, or mass-generated entry; the realm, frontend, tests, and demo data were written for this submission.
```

**Team**

```
xkreyss-arch — pseudonymous submission; winner KYC identity is provided to the organizer only if awarded.
```

**What will you do after the hackathon / retention plan?**

```
Deploy the realm to mainnet once the organizer's GNOT batch arrives (it is not on mainnet yet) and keep it live there, onboard real Indonesian coffee batches with a cooperative partner, ship printable QR bag labels that resolve to the verify page, and publish at least two public updates per month. We track the retention metrics (unique addresses, realm transactions, monthly active users, community) from launch so the month-3 and month-6 checkpoints are measurable.
```

**Prize wallet (only if the form asks)**

```
g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh — this is the public testnet/deployer address; the payout wallet is to be confirmed by the PM before final submission. Never paste a seed phrase or private key into any form.
```

## 9. Verified official rules (source-checked 15 Dec 2026)

Source: official DoraHacks page https://dorahacks.io/hackathon/gnome-tavern/detail
(page crawled 2026-12-14 10:08 UTC; re-check the live page again right before submitting,
because the organizer may post changes there).

- **Deadline:** submissions close **18 Dec 2026 01:00 UTC** (08:00 WIB). Judging follows;
  winners must complete KYC before payout (see below).
- **Mainnet is mandatory (update of 11 Dec 2026):** all builds must be deployed on
  Gno.land **mainnet** to be eligible for judging and prizes, in addition to the
  **testnet** deployment. Testnet alone is not enough anymore.
- **Submission must include:** live testnet deployment + link; live mainnet deployment
  with the mainnet link **and** realm/package path added as the first two lines of the
  build's Details; public code repository; a genuine Gno component (realm/package);
  a README explaining what the project does and how to use it; a demo video showing
  the project working; a short description.
- **Screening / GNOT batch (critical for our schedule):** the organizer sends GNOT for
  mainnet deployment to the address that deployed each build on testnet, one payment
  per address, for builds that pass GPAS on testnet + initial screening. The **second
  and final batch** goes to builds that pass GPAS + initial screening **by 16 Dec 2026
  01:00 UTC (08:00 WIB)** and is sent **by 16 Dec 2026 13:00 UTC (20:00 WIB)**. No more
  batches after that; later builds must obtain mainnet GNOT on their own. Receiving
  GNOT = passed initial screening; not receiving it can mean low screening score or a
  GPAS failure (e.g. package does not compile / not live on testnet). An improved
  version may be resubmitted as a new build; only the newest submission is judged.
- **Mainnet deploy details:** use the **same key** that deployed on testnet.
  RPC `https://rpc.gno.land/` (chain ID `gnoland-1`), gnoweb `https://gno.land`.
  Mainnet package paths are permanent; deployment locks a storage deposit on top of gas.
  Judges review the **mainnet** deployment as the final version.
- **Naming:** project names cannot use the **"Gno" prefix** or branding implying an
  official Gno.land connection; violation may disqualify. "JejakPanen" complies.
- **Originality:** duplicate, copied, or mass-generated entries are disqualified.
  Design mockups, slides, concepts only, code that is not deployed, and projects
  without a real Gno component are not eligible. Each project may be submitted once,
  except an improved resubmission after failing initial scoring (newest replaces).
- **Judging weights:** Technical quality 40%, User appeal 20%, Creativity 20%,
  Documentation and demo 20%. Team standard: Judgement >= 85/100 with docs/demo >= 14/20.
- **Prizes:** $40,000 total in GNOT — $10,000 upfront (1st $2,000; 2nd $1,000;
  14 Builder Awards x $500; one upfront prize per project) + up to $30,000 Builder
  Retention (conditional, not guaranteed; mainnet liveness, monthly releases,
  unique users / transactions / MAU / adoption / community thresholds at months 3 and 6).
- **KYC:** pseudonymous builders may submit; **winners must complete identity
  verification (KYC) before payout**. Winners provide a Gno.land wallet and complete
  verification within 30 days of notification or forfeit; KYC not completed by
  **22 Dec 2026** delays payout. Tax forms may be requested (W-9 / W-8BEN(-E)).
- **Eligibility:** 18+, worldwide subject to sanctions/restricted-jurisdiction
  screening; organizer employees/contractors and judges are not prize-eligible.
  You keep full ownership; no equity, IP assignment, or exclusivity.
- **Support:** #gnome-tavern-hackathon channel on the Gno.land Discord.

## 10. Submission checklist (all boxes required before PM verdict)

Schedule anchors: internal submit target **16 Dec 07:00 WIB** → screening/GPAS cutoff
**16 Dec 08:00 WIB (01:00 UTC)** → final GNOT batch sent by **16 Dec 20:00 WIB
(13:00 UTC)** → mainnet deploy + Details update → hard deadline **18 Dec 08:00 WIB
(01:00 UTC)**.

- [x] Realm tests green — 19/19 PASS, `gno fmt`/`gno lint` clean (evidence: `realm/TEST-EVIDENCE.md`)
- [x] QC: zero open Critical/High defects (QC GO, 0 Critical / 0 High — `docs/qc-report.md`)
- [x] QA release checklist passed on fresh evidence (QA R2 PASS with conditions,
      15 Dec 2026 ~08:49 WIB — `docs/qa-checklist.md`; conditions: video HTTP
      header not directly verified by QA, 115.0 s accepted as the <= 2 min
      target, mainnet + DoraHacks submission still pending and stated honestly)
- [ ] Judgement >= 85/100 — **NOT YET: R2 = 84/100, NO-GO** (technical 34/40,
      appeal 17/20, creativity 16/20, docs/demo 17/20 — every dimension passes
      its per-dimension gate, total is 1 point short; re-judge on new evidence
      required before GO)
- [x] Testnet deployment live on Onyx — https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen (PM-verified 15 Dec ~08:35 WIB; SeedDemo seeded, live non-demo team-registered batch `GAYO-2026-01` verified)
- [x] GPAS passed on testnet (package compiles and is live), ahead of the 16 Dec 01:00 UTC cutoff
- [x] Public repo https://github.com/xkreyss-arch/jejakpanen pushed (main at
      `de92789`, PM-verified), README complete (what it does, how to use/test, links)
- [ ] This Judgement-R2 docs revision (README + this pack) pushed by PM with
      secret scan, and the GitHub README confirmed rendering fresh (not a stale
      cached copy) before submitting
- [x] Demo video live, link opens without login (https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4, `video/mp4`, 115.0 s); frontend live (https://xkreyss-arch.github.io/jejakpanen/, HTTP 200)
- [ ] Remaining `<<PLACEHOLDER>>` values in this pack (mainnet only) replaced with verified live links
- [x] Project name has no "Gno" prefix; description matches what is actually deployed
      (testnet live; mainnet explicitly not claimed)
- [ ] DoraHacks build created with title, tagline, short + long description, category,
      tech stack, repo link, testnet link, video link from this pack
- [ ] Submitted before 16 Dec 08:00 WIB screening cutoff (target 07:00 WIB);
      submission confirmation / BUIDL link recorded in STATUS.md
- [ ] After GNOT batch (by 16 Dec 20:00 WIB): deploy to mainnet with the same key,
      verify gnoweb mainnet pages, then edit Details so the first two lines are
      "Mainnet deployment link: ..." and "Mainnet realm or package path: ..."
- [ ] Final check before 18 Dec 01:00 UTC: mainnet link live, repo public, video live,
      newest submission is the intended one (only the newest is judged)
- [ ] If awarded: winner KYC completed before payout (by 22 Dec 2026 to avoid delay),
      Gno.land payout wallet provided to the organizer

## 11. What is still missing (updated in the Judgement R2 revision loop, 15 Dec 2026)

- ~~Testnet deployment~~ DONE: live + GPAS passed + SeedDemo + live non-demo
  team-registered batch `GAYO-2026-01` verified (§4/§7 filled with the live links).
- Mainnet deployment: only after the organizer's GNOT batch (or a PM/Naufal decision
  to fund it independently); placeholders in §4/§7 stay until verified live.
- ~~Demo video public link~~ DONE: https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4
  (`video/mp4`, 115.0 s, opens without login). Remaining risk is only that
  the BUIDL video field may accept YouTube/Vimeo-style embeds only — see §7.
- ~~Frontend hosting~~ DONE: https://xkreyss-arch.github.io/jejakpanen/ (HTTP 200).
- ~~Team handle~~ DONE: `xkreyss-arch` (pseudonymous; KYC only if awarded).
  Payout wallet: §8 carries the public testnet/deployer address
  `g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh`; PM confirms the payout wallet before
  final submission.
- Repo content: repository is public and commit `de92789` is pushed to
  GitHub main (PM-verified); this Judgement-R2 revision of README + this
  pack is local until PM pushes it (with secret scan) and confirms the
  GitHub README renders fresh. Do not submit DoraHacks before that push is
  verified.
- Gate status: **Judgement R2 = 84/100 — below the 85 gate, NOT GO yet**
  (docs/demo 17/20, all dimensions pass their per-dimension gates). QC is
  GO (0 Critical / 0 High) and QA is PASS with conditions (see §10), but
  the total must reach >= 85 on a re-judge with new evidence — the fastest
  remaining lever per Judgement is real screen recording of the live
  product in the demo video (currently captioned illustration), then
  mainnet when GNOT arrives. Do not inflate the score; do not submit yet.
- DoraHacks submission itself: not submitted yet — PM verdict first, and
  only after the Judgement gate passes.
