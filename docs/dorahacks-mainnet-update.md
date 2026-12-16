# JejakPanen — Update DoraHacks Build 54584 (Versi Mainnet, Paste-Ready)

> **Untuk agen utama via browser.** File ini hanya menyiapkan teks; submission
> online **tidak** diubah oleh file ini. Update build 54584 yang sudah ada —
> jangan buat build/submission baru.
>
> **Fakta terverifikasi saat file ini ditulis (16 Des 2026):** batch GNOT
> organizer tiba (50 GNOT); realm ter-deploy di Gno.land mainnet, tx addpkg
> `DIkAh8fiY/VQyWfgBLjIY4M/jbEVsEYpMGleMfHF4BI=` pada height 2326461; GPAS
> mainnet passed (enabling 2026-12-16T14:16:07Z). Batch non-demo mainnet
> `GAYO-2026-01` adalah **team exercise** (organizer = deployer, semua kunci
> aktor dipegang dan didanai tim); batch `DEMO-GAYO-01` dan kawan-kawannya
> adalah data demo berlabel. **Adopsi independen nol** — belum ada aktor
> non-tim yang mengatestasi dengan kunci sendiri, dan tidak ada teks di file
> ini yang mengklaim sebaliknya.
>
> **Cara pakai:** §1–§3 adalah komponen (baris link, jalur juri, trust model).
> Yang di-paste ke kolom Details adalah **§4 utuh** (sudah memuat §1–§3 di
> dalamnya — jangan paste dua kali). §5 di-paste ke kolom "How can judges
> test it?" bila kolom itu bisa diedit. Sebelum menyimpan, jalankan gerbang
> pra-paste di §6; sesudah menyimpan, jalankan checklist verifikasi §6.

---

## §1. Baris link teratas Details

Dua baris pertama persis format resmi mainnet, disusul baris
testnet/repo/video/frontend:

```text
Mainnet deployment link: https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
Mainnet realm or package path: gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
Testnet deployment link: https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
Testnet realm path: gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
Public repository: https://github.com/xkreyss-arch/jejakpanen
Demo video: https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4
Frontend: https://xkreyss-arch.github.io/jejakpanen/
```

## §2. Jalur juri 60 detik (mainnet, tanpa wallet)

```text
## Judge path — verify in 60 seconds (no wallet)

1. Open the live frontend deep link: https://xkreyss-arch.github.io/jejakpanen/?code=GAYO-2026-01 — on load it verifies the non-demo batch GAYO-2026-01 against the Gno.land mainnet chain (RPC vm/qeval → VerifyChain + GetBatch; no wallet, no account). Expect a green MATCH verdict and status verified (4/4 stages).
2. Cross-check on-chain: open the batch timeline on gnoweb mainnet https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/GAYO-2026-01 (four attestations in order: farmer, cooperative, processor, roaster) and its verify page https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/GAYO-2026-01 (every hash-bound field recomputed from its exact preimage, so you can re-hash it yourself).
3. Negative test: type NOPE-404 into the frontend verify form. Expect an honest "not found" (VerifyChain returns false) — the page never invents a verdict for a batch that does not exist. Wrong-actor, out-of-order, and coin-attached attestations are likewise rejected by the realm; those need a signing key, so they are covered by the test suite below instead of this path.
```

## §3. Trust model (jujur, dinyatakan di depan)

```text
Trust model, stated first and plainly:

- Self-attestation. The chain proves that the designated accounts attested specific claims in a specific order and that no hash-bound field was altered afterwards. It does not prove the claims are true, or that the physical coffee in a bag is the coffee that was attested.
- The non-demo batch is a team exercise. GAYO-2026-01 was registered by the team to exercise the live flow on mainnet: the organizer is the deployer, and all four actor keys are held and were funded by the team. Independent adoption is zero — no non-team farmer, cooperative, processor, or roaster has attested on JejakPanen yet, and we claim no adoption beyond this team exercise.
- The DEMO- batches (DEMO-GAYO-01, DEMO-TORAJA-01, DEMO-BALI-01) are seeded demo data and labeled DEMO DATA, on mainnet and testnet alike.
- Mainnet is the final version. JejakPanen is live on Gno.land mainnet (deployment link at the top; GPAS passed) and on the Onyx testnet; judges should verify against mainnet.
- A document hash does not prove document contents. Only SHA-256 hashes are stored; a hash proves a presented document matches what was recorded, not that the document is truthful or complete.
- Recall is organizer-only. Only the batch organizer can recall, with a mandatory reason; it is irreversible and permanently visible, and the recall overlay (like the demo label and block heights) is deliberately not hash-bound. The organizer also designates the four actors without their on-chain consent and could in principle control all four keys — always compare the organizer and actor addresses shown on the batch page before trusting a trail.
- Frontend verdicts trust one RPC endpoint. The frontend reads an unsigned vm/qeval response from the mainnet RPC and does not recompute hashes locally; step 2 of the judge path above (the realm's own gnoweb verify page, with open preimages) is the independent cross-check.
```

