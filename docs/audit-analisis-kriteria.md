# Audit Analisis Kriteria — JejakPanen vs Lapangan Gnome Tavern

Lead Divisi Analisis Kriteria, 15 Des 2026. Bahan: STATUS.md, docs/dorahacks-pack.md,
docs/panel-model.md + fakta lapangan dari PM. Skor lawan TIDAK dikarang: adu memakai
arketipe kualitatif (lawan terkuat tipikal / median lapangan) dengan alasan berbukti.
Angka hanya untuk nilai ulang JejakPanen sendiri.

Konteks penentu: 512 builds / 706 hackers, 16 slot upfront = ~3% teratas. Lolos
gerbang internal (85) bukan berarti masuk 16 besar; itu hanya berarti layak submit.
Mainnet WAJIB dan juri mereview mainnet sebagai versi final — tanpa mainnet,
skor berapa pun tidak eligible. Itu risiko biner terbesar, di atas semua kriteria.

## 1. Tabel adu per kriteria (bobot resmi 40/20/20/20)

| Kriteria | vs lawan terkuat tipikal | vs median lapangan | Alasan berbukti |
|---|---|---|---|
| Technical 40% | **KALAH** | **MENANG jelas** | Terkuat tipikal = kedalaman protokol (Bitcoin light client, atomic swaps) atau kedalaman verifikasi (Uhodl: 47 test + mutation testing). JejakPanen: 1 realm ~922 baris, 19/19 test, hash-chain + atestasi berurutan + Render — benar dan rapi, tapi ini registry CRUD-plus-hash, bukan mekanisme protokol baru. Tanpa stake/escrow, atestasi palsu tidak berbiaya; recall organizer-only terpusat; hash dokumen off-chain tidak membuktikan isi dokumen (panel Groq). Median lapangan (mayoritas DeFi 31%/Games 25% yang jenuh, banyak template/clone): JejakPanen menang karena live GPAS lolos, test adversarial nyata (probe QC 40/40 + sweep 180), genesis mengikat semua field hash-bound, mutator menolak koin, VerifyChain + preimage terbuka untuk recompute off-chain. |
| User appeal 20% | **IMBANG cenderung MENANG di cerita, KALAH di bukti pakai** | **MENANG** | Cerita kopi Indonesia di kategori Social ~6% menonjol di tengah DeFi/Games; verifikasi tanpa wallet <2 menit via frontend RPC live adalah jalur pengguna nyata yang jarang dimiliki entri dev-tool/infra terkuat (appeal mereka sempit ke developer). Tapi bukti pakai kita lemah: batch non-demo adalah team exercise, semua kunci aktor dipegang tim (panel DeepSeek: risiko top-16 terbesar = self-attestation), belum adopsi independen, jalur tulis (atestasi) butuh gnokey — petani/koperasi nyata belum tentu bisa. Lawan terkuat dengan pengguna/transaksi mainnet nyata menang di bukti, kalah di keterbacaan cerita. Median: menang, karena produk bisa dicoba juri tanpa wallet dan masalahnya dipahami non-crypto. |
| Creativity 20% | **KALAH** | **MENANG tipis** | Provenance supply-chain on-chain adalah pola klasik blockchain, bukan ide baru; hash-chain atestasi berurutan adalah penerapan rapi, bukan penemuan. Pembeda kita bersifat eksekusi/narasi: konteks lokal Indonesia, recall overlay permanen (bukan hapus), label DEMO jujur + prefix DEMO- reserved, kejujuran team-exercise. Itu diferensiasi, bukan kebaruan mekanisme — lawan seperti AI agent spending controls / DAO doc version control menawarkan mekanisme yang lebih baru. Vs median (clone DeFi/game generik) kita menang karena sudut lokal + consumer, tapi marginnya tipis karena konsep dasarnya familiar bagi juri. |
| Docs & demo 20% | **KALAH tipis** | **MENANG** | Kita: README lengkap, pack jujur, frontend live, video 115 dtk. Kelemahan: hanya 26 dtk rekaman layar nyata, sisanya ilustrasi caption (Judgement R2 docs/demo 17 karena ini; naik ke 18 setelah segmen nyata masuk). 99% lapangan punya video, jadi video bukan pembeda — yang membedakan adalah video yang menunjukkan produk bekerja. Lawan terkuat tipikal memamerkan demo end-to-end + bukti test (mis. mutation testing) di docs. Pemisahan aktor dan recall belum terlihat di demo (panel Qwen). Vs median menang: try-it steps konkret, link live semua, batas produk dinyatakan jujur — median docs biasanya klaim tanpa jalur verifikasi 1 klik. |

