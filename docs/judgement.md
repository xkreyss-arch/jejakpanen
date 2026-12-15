# JejakPanen — Judgement (JUDGE-1, independen)

Gerbang: total ≥85/100 rubrik resmi (technical 40, user appeal 20, creativity 20,
docs/demo 20); technical ≥30/40 (target 32–34); dimensi lain ≥14/20. Di bawah itu NO-GO.
JUDGE-1 tidak ikut membangun. Skor di bawah berbasis bukti artefak, bukan niat.

---

## Putaran 0 — 15 Des 2026 ~08:12 WIB (baseline, SEBELUM artefak)

### Bukti artefak saat dinilai
`find` di workspace: hanya `INTERFACE.md` + `STATUS.md`. Direktori `realm/ web/ assets/
video/ ops/ docs/` semuanya kosong. Belum ada kode, test, README, frontend, video, deploy.
Skor putaran ini = **skor sementara kesiapan desain, BUKAN skor final.**

### 1) Bar pembanding di field ini

Field: 512 builds / 706 hacker, hanya 16 pemenang upfront ($2.000/$1.000/14×$500).
Proyek kuat yang sudah terlihat: Bitcoin light client, atomic swap, agent spending
control, treasury, Google sign-in on-chain, x402 metering, prediction market.
Artinya: juri membandingkan JejakPanen dengan proyek yang punya kriptografi/state
machine finansial nyata, bukan dengan proyek CRUD rata-rata. Kategori jenuh
(DeFi 31%, Games 25%, DevTools 19%); Social/consumer hanya ~6% — JejakPanen langka
di kategori, itu modal creativity/appeal, tapi kelangkaan saja tidak membayar technical.

**Seperti apa proyek total 85 di field ini:**
- Technical ~32–34: live di chain (testnet minimal, mainnet bonus), bisa dicoba juri
  sendiri dalam <2 menit tanpa setup; test suite nyata yang menguji jalur gagal
  (bukan hanya happy path); satu mekanisme teknis yang tidak trivial dan dijelaskan
  kenapa harus on-chain / kenapa Gno.land (Render publik, permanensi, crossing
  function, namespace); tidak ada backdoor tak dilabeli; kode bersih fmt/lint.
- User appeal ~16–18: masalah nyata yang dipahami dalam 10 detik, pengguna jelas
  (siapa membayar/memakai), demo end-to-end mulus, UI tidak terlihat placeholder.
- Creativity ~15–17: sudut yang belum jenuh di field + cerita spesifik yang tidak
  bisa ditiru proyek generik (lokal, data nyata, mekanisme baru) — bukan sekadar
  "supply chain di blockchain" yang sudah jadi klise hackathon global.
- Docs/demo ~16–18: README juri (masalah → demo live → cara verifikasi sendiri →
  arsitektur → batas jujur), video ≤2–3 menit yang menunjukkan produk bekerja
  (bukan slide), semua link hidup saat dinilai.

**Technical 30+ secara spesifik** menuntut bukti, bukan desain: (a) realm ter-deploy
dan smoke-tested di Onyx dengan transaksi nyata dari ≥2 aktor berbeda; (b) test
adversarial hijau: aktor salah ditolak, duplikat ditolak, urutan stage tidak bisa
diskip/di-ulang, recall irreversibel, koin terlampir ditolak, cap input, tamper
terdeteksi VerifyChain; (c) verifikasi pihak ketiga tanpa wallet (Render verify
menampilkan recomputed hash per langkah, bukan sekadar klaim "valid"); (d) tidak
ada jalur admin yang bisa menulis ulang sejarah — SeedDemo privileged adalah titik
paling rawan dibaca juri sebagai backdoor; label DEMO + prefix `DEMO-` reserved +
sekali-jalan + hanya deployer adalah mitigasi yang benar, dan harus dijelaskan
terbuka di README, bukan disembunyikan.

**Defect khas yang membunuh skor di hackathon seperti ini:**
1. Tidak bisa dicoba juri: link mati, deploy tidak ada, demo butuh setup lokal.
   Ini pembunuh nomor satu — technical dan appeal jatuh bersamaan.