---

## §4. Details lengkap versi mainnet (paste menggantikan seluruh Details)

```text
Mainnet deployment link: https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
Mainnet realm or package path: gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
Testnet deployment link: https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
Testnet realm path: gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
Public repository: https://github.com/xkreyss-arch/jejakpanen
Demo video: https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4
Frontend: https://xkreyss-arch.github.io/jejakpanen/

## Judge path — verify in 60 seconds (no wallet)

1. Open the live frontend deep link: https://xkreyss-arch.github.io/jejakpanen/?code=GAYO-2026-01 — on load it verifies the non-demo batch GAYO-2026-01 against the Gno.land mainnet chain (RPC vm/qeval → VerifyChain + GetBatch; no wallet, no account). Expect a green MATCH verdict and status verified (4/4 stages).
2. Cross-check on-chain: open the batch timeline on gnoweb mainnet https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/GAYO-2026-01 (four attestations in order: farmer, cooperative, processor, roaster) and its verify page https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/GAYO-2026-01 (every hash-bound field recomputed from its exact preimage, so you can re-hash it yourself).
3. Negative test: type NOPE-404 into the frontend verify form. Expect an honest "not found" (VerifyChain returns false) — the page never invents a verdict for a batch that does not exist. Wrong-actor, out-of-order, and coin-attached attestations are likewise rejected by the realm; those need a signing key, so they are covered by the test suite below instead of this path.

Trust model, stated first and plainly:

- Self-attestation. The chain proves that the designated accounts attested specific claims in a specific order and that no hash-bound field was altered afterwards. It does not prove the claims are true, or that the physical coffee in a bag is the coffee that was attested.
- The non-demo batch is a team exercise. GAYO-2026-01 was registered by the team to exercise the live flow on mainnet: the organizer is the deployer, and all four actor keys are held and were funded by the team. Independent adoption is zero — no non-team farmer, cooperative, processor, or roaster has attested on JejakPanen yet, and we claim no adoption beyond this team exercise.
- The DEMO- batches (DEMO-GAYO-01, DEMO-TORAJA-01, DEMO-BALI-01) are seeded demo data and labeled DEMO DATA, on mainnet and testnet alike.
- Mainnet is the final version. JejakPanen is live on Gno.land mainnet (deployment link at the top; GPAS passed) and on the Onyx testnet; judges should verify against mainnet.
- A document hash does not prove document contents. Only SHA-256 hashes are stored; a hash proves a presented document matches what was recorded, not that the document is truthful or complete.
- Recall is organizer-only. Only the batch organizer can recall, with a mandatory reason; it is irreversible and permanently visible, and the recall overlay (like the demo label and block heights) is deliberately not hash-bound. The organizer also designates the four actors without their on-chain consent and could in principle control all four keys — always compare the organizer and actor addresses shown on the batch page before trusting a trail.
- Frontend verdicts trust one RPC endpoint. The frontend reads an unsigned vm/qeval response from the mainnet RPC and does not recompute hashes locally; step 2 of the judge path above (the realm's own gnoweb verify page, with open preimages) is the independent cross-check.

Test and deployment evidence (only what we have actually run):

| Evidence | Result | Where |
|---|---|---|
| Realm test suite (gno test, gno fmt/gno lint clean) | 19/19 PASS | realm/TEST-EVIDENCE.md in the repo |
| QC probe of the frontend verdict functions | 40/40 PASS | docs/qc-report.md in the repo |
| QC exhaustive sweep of frontend verdict combinations (chain × status × stage × recalled) | 180 combinations, exactly 1 green | docs/qc-report.md in the repo |
| Mainnet deployment (addpkg, same deployer key as testnet) | Live, height 2326461, tx DIkAh8fiY/VQyWfgBLjIY4M/jbEVsEYpMGleMfHF4BI= | Mainnet realm link at the top |
| GPAS approval on Gno.land mainnet | Passed (enabling 2026-12-16T14:16:07Z) | Mainnet realm link at the top |
| Post-deploy smoke test on Gno.land mainnet (RPC, GPAS, package metadata, renders, VerifyChain, deployer) | 7/7 PASS | docs/qa-mainnet.md and STATUS.md in the repo (script: ops/smoke-test.sh) |
| Post-deploy smoke test on Onyx testnet | 7/7 PASS (testnet) | Run record in STATUS.md in the repo |
| GPAS approval on Onyx testnet | Passed (testnet) | Testnet realm link at the top |

## The problem

Indonesian coffee passes through many hands before it is roasted: a farmer harvests it, a cooperative collects it, a processor mills and dries it, and a roaster finishes it. At every handover, the story of the batch — where it grew, which variety it is, when it was harvested, how much there was — is copied into notebooks, chat messages, and spreadsheets. Any of those copies can be edited later, accidentally or on purpose, and nobody downstream can tell. A buyer who pays a premium for a named origin has no cheap way to check that the chain of custody is the original one.

## What JejakPanen does

JejakPanen puts the chain of custody itself on Gno.land, as a single stateful realm, live on Gno.land mainnet (gnoland-1) and on the Onyx testnet.

1. Register. An organizer creates a batch with a unique code, name, region, variety, harvest date, weight in kilograms, and the SHA-256 hash of the off-chain documents or photos. The organizer also names the four actors who will attest: farmer, cooperative, processor, and roaster. All four must be distinct, checksum-valid bech32 addresses, none of them the realm's own address. A batch code can never be registered twice.

2. Attest, in order. Each actor attests exactly once, in strict stage order — farmer, then cooperative, then processor, then roaster. No stage can be skipped, repeated, or attested by the wrong address. Each attestation records location, a short note, and a document hash.

3. Hash-chain the record. The genesis hash binds every hash-bound batch field: code, name, region, variety, harvest date, weight, organizer, all four designated actors, document hash, and creation time. Every attestation hash includes the previous hash plus the attestation's stage, actor, location, note, document hash, and timestamp. Change any hash-bound field in history and recomputation no longer matches (the recall overlay, the demo label, and block heights are the only recorded items deliberately not hash-bound). The realm exports VerifyChain(code), which recomputes the whole chain from genesis and returns true only if every link is intact, and the verify page prints each exact preimage for off-chain recomputation.

4. Read it like a web page. The realm renders itself in gnoweb: a home page listing batches, a full timeline page per batch, and a verification page showing chain status. Our static frontend (https://xkreyss-arch.github.io/jejakpanen/) also verifies any batch code live in the browser: it calls the mainnet RPC directly (abci_query, vm/qeval) to run the realm's VerifyChain(code) and GetBatch(code) — no wallet, no account — and builds the shareable verification link, for example for a QR code printed on a coffee bag. If the RPC cannot be reached, the page says so instead of guessing.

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
- Open a labeled demo batch timeline on mainnet (DEMO-GAYO-01, DEMO-TORAJA-01, or DEMO-BALI-01) and read the four attestations in order: https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/DEMO-GAYO-01
- Open its verify page, then confirm VerifyChain returns true: https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/DEMO-GAYO-01

## Roadmap

- Keep the mainnet realm live and monitored, and publish at least two public updates per month.
- Pilot with one Indonesian coffee cooperative registering its real lots on mainnet (actor keys held by the actual farmer group, cooperative, processor, and a partner roaster — replacing today's team exercise with genuine independent attestation), printable QR bag labels pointing at the verify page, and a read-only integration so roaster storefronts can display a batch timeline next to the product. Retention milestones (unique users, transactions, monthly updates) are tracked against the Builder Retention criteria if the project is awarded.
```

