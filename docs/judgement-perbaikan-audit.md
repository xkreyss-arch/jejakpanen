# Judgement Perbaikan Audit — JejakPanen Dinilai Ulang

Lead Divisi Judgement, 15 Des 2026. Basis: `docs/audit-judgement.md`
**74/100 (30/14/14/16)**. Bahan fase ini: diff `README.md` + `index.html`
(= `web/index.html`, byte-identik), `docs/submission-update-pack.md`,
`docs/frontend-mainnet-switch.md`, `docs/pasca-mainnet-pack.md`,
`docs/qc-perbaikan-audit.md`, `docs/qa-perbaikan-audit.md`.
Nilai terhadap lapangan dan cara juri membacanya, bukan usaha internal.

## Vonis ringkas

| Keadaan | Nilai | T/A/C/D |
|---|---|---|
| **Terlihat juri hari ini** (frontend/README perbaikan belum ter-publish, pack submission belum ter-paste ke DoraHacks) | **74/100** | 30/14/14/16 |
| **Sesudah PM push + paste §B/§D + verifikasi hosted** (tetap testnet, mainnet belum live, adopsi nol) | **75/100** | 30/14/14/17 |
| Delta terealisasi hari ini | **0** | — |
| Delta siap, menunggu publish | **+1** (Docs & demo saja) | — |
| Standar total 85 | **TETAP TIDAK LOLOS** (kurang 10 sesudah publish) | |
| Gerbang technical ≥30 | **LOLOS TIPIS**, tidak berubah | |