2. Klaim melebihi bukti (mainnet/escrow/pengguna nyata padahal testnet/demo).
   Juri menghukum ketidakjujuran lebih keras daripada keterbatasan yang diakui.
3. Data demo menyamar sebagai data nyata.
4. README generik hasil AI tanpa arsitektur, tanpa cara verifikasi, tanpa batas.
5. Video panjang berisi slide/pitch tanpa produk bekerja; atau tidak ada video.
6. Kode tanpa test jalur gagal; happy-path-only.
7. Tidak menjawab "kenapa on-chain, kenapa Gno" — terlihat seperti database
   yang dipaksakan ke chain.
8. UI placeholder / frontend terputus dari realm (mock data yang tidak diakui).
9. Scope melebar (escrow, marketplace, token) sampai tidak ada yang selesai.
   JejakPanen sudah benar menolak escrow — jangan tergoda menambahkannya.
10. Keamanan longgar: mutator tanpa cek caller, sejarah bisa diedit admin.

### 2) Penilaian artefak saat ini (sementara)

| Dimensi | Skor sementara | Alasan berbasis bukti |
|---|---|---|
| Technical /40 | **14** | Desain interface kuat: hash-chain dengan genesis+attestation formula eksplisit, VerifyChain publik, crossing + IsUserCall, tolak koin, cap input, anti-duplikat, recall irreversibel, SeedDemo dilabeli. Tapi nol baris kode, nol test, nol deploy. Desain CRUD+hash-chain juga secara inheren lebih ringan daripada light client/atomic swap — plafon technical desain ini ~30–33 walau dieksekusi sempurna, bukan 36+. |
| User appeal /20 | **8** | Masalah nyata dan spesifik (provenance kopi Indonesia, pembeli/roaster ingin bukti asal), pengguna terbayang. Tapi belum ada frontend, belum ada alur scan→verified yang bisa dirasakan, belum ada bukti pengguna/region nyata. |
| Creativity /20 | **12** | Kategori Social/consumer langka (6%) + cerita lokal Indonesia yang tidak dimiliki 512 proyek lain. Ditahan oleh fakta bahwa "provenance supply-chain on-chain" sebagai ide generik adalah klise; nilai kreatif harus datang dari eksekusi spesifik (region, aktor, QR di kemasan, verifikasi tanpa wallet), yang belum ada. |
| Docs/demo /20 | **3** | INTERFACE.md rapi, tapi itu dokumen internal, bukan README juri. Tidak ada README, video, link live, thumbnail. |
| **Total** | **37/100** | Skor kesiapan desain. Bukan vonis atas produk akhir. |

**Plafon proyeksi bila INTERFACE dieksekusi penuh** (realm+test adversarial hijau,
deploy Onyx live + SeedDemo, frontend+QR nyata, README juri, video ≤2 menit):
technical 30–33, appeal 15–17, creativity 14–16, docs/demo 16–18 → **total 75–84**.
Peringatan keras: eksekusi sempurna atas desain saat ini **belum tentu mencapai 85**.
Yang menembus 85 adalah pembeda yang terlihat juri dalam 2 menit pertama:
verifikasi tanpa wallet yang benar-benar bisa dicoba (scan QR → timeline →
hash cocok), data demo kaya dan spesifik-region, test adversarial yang dipamerkan,
dan kejujuran batas yang rapi. Tanpa itu, proyek ini mendarat di zona "bagus tapi
bukan 16 besar".

**Defect konkret terurut dampak (saat ini):**
1. Nol artefak yang bisa dicoba juri (kode/test/deploy/frontend/video belum ada).
2. Plafon technical desain ~30–33: tidak ada mekanisme teknis pembeda selain
   hash-chain; VerifyChain + Render verify per-langkah adalah satu-satunya
   pengungkit technical yang murah — wajib dibuat menonjol, bukan pelengkap.