---

## §5. Jawaban "How can judges test it?" (versi mainnet — paste-ready)

```text
Verify in 60 seconds, no wallet needed:

1. Open the live frontend deep link https://xkreyss-arch.github.io/jejakpanen/?code=GAYO-2026-01 — on load it verifies the non-demo batch GAYO-2026-01 against the Gno.land mainnet chain (RPC vm/qeval → VerifyChain + GetBatch). Expect a green MATCH verdict, status verified (4/4 stages). Type any batch code to check it the same way.
2. Cross-check on-chain: open the batch timeline https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/GAYO-2026-01 and the verify page https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/GAYO-2026-01 (every hash-bound field recomputed from its exact preimage) — or browse the mainnet realm home https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen and open a labeled DEMO- batch (DEMO-GAYO-01, DEMO-TORAJA-01, DEMO-BALI-01).
3. Negative test: type NOPE-404 into the frontend verify form — expect an honest "not found" (VerifyChain returns false), never an invented verdict. With a signing key you can also confirm that wrong-actor, out-of-order, duplicate-code, reserved DEMO- prefix, and coin-attached calls are all rejected; those cases are covered by the realm's 19/19 passing tests (gno fmt/lint clean, inventory in realm/TEST-EVIDENCE.md in the repo).

Stated plainly: JejakPanen is live on Gno.land mainnet (GPAS passed; mainnet is the final version judges should verify against) and on the Onyx testnet. GAYO-2026-01 is a team exercise of the live flow (organizer = deployer, all four actor keys held and funded by the team), the DEMO- batches are seeded demo data, and independent adoption is zero — no non-team actor has attested yet.
```

