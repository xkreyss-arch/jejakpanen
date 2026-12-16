# QC Perbaikan Audit JejakPanen — Vonis Independen

Lead QC independen, 15 Des 2026. Scope: diff working tree (`README.md`,
`index.html`, `web/index.html`) + file baru `docs/submission-update-pack.md`,
`docs/pasca-mainnet-pack.md`, `docs/frontend-mainnet-switch.md`. File
`audit-*`/`STATUS.md` diabaikan kecuali klaim yang dikutip pack. Tidak ada
file lain diubah, tidak ada commit.

## Vonis: NO-GO (1 High, 2 Medium, 3 Low) — perbaikan dokumen saja, tanpa ubah kode

Kode frontend dan klaim publik lolos uji adversarial. Yang menahan GO adalah
**inkonsistensi antar-pack pada jalur kritis switch mainnet**: pack
pasca-mainnet masih menginstruksikan keadaan frontend sebelum prep
dilakukan. Di jendela deploy 16 Des 20.00–22.00 WIB, eksekutor yang
mengikuti pack itu apa adanya bisa mengedit file yang salah dan switch
tidak pernah tayang — persis kegagalan "salah tunjuk jaringan" yang audit
sebut penurunan peluang terbesar. Perbaikannya sinkronisasi teks (§2 pack
pasca-mainnet + checklist switch), estimasi <30 menit, lalu QC ulang cukup
grep.

## Temuan

### QC-PA-1 — High — `pasca-mainnet-pack.md` §2 basi dan menunjuk file yang salah

Bukti reproduksi (grep, 15 Des):

- Pack §2: *"File: `web/index.html` (… GitHub Pages …). Kondisi sekarang:
  tiga konstanta terpisah — `REALM_ADDR`, `GNOWEB_BASE`, `RPC_BASE`"*, lalu
  §2.1 memerintahkan menyatukannya jadi config, §2.3 memerintahkan fallback
  testnet + toggle jaringan manual.
- Keadaan nyata: `REALM_ADDR` sudah tidak ada di `index.html` (diganti
  `NETWORK_CONFIG`); `docs/frontend-mainnet-switch.md` menyatakan yang
  disajikan Pages adalah `index.html` root dan `web/index.html` hanya
  salinan (`cp index.html web/index.html`, md5 identik — terverifikasi QC:
  `4f60a733…` keduanya); fallback otomatis **sengaja tidak** dibuat
  ("satu jaringan aktif yang berlabel jelas lebih jujur").
- Risiko: eksekutor §2 mengedit `web/index.html` saja → halaman publik
  tetap testnet sesudah "switch"; atau membuang jendela 2–4 jam membangun
  ulang config/toggle yang sudah diputuskan tidak dibuat. §0.1 pack yang
  sama juga masih menyuruh refactor yang sudah selesai.
- Perbaikan wajib: tulis ulang §2 pack pasca-mainnet agar merujuk
  `docs/frontend-mainnet-switch.md` sebagai prosedur switch yang berlaku
  (edit root, `cp` ke `web/`, md5 sama, tanpa fallback/toggle), atau
  tandai §2.1/§2.3 selesai/dibatalkan secara eksplisit.

### QC-PA-2 — Medium — Kode batch default + label team-exercise ter-hardcode di luar config; checklist switch tidak menyebutnya

