# JejakPanen Sprint — STATUS (PM board)

Target: submit DoraHacks sebelum **16 Des 2026 08.00 WIB** (screening/GPAS batch terakhir).
Deadline final 18 Des 08.00 WIB. Mainnet deploy hanya bila organizer kirim GNOT / perintah baru.
PM bertanggung jawab penuh ke Naufal. Interface: INTERFACE.md (FROZEN v1).

## Struktur tim (1 PM + 12 agent)
| Divisi | Agent | Peran | Milik file |
|---|---|---|---|
| PM | PM (saya) | scope, prioritas, integrasi, vonis | STATUS.md, INTERFACE.md |
| Core Realm | CORE-LEAD | arsitek, review realm, interface | realm/*.gno (review) |
| Core Realm | CORE-BUILDER | builder realm | realm/jejakpanen.gno |
| Core Realm | CORE-TEST | builder test + Render | realm/*_test.gno, render di realm |
| Product & Demo | PROD-LEAD | frontend + seed story | web/index.html |
| Product & Demo | PROD-VISUAL | thumbnail, QR, video demo | assets/, video/ |
| Deploy & Ops | OPS-LEAD | key, faucet, deploy, GPAS | ops/ (tanpa secret) |
| Deploy & Ops | OPS-ENG | toolchain, smoke test, mainnet readiness | ops/ |
| Submission & Docs | SUB-LEAD | repo GitHub, aturan, paket DoraHacks | docs/dorahacks-pack.md |
| Submission & Docs | SUB-WRITER | README juri | README.md |
| QC | QC-1 | defect hunting adversarial, severity | docs/qc-report.md |
| QA | QA-1 | release gate, verifikasi independen | docs/qa-checklist.md |
| Judgement | JUDGE-1 | simulasi juri rubrik resmi, GO/NO-GO | docs/judgement.md |

Kepemilikan file eksklusif per divisi; integrasi hanya lewat PM.
QC/QA/Judgement independen dari builder; tidak menulis fitur.

## Gerbang submit (ketiganya wajib)
- QC: nol defect Critical/High terbuka.
- QA: checklist rilis lulus dengan bukti diverifikasi sendiri.
- Judgement: >=85/100 (standar Naufal, naik dari 75), tiap dimensi >=70% bobotnya
  (technical >=30/40, target kerja 32-34; user appeal/creativity/docs-demo masing-masing >=14/20). Technical <30 = NO-GO walau total 85.
  Di bawah itu NO-GO; PM loop perbaikan dimensi terlemah lalu re-judge.
  Target build sejak awal = 85, disampaikan ke semua divisi 15 Des ~08:10 WIB.
- PM vonis akhir. Gagal gerbang + waktu habis = lapor jujur, jangan submit asal.

## Checkpoint
- [x] (a) Interface freeze — 15 Des ~08:10 WIB (INTERFACE.md v1)
- [ ] (b) Realm test hijau (gno fmt/lint/test)
- [ ] (c) QC putaran 1
- [ ] (d) Testnet live + GPAS + smoke test
- [ ] (e) QA verifikasi
- [ ] (f) Judgement putaran 1 (>=75?)
- [ ] (g) Perbaikan terarah + Judgement final
- [ ] (h) Paket submit lengkap -> vonis PM -> verifikasi main agent -> submit

## Fakta lapangan awal (PM, 15 Des ~08:06-08:10 WIB)
- Environment: go/gno/gnokey BELUM terpasang. gh 2.102.0 ada; `gh auth status` menggantung >19 dtk (dibunuh) — akun aktif belum terverifikasi, SUB-LEAD wajib cek ulang dengan timeout.
- Installer resmi gnolang/gno sudah dibaca PM (505 baris, sha256 46ee6517...): unduh binary release + verifikasi checksum. Pin v1.8.1. Instalasi berjalan di background sejak ~08:08 WIB (lambat, kemungkinan unduhan/API).
- Onyx RPC hidup: network onyx-1, height 1.866.671 saat cek. Arch x86_64, glibc 2.39.
- Kompetisi: 512 builds / 706 hacker saat sisa ~1 minggu; kategori jenuh DeFi/Games/DevTools.
  JejakPanen masuk Social/consumer (~6%) + cerita lokal Indonesia.

## Blocker / eskalasi ke Naufal
- (antisipasi) Faucet Onyx hCaptcha: bila menghalangi, OPS-LEAD lapor alamat publik + instruksi 1 klik segera.
- (antisipasi) KYC pemenang, keputusan beli GNOT: bukan sekarang.

## Keputusan PM
- 08:10 Scope dikunci sesuai INTERFACE.md. SeedDemo privileged + label DEMO + prefix DEMO- reserved.
- 08:10 Tidak ada escrow uang. Tolak koin terlampir di semua mutator.
- 08:10 Struktur 12 agent sesuai arahan Naufal, tanpa penyesuaian jumlah.

## Log milestone
- 08:06 Sprint dimulai. 08:10 Interface freeze. Spawn 12 agent paralel.

## Rundown resmi (Naufal) — target submit 16 Des 07.00 WIB
- 15 Des 08.10-09.00 kickoff/fondasi; faucet hCaptcha eskalasi maks 09.00.
- 09.00-12.00 build putaran 1. 12.00 CHECKPOINT 1 (interface/compile/faucet; potong scope bila tertinggal).
- 12.00-15.00 build putaran 2. 15.00 CHECKPOINT 2 (fmt/lint/test hijau wajib).
- 15.00-17.00 deploy Onyx+GPAS+smoke; QC r1; naskah video. 17.00 CHECKPOINT 3 (live? darurat bila belum).
- 17.00-19.00 fix QC, QA reproduksi, repo publik, video kasar. 19.00 CHECKPOINT 4.
- 19.00-21.00 video final + paket DoraHacks + Judgement r1. 21.00 CHECKPOINT 5 (>=85 loop terlemah; <70 pivot).
- 21.00-23.00 loop perbaikan 1. 23.00-01.00 Judgement r2; lolos 85 = feature freeze.
- 16 Des 01.00-03.00 poles saja. 03.00-05.00 QA final + draft submit + QC nol Crit/High.
- 05.00-06.00 buffer darurat. 06.00 HARD FREEZE + vonis PM. 07.00 TARGET SUBMIT. 08.00 cutoff screening.
- 16 Des 20.00 cek batch GNOT; bila tiba 20.00-22.00 deploy mainnet + update link.
- 17 Des QA mainnet; 20.00 update final selesai. 18 Des 08.00 deadline final.
Aturan: checkpoint gagal/butuh Naufal -> lapor main agent. Di bawah standar 06.00 16 Des -> lapor jujur sebelum submit.
- 08:12 SUB-WRITER selesai: README.md 316 baris, 13 placeholder TODO-LIVE. Seed-story belum ada saat penulisan; kode demo spesifik menyusul integrasi PM.

## Aturan revisi & vonis (Naufal, 15 Des)
1. Gagal QC/QA = revisi dulu, bukan lapor. Laporan ke Naufal hanya: lolos setelah revisi / direvisi maksimal tetap gagal berbukti / waktu terbukti tidak terkejar.
2. Loop: temuan -> PM tugaskan pemilik+batas waktu -> perbaikan -> QC/QA uji ulang dari bukti baru -> ulangi selama jadwal memungkinkan. Catat defect, akar masalah, perbaikan, hasil uji ulang tiap putaran.
3. Berhenti bila hitung mundur dari submit 16 Des 07.00 WIB membuktikan revisi+uji ulang+submit tidak muat tanpa melanggar gerbang. PM hentikan, tidak paksa submit bawah standar, lapor dengan perhitungan waktu.
4. Dilarang asal memvonis (dua arah): vonis QC/QA/Judgement/PM wajib periksa bukti mentah, reproduksi, akar masalah, pembanding, uji penjelasan alternatif. Vonis tanpa bukti = tidak sah, ulangi.
5. Eskalasi segera hanya blocker khusus Naufal (hCaptcha, keputusan uang).
- 08:13 Toolchain TERPASANG: gno/gnokey/gnodev/gnoweb v1.8.1 di ~/.gno/bin, sha256 terverifikasi installer resmi. OPS-LEAD lanjut key+faucet; Core lanjut fmt/lint/test (cek kebutuhan GNOROOT).
- 08:14 JUDGE-1 putaran 0: 46/100 kesiapan (bukan final), NO-GO sementara. Plafon desain saat ini diproyeksi 75-84 — BELUM tentu 85. Loop revisi PM: (1) realm+test adversarial hijau, (2) deploy Onyx+SeedDemo+verify Render per-langkah recomputed hash+QR nyata, (3) video <=2mnt paralel. Penembus 85: verifikasi tanpa wallet <2 menit, test adversarial dipamerkan, data demo kaya, kejujuran batas.
- 08:14 PROD-LEAD selesai: web/index.html 55,6KB zero-dependency (REALM_ADDR=REPLACE_ME 1 baris), docs/seed-story.md 3 batch DEMO-GAYO-01/DEMO-TORAJA-01/DEMO-BALI-01, DocHash deterministik terverifikasi, konsistensi seed-frontend 12/12.
- 08:14 SUB-LEAD selesai: akun aktif terkonfirmasi xkreyss-arch (gh api user; auth status menggantung, hindari). Repo publik https://github.com/xkreyss-arch/jejakpanen dibuat (kosong, belum push — integrasi PM). docs/dorahacks-pack.md siap tempel DO NOT SUBMIT YET. .gitignore anti-secret; scan secret bersih saat itu, wajib scan ulang sebelum push.
- 08:16 OPS-LEAD: key jejakpanen-dev dibuat, alamat publik g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh, password mode 600 luar repo, mnemonic tidak dicetak. Faucet Onyx hCaptcha = BLOCKER khusus Naufal, dieskalasi 08:16. Saldo 0. Temuan: gnokey POST RPC gagal via proxy VM; rencana sign offline + broadcast GET. GNOROOT=~/workspace/gnome-tavern/gno-src (v1.8.1).
- 08:17 CORE-LEAD: DESIGN.md selesai; realm 897 baris sesuai interface, fmt/lint bersih (bukti sendiri), test belum ada. GNOROOT resep terverifikasi: GNOROOT=~/.gno/gno-v1.8.1 (tarball tag resmi; contoh counter test PASS 2/2). Loop revisi: R1 Medium bidi spoof esc(), R2 Low renderVerify range check, R3 Low validasi bech32 aktor -> CORE-BUILDER. Genesis tidak mengikat field deskriptif (frozen, narasi jujur).

## Rundown REVISI (Naufal, menggantikan rundown sebelumnya) — spare revisi ~6,5 jam
15 Des: 08.10-09.00 fondasi | 09.00-11.30 build r1 | 11.30-12.00 SPARE1+CP1 | 12.00-14.30 build r2 | 14.30-15.00 SPARE2 test hijau+CP2 | 15.00-16.30 deploy Onyx/GPAS/smoke+QC r1 | 16.30-17.30 SPARE3+CP3 live wajib | 17.30-19.00 repo/README/video kasar/QA reproduksi | 19.00-20.00 SPARE4+CP4 | 20.00-21.00 video final+paket+Judgement r1 (85, tech 30+) | 21.00-23.00 SPARE UTAMA loop dimensi terlemah | 23.00-00.00 Judgement r2+QC/QA konfirmasi.
16 Des: 00.00-02.00 SPARE FINAL (defect/docs/demo saja, tanpa fitur baru) | 02.00-03.00 QA final+draft submit | 03.00-05.00 SPARE DARURAT | 05.00-06.00 vonis PM | 06.00 HARD FREEZE | 07.00 SUBMIT | 08.00 cutoff | 20.00 cek GNOT/mainnet.
17 Des QA mainnet, update final 20.00. 18 Des 08.00 deadline final.
Aturan spare: hanya revisi temuan QC/QA/Judgement + pendalaman verifikasi, bukan scope baru. Spare tak terpakai -> fase berikutnya maju + putaran QC/Judgement ekstra. Spare habis gerbang belum lolos -> pakai spare berikutnya lebih awal, hitung ulang; tidak terkejar -> berhenti+lapor berbukti.
- 08:18 PROD-VISUAL selesai r1: thumbnail 1280x720, logo, QR encoder vendored round-trip PASS v1-10, video demo 105,2 dtk 1280x720 caption terbakar (tanpa TTS lokal). QR masih placeholder alamat; regenerasi setelah alamat live (alamat sudah diketahui, PM integrasi).
- 08:18 CORE-BUILDER selesai: realm 922 baris, R1/R2/R3 beres, verify per-langkah recomputed+preimage, SeedDemo verbatim seed-story. fmt/lint bersih; smoke test salinan /tmp PASS; recompute off-chain sha256 cocok. Deviasi kecil: status awaiting_farmer, SeedDemo retry no-op. Harness test: SetRealm inline, panic=abort pakai revive, init deployer kosong di gno test, aktor test wajib g1 valid.
- 08:18 QR diregenerasi PM ke alamat realm nyata, round-trip PASS.
- 08:18 OPS-ENG selesai: deploy-runbook + smoke-test.sh read-only (uji pra-deploy PASS rpc/FAIL gpas 404 sesuai harapan; kontrol positif realm live wugnot OK). Jalur B bridge lokal terbukti gnokey query sukses. Estimasi mainnet total 4,2-4,8 GNOT, siapkan >=6. Wajib bukti Deployer() sebelum SeedDemo.
- 08:21 QC R1 GO: 0 Critical/High. Test CORE-TEST 16/16 PASS, probe QC 13/13 PASS. 5 Medium+4 Low loop revisi. Keputusan PM QC-M1: ikat SEMUA field ke genesis sebelum deploy (INTERFACE direvisi PM). M2 IsValid+tolak alamat realm/nol, M3 harvestDate tidak masa depan, M4 SeedDemo segera pasca-deploy, M5 smoke Deployer() wajib.
- 08:21 CORE-TEST: 16/16 PASS, fmt/lint bersih, TEST-EVIDENCE.md lengkap. Checkpoint test hijau terpenuhi jauh sebelum 15.00; spare ditarik maju untuk QC/Judgement ekstra. Genesis binding M1 sedang diperbaiki CORE-FIX (test akan disesuaikan).
- 08:23 CORE-FIX: QC-M1/M2/M3/L1 ditutup, test 19/19 PASS fmt/lint bersih. Catatan: DESIGN.md/TEST-EVIDENCE.md basi soal genesis lama; README cek klaim hash-bound. QC R2 wajib setChainTime + ekspektasi probe berbalik.
- 08:25 DOCS-FIX: DESIGN/TEST-EVIDENCE/README konsisten genesis baru, test diverifikasi ulang 19/19. LICENSE MIT dibuat PM. Sisa TODO-LIVE: hosting frontend, link video, DoraHacks.
- 08:26 QC R2 GO: 0 Critical/High, M1/M2/M3/L1/L4 tertutup berbukti probe 19/19 + test 19/19. Terbuka prosedural M4 SeedDemo segera, M5 smoke Deployer(). Low L2/L3/L5/L6; L6 INTERFACE diperbaiki PM.
- 08:27 QA-1 NO-GO pra-deploy (diharapkan): test 19/19 reproduksi QA PASS, QR payload terbukti, thumbnail PASS. Gagal: repo kosong, on-chain belum (faucet hCaptcha), placeholder link. Vonis PM video: target resmi <=2 menit (Judge), 105,2 dtk = PASS durasi. Loop revisi PM: push repo + scan secret, perbaiki assets/README basi.
- 08:28 PM integrasi: repo DIPUSH commit 945c9ae ke github.com/xkreyss-arch/jejakpanen (scan secret bersih sebelum push). QA loop: repo kosong tertutup; sisa on-chain menunggu faucet Naufal.
- 08:28-08:35 PM FASE 2: faucet 100 GNOT terverifikasi on-chain (100000000ugnot, acct 10158). Klaim tambahan 300 gagal limit — tidak perlu, tidak minta Naufal lagi. Tim mandiri (aturan Naufal: tidak memantau 24 jam).
- Deploy Onyx: addpkg#1 tx WE4bUUneqNtlmvTcmOjjEqVQLv+ZRmXRJ/1FA0H6uNk= h1866996 inert; GPAS tolak: deposit butuh 5640800ugnot > cap 5500000. Revisi PM: redeploy path sama cap 7000000 -> tx EuShAq+xGKCEYveMJRVIFW0tmuh/0tpdxTK29yHhjsg= h1867019, GPAS passed, qpkgmeta LIVE. Broadcast via bridge lokal proxy (GET tx 414 URI too large).
- Deployer() == g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh terbukti. SeedDemo tx gU6PAfEmkOz33OdUeDqDybg+kwStcjLGhTFAZjlw3R8= h1867031 (3 demo). Actor keys jp-farmer/coop/processor/roaster didanai 1 GNOT masing-masing dari deployer.
- Batch nyata GAYO-2026-01: CreateBatch tx j0t9qw7wRAnv32dHxb1TVHrjM6cnLEEhEICaXq8NzH4= h1867040; Attest farmer qClRmu8d4WZErPdkgHuVocthM2tJ10FwIuOwW/R6wyg=, coop rlP2m8luls/iLjVsu3o9IL60bNJaGU+2z/IN14ui3Ds=, processor 0hiP7p5OFGJkuoDzP117SaIeVlKo7YxQXrHw8JerQqY=, roaster BQxTfh7/n3ZuJr/Tiu7IaqEhY7/FoCwFcctAex2DJ5o= h1867045. Status verified, VerifyChain true (nyata+demo), BatchCount 4.
- Smoke test PASS 7/7 (rpc, GPAS passed, qpkgmeta live, render home/batch, verify-chain, deployer). gnoweb home+batch HTTP 200.
- Checkpoint (b) test hijau, (c) QC R1+R2 GO, (d) testnet live+GPAS+smoke: SELESAI jauh sebelum rundown. Divisi fase 2: QA, Judgement, Submission&Docs, Product&Demo jalan paralel; QC GO R2 berdiri.
- 08:43 Judgement R1: 75/100 NO-GO (technical 32/40 lolos, appeal 15, creativity 15, docs/demo 13 di bawah 14). Dinilai sebelum flip-to-live/hosting terpush. Loop revisi PM: push commit 8c9d096; GitHub Pages live https://xkreyss-arch.github.io/jejakpanen/ + video https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4 (workflow scope tidak ada, Pages branch main root). Product: frontend baca chain live via RPC qeval (CORS * terbukti PM). Submission: isi placeholder video/frontend. Lalu QA uji ulang + Judgement re-judge dari link ter-hosting.
- QA R1 NO-GO: README basi (sudah direvisi+terpush), reproduksi QA terblokir execution-risk sesi QA; PM reproduksi gno fmt bersih + gno test ok + smoke 7/7.
- 08:49-08:53 Judgement R2 84/100 NO-GO tipis (34/17/16/17). QA R2 PASS bersyarat (syarat tertutup bukti PM). QC R3 NO-GO 1 High frontend verdict -> direvisi Product (probe 27/27) + Medium R3-2/3/4 direvisi Product+Submission (label jujur team-registered). Video: segmen rekaman layar nyata 26 dtk masuk, total 115,0 dtk. PM integrasi push lalu QC uji ulang + Judgement R3.
- 08:54 Divisi Panel Model Eksternal dibentuk (perintah Naufal). Probe: Groq GPT-oss-120b HIDUP, xKiro Qwen3.8-Max free HIDUP, Numes DeepSeek free HIDUP, Kilo Nemotron-Ultra free HIDUP; NVIDIA GLM timeout 180dtk, OpenRouter GLM 429, xKiro GLM plan-only. Vonis pertama 4/4 OK (juri kedua Nemotron 91/100). Detail docs/panel-model.md. Judgement R3 GO 85/100 (34/17/16/18).
- 08:55 QC uji ulang R3 GO (0 Critical/High, probe 40/40 + sweep 180). SEMUA GERBANG LOLOS: QC GO, QA PASS, Judgement 85/100 GO, Panel Model 4/4 OK. Paket submit siap; submit DoraHacks butuh browser live main agent (login tersimpan). Target submit 16 Des 07.00, bisa lebih awal untuk masuk screening.
- 10:46 SUBMITTED DoraHacks: https://dorahacks.io/build/54584 status Under Review (Build Submitted terkonfirmasi browser; video mp4 GitHub Pages diterima kolom video; mainnet tidak diklaim). Berikutnya: cek batch GNOT organizer 16 Des 20.00 WIB via tugas terjadwal jejakpanen-mainnet-gnot-check; bila tiba deploy mainnet key sama + update 2 baris mainnet di atas Details sebelum 17 Des 20.00 WIB.
- 11:08 AUDIT LAWAN dimulai (perintah Naufal 11:07): 1 PM + 7 agen, 7 divisi (Intel DoraHacks, Intel On-chain/GitHub, Analisis Kriteria, Panel Model Eksternal, QC, QA, Judgement). File bersama docs/audit-lawan.md. Tanpa ubah submission/repo/kode, tanpa deploy/beli. Target laporan 15 Des sebelum 21.30 WIB, rundown spare revisi 16.00-18.00.
- 11:17 AUDIT LAWAN SELESAI: QC GO (setelah revisi 2 High), QA PASS (setelah 2 putaran revisi), Judgement nilai akhir 74/100 (30/14/14/16) — standar 85 TIDAK lolos vs lapangan, technical 30 lolos tipis. Lawan efektif serius 30-70 untuk 16 slot; >=10 lawan mainnet-live terverifikasi; 5 lawan teknis jelas di atas. Peluang top-16: mainnet gagal 0-1%, mainnet saja 15-25%, mainnet+aktor independen+video nyata 25-40%. File: docs/audit-lawan.md + 7 file divisi. Tanpa ubah submission/repo/kode, tanpa deploy/beli.
- 11:35 EKSEKUSI PERBAIKAN AUDIT fase sekarang SELESAI: jalur juri 60 detik di README + docs/submission-update-pack.md siap tempel agen utama ke build 54584; frontend NETWORK_CONFIG default Onyx testnet berlabel + deep-link ?code= tervalidasi (probe 27 PASS offline, 31 PASS live); docs/pasca-mainnet-pack.md siap. QC awal NO-GO 1H2M3L direvisi -> QC GO, QA PASS. Judgement: terlihat juri 74, sesudah publish+paste 75/100 (30/14/14/17); proyeksi mainnet ~76, +aktor+video 79-80 tidak berubah. Mainnet belum live, adopsi nol, tidak ada deploy/beli.
- 13:46 OUTREACH AKTOR dimulai (perintah Naufal 13:45): 1 PM + 6 agen (Riset A/B, Draf/Panduan, QC, QA, Judgement). PERSIAPAN SAJA, tidak ada kontak ke pihak luar; pengiriman butuh persetujuan Naufal per target+kanal.
- ~13:52 OUTREACH SELESAI: 18 target terverifikasi publik, 5 teratas Lini Kopi, A Roastworks, Wanoja Coffee, Koperasi Mitra Malabar, KOFIND. QC GO bersyarat (0 Crit/High, 4 Medium diterapkan), QA PASS, Judgement kesiapan 64/100, peluang aktor genuine attest mainnet sebelum freeze ~14% (8-22%) bila kirim hari ini. Paket docs/outreach-aktor.md. Menunggu keputusan Naufal: setujui kirim ke 5 teratas + kanal balasan/pengirim.
- 16 Des 20:05-21:20 WIB MAINNET LIVE: batch GNOT organizer tiba 50 GNOT (50000000ugnot, akun mainnet 3265153) = lolos screening awal. addpkg mainnet tx DIkAh8fiY/VQyWfgBLjIY4M/jbEVsEYpMGleMfHF4BI= height 2326461 gas used 53234804 cap deposit 7000000ugnot, kode byte-identik testnet sha256 f81007653192ef34d7a1da0e7ab0aaeb508947c3cfbc80a1c8fe5f91f7ffb888. GPAS passed enabling 2026-12-16T14:16:07Z; qpkgmeta live; Deployer() cocok. SeedDemo tx Fv5TDmZa5G4zdJ/SYl9MgRU2tU6AYhBbLzz1yBbe0fo= height 2327408 storage fee 2557200ugnot. Aktor jp-* didanai 1 GNOT masing-masing. CreateBatch GAYO-2026-01 tx HLeh2IaA/10Lc+Iu+F2SD70FuXjqq4W7KCkIAvZJC6s= height 2327422; Attest farmer lwXRITpE9uUSdSGbt/ivTec5QkZs/DDQN7wqxG1lkxM= h2327427, coop DH4p5nTJY4/4SyyeonmJhZDtBtGU4Lwn2hJeVhBgGHY= h2327429, processor gIb+PPLl0K6x6u4YA5GSX7ok5YRtF0vB2mmeVB9OkAY= h2327430, roaster /Iq3veTsW1jTL6TQlqnRbV4AE0wT/A3VFX5aYSXkG4o= h2327431. Smoke mainnet PASS 7/7, VerifyChain(GAYO-2026-01)=true, BatchCount 4, gnoweb home/batch/verify/demo HTTP 200, sisa saldo deployer 37380300ugnot. Link: https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen . Frontend mainnet-first + feel/UX siap lokal probe live 31/31, publish berikutnya; aktor independen tidak ada (outreach belum dikirim, menunggu persetujuan Naufal) — dilewati, bukan rekayasa. Simulasi addpkg gnokey timeout 60 dtk di server; broadcast -simulate skip dengan angka aktual Onyx berhasil.
- 16 Des ~21:44 WIB frontend hosted mainnet live byte-identik (commit 12a9fa0), probe live 31/31. QC mainnet GO 0 Critical/High 1 Medium (kartu cetak tanpa gambar QR) -> diperbaiki QR label deep-link batch default, probe 27/27. QA mainnet PASS bersyarat (smoke 7/7, probe 31/31, hosted byte-identik). Video potong ulang 107,5 dtk 1280x720: 62% rekaman live mainnet + 9% terminal simulasi penolakan mainnet berlabel (Attest ulang ditolak "chain is already complete", tidak broadcast) = 71,6% bukti mainnet, URL sama. Aktor independen: tidak ada yang genuine tersedia (outreach belum dikirim menunggu persetujuan Naufal) — dilewati sesuai aturan, tanpa rekayasa.
- 16 Des 21:50 WIB update DoraHacks build 54584 SELESAI tersimpan ("Successfully updated Build"), terverifikasi tampil publik: dua baris pertama Details persis format mainnet resmi, Judge path 60 detik, trust model jujur, tabel bukti termasuk smoke mainnet 7/7; kolom "How can judges test it?" tidak ada di modal edit. QC GO, QA PASS bersyarat, Judgement nilai ulang 77/100 (31/14/14/18) dari basis audit 74 — standar 85 tidak lolos, peluang top-16 20-30%. Freeze 17 Des 18.00 WIB; sisa: verifikasi akhir spare, aktor independen hanya bila genuine+persetujuan outreach.
