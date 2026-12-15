# JejakPanen — Submission Update Pack (DoraHacks build 54584)

> **Untuk agen utama via browser.** Lead Divisi Docs/Submission tidak punya akses
> browser/login DoraHacks; teks di bawah paste-ready, penerapan ke
> https://dorahacks.io/build/54584 dilakukan agen utama. **Update build yang
> sudah ada — jangan buat build/submission baru.**
>
> **Status saat pack ini ditulis (15 Des 2026):** testnet Onyx LIVE + GPAS lolos,
> **mainnet BELUM live** — menunggu batch GNOT organizer, jatuh tempo
> 16 Des 2026 20.00 WIB (13.00 UTC). Batch non-demo `GAYO-2026-01` adalah
> **team exercise** (organizer = deployer, semua kunci aktor dipegang tim),
> adopsi independen **nol**. Tidak ada teks di pack ini yang mengklaim mainnet
> atau adopsi; jangan tambahkan klaim itu saat paste.
>
> **Cara pakai:**
> - **Sekarang (testnet):** ganti seluruh Details dengan §B (pilihan utama,
>   konsisten penuh), atau sisipkan blok §A saja sesudah 5 baris link yang
>   sudah ada di Details saat ini (edit minimal). Ganti juga jawaban
>   "How can judges test it?" dengan §D bila kolom itu bisa diedit.
> - **Sesudah mainnet live:** pakai §C **hanya setelah** deployment mainnet
>   terverifikasi live (gnoweb mainnet membuka realm, SeedDemo/smoke lolos).
>   Isi `<<MAINNET_GNOWEB_URL>>` dan `<<MAINNET_REALM_PATH>>` dengan nilai
>   live terverifikasi — placeholder tidak boleh ikut ter-paste.
> - **Sesudah simpan, verifikasi:** buka ulang halaman build; 5 baris link
>   pertama (§B) / 2 baris mainnet pertama (§C) persis seperti di pack, semua
>   link membuka halaman yang benar, tidak ada `<<...>>` tersisa, tidak ada
>   klaim mainnet/adopsi di §B/§D.

---

## §A. Blok jalur juri 60 detik (sisip sesudah 5 baris link Details)

Paste persis blok berikut tepat sesudah baris `Frontend: ...` (baris link
ke-5) dan sebelum `## The problem`. Blok yang sama sudah termasuk di §B/§C —
jangan paste dua kali.

```text
## Judge path — verify in 60 seconds (no wallet)

1. Open the live frontend: https://xkreyss-arch.github.io/jejakpanen/ — on load it verifies the live non-demo batch GAYO-2026-01 against the Onyx testnet chain (RPC vm/qeval → VerifyChain + GetBatch; no wallet, no account). Expect a green MATCH verdict and status verified (4/4 stages).
2. Cross-check on-chain: open the batch verify page https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/GAYO-2026-01 (every hash-bound field recomputed from its exact preimage, so you can re-hash it yourself) and its timeline https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/GAYO-2026-01
3. Negative test: type NOPE-404 into the frontend verify form. Expect an honest "not found" (VerifyChain returns false) — the page never invents a verdict for a batch that does not exist. Wrong-actor, out-of-order, and coin-attached attestations are likewise rejected by the realm; those need a signing key, so they are covered by the test suite below instead of this path.

Trust model, stated first and plainly:

- Self-attestation. The chain proves that the designated accounts attested specific claims in a specific order and that no hash-bound field was altered afterwards. It does not prove the claims are true, or that the physical coffee in a bag is the coffee that was attested.
- The non-demo batch is a team exercise. GAYO-2026-01 was registered by the team to exercise the live flow: the organizer is the deployer, all four actor keys are held and were funded by the team, and the four attestations landed within seconds in one session. The three DEMO- batches are seeded demo data and labeled as such. Independent adoption is zero — no independent farmer, cooperative, processor, or roaster uses JejakPanen yet.
- Not on mainnet yet. JejakPanen is live on the Onyx testnet only (GPAS passed). Mainnet deployment waits for the organizer's GNOT batch, due 16 Dec 2026 20:00 WIB; we will claim mainnet only after it is deployed and verified live.
- A document hash does not prove document contents. Only SHA-256 hashes are stored; a hash proves a presented document matches what was recorded, not that the document is truthful or complete.
- Recall is organizer-only. Only the batch organizer can recall, with a mandatory reason; it is irreversible and permanently visible, and the recall overlay (like the demo label and block heights) is deliberately not hash-bound. The organizer also designates the four actors without their on-chain consent and could in principle control all four keys — always compare the organizer and actor addresses shown on the batch page before trusting a trail.
- Frontend verdicts trust one RPC endpoint. The frontend reads an unsigned vm/qeval response from the Onyx RPC and does not recompute hashes locally; step 2 above (the realm's own gnoweb verify page, with open preimages) is the independent cross-check.

Test evidence (only what we have actually run):

| Evidence | Result | Where |
|---|---|---|
| Realm test suite (gno test, gno fmt/gno lint clean) | 19/19 PASS | realm/TEST-EVIDENCE.md in the repo |
| QC probe of the hosted frontend verdict functions | 40/40 PASS | docs/qc-report.md in the repo |
| QC exhaustive sweep of frontend verdict combinations (chain × status × stage × recalled) | 180 combinations, exactly 1 green | docs/qc-report.md in the repo |
| Post-deploy smoke test on Onyx testnet (RPC, GPAS, package metadata, renders, VerifyChain, deployer) | 7/7 PASS | Run record in STATUS.md in the repo (script: ops/smoke-test.sh) |
| GPAS approval on Onyx testnet | Passed | Testnet realm link at the top |
```