---

## §6. Checklist — gerbang pra-paste dan verifikasi sesudah paste

**Gerbang pra-paste (semua wajib hijau sebelum menyimpan; teks §4/§5
mengasumsikan frontend sudah mainnet-first):**

- [ ] Frontend hosted https://xkreyss-arch.github.io/jejakpanen/ sudah
      mainnet-first dan terverifikasi live: label jaringan mainnet terbaca,
      deep-link `?code=GAYO-2026-01` menampilkan verdict MATCH hijau +
      status verified (4/4) dari RPC mainnet, label team-exercise tampil
      untuk batch itu, dan `NOPE-404` menampilkan "not found" jujur.
      Bila frontend masih menunjuk testnet, **jangan** paste §4/§5 apa
      adanya — selesaikan switch frontend dulu.
- [ ] Video di URL yang sama
      (https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4) sudah
      versi potong ulang mainnet dan terverifikasi terputar dari URL publik
      (HTTP 200, tanpa login). Bila belum, paste ditunda atau video lama
      dinyatakan apa adanya — jangan biarkan teks mengesankan video mainnet
      yang belum tayang.
- [ ] Tiga link jalur juri (deep-link frontend, gnoweb `:batch/GAYO-2026-01`,
      gnoweb `:verify/GAYO-2026-01`) dibuka dari sesi bersih: semuanya
      HTTP 200 dan isinya benar (timeline 4 atestasi berurutan, verify
      menunjukkan rantai utuh).
- [ ] Fakta batch dicek ulang saat paste: `GAYO-2026-01` mainnet tetap team
      exercise dan adopsi independen tetap nol. Bila fakta berubah (aktor
      non-tim genuine masuk), teks trust model §3/§4/§5 wajib ditulis ulang
      dari bukti sebelum paste — jangan paste teks team-exercise/adopsi-nol
      yang sudah tidak benar, dan jangan klaim adopsi tanpa bukti.
- [ ] Update dilakukan pada build 54584 yang sama (edit, bukan build baru);
      freeze perubahan 17 Des 2026 18.00 WIB, selesai jauh sebelum deadline
      18 Des 2026 08.00 WIB.

**Verifikasi sesudah paste (buka ulang halaman build sebagai pengunjung):**

- [ ] Dua baris pertama Details persis:
      `Mainnet deployment link: https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen`
      dan
      `Mainnet realm or package path: gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen`
      — karakter per karakter, tanpa spasi/baris kosong di depannya.
- [ ] Baris testnet, repo, video, frontend menyusul sesudahnya dan semua
      link membuka halaman yang benar.
- [ ] Jalur juri 60 detik tampil tepat sesudah baris-baris link, sebelum
      deskripsi panjang; ketiga linknya bisa diklik dan benar.
- [ ] Tidak ada sisa placeholder kurung sudut ganda, label varian, atau
      instruksi pilih/hapus di teks yang tampil.
- [ ] Tidak ada klaim basi: frasa lama yang menyatakan mainnet belum live
      atau hanya testnet, dan janji deploy sesudah batch GNOT, sudah hilang
      dari Details maupun jawaban "How can judges test it?".
- [ ] Tidak ada klaim adopsi: teks tetap menyatakan team exercise + adopsi
      independen nol + DEMO- berlabel, konsisten di Details, jawaban juri,
      frontend, dan README repo.
- [ ] Angka bukti hanya yang terbukti (19/19, 40/40, 180 kombinasi tepat
      1 hijau, tx/height/GPAS mainnet, smoke 7/7 berlabel testnet) — tidak
      ada angka mainnet yang disalin dari hasil testnet.
- [ ] Screenshot/catatan bukti halaman final untuk PM; catat waktu simpan
      dan verifikasi di STATUS.md.
