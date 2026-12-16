# Audit Lawan Gnome Tavern — JejakPanen (15 Des 2026)

Perintah Naufal 15 Des 2026 11:07 WIB: audit lawan mendalam dan adu JejakPanen sebelum update mainnet.
PM bertanggung jawab ke Naufal. Audit ini TIDAK mengubah submission/repo/kode, TIDAK deploy mainnet, TIDAK membeli GNOT.

## Struktur tim audit (1 PM + 7 agen, 7 divisi berlead)
1. Intel DoraHacks — daftar build publik, kategori, status mainnet/testnet terlihat. File: docs/audit-intel-dorahacks.md
2. Intel On-chain/GitHub — verifikasi deployment/repo/test lawan terkuat. File: docs/audit-intel-onchain.md
3. Analisis Kriteria — adu 40/20/20/20 vs terkuat & median, daftar perbaikan. File: docs/audit-analisis-kriteria.md
4. Panel Model Eksternal — kritik independen model hidup. File: docs/audit-panel-eksternal.md
5. QC — verifikasi klaim & sumber tiap angka (setelah draf PM).
6. QA — konsistensi & reproduksi hitungan (setelah draf PM).
7. Judgement — vonis akhir standar 85/technical 30+, peluang top-16 & juara 1-2 (setelah QC/QA).

## Rundown (spare revisi eksplisit)
- 11:08-13:00 pengumpulan data paralel (4 divisi).
- 13:00-14:00 PM sintesis draf audit.
- 14:00-15:00 QC + QA memeriksa draf; temuan -> revisi PM.
- 15:00-16:00 Judgement vonis berbukti.
- 16:00-18:00 SPARE REVISI: loop perbaikan laporan / pendalaman bukti yang kurang.
- 18:00-19:30 finalisasi + cek ulang angka.
- Target laporan PM selesai 15 Des sebelum 21.30 WIB. Spare hanya untuk revisi temuan QC/QA/Judgement, bukan scope baru.

## Fakta dasar JejakPanen
- Submission https://dorahacks.io/build/54584 Under Review.
- Realm Onyx live, GPAS lolos: gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
- Repo https://github.com/xkreyss-arch/jejakpanen ; frontend https://xkreyss-arch.github.io/jejakpanen/ ; video 115 dtk.
- Judgement internal 85/100 (34/17/16/18), QC GO, QA PASS, panel eksternal 4/4 OK.
- Deadline final 18 Des 08.00 WIB; batch GNOT organizer dicek 16 Des 20.00 WIB (tugas terjadwal terpisah).

## Hasil audit
(diisi PM setelah divisi melapor dan QC/QA/Judgement selesai)

## Sintesis PM (draf, menunggu QC/QA/Judgement)

### Lapangan & lawan efektif
- Resmi (~11 Des): 512 builds, 706 hackers; DeFi 31% (~159), Games 25% (~128), Dev Tools 19% (~97), Governance 7% (~36), Social 6% (~31); 99% ber-video. Daftar per-build DoraHacks tidak terenumerasi dari luar (WAF 405; site: search 0 hasil) — tidak diketahui, skor lawan tidak dibuka dan tidak dikarang.
- Sampel GitHub: 222 repo unik (215 owner) dari 3 query + >=10 repo kuat di luar query = lantai repo publik >=232. Sampel: link Onyx 92%, video eksplisit 42%, link mainnet baru 6% (15 Des pagi), eksplisit belum deploy 8%, update >=10 Des hanya 28%.
- Funnel nyata: 512 -> lolos screening awal + GPAS -> deploy mainnet live sebelum 18 Des 08.00 WIB (mainnet wajib sejak 11 Des; juri menilai mainnet sebagai versi final) -> 16 slot. JejakPanen masuk jendela batch GNOT 2 (lolos per 16 Des 08.00 WIB, terkirim <=16 Des 20.00 WIB).
- Estimasi pesaing efektif (triangulasi funnel + ekstrapolasi sampel terdiskon bias + lantai terverifikasi): eligible mainnet 40-120; serius berebut 16 slot 30-70; tier atas 25-45. Bukan 512/16 mentah.
- Duplikasi tema: escrow 25%, bounty/quest 20%, tavern board/tab 13%, arisan 8 repo. Kopi hanya 1 repo lain (lelang kopi); tidak ada pesaing langsung provenance kopi/supply-chain/petani ditemukan (terdekat Sealbook, Proofloom, Sinopia — provenance generik/software/NFT). Ceruk Social kecil dan kosong, tapi TIDAK ada kuota kategori.

### Lawan terkuat (bukti di file divisi)
Jelas di atas JejakPanen: Realm Tap (BTC light client SPV + swap, >=100 commit, 7/11 invoice terbayar, mainnet link 404 saat dicek), Earmarked (treasury, 48 test klaim README, 8 realm, MCP), Behalf (agent grant A2A/x402, >=100 commit), Uhodl (locked savings, mutation testing, Proof-of-HODL cross-realm), Raris (GnoSwap limit order + riset). Di atas tapi rapuh bukti: Proofloom, Sinopia. Setara: Sealbook, TabTally, Guardrail, TavernBoard, Cellar & Cask, Sealed Ballot. Pola tier atas: mainnet aktivitas nyata, frontend di luar gnoweb, adopsi antar-realm, jalur demo khusus juri. Adopsi organik lemah di semua pihak (0 star repo dicek).