3. SeedDemo privileged rawan dibaca backdoor bila tidak dijelaskan terbuka.
4. Creativity bergantung penuh pada eksekusi cerita lokal; ide mentahnya generik.
5. Docs/demo kosong total; ini dimensi yang paling lama dikejar bila ditunda
   (video tidak bisa dibuat dalam 1 jam terakhir dengan kualitas layak).

**Dimensi terlemah:** docs/demo (3/20) saat ini — tapi itu karena belum mulai.
Terlemah **struktural** (plafon terendah relatif gerbang) adalah technical:
gerbang 30/40 berada tepat di plafon desain, jadi satu kegagalan deploy/test
langsung NO-GO walau total cukup.

**Perbaikan terarah paling murah (dampak skor per jam terbesar):**
Deploy Onyx live + SeedDemo + halaman verify Render yang menampilkan recomputed
hash per langkah + QR/link verifikasi yang bisa dibuka juri tanpa wallet.
Satu paket ini mengangkat technical (bukti live), appeal (bisa dicoba), dan
docs/demo (link nyata untuk README/video) sekaligus. Paralel sejak sekarang,
tanpa menunggu kode: naskah video ≤2 menit + kerangka README juri, supaya
docs/demo tidak jadi bottleneck di 19.00–21.00.

### 3) Vonis putaran 0

**NO-GO (sementara, 37/100)** — wajar di menit ke-2 sprint; ini baseline, bukan
vonis akhir. Re-judge wajib setelah artefak nyata ada (target Judgement r1
19.00–21.00 sesuai rundown). Gerbang tetap: ≥85 total, technical ≥30, lain ≥14.

---

## Putaran 0.1 — 15 Des 2026 ~08:14 WIB (artefak pertama, bukti diperiksa sendiri)

Aturan baru Naufal diterapkan: vonis hanya dari bukti mentah yang diperiksa/
direproduksi JUDGE-1 sendiri; temuan masuk loop revisi (pemilik + uji ulang dari
bukti baru), bukan vonis mentah dua arah.

