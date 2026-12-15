# JejakPanen — DoraHacks Submission Pack (paste-ready)

> **Status: DRAFT PACK — DO NOT SUBMIT YET.** Final submission only after PM verdict
> + main-agent verification (QC zero Critical/High, QA pass, Judgement >= 85/100,
> docs/demo >= 14/20). Prepared by SUB-LEAD, 15 Dec 2026.
> Every `<<PLACEHOLDER>>` must be replaced with a live, verified link before pasting.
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
Follow Indonesian coffee from farmer to roaster — every handover attested on-chain, hash-chained, and impossible to quietly rewrite.
```

Shorter alternative (if the form caps characters):

```
Hash-chained coffee provenance on Gno.land: farmer → cooperative → processor → roaster.
```

## 3. Short description (paste into the short-description field)

```
JejakPanen is a coffee provenance registry for Indonesian coffee on Gno.land. Each batch is registered with its region, variety, harvest date, weight, and a hash of its off-chain documents. Then four named actors — farmer, cooperative, processor, roaster — must attest in strict order. Every attestation is hash-chained to the previous one, so any later edit to history breaks verification. Anyone can open the batch page, read the full timeline, and verify the chain. No money is escrowed and history cannot be edited or deleted — a recall is a permanent, public overlay, never an erasure.
```

## 4. Long description / Details (paste into the Details field)

> **Order matters:** when mainnet is live, the first two lines of Details must be
> exactly the two mainnet lines below (official requirement). Until then keep the
> testnet lines and swap them in only after the mainnet deployment is verified live.

```
Mainnet deployment link: <<PLACEHOLDER_MAINNET_GNOWEB_URL>>
Mainnet realm or package path: <<PLACEHOLDER_MAINNET_REALM_PATH>>

Testnet deployment link: <<PLACEHOLDER_TESTNET_GNOWEB_URL>>
Testnet realm path: <<PLACEHOLDER_TESTNET_REALM_PATH>>
Public repository: https://github.com/xkreyss-arch/jejakpanen
Demo video: <<PLACEHOLDER_VIDEO_URL>>

## The problem

Indonesian coffee passes through many hands before it is roasted: a farmer harvests it, a cooperative collects it, a processor mills and dries it, and a roaster finishes it. At every handover, the story of the batch — where it grew, which variety it is, when it was harvested, how much there was — is copied into notebooks, chat messages, and spreadsheets. Any of those copies can be edited later, accidentally or on purpose, and nobody downstream can tell. A buyer who pays a premium for a named origin has no cheap way to check that the chain of custody is the original one.

## What JejakPanen does

JejakPanen puts the chain of custody itself on Gno.land, as a single stateful realm.

1. Register. An organizer creates a batch with a unique code, name, region, variety, harvest date, weight in kilograms, and the SHA-256 hash of the off-chain documents or photos. The organizer also names the four actors who will attest: farmer, cooperative, processor, and roaster. All four must be distinct, non-zero addresses. A batch code can never be registered twice.

2. Attest, in order. Each actor attests exactly once, in strict stage order — farmer, then cooperative, then processor, then roaster. No stage can be skipped, repeated, or attested by the wrong address. Each attestation records location, a short note, and a document hash.

3. Hash-chain everything. The genesis hash binds the batch code, organizer, document hash, and creation time. Every attestation hash includes the previous hash plus all of its own fields. Change any field in history and recomputation no longer matches. The realm exports VerifyChain(code), which recomputes the whole chain from genesis and returns true only if every link is intact.

4. Read it like a web page. The realm renders itself in gnoweb: a home page listing batches, a full timeline page per batch (batch/<CODE>), and a verification page (verify/<CODE>) showing chain status. A small static web page helps buyers build the verification link from a batch code — for example from a QR code printed on a coffee bag.

5. Recall without erasing. If something goes wrong, only the organizer can recall a batch, with a mandatory reason. Recall is irreversible and permanently visible, and the full history stays readable. There is no admin edit and no delete, by design.

## What it deliberately does not do

- No money escrow. Every mutator rejects attached coins, so funds can never get stuck in the realm. JejakPanen is a provenance record, not a marketplace.
- No private data on-chain. Documents and photos stay off-chain; only their SHA-256 hashes are stored, so a document can be checked against the record without publishing it.
- No fake demo data. Demo batches are created only by the deployer, only once, carry codes with the reserved DEMO- prefix (real batches can never use it), and are rendered with a visible DEMO DATA label.

## Why Gno.land

A provenance registry is mostly readable state with a few strict write rules — exactly what a Gno realm is good at. The realm renders its own pages in gnoweb, so verification needs no separate backend, no indexer, and no trust in our server: the page a buyer reads is rendered from the same on-chain state the actors attested to. The code reads like Go, which keeps the rules auditable by the cooperatives and roasters who would actually rely on them.

## Try it