---

## §B. Details lengkap versi sekarang (testnet — paste menggantikan seluruh Details)

```text
Testnet deployment link: https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
Testnet realm path: gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
Public repository: https://github.com/xkreyss-arch/jejakpanen
Demo video: https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4
Frontend: https://xkreyss-arch.github.io/jejakpanen/

## Judge path — verify in 60 seconds (no wallet)

1. Open the live frontend: https://xkreyss-arch.github.io/jejakpanen/ — on load it verifies the live non-demo batch GAYO-2026-01 against the Onyx testnet chain (RPC vm/qeval → VerifyChain + GetBatch; no wallet, no account). Expect a green MATCH verdict and status verified (4/4 stages).
2. Cross-check on-chain: open the batch verify page https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/GAYO-2026-01 (every hash-bound field recomputed from its exact preimage, so you can re-hash it yourself) and its timeline https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/GAYO-2026-01
3. Negative test: type NOPE-404 into the frontend verify form. Expect an honest "not found" (VerifyChain returns false) — the page never invents a verdict for a batch that does not exist. Wrong-actor, out-of-order, and coin-attached attestations are likewise rejected by the realm; those need a signing key, so they are covered by the test suite below instead of this path.

Trust model, stated first and plainly:

- Self-attestation. The chain proves that the designated accounts attested specific claims in a specific order and that no hash-bound field was altered afterwards. It does not prove the claims are true, or that the physical coffee in a bag is the coffee that was attested.
- The non-demo batch is a team exercise. GAYO-2026-01 was registered by the team to exercise the live flow: the organizer is the deployer, all four actor keys are held and were funded by the team, and the four attestations landed within seconds in one session. The three DEMO- batches are seeded demo data and labeled as such. Independent adoption is zero — no independent farmer, cooperative, processor, or roaster uses JejakPanen yet.
- Not on mainnet yet. JejakPanen is live on the Onyx testnet only (GPAS passed). Mainnet deployment waits for the organizer's GNOT batch, due 16 Dec 2026 20:00 WIB; we will claim mainnet only after it is deployed and verified live.
- A document hash does not prove document contents. Only SHA-256 hashes are stored; a hash proves a presented document matches what was recorded, not that the document is truthful or complete.
- Recall is organizer-only. Only the batch organizer can recall, with a mandatory reason; it is irreversible and permanently visible, and the recall overlay (like the demo label and block heights) is deliberately not hash-bound. The organizer also designates the four actors without their on-chain consent and could in principle control all four keys — always compare the organizer and actor addresses shown on the batch page before trusting a trail.
- Frontend verdicts trust one RPC endpoint. The frontend reads an unsigned vm/qeval response from the Onyx RPC and does not recompute hashes locally; step 2 above (the realm's own gnoweb verify page, with open preimages) is the independent cross-check.

Test evidence (only what we have actually run):

| Evidence | Result | Where |
|---|---|---|
| Realm test suite (gno test, gno fmt/gno lint clean) | 19/19 PASS | realm/TEST-EVIDENCE.md in the repo |
| QC probe of the hosted frontend verdict functions | 40/40 PASS | docs/qc-report.md in the repo |
| QC exhaustive sweep of frontend verdict combinations (chain × status × stage × recalled) | 180 combinations, exactly 1 green | docs/qc-report.md in the repo |
| Post-deploy smoke test on Onyx testnet (RPC, GPAS, package metadata, renders, VerifyChain, deployer) | 7/7 PASS | Run record in STATUS.md in the repo (script: ops/smoke-test.sh) |
| GPAS approval on Onyx testnet | Passed | Testnet realm link at the top |

## The problem

Indonesian coffee passes through many hands before it is roasted: a farmer harvests it, a cooperative collects it, a processor mills and dries it, and a roaster finishes it. At every handover, the story of the batch — where it grew, which variety it is, when it was harvested, how much there was — is copied into notebooks, chat messages, and spreadsheets. Any of those copies can be edited later, accidentally or on purpose, and nobody downstream can tell. A buyer who pays a premium for a named origin has no cheap way to check that the chain of custody is the original one.

## What JejakPanen does

JejakPanen puts the chain of custody itself on Gno.land, as a single stateful realm.

1. Register. An organizer creates a batch with a unique code, name, region, variety, harvest date, weight in kilograms, and the SHA-256 hash of the off-chain documents or photos. The organizer also names the four actors who will attest: farmer, cooperative, processor, and roaster. All four must be distinct, checksum-valid bech32 addresses, none of them the realm's own address. A batch code can never be registered twice.

2. Attest, in order. Each actor attests exactly once, in strict stage order — farmer, then cooperative, then processor, then roaster. No stage can be skipped, repeated, or attested by the wrong address. Each attestation records location, a short note, and a document hash.

3. Hash-chain the record. The genesis hash binds every hash-bound batch field: code, name, region, variety, harvest date, weight, organizer, all four designated actors, document hash, and creation time. Every attestation hash includes the previous hash plus the attestation's stage, actor, location, note, document hash, and timestamp. Change any hash-bound field in history and recomputation no longer matches (the recall overlay, the demo label, and block heights are the only recorded items deliberately not hash-bound). The realm exports VerifyChain(code), which recomputes the whole chain from genesis and returns true only if every link is intact, and the verify page prints each exact preimage for off-chain recomputation.

4. Read it like a web page. The realm renders itself in gnoweb: a home page listing batches, a full timeline page per batch (batch/<CODE>), and a verification page (verify/<CODE>) showing chain status. Our static frontend (https://xkreyss-arch.github.io/jejakpanen/) also verifies any batch code live in the browser: it calls the Onyx testnet RPC directly (abci_query, vm/qeval) to run the realm's VerifyChain(code) and GetBatch(code) — no wallet, no account — and builds the shareable verification link, for example for a QR code printed on a coffee bag. If the RPC cannot be reached, the page says so instead of guessing.

5. Recall without erasing. If something goes wrong, only the organizer can recall a batch, with a mandatory reason. Recall is irreversible and permanently visible, and the full history stays readable. There is no admin edit and no delete, by design.

## What it deliberately does not do

- No money escrow. Every mutator rejects attached coins, so funds can never get stuck in the realm. JejakPanen is a provenance record, not a marketplace.
- No private data on-chain. Documents and photos stay off-chain; only their SHA-256 hashes are stored, so a document can be checked against the record without publishing it.
- No fake demo data. Demo batches are created only by the deployer, only once, carry codes with the reserved DEMO- prefix (non-demo batches can never use it), and are rendered with a visible DEMO DATA label.

## Why Gno.land

A provenance registry is mostly readable state with a few strict write rules — exactly what a Gno realm is good at. The realm renders its own pages in gnoweb, so verification needs no separate backend, no indexer, and no trust in our server: the page a buyer reads is rendered from the same on-chain state the actors attested to. The code reads like Go, which keeps the rules auditable by the cooperatives and roasters who would actually rely on them.

## Try it

- Judge path above (60 seconds, no wallet) is the fastest check.
- Open the testnet deployment link at the top and browse the batch list.
- Open a labeled demo batch timeline (DEMO-GAYO-01, DEMO-TORAJA-01, or DEMO-BALI-01) and read the four attestations in order: https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/DEMO-GAYO-01
- Open its verify page, then call VerifyChain with the batch code and confirm it returns true: https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/DEMO-GAYO-01

## Roadmap

- Mainnet: deploy the same realm with the same deployer key once the organizer's GNOT batch arrives (due 16 Dec 2026 20:00 WIB), then update this page with the verified mainnet link. Until then, testnet only — no mainnet is claimed here.
- After the hackathon: pilot with one Indonesian coffee cooperative registering its real lots (actor keys held by the actual farmer group, cooperative, processor, and a partner roaster), printable QR bag labels pointing at the verify page, and a read-only integration so roaster storefronts can display a batch timeline next to the product. Retention milestones (unique users, transactions, monthly updates) are tracked against the Builder Retention criteria if the project is awarded.
```