### Adu kriteria 40/20/20/20
| Kriteria | vs terkuat | vs median | Nilai ulang PM |
|---|---|---|---|
| Technical 40 | KALAH (kedalaman protokol/test lawan) | MENANG jelas | 32/40 |
| Appeal 20 | IMBANG (menang cerita, kalah bukti pakai) | MENANG | 16/20 |
| Creativity 20 | KALAH (provenance pola klasik; pembeda eksekusi/lokal) | MENANG tipis | 15/20 |
| Docs/demo 20 | KALAH tipis (video 26/115 dtk rekaman nyata) | MENANG | 17/20 |
| Total | | | 80/100 |

Nilai ulang jujur 80/100 (technical 32 lolos gerbang >=30; total di bawah standar internal 85). Internal 85 adalah gerbang submit, bukan prediksi peringkat. Panel eksternal menilai terhadap lapangan lebih keras: Groq 66 (5-12%), Qwen 69 (10-15%), Nemotron 70 (15-25%; turun dari 91 tanpa konteks lapangan), DeepSeek 74 (15-30%); rata-rata 69,8. Appeal terlemah seragam (12-14), Docs/demo terkuat (15-18). Proyeksi dengan perbaikan teratas: 83-86.

### 5 perbaikan teratas sebelum 17 Des 20.00 WIB
1. Deploy mainnet saat GNOT tiba 16 Des 20.00 (key sama, kode sama, SeedDemo+smoke, 2 baris mainnet teratas Details, README/frontend dialihkan). Dampak eligibilitas biner + T+1 D+1. Usaha 1-2 jam. Risiko path permanen/salah tunjuk testnet.
2. Satu aktor non-tim berkunci sendiri attest batch nyata end-to-end (konsensus 4/4 panel; self-attestation = alasan tolak terkuat). A+1-2. Usaha 2-4 jam. Bila tak genuine, lewati.
3. Video potong ulang mayoritas rekaman layar nyata mainnet + satu penolakan negatif, URL sama. D+1-2. Usaha 2-3 jam sesudah #1.
4. Jalur juri 60 detik di depan submission/README: verify 1-2-3, tabel bukti test, diagram, trust model dinyatakan duluan. D+1. Usaha 1-2 jam.
5. Frontend mainnet-first: deep-link ?code=, QR label, fallback testnet berlabel; probe ulang + cek CORS RPC mainnet. A+1. Usaha 2-4 jam.

### Tidak boleh diubah
Kode realm/format hash/urutan aktor/prefix DEMO-/penolakan koin (beku menjelang mainnet permanen); jangan tambah escrow/stake sekarang; jangan ganti key deployer; jangan klaim mainnet/adopsi sebelum live; jangan submission baru untuk perbaikan kecil; jangan ganti URL yang sudah di submission.

### Peluang (draf PM, vonis final Judgement)
Top-16: panel 5-30% (median ~15%); PM draf 10-25% bila mainnet live tepat waktu, naik ke 20-35% bila aktor independen + video nyata ikut masuk; mendekati 0 bila mainnet gagal (tidak eligible). Juara 1-2: <1-2% (lawan protokol jauh di atas di 60% bobot Technical+Creativity).

## File divisi
- docs/audit-intel-dorahacks.md (301 baris)
- docs/audit-intel-onchain.md
- docs/audit-analisis-kriteria.md
- docs/audit-panel-eksternal.md

## Revisi PM putaran 1 (menjawab QC NO-GO 2 High + QA FAIL + Judgement)

Koreksi berikut MENGGANTIKAN bagian sintesis draf di atas yang bertentangan:

### H1/QA-1 Lawan terkuat: dua himpunan parsial, bukan satu daftar
Dua divisi intel menemukan himpunan berbeda dan keduanya parsial (512 build tidak terenumerasi):
- Himpunan A (Intel On-chain, kedalaman teknis, dominan testnet): 5 jelas di atas JejakPanen — Realm Tap, Earmarked, Behalf, Uhodl, Raris. Dari 5 ini, mainnet terverifikasi hanya Raris (raris/v2 HTTP 200 menurut Intel DoraHacks; konflik dengan label "klaim sepihak" on-chain diselesaikan: bukti HTTP 200 intel menang, status Raris = mainnet-live). Realm Tap link mainnet 404 saat dicek; Earmarked/Behalf/Uhodl mainnet belum terverifikasi.
- Himpunan B (Intel DoraHacks, mainnet-live HTTP 200 terverifikasi 15 Des): Taproom (6 star), Undercroft, Admit One, Lamplighter, Hisaab, Keel, Crier, Dead Man's Switch, Dragonhearth, Raris — lantai >=10 lawan sudah melewati gerbang mainnet yang JejakPanen belum lewati. Link bukti per proyek ada di docs/audit-intel-dorahacks.md; link himpunan A di docs/audit-intel-onchain.md.
- Konflik Behalf (update 1 vs 14 Des antar-divisi) ditandai belum terselesaikan; tidak material untuk vonis.
- Koreksi adopsi: bukan "0 star semua"; Taproom 6 star, TavernLedger 5 star, mayoritas repo dicek 0 star. Adopsi organik tetap lemah di semua pihak.
- Uhodl "47 test" adalah angka brief, BELUM terverifikasi; terverifikasi 29+3 test (posting lama) + commit mutation testing 12 Des.
- Label setara dikembalikan ke pengelompokan on-chain persis (Sinopia setara-di atas rapuh; Guardrail/Cellar setara dengan bukti video/adopsi tipis).
- Sisa kategori: 12% (~61 build) di luar 5 kategori teratas.