- `NETWORK_CONFIG` tidak punya field kode default. `GAYO-2026-01`
  ter-hardcode di `index.html:638` (tombol hint), `:1223` (label "all four
  actor keys held by the team for this rehearsal" hanya untuk kode itu),
  `:1540-1541` (verifikasi saat tiba).
- `submission-update-pack.md` §C langkah 1 menjanjikan frontend saat dibuka
  memverifikasi `<<MAINNET_BATCH_CODE>>` dan syarat §C.3 melarang
  mengasumsikan kode testnet terbawa — tetapi checklist switch di
  `frontend-mainnet-switch.md` (langkah 1–5) tidak memerintahkan mengubah
  ketiga hardcode itu. Bila batch mainnet berkode lain: frontend mainnet
  membuka verifikasi `GAYO-2026-01` → "not found" di detik pertama jalur
  juri; label team-exercise juga tidak tampil untuk batch tim berkode baru
  (atau tampil palsu bila `GAYO-2026-01` mainnet ternyata batch aktor
  genuine).
- Perbaikan: tambah `defaultCode` (+ kode/label team-exercise) ke
  `NETWORK_CONFIG` sekarang selagi testnet, atau tambah langkah eksplisit
  `grep -n GAYO-2026-01 index.html` ke checklist switch dan §C syarat 2.

### QC-PA-3 — Medium — §C meng-hardcode fakta batch yang belum tentu benar saat paste

- Teks paste-ready §C menyatakan batch `<<MAINNET_BATCH_CODE>>`: *"all four
  actor keys are held and were funded by the team, and the four
  attestations landed within seconds in one session"* dan *"Independent
  adoption is zero"*. Syarat paste §C.4 hanya memerintahkan cek ulang
  kalimat adopsi — bukan kalimat team-exercise/detik-sesi.
- Bila batch mainnet adalah batch aktor independen genuine (target
  `pasca-mainnet-pack.md` §5, dan §1.5 langkah 5 memang mengarahkan satu
  batch itu), paste §C apa adanya **melabeli batch genuine sebagai latihan
  tim** — kebalikan klaim palsu, sama-sama merusak kredibilitas dan
  membuang satu-satunya bukti adopsi.
- Perbaikan: jadikan paragraf itu placeholder bersyarat di §C (varian
  team-exercise vs varian aktor genuine dengan bukti), sejajar syarat §C.4.

### QC-PA-4 — Low — Tabel bukti §C mencampur bukti testnet ke varian mainnet

Baris "Post-deploy smoke test 7/7" dan "GPAS approval on Onyx testnet" di
§C adalah bukti testnet; sesudah mainnet, juri bisa membacanya sebagai
smoke/GPAS mainnet. Kolom Where "ops/ smoke script in the repo" juga
menunjuk skrip, bukan catatan hasil jalan (catatan 7/7 ada di `STATUS.md`).
Perbarui tabel §C saat paste dengan hasil smoke/GPAS mainnet, atau labeli
baris testnet secara eksplisit. Angka itu sendiri berdasar (lihat Lolos).

### QC-PA-5 — Low — Deep-link di `file://` menghasilkan URL rusak

`deepLinkUrl()` memakai `window.location.origin`; di `file://` origin
bernilai `"null"` sehingga tombol "Copy verify deep link" menyalin
`null/…?code=…`. Hanya kosmetik lokal; di Pages benar. `syncDeepLink` juga
membuang query parameter lain selain `code` — diterima, dicatat saja.

### QC-PA-6 — Low — Klaim probe `frontend-mainnet-switch.md` tanpa artefak tersimpan

"16 PASS" harness, CORS `*` kedua RPC, dan `InvalidPkgPathError` mainnet
tidak punya harness/output tersimpan di repo, jadi tidak bisa diaudit ulang
dari file. QC mereproduksi padanannya sendiri (di bawah) dan hasilnya
konsisten; CORS/mainnet tidak QC probe ulang. Simpan harness probe ke repo
agar klaim berikutnya terverifikasi.

## Yang lolos uji adversarial (bukti)

- **Klaim mainnet/adopsi**: README + §A/§B/§D konsisten — testnet saja,
  GPAS lolos, mainnet menunggu batch GNOT 16 Des 20.00 WIB, adopsi
  independen nol, `GAYO-2026-01` team exercise, DEMO berlabel. Grep
  mainnet/adopsi README: tidak ada klaim live/adopsi tersembunyi. §C
  tergerbang syarat verifikasi live + placeholder tidak boleh ter-paste.
- **Secret/kontak pribadi**: grep email/telepon/WhatsApp/mnemonic/private
  key/API key atas README + 3 pack + `index.html`: bersih (hanya kata
  "secret/password/mnemonic" dalam larangan menampilkannya). Alamat
  deployer yang tampil adalah alamat publik realm.
- **Angka bukti test berdasar**: 19/19 = 19 `func Test` di
  `realm/jejakpanen_test.gno` + `realm/TEST-EVIDENCE.md:10`; 40/40 dan
  sweep 180/1-hijau tercatat di `docs/qc-report.md:546,565`; smoke 7/7
  tercatat `STATUS.md:113`. Tidak ada angka karangan.
- **Deep-link XSS/injeksi qeval**: harness QC mengekstrak
  `NETWORK_CONFIG` + `deepLinkCode` asli dari `index.html` — 12/12 PASS:
  valid diterima, lowercase dinormalisasi, `<script>…` ditolak,
  quote-breakout `GAYO");evil();//` ditolak, 500 karakter ditolak,
  terlalu pendek ditolak, newline ditolak, duplikat `?code=` ambil pertama.
  `innerHTML` di file: 0; kode invalid tidak di-echo (`verifyCode("")` →
  pesan generik); kode masuk ekspresi qeval hanya sesudah `^[A-Z0-9-]{4,24}$`.
  `node --check` script terekstrak: SYNTAX OK.
- **Label jaringan**: default testnet jujur di section Verify, kartu
  cetak/QR, footer; prosa statis Onyx konsisten dengan config sekarang;
  tidak ada teks mainnet-live di halaman. Kedua salinan byte-identik
  (md5 sama).
- **Placeholder**: `<<MAINNET_*>>` hanya di §C dengan syarat isi +
  verifikasi "tidak ada `<<...>>` tersisa"; `<KODE-MAINNET>` di pack
  pasca-mainnet §4.2 punya checklist penggantian + klik-cek. §A/§B/§D
  paste-ready tanpa placeholder.
- **Instruksi pasca-mainnet berbahaya**: tidak ditemukan. Path permanen
  dicek `absent` + baca karakter-per-karakter + simulasi sebelum sign;
  cap deposit ≥7.000.000/≥3.000.000 ugnot cocok aktual Onyx
  (`ops/OPS.md:78,80`: 5.640.800 dan 2.557.200) dan dinyatakan plafon,
  bukan biaya, dengan konfirmasi simulasi; key sama tanpa menampilkan
  secret/path-nya; "jangan beli GNOT tanpa perintah Naufal" eksplisit;
  SeedDemo segera + gerbang `Deployer()` cocok sebelum seed; aktor
  genuine berkunci sendiri, kontak pribadi tidak ditampilkan, rekayasa
  = lewati. Env smoke mainnet (`RPC_URL`/`GPAS_URL`/`EXPECT_CHAIN`)
  benar-benar didukung `ops/smoke-test.sh:23-25`.

## Syarat GO

1. QC-PA-1 diperbaiki (sinkronkan §2/§0.1 pack pasca-mainnet dengan
   prosedur switch yang sudah terimplementasi).
2. QC-PA-2 dan QC-PA-3 diperbaiki atau diterima tertulis oleh PM dengan
   langkah manual eksplisit di checklist switch/§C.
3. QC ulang: grep `REALM_ADDR` di pack = 0 instruksi basi; grep
   `GAYO-2026-01` tercakup checklist; §C tidak lagi meng-hardcode fakta
   batch. Low boleh menyusul sebelum freeze 17 Des 18.00 WIB.

---

## Uji ulang QC — 15 Des 2026 (sesudah revisi)

Lead QC uji ulang independen atas perbaikan QC-PA-1 s.d. QC-PA-6.
Scope sama; tidak ada file lain diubah, tidak ada commit.

### Vonis akhir: GO (0 High, 0 Medium, 1 Low residual non-blocking)

Semua syarat GO di atas terpenuhi. Perbaikan terverifikasi dari file
dan eksekusi, bukan dari klaim pack.

### Bukti per temuan

- **QC-PA-1 (High) — TERTUTUP.** `grep -n "REALM_ADDR\|GNOWEB_BASE"`
  di `docs/pasca-mainnet-pack.md` = 0 hasil; tidak ada instruksi
  menyatukan tiga konstanta / membangun fallback / toggle. §0.1
  menyatakan frontend "sudah selesai", "tidak ada refactor frontend
  yang tersisa"; §2 menunjuk `docs/frontend-mainnet-switch.md`
  sebagai prosedur yang berlaku ("bila ada perbedaan, dokumen switch
  yang menang"), file Pages = `index.html` root, `web/index.html`
  salinan (`cp index.html web/index.html`, md5 sama, "jangan mengedit
  `web/index.html` saja"), dan eksplisit "tidak ada fallback otomatis
  dan tidak ada toggle jaringan — jangan membangun fallback/toggle di
  jendela deploy". Catatan: `RPC_BASE` masih ada di `index.html:1124`
  tetapi sebagai alias turunan `const RPC_BASE =
  NETWORK_CONFIG.rpcBase`, bukan konstanta konfigurasi terpisah —
  bukan instruksi basi.
- **QC-PA-2 (Medium) — TERTUTUP.** `grep -n "GAYO-2026-01"
  index.html` = tepat 2 hasil, keduanya di dalam `NETWORK_CONFIG`:
  `:849 defaultCode` dan `:853 teamExerciseCode` (plus
  `teamExerciseNote` `:854`, `publicFrontendUrl` `:857`). Tiga
  hardcode lama hilang: tombol hint diisi dari config
  (`:1553-1567`, teks team-exercise hanya bila
  `teamExerciseCode === defaultCode`), label batch dari
  `teamExerciseCode`/`teamExerciseNote` (`:1254-1256`), verifikasi
  saat tiba memakai `NETWORK_CONFIG.defaultCode` (`:1589-1590`).
  Checklist switch (`frontend-mainnet-switch.md` langkah 1–2),
  pack pasca-mainnet §2.1, dan syarat paste §C.2 semuanya
  memerintahkan `defaultCode` mainnet terverifikasi,
  `teamExerciseCode: ""` untuk aktor genuine, dan verifikasi
  `grep -n "GAYO-2026-01" index.html` = 0 hasil sesudah switch.
- **QC-PA-3 (Medium) — TERTUTUP.** §C syarat 4 mewajibkan cek ulang
  PENUH fakta batch (organizer, pemegang/pendana tiap kunci, aktor
  non-tim berkunci sendiri, peran, waktu atestasi) dan blok paste
  kini dua varian bersyarat: Varian A team-exercise (hanya bila
  semua kunci aktor dipegang/didanai tim) vs Varian B aktor
  independen genuine (placeholder `<<GENUINE_ACTOR_ROLE_AND_
  ORGANIZATION>>`, `<<GENUINE_STAGE>>`, `<<GENUINE_ACTOR_EVIDENCE>>`,
  `<<OTHER_STAGES_FACTS>>`, `<<ADOPTION_FACT>>`); tepat satu yang
  bertahan, label `[VARIANT …]` wajib hilang, kalimat team-keys /
  within-seconds / adopsi-nol wajib hilang bila tidak benar, dan
  bila sifat batch belum terbukti paragraf aktor tidak boleh
  di-paste. Cek yang sama dinyatakan berlaku untuk §D dan README.
- **QC-PA-4 (Low) — TERTUTUP.** Tabel bukti §C kini memisah label:
  "Post-deploy smoke test on Onyx **testnet** … 7/7 PASS (testnet)"
  dengan Where "Run record in STATUS.md … (script:
  ops/smoke-test.sh)", "GPAS approval on Onyx **testnet** — Passed
  (testnet)", dan baris mainnet terpisah ber-placeholder
  `<<MAINNET_SMOKE_RESULT>>` / `<<MAINNET_GPAS_RESULT>>` dengan
  Where catatan hasil jalan `ops/OPS.md`. Syarat §C.6 melarang
  menghapus label testnet dan menyalin angka testnet ke mainnet.
- **QC-PA-5 (Low) — TERTUTUP.** `deepLinkUrl()` (`index.html:
  874-885`) hanya memakai `origin + pathname` bila origin ada,
  bukan `"null"`, dan protokol `http(s):`; selain itu jatuh ke
  `NETWORK_CONFIG.publicFrontendUrl`
  (`https://xkreyss-arch.github.io/jejakpanen/`). Probe membuktikan
  kasus `file://` menghasilkan URL publik `?code=…#verify`, bukan
  `null/…`.
- **QC-PA-6 (Low) — TERTUTUP.** Harness tersimpan di
  `docs/frontend-probe.mjs`, mengekstrak `NETWORK_CONFIG` + helper
  asli dari `index.html` root (bukan re-implementasi), dan
  `docs/frontend-mainnet-switch.md` mencatat perintah + hasil
  jalannya. QC menjalankan ulang sendiri (di bawah) dengan hasil
  sama persis dengan yang tercatat.

### Eksekusi uji ulang (15 Des 2026)

- `cmp index.html web/index.html` — identik; md5 keduanya
  `b523a247c2507172ff16a3c8938cc90a`, 79.732 byte.
- `node docs/frontend-probe.mjs` — **27 PASS, 0 FAIL**, exit 0
  (root=web byte-identik; default Onyx testnet jujur; defaultCode
  hanya di dalam config; deep-link valid/lowercase/XSS/
  quote-breakout/500-char/terlalu-pendek/newline/duplikat;
  `innerHTML` 0; `deepLinkUrl` https dan `file://`).
- `node docs/frontend-probe.mjs --live` — **31 PASS, 0 FAIL**,
  exit 0 (jaringan mengizinkan): CORS `Access-Control-Allow-Origin:
  *` untuk origin Pages di RPC Onyx dan RPC mainnet;
  `VerifyChain(defaultCode)` di Onyx = true; mainnet
  `InvalidPkgPathError` (realm belum ada di mainnet — switch memang
  belum boleh dibalik; harness melaporkannya eksplisit).
- `node --check` pada `<script>` terekstrak — SYNTAX OK.

### Residual (non-blocking)

- **QC-PA-7 — Low.** Di dalam Varian A §C, frasa "the four
  attestations landed within seconds in one session" masih teks
  tetap varian itu. Syarat §C.4 sudah mewajibkan cek waktu atestasi
  dan penghapusan frasa itu bila tidak benar, jadi risikonya
  tergerbang prosedur; tetapi bila batch mainnet team-exercise
  atestasinya tidak dalam hitungan detik, eksekutor harus mengedit
  frasa itu manual saat paste. Saran sebelum freeze: jadikan frasa
  timing itu placeholder di Varian A, sejajar placeholder Varian B.
  Tidak menahan GO karena tidak ada klaim publik yang salah hari
  ini dan syarat paste sudah menutupinya.

GO berlaku untuk keadaan testnet sekarang + pack switch/paste
sesudah mainnet. Switch config dan paste §C tetap tergerbang
prasyaratnya sendiri (GNOT tiba, realm mainnet + GPAS + smoke
lolos, probe `--live` diulang, placeholder terisi nilai live
terverifikasi) — GO ini bukan izin membalik config lebih awal.