---

## §C. Details varian sesudah mainnet (HANYA setelah mainnet terverifikasi live)

**Syarat paste — semuanya wajib terpenuhi dulu:**

1. Realm mainnet ter-deploy dengan key deployer yang sama, halaman gnoweb
   mainnet membuka realm, SeedDemo + smoke test mainnet lolos.
2. Frontend sudah dialihkan ke mainnet dan terverifikasi menampilkan verdict
   batch mainnet (bila frontend masih menunjuk testnet, **jangan** paste §C
   apa adanya — perbaiki frontend dulu atau sesuaikan langkah 1 jalur juri
   dan nyatakan jaringan yang diverifikasi frontend secara eksplisit).
   Switch frontend mengikuti `docs/frontend-mainnet-switch.md` (edit
   `index.html` root, `cp index.html web/index.html`, md5 identik, tanpa
   fallback/toggle): `NETWORK_CONFIG.defaultCode` wajib kode batch mainnet
   yang sama dengan `<<MAINNET_BATCH_CODE>>` di bawah, dan
   `teamExerciseCode` hanya terisi bila batch itu benar-benar team
   exercise (syarat 4). Verifikasi `grep -n "GAYO-2026-01" index.html`
   = **0 hasil** sesudah switch — kode testnet tidak boleh tertinggal
   sebagai default/label di frontend mainnet.