Ini perbaikan yang benar dan murah, persis butir 4 daftar audit ("poin
kecil tapi murah"). Ia tidak mengubah substansi yang dinilai: realm sama,
mainnet belum ada, aktor masih tim, adopsi independen nol, video masih
115 detik dengan ~26 detik rekaman nyata. Menggelembungkannya jadi +3
atau +4 berarti menilai dokumen rencana sebagai produk — juri tidak
membaca pack internal kita.

## 1. Apa yang benar-benar berubah, dan apa nilainya

**Jalur juri 60 detik (README + submission pack §A/§B/§D).** Blok baru di
paling atas README dan paste-ready untuk Details: frontend → cross-check
verify/timeline gnoweb → tes negatif `NOPE-404`, lalu model kepercayaan
dinyatakan di depan (self-attestation, team exercise, adopsi nol, belum
mainnet, hash dokumen, recall organizer-only, frontend percaya satu RPC)
dan tabel bukti tes (19/19, 40/40, sweep 180, smoke 7/7, GPAS). Ini
menutup celah bernama melawan pola tier atas audit ("jalur demo khusus
juri") dan menghemat waktu baca juri — permukaan yang panel eksternal
nilai. QA memverifikasi semua link jalur juri hidup (GET 200) dan isi
halamannya benar. **Nilai: Docs & demo +1, sesudah ter-publish/ter-paste.**
Catatan jujur dua arah: memajang "adopsi nol" di layar pertama adalah
aset kejujuran, tetapi juga memastikan juri melihat kelemahan terkuat
kita sebelum melihat kekuatannya. Itu pilihan yang benar — juri akan
menemukannya juga — namun ia tidak menaikkan Appeal; ia mencegah
hukuman ketidakjujuran, bukan menambah bukti pakai.

**Frontend config / deep-link / label testnet.** Satu `NETWORK_CONFIG`
menggantikan konstanta tersebar; label "Network: Onyx testnet — mainnet
pending organizer GNOT batch (not live on mainnet yet)" tampil di section
Verify, kartu cetak/QR, dan footer; deep-link `?code=` memverifikasi
batch yang dituju saat tiba (validasi regex, tanpa echo parameter mentah,
`innerHTML` 0 — lolos uji adversarial QC dan harness QA dengan fetch RPC
sungguhan); `defaultCode`/`teamExerciseCode` kini di dalam config
(`GAYO-2026-01` hanya di dua baris config, terverifikasi grep), sehingga
switch mainnet tidak lagi membuka kode testnet atau melabeli batch aktor
genuine sebagai latihan tim. Probe tersimpan `docs/frontend-probe.mjs`
27/27 offline, 31/31 live, termasuk konfirmasi mainnet masih
`InvalidPkgPathError`. **Nilai skor: 0 hari ini** — QA membuktikan hosted
GitHub Pages masih versi lama (72.201 byte vs lokal 76.968; `?code=`
diabaikan di hosted). Sesudah publish, ini bagian dari +1 Docs di atas,
bukan poin Technical terpisah: kedalaman protokol melawan Realm Tap /
Earmarked / Behalf / Uhodl / Raris tidak berubah oleh refactor config,
seberapa rapi pun.

**Paket pasca-mainnet.** Rencana eksekusi lengkap: gerbang deploy
(key sama, kode byte-identik, path dicek `absent`, cap deposit
≥7.000.000/≥3.000.000 ugnot dari pelajaran GPAS Onyx, saldo ≥11 GNOT,
SeedDemo segera, smoke mainnet), switch frontend tanpa fallback/toggle,
storyboard video mayoritas rekaman nyata, dua baris mainnet teratas,
kriteria aktor genuine semua-wajib dengan perintah LEWATI bila rekayasa,
freeze 17 Des 18.00 WIB, cabang GNOT tidak tiba. **Nilai skor: 0.**
Pack ini menaikkan peluang *mendarat bersih* di skenario mainnet —
mengurangi risiko salah tunjuk jaringan, salah file, salah label batch,
cap deposit kurang — tetapi nilai bersyarat skenario itu tidak naik
karena rencana yang bagus. Juri menilai yang live, bukan checklist kita.

**QC NO-GO → diperbaiki.** QC memberi NO-GO (1 High, 2 Medium, 3 Low):
§2 pack basi menunjuk file salah, hardcode kode default di luar config,
§C meng-hardcode fakta batch, tabel bukti mencampur testnet, deep-link
`file://` rusak, klaim probe tanpa artefak. Keenamnya tampak sudah
ditutup di file sekarang (§2 ditulis ulang merujuk dokumen switch,
`REALM_ADDR` di pack = 0; `defaultCode`/`teamExerciseCode` di config;
§C varian A team-exercise vs B aktor genuine bersyarat bukti; baris
smoke/GPAS testnet berlabel eksplisit + placeholder mainnet; fallback
`publicFrontendUrl`; harness probe tersimpan). Ini menaikkan kepercayaan
Judgement pada kesiapan eksekusi, bukan skor produk. QA PASS 5/5 dengan
dua catatan non-blocking (publish hosted; §2 basi — yang kedua kini
sudah selaras).

## 2. Nilai per kriteria

### Technical 30/40 — tidak berubah, tetap tepat di garis
Realm, hash-chain, test, dan ketiadaan composability/stake/mainnet sama
persis seperti audit. Frontend yang lebih rapi dan terprobe mencegah
nilai turun, tidak cukup untuk 31: 31 di audit dicadangkan untuk mainnet
live (versi yang dinilai juri akhirnya ada). Risiko panel (rata-rata
27,8) tetap berlaku.

### User appeal 14/20 — tidak berubah
Adopsi independen tetap nol, semua kunci aktor tetap tim, jalur tulis
tetap butuh gnokey. Deep-link/QR membuat jalur baca sedikit lebih nyata
bagi pembeli, tetapi tanpa satu pun pengguna independen itu tetap
kemudahan demo, bukan bukti pakai. Ceruk kopi kosong dan cerita lokal
sudah dihitung di 14 audit; tidak dihitung dua kali.

### Creativity 14/20 — tidak berubah
Tidak ada mekanisme baru. `?code=` adalah implementasi rapi dari konsep
QR yang sudah ada; provenance tetap pola klasik dengan tetangga
Sealbook/Proofloom/Sinopia di lapangan.

### Docs & demo 16 → 17/20 — hanya sesudah publish + paste
Jalur juri di depan, model kepercayaan dinyatakan pertama, tabel bukti,
tes negatif yang bisa dicoba juri sendiri, label jaringan eksplisit, dan
deep-link yang bekerja adalah persis permukaan yang membedakan tier atas
dari median. Plafonnya tetap video ilustrasi (26/115 detik nyata) dan
ketiadaan link mainnet — karena itu 17, bukan 18. Hari ini, sebelum push
dan paste, yang juri lihat masih permukaan lama: **16**.

## 3. Proyeksi skenario — tidak berubah, dan kenapa

Definisi skenario sama seperti audit §4.

| Skenario | Proyeksi nilai | Top-16 | Juara 1–2 |
|---|---|---|---|
| (a) Mainnet gagal | 75 sesudah publish, tetapi tidak eligible | 0–1% | 0–0,5% |
| (b) Mainnet live saja | ~76 (31/14/14/17) | 15–25% | 0,5–2% |
| (c) Mainnet + aktor independen genuine + video rekaman nyata | ~79–80 (31–32/16/14/18) | 25–40% | 1–3% |

Angka (b) dan (c) **tidak naik** oleh fase ini, dan itu konsisten, bukan
pelit: proyeksi audit sudah mengasumsikan jalur juri/frontend
mainnet-first sebagai perbaikan kecil pendamping mainnet (audit §5
butir 4), dan Docs 17 di (b) adalah angka yang sama dengan Docs 17
sesudah publish di atas — mainnet mengganti kejujuran "belum mainnet"
dengan link mainnet di permukaan docs (netral di kriteria itu), sedangkan
keuntungan mainnet dihitung di Technical 30→31 dan di eligibilitas.
Menghitung +1 Docs sekarang lalu +1 lagi saat mainnet tiba adalah
menghitung perbaikan yang sama dua kali. Di (c), +2 Appeal datang dari
aktor genuine dan Docs 18 dari video nyata — keduanya belum dikerjakan,
pack hanya menyiapkan kriterianya.

Yang berubah bukan nilai bersyarat, melainkan **risiko eksekusi**
mencapai skenario itu: salah file/salah jaringan/salah label yang audit
sebut penurunan terbesar kini punya checklist, grep-gate, dan probe
tersimpan. Itu menaikkan peluang *berada* di (b)/(c) bila GNOT tiba,
tanpa mengubah peluang menang *di dalam* (b)/(c). Rentang top-16 karena
itu dipertahankan apa adanya; mempersempit atau menaikkannya atas dasar
dokumen rencana adalah presisi karangan.

## 4. Syarat agar +1 ini nyata, dan sisa urutan dampak

1. **PM push/publish** README + `index.html`/`web/index.html`, lalu
   verifikasi hosted (byte sama dengan lokal, `?code=` valid/invalid,
   label jaringan) — tanpa ini delta terealisasi tetap 0.
2. **Paste submission pack §B + §D** ke DoraHacks build 54584 dan
   verifikasi ulang halaman build; §C hanya sesudah mainnet terverifikasi
   live, dengan varian aktor sesuai bukti.
3. Berikutnya tetap urutan audit: mainnet live tepat waktu (biner) →
   satu aktor independen genuine berkunci sendiri → video mayoritas
   rekaman nyata mainnet. Tidak ada yang di fase ini menggantikan
   ketiganya.

## 5. Vonis akhir

- **Hari ini, terlihat juri: 74/100 (30/14/14/16), delta 0.**
- **Sesudah publish + paste terverifikasi (testnet): 75/100
  (30/14/14/17), delta +1**, seluruhnya Docs & demo.
- **Standar 85 tetap tidak lolos**; gerbang technical 30 tetap lolos
  tipis. Proyeksi mainnet saja ~76 dan mainnet+aktor+video ~79–80
  **tidak berubah**; peluang top-16 15–25% / 25–40% pada skenario yang
  sama juga tidak berubah.
- Satu kalimat: fase ini membuat JejakPanen lebih mudah dinilai dengan
  benar dan jauh lebih siap dieksekusi saat GNOT tiba — ia tidak membuat
  produknya lebih dalam, lebih dipakai, atau lebih baru, dan nilai
  jujurnya bergerak tepat sejauh itu: satu poin, sesudah ter-publish.