Ringkasan: menang vs median di semua kriteria; kalah vs terkuat di Technical,
Creativity, Docs/demo; Appeal satu-satunya kriteria di mana kita bisa menang
melawan terkuat — itupun hanya bila bukti adopsi/pakai diperkuat, karena saat
ini keunggulan cerita belum ditopang bukti pengguna independen.

## 2. Nilai ulang jujur JejakPanen (kondisi sekarang: testnet live, belum mainnet)

| Kriteria | Internal | Panel Nemotron | **Audit ini** | Justifikasi selisih |
|---|---|---|---|---|
| Technical /40 | 34 | 37 | **32** | Di atas gerbang 30, tapi scope sempit vs kedalaman protokol/verifikasi lawan terkuat; tanpa stake, recall terpusat, kepercayaan dokumen off-chain, SeedDemo privileged. Kualitas rekayasa (test, QC, GPAS, hash-binding penuh) mencegah nilai lebih rendah. Belum mainnet = belum versi yang direview juri. |
| User appeal /20 | 17 | 18 | **16** | Cerita + no-wallet verify kuat; dikurangi self-attestation, nol adopsi independen, jalur tulis belum ramah aktor nyata. |
| Creativity /20 | 16 | 17 | **15** | Konsep provenance klasik; pembeda eksekusi/lokal nyata tapi bukan mekanisme baru. |
| Docs & demo /20 | 17→18 | 19 | **17** | Docs kuat dan jujur; video mayoritas bukan rekaman nyata, pemisahan aktor/recall tak terlihat, link mainnet belum ada. |
| **Total /100** | **85** | **91** | **80** | Nemotron dinilai PM sendiri "lebih longgar"; internal 85 adalah gerbang submit, bukan prediksi peringkat. 80 = di atas median lapangan dengan margin lebar, tapi untuk 16/512 (~3%) belum aman. |

Catatan gerbang: Technical 32 ≥ 30 — gerbang teknis lolos. Yang mengancam bukan
gerbang internal, melainkan (a) eligibilitas mainnet dan (b) jarak ke arketipe
terkuat di Technical + Creativity, dua kriteria berbobot gabungan 60%.

Proyeksi bila perbaikan §3 nomor 1–5 selesai: Technical 33, Appeal 17–18,
Creativity 15–16, Docs/demo 18–19 → total ~83–86. Itu pun tidak menjamin
16 besar; itu menutup celah yang bisa ditutup sebelum 17 Des 20.00 WIB.

Kenapa juri resmi kemungkinan menilai begini: juri mereview mainnet sebagai
versi final, jadi (1) testnet-only = tidak eligible / dinilai belum selesai;
(2) mereka membandingkan antar-512, bukan terhadap rubrik absolut — registry
rapi kalah kedalaman dari light client/atomic swaps di Technical 40%;
(3) kejujuran team-exercise melindungi dari tuduhan data palsu tapi sekaligus
mengakui belum ada pengguna — juri Appeal memberi kredit cerita, memotong
kredit bukti; (4) video ilustrasi di lapangan 99%-bervideo dibaca sebagai
demo belum sepenuhnya nyata.

## 3. Perbaikan berprioritas (sebelum 17 Des 20.00 WIB)

Dampak = perkiraan poin per kriteria (T/A/C/D). Usaha jam-orang. Urut prioritas.