3. Isi semua placeholder `<<...>>` dengan nilai live terverifikasi:
   `<<MAINNET_GNOWEB_URL>>`, `<<MAINNET_REALM_PATH>>`,
   `<<MAINNET_BATCH_CODE>>` (kode batch non-demo yang benar-benar ada dan
   terverifikasi di mainnet — jangan asumsikan kode testnet ikut terbawa),
   placeholder varian aktor di syarat 4, dan placeholder hasil
   smoke/GPAS mainnet di tabel bukti. Tidak ada `<<...>>`, label
   `[VARIANT …]`, atau instruksi pilih/hapus boleh tersisa sesudah paste.
4. **Fakta batch dicek ulang PENUH saat paste — bukan hanya kalimat
   adopsi.** Teks §C sengaja tidak mengunci sifat batch mainnet: paragraf
   aktor di blok paste adalah **dua varian bersyarat** (A team exercise
   vs B aktor independen genuine) dan tepat satu yang boleh bertahan.
   Sebelum paste, tentukan dari bukti (bukan dari rencana): siapa
   organizer-nya, siapa memegang dan mendanai tiap kunci aktor, apakah
   aktor non-tim mengatestasi dengan kunci yang ia buat/peg sendiri dari
   perangkatnya, peran nyata aktor itu, dan kapan atestasi mendarat
   (detik-dalam-satu-sesi vs waktu nyata terpisah). Lalu:
   - Bila **semua** kunci aktor dipegang/didanai tim → pakai **Varian A**,
     hapus Varian B utuh; pernyataan adopsi nol hanya bertahan bila
     memang belum ada aktor independen sama sekali.
   - Bila **satu pun** aktor independen genuine masuk (kriteria
     `docs/pasca-mainnet-pack.md` §5.1) → pakai **Varian B**, hapus
     Varian A utuh, isi peran/organisasi aktor (seizin aktor, tanpa
     kontak pribadi), tahap yang ia atestasi, dan fakta tahap lain apa
     adanya (tahap tim tetap dinyatakan tim). Kalimat "all four actor
     keys are held by the team", "within seconds in one session", dan
     "independent adoption is zero" **wajib hilang** bila tidak lagi
     benar — melabeli batch genuine sebagai latihan tim sama merusaknya
     dengan klaim adopsi palsu, dan membuang bukti adopsi yang ada.
     Frontend wajib konsisten: `teamExerciseCode: ""` untuk batch itu.
   - Bila sifat batch **belum bisa dibuktikan** saat paste → jangan
     paste paragraf aktor sama sekali sampai buktinya jelas; jangan
     menebak varian.
   Cek ulang yang sama berlaku untuk §D dan README: pernyataan team
   exercise/adopsi di sana mengikuti varian yang dipilih, bukan teks
   testnet lama.