Bukti baru terverifikasi langsung:
- `README.md` 316 baris: masalah spesifik (Gayo/Toraja/Kintamani), diagram alur
  4 stage, status jujur `TODO-LIVE` ("we do not claim a deployment we have not
  verified"). Link live masih placeholder (baris 210, 263) — diakui terbuka.
- `docs/seed-story.md` 214 baris: 3 batch demo spesifik-region
  (DEMO-GAYO-01/TORAJA-01/BALI-01, proses berbeda), aktor fiktif diakui,
  label DEMO DATA wajib. Ini menaikkan creativity/appeal secara sah.
- `assets/qrgen.py` 427 baris encoder QR vendored; JUDGE-1 menjalankan
  `python3 assets/test_qrgen.py` sendiri → `ALL ROUND-TRIP PASS`.
- Masih kosong: `realm/ web/ video/ ops/`. Inti produk belum ada.

Skor sementara direvisi: technical 14→**15** (komponen QR nyata+teruji, inti
realm masih nol), appeal 8→**10**, creativity 12→**13**, docs/demo 3→**8**
(README kuat; video/link live nol). **Total 37→46/100. Vonis tetap NO-GO
sementara** — bukan vonis akhir; re-judge dari bukti baru tiap putaran.

Temuan loop revisi (pemilik disarankan ke PM):
1. Realm+test belum ada → CORE-BUILDER/CORE-TEST; ini penentu gerbang technical.
2. Link README placeholder → OPS-LEAD setelah deploy; uji ulang: JUDGE-1 buka
   link verify sendiri tanpa wallet.
3. Video belum ada → PROD-VISUAL; naskah dari seed-story sudah siap dipakai.

---

## Putaran 1 — 15 Des 2026 ~08:40 WIB (live Onyx, dinilai dari bukti mentah sendiri)

### Bukti yang diperiksa JUDGE-1 sendiri (bukan klaim PM)
- **gnoweb live via curl**: realm `g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen`
  menampilkan **4 batch**; 3 demo berlabel DEMO DATA verified 4/4, plus batch nyata
  `GAYO-2026-01` (Ateng, Aceh Tengah, 420 kg) verified 4/4 dengan 4 aktor berbeda.
  Halaman `verify/GAYO-2026-01`: **Chain verdict MATCH**, genesis + 4 stage semua
  MATCH, preimage persis ditampilkan untuk di-hash ulang pihak ketiga, batas
  tidak-hash-bound (recall overlay, demo label, height) diakui terbuka.
- **Kode**: realm 1.006 baris, test 1.230 baris / 19 test adversarial bernama
  (wrong-actor/skip/repeat, duplikat+prefix DEMO-, koin terlampir semua mutator,
  non-user-call, tamper 16 mutasi, bidi/markdown injection, cap, checksum aktor).
  JUDGE-1 menjalankan sendiri: `gno test .` → ok; `gno fmt -diff .` → bersih.
  Mutator: IsUserCall + tolak koin + SeedDemo deployer-only sekali + prefix reserved.
- **Video**: `video/jejakpanen-demo.mp4` ffprobe 105,2 dtk, 1280×720 h264+aac,
  caption terbakar. TAPI frame yang diperiksa adalah **ilustrasi slide**, bukan
  rekaman produk live; hash di frame (7b04…9d55 dll) ilustratif, bukan hash nyata.
- **Repo publik** github.com/xkreyss-arch/jejakpanen (API: public, 1 commit 945c9ae).
  Isi HEAD = yang dilihat juri: **README masih menyatakan "deployment pending
  faucet — not live yet"** (baris 12, 244, 321-326) padahal realm sudah live;
  frontend `REALM_ADDR` sudah alamat nyata tapi footer masih tag "pending deploy"
  + "placeholder"; video hanya file di repo, **belum ada link hosting**;
  frontend **belum ter-hosting** (hanya file); dorahacks-pack 13 placeholder.

### Skor putaran 1 (paket apa adanya bila disubmit sekarang)

| Dimensi | Skor | Alasan berbasis bukti |
|---|---|---|
| Technical /40 | **32** | Lolos gerbang 30. Live testnet + GPAS, batch nyata 4 aktor berurutan, VerifyChain+preimage publik tanpa wallet, 19 test adversarial hijau direproduksi, hardening nyata (bidi, checksum, tolak koin). Ditahan: mekanisme inti tetap registry+hash-chain (lebih ringan dari light-client/atomic-swap di field 512), belum mainnet, frontend tidak membaca chain (hanya pembangun link), DocHash menunjuk dokumen off-chain yang tidak ter-hosting sehingga tak bisa dicek juri. |
| User appeal /20 | **15** | Masalah paham <10 detik, verifikasi tanpa wallet benar-benar bisa dicoba <2 menit, cerita 3 region spesifik, frontend berstruktur bagus. Ditahan: tidak ada URL frontend ter-hosting untuk diklik juri, README menyuruh juri percaya produk BELUM live, belum ada pengguna/partner nyata (aktor batch nyata = kunci tim), jalur onboarding petani/koperasi (gnokey) belum terasa mudah. |
| Creativity /20 | **15** | Kategori Social/consumer langka (~6%) + spesifik Indonesia (Gayo/Toraja/Kintamani, proses berbeda) + passport/QR + recall permanen + transparansi preimage. Ditahan: ide mentah "provenance supply-chain on-chain" generik; belum ada mekanisme yang hanya bisa ada di proyek ini. |
| Docs/demo /20 | **13** | **Di bawah gerbang 14.** README 385 baris isinya kuat dan jujur, thumbnail bagus, video 105 dtk ber-caption. Tapi README secara faktual basi ("not live yet") tepat di kalimat pertama yang dibaca juri, TODO-LIVE video/frontend, video slide ilustrasi bukan produk live, tidak ada link video/frontend ter-hosting, 13 placeholder paket submit. Juri menilai paket, bukan niat. |
| **Total** | **75/100** | **NO-GO terhadap gerbang 85** (dan docs/demo <14). Ini bukan vonis produk jelek — produknya live dan terbukti; paket presentasinya yang belum menjual bukti itu. Plafon putaran 0 (75–84) terbukti akurat: eksekusi inti mencapai batas atas proyeksi, sisa jarak ke 85 ada di presentasi + satu pembeda teknis. |

### Defect konkret terurut dampak
1. **README menyatakan belum live padahal live** — pembunuh klik pertama juri;
   menekan docs/demo + appeal sekaligus. Perbaikan menit-an, dampak terbesar.
2. **Tidak ada URL yang bisa diklik juri untuk frontend & video** (file di repo
   saja; 13 placeholder dorahacks-pack). Juri tidak membuka file lokal.
3. **Video slide ilustrasi, bukan produk live** — hash ilustratif; juri yang
   membandingkan dengan gnoweb akan melihat ketidaksesuaian.
4. **Frontend tidak membaca chain** — verify-by-code hanya membangun link;
   tidak ada bukti live di halaman produk sendiri.
5. **Belum mainnet** (menunggu GNOT organizer — di luar kendali tim; jangan
   diklaim), DocHash off-chain tak terverifikasi juri, belum ada partner nyata.
6. SeedDemo privileged tetap titik tanya juri — sudah dimitigasi label/prefix/
   sekali-jalan dan dijelaskan; pertahankan keterbukaan itu di README final.

### 3 perbaikan prioritas (tercepat menaikkan skor, proyeksi jujur)
1. **Flip-to-live + hosting + push** (pemilik SUB-WRITER/PROD-LEAD/SUB-LEAD):
   README status LIVE + link verify GAYO-2026-01 di atas lipatan, hapus tag
   placeholder frontend, host frontend (GitHub Pages) + upload video berlink
   publik, isi dorahacks-pack, push. Proyeksi: docs 13→17, appeal 15→16. **+5**
2. **Video re-cut produk nyata** (PROD-VISUAL): rekam/screenshot gnoweb live
   (home 4 batch → batch GAYO-2026-01 → verify MATCH + preimage), hash nyata,
   tetap ≤2 menit ber-caption. Proyeksi: docs 17→18, appeal 16→17. **+2**
3. **Satu pembeda teknis yang terlihat** (PROD-LEAD/CORE): frontend membaca
   chain live via RPC (tampilkan status + VerifyChain hasil query nyata di
   halaman, tanpa wallet) ATAU halaman "try to break it" berisi perintah
   gnokey siap-tempel untuk juri mencoba attest salah-aktor dan ditolak.
   Proyeksi: technical 32→34, creativity 15→16. **+3**

Proyeksi setelah ketiganya: 34+17+16+18 = **85 — tepat di gerbang, tanpa margin.**
Mainnet (bila GNOT tiba) memberi margin technical +1–2. Tanpa perbaikan 1,
skor tetap ~75 berapa pun bagus produknya. Re-judge wajib dari bukti baru
(link ter-hosting dibuka JUDGE-1 sendiri) sebelum vonis GO.

---

## Putaran 2 — 15 Des 2026 ~08:48 WIB (re-judge setelah loop revisi, commit e70b0b8)

### Bukti yang dibuka JUDGE-1 sendiri putaran ini
- **Frontend ter-hosting** https://xkreyss-arch.github.io/jejakpanen/ — dibuka
  langsung, crawl <1 menit: halaman lengkap (hero, 3 region, trust & limits,
  FAQ), seksi "Verify by code — live on-chain, right here" menyatakan browser
  memanggil RPC Onyx `abci_query`/`vm/qeval` untuk `VerifyChain`+`GetBatch`
  tanpa wallet, dan jujur bila RPC tak terjangkau. Kode `index.html` dibaca
  polos: `qeval()` ke `rpc.onyx.testnets.gno.land:443/abci_query`, parsing
  bool/string/GetBatch berjangkar ekor (status/custody/nextStage/headHash),
  state loading/MATCH/MISMATCH/not-found/RPC-down terpisah dan tidak mengarang
  vonis, auto-run `verifyCode("GAYO-2026-01")` saat halaman dibuka, tampil
  status + head hash. Batas bukti: fetch teks tidak mengeksekusi JS, jadi
  MATCH di frontend tidak teramati langsung oleh JUDGE-1; yang teramati =
  halaman ter-hosting + kode jalur RPC-nya + vonis chain yang sama di gnoweb.
- **gnoweb live**: home realm menampilkan 4 batch (3 DEMO berlabel verified
  4/4 + `GAYO-2026-01` verified 4/4). `verify/GAYO-2026-01`: **Chain verdict
  MATCH**, genesis + 4 stage MATCH, head hash
  `d0ff81ccba107719308bfc8215454ab099c9c3935d612e7aa2adb385a0163315`,
  4 aktor berbeda, preimage persis ditampilkan. `verify/DEMO-GAYO-01` juga
  MATCH, head `715da2db…6476`, doc hash `6fe0ae13…e0385`.
- **README** (teks lokal commit e70b0b8, dibaca polos): baris 5 link mencolok
  Live frontend · Demo video · Live realm; status **LIVE on Onyx, GPAS
  passed**; mainnet dinyatakan belum live apa adanya. Catatan: halaman
  GitHub yang ter-fetch JUDGE-1 masih cache crawl 01:32 UTC (commit 945c9ae,
  README lama "not live yet") — cache fetch, bukan bukti repo; Pages yang
  melayani frontend+video baru membuktikan push sudah terjadi. PM wajib
  memastikan tampilan GitHub segar sebelum submit, karena juri membaca repo.
- **Video publik** https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4
  — fetch mengembalikan HTTP 200 (tanpa teks terekstrak, wajar untuk mp4).
  Frame regenerasi diperiksa visual: frame-03 doc hash `6fe0ae13…e0385`
  persis hash on-chain DEMO-GAYO-01; frame-07 hash tahap
  `551b…6605 / 4e2c…c7db / e681…66fe / 715d…6476` persis hash gnoweb;
  frame-06 QR nyata (target verify DEMO-GAYO-01 menurut SCRIPT.md);
  frame-08 recall dilabeli "EXAMPLE BATCH (illustration)". Tetap ilustrasi
  animasi, **bukan rekaman layar produk live**.
- **dorahacks-pack**: placeholder tersisa hanya mainnet (4 kemunculan) —
  sesuai klaim. Tapi ada sisa basi: §8 masih menyebut frontend "only a link
  builder" (sudah salah sejak RPC live), §11 masih menyebut commit 8c9d096
  dan checklist repo belum tercentang. Internal, tapi teks §8 adalah teks
  paste ke form — jangan paste kalimat yang meremehkan produk sendiri.

### Skor putaran 2

| Dimensi | R1 → R2 | Alasan berbasis bukti |
|---|---|---|
| Technical /40 | 32 → **34** | Pembeda yang diminta R1 terbukti ada: frontend membaca chain live via RPC qeval (VerifyChain+GetBatch, tanpa wallet/backend, parsing + error-state jujur, auto-run batch nyata), di atas realm live GPAS, batch nyata 4 aktor MATCH + preimage publik, 19 test adversarial (R1 direproduksi). Ditahan dari 35+: mekanisme inti tetap registry+hash-chain (lebih ringan dari light-client/atomic-swap field 512), belum mainnet, DocHash off-chain tak bisa dicek juri, eksekusi JS frontend tidak teramati langsung oleh fetch teks JUDGE-1. |
| User appeal /20 | 15 → **17** | Sekarang ada URL yang bisa diklik juri, masalah paham <10 detik, vonis live muncul sendiri tanpa wallet/akun, cerita 3 region spesifik, batas jujur terbaca. Ditahan: belum ada pengguna/partner nyata (aktor batch nyata = kunci tim), onboarding petani/koperasi via gnokey tetap berat, belum mainnet. |
| Creativity /20 | 15 → **16** | Kategori langka + spesifik Indonesia + passport/QR + verifikasi live di halaman produk sendiri + transparansi preimage. Ditahan: ide mentah provenance on-chain tetap generik; belum ada mekanisme yang hanya bisa ada di proyek ini. |
| Docs/demo /20 | 13 → **17** | Flip-to-live tuntas: README LIVE + 3 link di atas lipatan, frontend & video ter-hosting publik, video 105,2 dtk ber-caption dengan hash/QR nyata yang cocok gnoweb, pack terisi kecuali mainnet. Ditahan dari 18: video masih ilustrasi animasi, bukan produk bekerja di layar; sisa basi pack §8/§11; cache GitHub yang dilihat JUDGE-1 masih menampilkan README lama (wajib dipastikan segar). |
| **Total** | 75 → **84/100** | **NO-GO tipis terhadap gerbang 85** — semua dimensi lolos gerbang per-dimensi (technical 34≥30, lain ≥14), total kurang 1. Ini bukan vonis produk jelek: tiga perbaikan R1 terbukti dikerjakan; yang tersisa adalah margin. Menggelembungkan satu dimensi demi angka 85 adalah asal vonis yang dilarang. |

### Perbaikan tercepat berikutnya (urut dampak per jam)
1. **Sisipkan 20–30 detik rekaman layar nyata ke video** (frontend auto-run
   GAYO-2026-01 → MATCH + head hash, lalu gnoweb verify MATCH), menggantikan
   sebagian frame ilustrasi; durasi tetap ≤2 menit. Ini satu-satunya defect
   docs/demo yang tersisa yang bisa diperbaiki tim sendiri hari ini.
   Proyeksi jujur: docs 17→18 → **total 85, tepat gerbang.**
2. **Bersihkan sisa basi pack** (§8 "only a link builder" → sebut RPC live;
   §11 commit/checklist) + pastikan README GitHub tampil segar (bukan cache
   lama) sebelum submit. Menit-an; melindungi poin yang sudah ada, bukan
   menambah.
3. **Mainnet saat GNOT tiba** (di luar kendali tim): proyeksi technical
   34→35/36 → margin nyata di atas 85. Jangan diklaim sebelum live.

Re-judge putaran 3 wajib dari bukti baru (video hasil sisipan dibuka
JUDGE-1 sendiri / mainnet live) sebelum vonis GO. Tanpa perbaikan 1 atau 3,
skor berdiri 84 — di bawah gerbang, walau semua dimensi lolos.

---

## Putaran 3 — 15 Des 2026 ~08:54 WIB (re-judge commit de92789)

### Bukti yang dibuka JUDGE-1 sendiri putaran ini
- **Commit terpush**: `git ls-remote origin HEAD refs/heads/main` →
  `de92789f5aa34a11cd48d46480f0ce1ecee27709` keduanya, sama HEAD lokal.
  (Crawl browser GitHub masih cache 01:32 UTC commit 945c9ae — cache, bukan
  isi repo; ls-remote yang membuktikan. PM tetap wajib memastikan tampilan
  GitHub segar sebelum submit.)
- **Video 115,0 dtk** (ffprobe sendiri: h264 1280×720 + aac, 5.230.423 B;
  URL publik mengembalikan service_status 200). Frame diekstrak dan dilihat
  visual sendiri: t=70 dtk frontend ter-hosting banner "LIVE PRODUCT —
  recorded from the hosted frontend"; t=77 dtk frontend auto-verify
  "✓ MATCH — hash chain verified live on-chain", GAYO-2026-01 verified 4/4,
  head hash `d0ff81cc…163315`; t=86 dtk gnoweb "Chain verdict: MATCH",
  genesis + 4 stage MATCH, head hash penuh sama persis. Segmen live 26 dtk
  (6b–6d per SCRIPT.md) nyata, bukan ilustrasi — penahan R2 gugur.
  Cacat sisa yang terlihat di frame t=77: label "Batch type: Real batch
  (not demo)" adalah capture sebelum perbaikan label QC-R3-3; frontend
  sekarang menulis team-registered (kode dibaca sendiri), README dan pack
  juga jujur team exercise. Video tidak mengklaim adopsi independen, tapi
  capture-nya tertinggal satu revisi dari permukaannya sendiri.
- **Pack §8 diperbaiki**: teks paste kini menyebut frontend membaca chain
  live via RPC `vm/qeval` (VerifyChain+GetBatch, tanpa wallet) dan batch
  "live non-demo, team-registered" — kalimat basi "only a link builder"
  sudah tidak ada. Sisa basi kecil internal: baris ~152 pack masih menyebut
  commit e70b0b8/"local until PM pushes" (sudah terlewati de92789).
- **Frontend verdict QC R3** (kode dibaca sendiri): `verdictFor()` hanya
  memberi hijau MATCH bila chain true + status verified + 4/4 + tidak
  recalled; chain-true parsial = peringatan "not yet verified", recalled
  mengalahkan MATCH. Ini menutup jalur vonis hijau palsu untuk batch 0
  atestasi. Auto-run `verifyCode("GAYO-2026-01")` tetap ada.
- **Realm live** dibuka lagi: 4 batch, 3 DEMO berlabel verified 4/4 +
  GAYO-2026-01 verified 4/4. Frontend ter-hosting terbuka (crawl 01:48 UTC,
  sebelum de92789 — isi QC R3 dibuktikan dari kode commit terpush, bukan
  crawl). QA PASS diterima sebagai laporan divisi lain, bukan bukti JUDGE-1.

### Skor putaran 3

| Dimensi | R2 → R3 | Alasan berbasis bukti |
|---|---|---|
| Technical /40 | 34 → **34** | Verdict frontend kini tidak bisa hijau palsu (parsial/recalled ditangani eksplisit) di atas realm live GPAS, RPC qeval, 19 test adversarial. Tidak naik: mekanisme inti tetap registry+hash-chain, belum mainnet, DocHash off-chain tak bisa dicek juri. |
| User appeal /20 | 17 → **17** | Tidak berubah material: URL klik-able, vonis live tanpa wallet, cerita 3 region. Label team-registered yang jujur melindungi kepercayaan tapi tidak menambah pengguna; belum ada partner nyata, onboarding gnokey berat. |
| Creativity /20 | 16 → **16** | Tidak berubah: kategori langka + spesifik Indonesia + passport/QR + preimage transparan; ide mentah provenance tetap generik. |
| Docs/demo /20 | 17 → **18** | Syarat R2 terpenuhi persis seperti dirumuskan sebelum hasilnya ada: 26 dtk rekaman layar nyata (frontend MATCH + gnoweb MATCH, banner LIVE PRODUCT, head hash cocok) di video 115 dtk ≤2 menit, pack §8 tidak lagi meremehkan produk, label jujur di README/pack/frontend. Ditahan dari 19: capture video masih berlabel lama "Real batch (not demo)", sisa basi commit di pack, belum mainnet. |
| **Total** | 84 → **85/100** | **GO — tepat di gerbang, tanpa margin.** Total 85≥85, technical 34≥30, dimensi lain 17/16/18 ≥14. Ini bukan penggelembungan: satu-satunya kenaikan adalah docs +1 yang sudah diproyeksikan R2 untuk perbaikan yang kini terbukti ada. |

### Risiko sisa sebelum submit (tidak mengubah vonis, urut dampak)
1. **Margin nol.** Satu dimensi dinilai juri asli 1 poin lebih rendah =
   di bawah gerbang internal. Mainnet (bila GNOT tiba) adalah satu-satunya
   penambah margin nyata (+1–2 technical); jangan diklaim sebelum live.
2. **Re-capture segmen frontend video** setelah label team-registered
   ter-deploy di Pages, supaya frame t=77 tidak lagi menulis "Real batch
   (not demo)" — inkonsistensi yang bisa dibaca juri sebagai klaim berlebih,
   padahal semua permukaan lain sudah jujur. Murah, melindungi poin docs.
3. Bersihkan sisa basi pack baris ~152 (commit e70b0b8) dan pastikan
   tampilan GitHub/README segar (bukan cache 945c9ae) sebelum submit.