- Open the testnet deployment link above and browse the batch list.
- Open a demo batch timeline and read the four attestations in order.
- Open its verify page, then call VerifyChain with the batch code and confirm it returns true.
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
Gno (realm, crossing functions, Render pages in gnoweb) · Gno.land Onyx testnet (onyx-1) · Gno.land mainnet (gnoland-1) · gnokey · SHA-256 hash-chain attestations · static HTML/CSS/JS frontend (single file, no build step, no CDN) · GitHub
```

Toolchain pin: Gno v1.8.1. Realm package name: `jejakpanen`.
Realm path pattern: `gno.land/r/<deployer-g1-address>/jejakpanen`.

## 7. Links (fill only with verified live links)

| Field | Value |
|---|---|
| Public GitHub repository | https://github.com/xkreyss-arch/jejakpanen (created, PUBLIC, 15 Dec 2026; content push waits for PM integration) |
| Testnet deployment (gnoweb) | `<<PLACEHOLDER_TESTNET_GNOWEB_URL>>` — expected form `https://onyx.testnets.gno.land/r/<addr>/jejakpanen` |
| Testnet realm path | `<<PLACEHOLDER_TESTNET_REALM_PATH>>` — expected form `gno.land/r/<addr>/jejakpanen` |
| Mainnet deployment (gnoweb) | `<<PLACEHOLDER_MAINNET_GNOWEB_URL>>` — expected form `https://gno.land/r/<addr>/jejakpanen` |
| Mainnet realm/package path | `<<PLACEHOLDER_MAINNET_REALM_PATH>>` — goes at the top of Details, see §4 |
| Demo video | `<<PLACEHOLDER_VIDEO_URL>>` |
| Static web frontend | `<<PLACEHOLDER_FRONTEND_URL>>` (or "see web/index.html in the repo" if not hosted) |
| DoraHacks hackathon page | https://dorahacks.io/hackathon/gnome-tavern/detail |

## 8. Answers to common form questions (paste-ready)

**What does your project do?**
See the short description in §3.

**How is Gno / Gno.land used? (genuine Gno component)**

```
The core of JejakPanen is a stateful Gno realm (package jejakpanen). Batch registration, the four ordered stage attestations, the SHA-256 hash chain, recall, chain verification (VerifyChain), and all rendered pages (Render: home, batch/<CODE>, verify/<CODE>) live on-chain in the realm. Mutators are crossing functions that check the caller via cur.Previous(), require a user call, and reject attached coins. The static web page is only a link builder; removing it does not remove any product logic.
```

**How can judges test it?**

```
1. Open the testnet gnoweb link and browse the batch list (demo batches are labeled DEMO DATA).
2. Open a batch timeline: batch/<CODE>. 3. Open verify/<CODE> and call VerifyChain(code) — it returns true.
4. Negative tests: attest from the wrong address or out of order, re-register an existing code, or attach coins to a mutator — each is rejected. Exact codes and commands are in the README.
```

**Is this a new project / when was it built?**

```
Built during the Gnome Tavern Hackathon (December 2026) as an original project. It is not a duplicate, copy, or mass-generated entry; the realm, frontend, tests, and demo data were written for this submission.
```

**Team**

```
<<PLACEHOLDER_TEAM_NAMES_OR_HANDLES>> — pseudonymous submission; winner KYC identity is provided to the organizer only if awarded.
```

**What will you do after the hackathon / retention plan?**

```
Keep the realm live on mainnet, onboard real Indonesian coffee batches with a cooperative partner, ship printable QR bag labels that resolve to the verify page, and publish at least two public updates per month. We track the retention metrics (unique addresses, realm transactions, monthly active users, community) from launch so the month-3 and month-6 checkpoints are measurable.
```

**Prize wallet (only if the form asks)**

```
<<PLACEHOLDER_GNO_WALLET_ADDRESS>> — never paste a seed phrase or private key into any form.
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

- [ ] Realm tests green (gno fmt / lint / test) — evidence attached, not just claimed
- [ ] QC: zero open Critical/High defects; QA release checklist passed on fresh evidence
- [ ] Judgement >= 85/100, every dimension >= 70% of its weight, docs/demo >= 14/20
- [ ] Testnet deployment live on Onyx; gnoweb link opened and Render pages verified
- [ ] GPAS passed on testnet (package compiles and is live) before 16 Dec 01:00 UTC
- [ ] Public repo https://github.com/xkreyss-arch/jejakpanen pushed with final content,
      README complete (what it does, how to use/test, links), no secrets in history
- [ ] Demo video uploaded, link opens without login, shows the working deployed project
- [ ] All `<<PLACEHOLDER>>` values in this pack replaced with verified live links
- [ ] Project name has no "Gno" prefix; description matches what is actually deployed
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

## 11. What is still missing (blockers at pack-writing time, 15 Dec ~08:15 WIB)

- Testnet deployment link: pending OPS deploy + faucet/GPAS (placeholder in §4/§7).
- Mainnet deployment: only after the organizer's GNOT batch (or a PM/Naufal decision
  to fund it independently); placeholders in §4/§7.
- Demo video link: pending PROD-VISUAL (placeholder in §4/§7).
- Team names/handles and payout wallet: PM to confirm before pasting §8.
- Repo content: repository exists and is public; pushing content waits for PM
  integration of all divisions. Do not submit DoraHacks with an empty repo.