| # | Perbaikan | Dampak | Usaha | Risiko |
|---|---|---|---|---|
| 1 | **Deploy mainnet** begitu batch GNOT tiba (cek 16 Des 20.00 WIB): key sama dengan deployer testnet, kode realm sama persis, SeedDemo segera, smoke test + GPAS, lalu 2 baris mainnet di baris pertama Details, update README + frontend ke mainnet (testnet tetap disebut, dilabeli). | Eligibilitas biner; T +1, D +1 | 1–2 jam pasca-GNOT (runbook sudah ada, estimasi 4,2–4,8 GNOT, siapkan ≥6) | Path mainnet permanen — salah path/kode tidak bisa ditarik. Frontend masih menunjuk testnet = juri memverifikasi versi salah. Mitigasi: checklist OPS, verifikasi gnoweb mainnet sebelum edit Details. |
| 2 | **Satu aktor non-tim memegang kunci sendiri** dan mengatestasi batch nyata (usul panel DeepSeek), didokumentasikan apa adanya (siapa perannya, bukan data pribadi). Bila tidak bisa genuine, JANGAN disimulasikan — lewati. | A +1 s.d. +2, T +0–1 (kredibilitas) | 2–4 jam koordinasi | Terlihat direkayasa bila aktornya orang dekat tanpa peran nyata; privasi aktor. Kejujuran label wajib dipertahankan. |
| 3 | **Video potong ulang**: mayoritas rekaman layar nyata (frontend mainnet verify tanpa wallet, timeline gnoweb, satu penolakan negatif: atestasi salah alamat/urutan ditolak, recall overlay bila ada batch recall demo), hook 10 dtk pertama, total ≤115 dtk, URL sama. | D +1 s.d. +2, A +0–1 | 2–3 jam | Mengganti file di URL sama aman; jangan ganti URL (submission sudah menunjuknya). Rekaman harus versi mainnet setelah #1, jadi kerjakan sesudah deploy. |
| 4 | **Depan submission/README = jalur juri 60 detik**: langkah verify 1-2-3 di paling atas, tabel bukti test (19 test + probe QC 40/40 + sweep 180 + recompute off-chain), diagram arsitektur 1 gambar, tabel trust model/batas (tanpa escrow kenapa, recall organizer, hash dokumen) dinyatakan sebelum juri menemukannya. | D +1, T +0–1 (persepsi) | 1–2 jam | Overclaim — setiap angka harus sudah terbukti di repo/STATUS. Jangan tulis mainnet sebelum live. |
| 5 | **Frontend mainnet-first**: default verifikasi ke mainnet, deep-link `?code=` + QR label kantong kopi yang bisa dicetak/dipreview, badge status jelas, pesan error RPC jujur dipertahankan, fallback testnet dilabeli eksplisit. | A +1, D +0–1 | 2–4 jam | Regresi frontend (QC R3 pernah menemukan High verdict) — wajib probe ulang; CORS RPC mainnet harus diverifikasi, bukan diasumsikan sama dengan Onyx. |
| 6 | **Bukti adopsi ringan**: 3 uji pengguna non-tim memverifikasi batch tanpa wallet (waktu tercatat, kutipan seizin), foto/mockup QR di kantong kopi nyata, surat/minat koperasi/roaster bila genuine. | A +1 | 1–3 jam | Mengarang testimoni = diskualifikasi moral + risiko originality. Hanya yang nyata dan seizin. |
| 7 | **Perdalam bukti test tanpa menyentuh realm**: tambah test negatif/property di repo (target >19, mis. fuzz urutan atestasi), skrip recompute hash off-chain yang bisa dijalankan juri, badge CI bila sempat. Realm tidak berubah → tidak berdampak deploy. | T +1 | 3–5 jam | Rendah. Test baru yang merah dan tidak diperbaiki justru merusak — hanya push yang hijau. |
| 8 | **Halaman trust/threat model** singkat di README: siapa bisa berbohong, apa yang hash-chain jamin dan tidak jamin, kenapa tanpa escrow/stake adalah pilihan sadar (dana tidak bisa terkunci) + roadmap stake/reputasi pasca-hackathon. | T +0–1, C +0–1 | 1 jam | Jangan menjanjikan fitur yang tidak ada sebagai sudah ada; labeli roadmap. |

### Yang TIDAK boleh diubah
- **Kode realm menjelang mainnet** kecuali bug Critical: path mainnet permanen,
  perubahan kode = testnet yang lolos screening ≠ mainnet yang direview, dan
  memicu ulang QC/QA/GPAS di jendela sempit. Format hash/preimage, urutan aktor,
  prefix DEMO-, penolakan koin: beku.
- **Jangan tambah escrow/stake sekarang**: risiko dana terkunci + permukaan bug
  baru jauh melebihi poin Technical yang mungkin didapat.
- **Jangan ganti key deployer** — aturan resmi: mainnet memakai key yang sama
  dengan testnet; ganti key bisa memutus eligibilitas batch GNOT.
- **Jangan klaim mainnet/adopsi sebelum terbukti live**; jangan hapus kejujuran
  team-exercise; jangan buat batch "independen" palsu.
- **Jangan buat submission baru** untuk perbaikan kecil — hanya submission
  terbaru yang dinilai; edit Details build yang ada (54584) kecuali PM memutuskan
  resubmit penuh dengan alasan screening.
- **Jangan ganti URL video/frontend/repo** yang sudah ada di submission; ganti
  isi file di URL yang sama.
- Nama proyek tetap tanpa prefix "Gno" (aturan resmi).

## 4. Kesimpulan untuk PM
JejakPanen menang melawan median di semua kriteria dan punya satu senjata nyata
melawan terkuat (Appeal: cerita lokal + verifikasi tanpa wallet). Kalahnya di
Technical dan Creativity bersifat struktural (scope registry vs kedalaman
protokol; konsep klasik) dan tidak tertutup dalam 2 hari. Yang bisa dan wajib
ditutup: eligibilitas mainnet (#1), bukti aktor independen (#2), demo nyata
(#3), dan jalur juri 60 detik (#4). Nilai audit sekarang 80/100 (32/16/15/17);
dengan #1–#5 realistis 83–86. Peluang 16 besar ada tapi tidak aman — jujur
begitu adanya.
