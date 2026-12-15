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