### H2/QA-2/4 Peluang: vonis final milik Judgement
Angka peluang draf PM (10-25%, uplift 20-35%, juara <1-2%) DICABUT sebagai tanpa turunan. Vonis Judgement (docs/audit-judgement.md) yang berlaku:
- Nilai akhir Judgement 74/100 (30/14/14/16) kondisi sekarang. Standar total 85 TIDAK LOLOS (kurang 11; skenario terbaik 79-80). Gerbang technical 30 LOLOS TIPIS tepat di garis (panel rata-rata technical 27,8 — bisa gagal di mata juri sekeras panel; mainnet live menaikkan ke ~31).
- Peluang top-16 / juara 1-2: (a) mainnet gagal 0-1% / 0-0,5%; (b) mainnet live saja (~76) 15-25% / 0,5-2%; (c) mainnet + aktor independen genuine + video rekaman nyata (~79-80) 25-40% / 1-3%.
- Panel eksternal audit (66-74, rata-rata 69,8, peluang 5-30%, median titik tengah ~16%) berbeda dari panel pra-submit 4/4 OK (tanpa konteks lapangan) — dua panel berbeda, jangan dicampur.
- Rentang lawan efektif 40-120/30-70/25-45 adalah penilaian triangulasi, bukan derivasi; ujung rentang tidak berlaku serentak (tier atas subset serius subset eligible); basis 512 adalah angka ~11 Des, final diestimasi 550-700.

### QA-3 Proyeksi nilai
Proyeksi 83-86 draf DICABUT (tidak klop jumlah dampak nominal). Proyeksi Judgement: mainnet saja ~76; skenario terbaik ~79-80. Dampak per perbaikan tumpang-tindih (satu cacat dihukum beberapa kriteria), tidak dijumlahkan linear.

### QA-6 Jadwal perbaikan (urutan kerja, bukan urutan daftar)
Total usaha 8-15 jam-orang, muat sebelum 17 Des 20.00 WIB. Rantai kritis pasca-GNOT (16 Des 20.00): #1 deploy mainnet -> #5 frontend mainnet-first -> #3 video rekaman frontend mainnet (5-9 jam). #2 aktor independen attest harus di MAINNET (bukan hanya testnet) agar dihitung juri. #4 jalur juri bisa dikerjakan sebelum GNOT tiba. Freeze: 17 Des 18.00 berhenti ubah apa pun, 18.00-20.00 spare revisi/verifikasi akhir. Cabang bila batch GNOT tidak tiba: jangan beli GNOT tanpa perintah Naufal; siapkan laporan bukti + opsi biaya/risiko; peluang tanpa mainnet 0-1%.

### Status gerbang audit
QC putaran 1 NO-GO (2 High), QA putaran 1 FAIL — keduanya dijawab revisi ini; QC/QA periksa ulang diff. Judgement vonis final di atas.

### Revisi PM putaran 2 (menjawab QA re-check FAIL tipis)
- Kalimat payung: angka "Uhodl 47 test" di file divisi mana pun (termasuk audit-analisis-kriteria.md dan audit-judgement.md) adalah angka brief BELUM terverifikasi; yang terverifikasi 29+3 test + commit mutation testing 12 Des. Vonis Judgement tidak berubah karenanya.
- Panel DeepSeek: berhasil pada percobaan ke-3 dengan prompt versi ringkas isi sama (2x output kosong + 429 sebelumnya) — prompt tidak identik persis dengan model lain.
- Label Guardrail/Cellar & Cask dikembalikan ke pengelompokan on-chain: setara-di bawah JejakPanen (bukti video/adopsi tipis).
- Label kelompok klaim: [FAKTA] angka resmi organizer, status live HTTP, isi repo; [ESTIMASI] lawan efektif, peluang, nilai; [TIDAK DIKETAHUI] daftar per-build DoraHacks, skor lawan, tingkat lolos screening.
- Fakta dasar "panel eksternal 4/4 OK" = panel pra-submit tanpa konteks lapangan; panel audit terpisah memberi 66-74.