5. Dua baris pertama Details **persis** dua baris mainnet di bawah (syarat
   resmi organizer); baris testnet/repo/video/frontend menyusul sesudahnya.
6. Tabel bukti diperbarui saat paste: baris smoke/GPAS **testnet**
   berlabel testnet eksplisit (sudah begitu di blok §C — jangan hapus
   labelnya), dan baris smoke/GPAS **mainnet** diisi hasil jalan nyata
   mainnet (bukan menyalin angka testnet). Kolom Where menunjuk catatan
   hasil jalan (`STATUS.md`/`ops/OPS.md`), bukan hanya skripnya.

```text
Mainnet deployment link: <<MAINNET_GNOWEB_URL>>
Mainnet realm or package path: <<MAINNET_REALM_PATH>>
Testnet deployment link: https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
Testnet realm path: gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
Public repository: https://github.com/xkreyss-arch/jejakpanen
Demo video: https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4
Frontend: https://xkreyss-arch.github.io/jejakpanen/

## Judge path — verify in 60 seconds (no wallet)

1. Open the live frontend: https://xkreyss-arch.github.io/jejakpanen/ — on load it verifies the non-demo batch <<MAINNET_BATCH_CODE>> against the mainnet chain (RPC vm/qeval → VerifyChain + GetBatch; no wallet, no account). Expect a green MATCH verdict and status verified (4/4 stages).
2. Cross-check on-chain: open the batch verify page <<MAINNET_GNOWEB_URL>>:verify/<<MAINNET_BATCH_CODE>> (every hash-bound field recomputed from its exact preimage, so you can re-hash it yourself) and its timeline <<MAINNET_GNOWEB_URL>>:batch/<<MAINNET_BATCH_CODE>>
3. Negative test: type NOPE-404 into the frontend verify form. Expect an honest "not found" (VerifyChain returns false) — the page never invents a verdict for a batch that does not exist. Wrong-actor, out-of-order, and coin-attached attestations are likewise rejected by the realm; those need a signing key, so they are covered by the test suite below instead of this path.

Trust model, stated first and plainly:

- Self-attestation. The chain proves that the designated accounts attested specific claims in a specific order and that no hash-bound field was altered afterwards. It does not prove the claims are true, or that the physical coffee in a bag is the coffee that was attested.
- [VARIANT A — keep ONLY if every actor key is held and funded by the team; delete Variant B and this label before pasting] The non-demo batch is a team exercise. <<MAINNET_BATCH_CODE>> was registered by the team to exercise the live flow: the organizer is the deployer, all four actor keys are held and were funded by the team, and the four attestations landed within seconds in one session. Independent adoption is zero — no independent farmer, cooperative, processor, or roaster uses JejakPanen yet.
- [VARIANT B — keep ONLY if a genuine independent actor attested with their own key; delete Variant A and this label before pasting, and fill every placeholder from evidence] <<MAINNET_BATCH_CODE>> includes a genuine independent attestation: <<GENUINE_ACTOR_ROLE_AND_ORGANIZATION>> attested the <<GENUINE_STAGE>> stage with a key they created and hold themselves <<GENUINE_ACTOR_EVIDENCE>>. The remaining stages are stated exactly as they happened: <<OTHER_STAGES_FACTS>>. Independent adoption is therefore <<ADOPTION_FACT>> — claimed only to that extent, no further.
- The DEMO- batches are seeded demo data and labeled as such, on testnet and mainnet alike.
- Mainnet and testnet. JejakPanen is live on Gno.land mainnet (link at the top) and on the Onyx testnet (GPAS passed); judges should verify against mainnet, the final version.
- A document hash does not prove document contents. Only SHA-256 hashes are stored; a hash proves a presented document matches what was recorded, not that the document is truthful or complete.
- Recall is organizer-only. Only the batch organizer can recall, with a mandatory reason; it is irreversible and permanently visible, and the recall overlay (like the demo label and block heights) is deliberately not hash-bound. The organizer also designates the four actors without their on-chain consent and could in principle control all four keys — always compare the organizer and actor addresses shown on the batch page before trusting a trail.
- Frontend verdicts trust one RPC endpoint. The frontend reads an unsigned vm/qeval response from the RPC and does not recompute hashes locally; step 2 above (the realm's own gnoweb verify page, with open preimages) is the independent cross-check.

Test evidence (only what we have actually run):

| Evidence | Result | Where |
|---|---|---|
| Realm test suite (gno test, gno fmt/gno lint clean) | 19/19 PASS | realm/TEST-EVIDENCE.md in the repo |
| QC probe of the hosted frontend verdict functions | 40/40 PASS | docs/qc-report.md in the repo |
| QC exhaustive sweep of frontend verdict combinations (chain × status × stage × recalled) | 180 combinations, exactly 1 green | docs/qc-report.md in the repo |
| Post-deploy smoke test on Onyx **testnet** (RPC, GPAS, package metadata, renders, VerifyChain, deployer) | 7/7 PASS (testnet) | Run record in STATUS.md in the repo (script: ops/smoke-test.sh) |
| GPAS approval on Onyx **testnet** | Passed (testnet) | Testnet realm link at the top |
| Post-deploy smoke test on Gno.land **mainnet** (RPC, GPAS, package metadata, renders, VerifyChain, deployer) | <<MAINNET_SMOKE_RESULT>> | Run record in ops/OPS.md in the repo (script: ops/smoke-test.sh) |
| GPAS approval on Gno.land **mainnet** | <<MAINNET_GPAS_RESULT>> | Mainnet realm link at the top |

## The problem

Indonesian coffee passes through many hands before it is roasted: a farmer harvests it, a cooperative collects it, a processor mills and dries it, and a roaster finishes it. At every handover, the story of the batch — where it grew, which variety it is, when it was harvested, how much there was — is copied into notebooks, chat messages, and spreadsheets. Any of those copies can be edited later, accidentally or on purpose, and nobody downstream can tell. A buyer who pays a premium for a named origin has no cheap way to check that the chain of custody is the original one.

## What JejakPanen does

JejakPanen puts the chain of custody itself on Gno.land, as a single stateful realm.

1. Register. An organizer creates a batch with a unique code, name, region, variety, harvest date, weight in kilograms, and the SHA-256 hash of the off-chain documents or photos. The organizer also names the four actors who will attest: farmer, cooperative, processor, and roaster. All four must be distinct, checksum-valid bech32 addresses, none of them the realm's own address. A batch code can never be registered twice.

2. Attest, in order. Each actor attests exactly once, in strict stage order — farmer, then cooperative, then processor, then roaster. No stage can be skipped, repeated, or attested by the wrong address. Each attestation records location, a short note, and a document hash.

3. Hash-chain the record. The genesis hash binds every hash-bound batch field: code, name, region, variety, harvest date, weight, organizer, all four designated actors, document hash, and creation time. Every attestation hash includes the previous hash plus the attestation's stage, actor, location, note, document hash, and timestamp. Change any hash-bound field in history and recomputation no longer matches (the recall overlay, the demo label, and block heights are the only recorded items deliberately not hash-bound). The realm exports VerifyChain(code), which recomputes the whole chain from genesis and returns true only if every link is intact, and the verify page prints each exact preimage for off-chain recomputation.

4. Read it like a web page. The realm renders itself in gnoweb: a home page listing batches, a full timeline page per batch (batch/<CODE>), and a verification page (verify/<CODE>) showing chain status. Our static frontend (https://xkreyss-arch.github.io/jejakpanen/) also verifies any batch code live in the browser: it calls the mainnet RPC directly (abci_query, vm/qeval) to run the realm's VerifyChain(code) and GetBatch(code) — no wallet, no account — and builds the shareable verification link, for example for a QR code printed on a coffee bag. If the RPC cannot be reached, the page says so instead of guessing.

5. Recall without erasing. If something goes wrong, only the organizer can recall a batch, with a mandatory reason. Recall is irreversible and permanently visible, and the full history stays readable. There is no admin edit and no delete, by design.

## What it deliberately does not do

- No money escrow. Every mutator rejects attached coins, so funds can never get stuck in the realm. JejakPanen is a provenance record, not a marketplace.
- No private data on-chain. Documents and photos stay off-chain; only their SHA-256 hashes are stored, so a document can be checked against the record without publishing it.
- No fake demo data. Demo batches are created only by the deployer, only once, carry codes with the reserved DEMO- prefix (non-demo batches can never use it), and are rendered with a visible DEMO DATA label.

## Why Gno.land

A provenance registry is mostly readable state with a few strict write rules — exactly what a Gno realm is good at. The realm renders its own pages in gnoweb, so verification needs no separate backend, no indexer, and no trust in our server: the page a buyer reads is rendered from the same on-chain state the actors attested to. The code reads like Go, which keeps the rules auditable by the cooperatives and roasters who would actually rely on them.

## Try it

- Judge path above (60 seconds, no wallet, against mainnet) is the fastest check.
- Open the mainnet deployment link at the top and browse the batch list; the testnet realm remains available at its link for comparison.
- Open a labeled demo batch timeline (DEMO-GAYO-01, DEMO-TORAJA-01, or DEMO-BALI-01) and read the four attestations in order, then open its verify page and confirm VerifyChain returns true.

## Roadmap

- Keep the mainnet realm live and monitored; publish at least two public updates per month.
- Pilot with one Indonesian coffee cooperative registering its real lots (actor keys held by the actual farmer group, cooperative, processor, and a partner roaster), printable QR bag labels pointing at the verify page, and a read-only integration so roaster storefronts can display a batch timeline next to the product. Retention milestones (unique users, transactions, monthly updates) are tracked against the Builder Retention criteria if the project is awarded.
```

---

## §D. Jawaban "How can judges test it?" (versi jalur juri — paste-ready)

```text
Verify in 60 seconds, no wallet needed:

1. Open the live frontend https://xkreyss-arch.github.io/jejakpanen/ — on load it verifies the live non-demo batch GAYO-2026-01 against the Onyx testnet chain (RPC vm/qeval → VerifyChain + GetBatch). Expect a green MATCH verdict, status verified (4/4 stages). Type any batch code to check it the same way.
2. Cross-check on-chain: open https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/GAYO-2026-01 (every hash-bound field recomputed from its exact preimage) and the timeline https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/GAYO-2026-01 — or browse the realm home https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen and open a labeled DEMO- batch (DEMO-GAYO-01, DEMO-TORAJA-01, DEMO-BALI-01).
3. Negative test: type NOPE-404 into the frontend verify form — expect an honest "not found" (VerifyChain returns false), never an invented verdict. With a signing key you can also confirm that wrong-actor, out-of-order, duplicate-code, reserved DEMO- prefix, and coin-attached calls are all rejected; those cases are covered by the realm's 19/19 passing tests (gno fmt/lint clean, inventory in realm/TEST-EVIDENCE.md in the repo).

Stated plainly: GAYO-2026-01 is a team exercise of the live flow (organizer = deployer, all four actor keys held by the team), the DEMO- batches are seeded demo data, independent adoption is zero, and JejakPanen is on the Onyx testnet only (GPAS passed) — mainnet follows the organizer's GNOT batch due 16 Dec 2026 20:00 WIB and will be claimed only after it is verified live.
```

"> Sesudah mainnet live: ganti §D mengikuti §C — langkah 1–2 menunjuk
> frontend/mainnet realm + kode batch mainnet terverifikasi, kalimat terakhir
> diganti pernyataan mainnet live, dan pernyataan team exercise/adopsi
> mengikuti varian §C syarat 4 yang terbukti (A team exercise atau
> B aktor genuine) — jangan pertahankan teks team-exercise/adopsi-nol
> testnet bila aktor independen genuine sudah masuk, dan jangan klaim
> adopsi bila belum ada buktinya.
