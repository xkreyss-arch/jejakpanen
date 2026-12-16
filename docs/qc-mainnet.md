# QC JejakPanen — Fase Mainnet (independen dari builder)

**Vonis QC: GO** — 0 Critical, 0 High, 1 Medium, 7 Low/Note.
Mainnet live dan klaim PM terverifikasi ulang dari sumber primer (RPC
mainnet, GPAS, gnoweb, frontend hosted), bukan dari dokumen tim.
Temuan Medium/Low di bawah tidak menghalangi jalur juri, tetapi wajib
dibaca PM sebelum freeze 17 Des 2026 18.00 WIB; tidak ada yang
memerlukan perubahan kode realm.

- Waktu QC: 16 Des 2026 ~21:24–21:34 WIB (14:24–14:34 UTC).
- QC independen: tidak mengubah kode/frontend/video, tidak commit.
  Satu-satunya file yang ditulis QC adalah dokumen ini.
- Realm: `gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen`
  di chain `gnoland-1`, RPC `https://rpc.gno.land:443`.
- Skill desain yang benar-benar dibaca dan dipakai:
  - `frontend-design` (`~/workspace/custom-skills/frontend-design/SKILL.md`)
    — menilai hero sebagai hal paling khas dari subjek (kartu paspor
    batch + stempel DEMO), bahasa polos dari sudut pengguna (bukan
    jargon sistem), dan kegagalan/kekosongan sebagai arahan, bukan
    suasana; juga menguji apakah tampilan terasa templated generik.
  - `accessibility-wcag` (`~/workspace/custom-skills/accessibility-wcag/SKILL.md`)
    — checklist statis + runtime: semantik, keyboard/fokus, nama
    aksesibel, label form, kontras (dihitung, bukan dikira), motion,
    live region, reflow 320px. Severity temuan a11y mengikuti definisi
    skill itu (Critical/Warning/Note), dipetakan ke skala QC di bawah.

## Metode (bukti mentah, bukan klaim dokumen)

1. RPC mainnet langsung via `curl` (proxy VM): `/status`,
   `abci_query` untuk `vm/qpkgmeta_json`, `bank/balances/<addr>`,
   `auth/accounts/<addr>`, `vm/qeval` (`VerifyChain` ×5 kode,
   `BatchCount`, `Deployer`, `DemoSeeded`, `GetBatch` ×2),
   `/tx?hash=0x…` untuk 3 tx klaim, `/block?height=` untuk 4 height
   atestasi (hash tx dihitung ulang sha256 dari bytes tx di blok).
2. GPAS mainnet `https://gpas.gno.land/?path=…` (HTML mentah).
3. gnoweb mainnet HTTP: home, `:batch/GAYO-2026-01`,
   `:verify/GAYO-2026-01`, `:batch/DEMO-GAYO-01`, `:verify/NOPE-404`.
4. Smoke test repo dijalankan sendiri dengan env mainnet:
   `RPC_URL=https://rpc.gno.land:443 GPAS_URL=https://gpas.gno.land
   EXPECT_CHAIN=gnoland-1 ops/smoke-test.sh g1guny…tgjh`.
5. Probe frontend repo dijalankan sendiri: `node docs/frontend-probe.mjs --live`.
6. Frontend hosted `https://xkreyss-arch.github.io/jejakpanen/?code=GAYO-2026-01`
   diunduh dan di-md5 melawan `index.html` lokal; QR hosted di-md5
   melawan lokal; QR diregenerasi ke `/tmp` dari URL klaim dan
   dibandingkan byte-per-byte.
7. Screenshot Chromium headless (Playwright chromium-1187) desktop
   1280×900, mobile 360×740 dan 320×700 (emulasi CDP
   `Emulation.setDeviceMetricsOverride`, bukan `--window-size` yang
   memotong layout <500px), untuk `?code=GAYO-2026-01`, `NOPE-404`,
   `DEMO-GAYO-01`, kode invalid, dan tanpa kode. Catatan jujur:
   Chromium di VM tidak bisa memakai proxy egress berautentikasi
   (`ERR_NO_SUPPORTED_PROXIES`), jadi halaman yang di-screenshot
   adalah salinan `/tmp` dari file hosted yang byte-identik, dengan
   satu-satunya perubahan `rpcBase` diarahkan ke relay lokal yang
   meneruskan `abci_query` ke `rpc.gno.land` sungguhan. Logika
   verdict, teks, dan data chain-nya asli; yang direlai hanya
   transport. Kesetaraan hosted↔lokal dibuktikan md5, bukan diasumsikan.
8. Konsistensi klaim: `README.md`, `docs/dorahacks-pack.md`,
   `docs/dorahacks-mainnet-update.md`, `docs/frontend-mainnet-switch.md`,
   `STATUS.md`, `assets/README.md`, dan diff commit `12a9fa0`.

## Verifikasi klaim PM — hasil per klaim

| Klaim PM | Bukti QC sendiri | Hasil |
|---|---|---|
| Saldo awal 50 GNOT dari organizer | Saldo kini `37380300ugnot` (37,3803 GNOT), akun 3265153, sequence 7. Selisih dari 50 = 12,6197 GNOT terpakai, konsisten dengan addpkg+SeedDemo+pendanaan aktor+atestasi. `tx_search` RPC mainnet membalas 404, jadi transfer masuk 50 GNOT tidak bisa dibuktikan ulang dari RPC publik dengan cara ini. | **Konsisten, tidak terbukti langsung** (Low-6) |
| addpkg tx `DIkAh8fiY/VQyWfgBLjIY4M/jbEVsEYpMGleMfHF4BI=` h2326461 | `/tx` mainnet: height 2326461, index 0, `success:true`, GasUsed 53234804. `qpkgmeta`: `status:"live"`, creator = deployer, height 2326461, max_deposit 7000000ugnot. | **Terbukti** |
| GPAS passed, enabling 2026-12-16T14:16:07Z | GPAS mainnet HTTP 200: status `passed`, kolom "Verdict at" = `2026-12-16T13:16:07Z`. Jam "enabling 14:16:07Z" tidak tampil di halaman GPAS; realm terbukti live (qpkgmeta) dan SeedDemo masuk ~14:18Z, jadi enabling ≈ verdict+1 jam masuk akal, tetapi sumber jam enabling tidak bisa ditunjuk dari GPAS. | **Passed terbukti; jam enabling tidak terverifikasi dari GPAS** (Low-1) |
| SeedDemo tx `Fv5TDmZa5G4zdJ/SYl9MgRU2tU6AYhBbLzz1yBbe0fo=` h2327408 | `/tx`: height 2327408, sukses. `DemoSeeded()` = `(true bool)`. `VerifyChain` DEMO-GAYO-01/TORAJA-01/BALI-01 semua `(true bool)`. | **Terbukti** |
| CreateBatch tx `HLeh2IaA/10Lc+Iu+F2SD70FuXjqq4W7KCkIAvZJC6s=` h2327422 | `/tx`: height 2327422, sukses. `GetBatch("GAYO-2026-01")`: status `verified`, 4 tahap, organizer = deployer, created-at-block 2327422, demo=false, recalled=false. | **Terbukti** |
| Attest h2327427–2327431 | Hash tx dihitung ulang dari isi blok: h2327427 memuat `lwXRITpE9uUSdSGbt/ivTec5QkZs/DDQN7wqxG1lkxM=` (farmer), h2327429 `DH4p5nTJY4/4SyyeonmJhZDtBtGU4Lwn2hJeVhBgGHY=` (coop), h2327430 `gIb+PPLl0K6x6u4YA5GSX7ok5YRtF0vB2mmeVB9OkAY=` (processor), h2327431 `/Iq3veTsW1jTL6TQlqnRbV4AE0wT/A3VFX5aYSXkG4o=` (roaster) — cocok STATUS.md. `VerifyChain("GAYO-2026-01")` = `(true bool)`. | **Terbukti** |
| Smoke 7/7 | Dijalankan ulang QC dengan env mainnet: **PASS 7/7** (rpc gnoland-1, GPAS passed, qpkgmeta live, render home+batch, VerifyChain DEMO true, Deployer cocok), exit 0. Height saat jalan 2327542. | **Terbukti** |
| BatchCount / Deployer | `BatchCount()` = `(4 int)` (3 DEMO + GAYO-2026-01). `Deployer()` = `g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh`. | **Terbukti** |
| Frontend hosted mainnet commit 12a9fa0 | Hosted HTTP 200, 80.686 byte, md5 `5e10177ec5ea3df078da821852bf4be0` = `index.html` lokal = `web/index.html`. Config hosted: `label "Gno.land mainnet"`, `isTestnet:false`, `chainId gnoland-1`, RPC `rpc.gno.land:443`, gnoweb `https://gno.land`, default+teamExercise `GAYO-2026-01`. Commit lokal HEAD `12a9fa0`. | **Terbukti** |
| gnoweb mainnet live | Home/batch/verify/demo semua HTTP 200. Batch GAYO menampilkan Status verified, 4 tahap tercentang berurutan, organizer deployer. `:verify/NOPE-404` HTTP 200 tanpa klaim verified. | **Terbukti** |
| QR payload mainnet | QR hosted = QR lokal (md5 `54c6afff…`). Regenerasi dari `https://gno.land/r/g1guny…tgjh/jejakpanen:verify/DEMO-GAYO-01` menghasilkan SVG+PNG byte-identik dengan yang terbit. Payload terbukti; scan ponsel fisik belum dilakukan QC. | **Terbukti (payload)** |

## Frontend hosted — perilaku teramati (bukan dibaca dari kode saja)

- Deep-link `?code=GAYO-2026-01`: halaman auto-scroll ke section
  Verify dan memverifikasi saat tiba. Verdict tampil:
  "✓ MATCH — hash chain verified live on-chain", status `verified`,
  stages `4 / 4 (chain complete)`, batch type persis
  "Live non-demo batch registered by the team — all four actor keys
  held by the team". Label team-exercise tampil di verdict dan di
  hint form. Head hash `d954f3fb…` cocok `GetBatch` RPC QC.
- `?code=DEMO-GAYO-01`: verdict "✓ MATCH … · DEMO DATA", batch type
  "Demo data — fictional, labelled on-chain", kartu cetak ber-badge
  "DEMO DATA". Label demo tidak bisa hilang di jalur ini.
- `?code=NOPE-404`: jujur. Headline "No batch “NOPE-404” on-chain.",
  penjelasan "not found, not a tampered chain", proof-line
  `VerifyChain("NOPE-404") → (false bool)`. RPC QC sendiri:
  `VerifyChain` false dan `GetBatch` panic `unknown batch code
  NOPE-404` — logika frontend cocok dengan perilaku chain.
  (Cacat kecil kartu cetaknya: Low-4.)
- Kode invalid (`?code=<script>`): "That code doesn't look right."
  tanpa meng-echo parameter mentah, tanpa verdict batch lain.
  `innerHTML` 0 di file; probe deep-link 27/27 offline PASS.
- Tanpa `?code=`: URL disinkronkan ke `?code=GAYO-2026-01` dan
  verdict MATCH tampil (pengunjung biasa langsung melihat bukti
  hidup, bukan halaman kosong).
- Arsip testnet: hanya satu link footer berlabel
  "Onyx testnet realm (archive)". Tidak ada fallback otomatis —
  verdict tidak pernah diam-diam berasal dari chain lain. Ini
  pilihan yang benar; yang salah hanya kata "fallback" di README
  (Low-2).
- Probe repo `--live`: 31 PASS / 0 FAIL, tetapi lihat Low-7 soal
  kekuatan asersinya untuk mainnet.
- Video hosted: HTTP 206 (range) `video/mp4` di URL yang sama.
  QC tidak menilai isi potong-ulang video di putaran ini (di luar
  daftar periksa yang diberikan); README sendiri menyatakan file
  hosted masih potongan era testnet sampai re-cut terbit — jangan
  paste teks yang mengesankan video mainnet sebelum itu berubah.

## Feel/UX — mata penonton, juri, pengguna awam

Dinilai dari screenshot desktop 1280×900 + mobile 360×740 + 320×700
(metode relay di atas), memakai kacamata `frontend-design`
(hero = hal paling khas subjek; bahasa pengguna, bukan sistem;
kegagalan = arahan) dan `accessibility-wcag` (reflow, kontras,
fokus, live region).

### Yang sudah beres (sesudah perbaikan frontend agent)

- **Tiga detik pertama jelas.** Hero: eyebrow "Indonesian coffee ·
  from farmer to roaster", badge hijau besar "Live on Gno.land
  mainnet — No wallet needed to check a batch", headline serif
  "Every harvest leaves a trail. Now anyone can follow it.", dan
  kartu paspor batch berstempel DEMO DATA dengan 4 tahap
  petani→koperasi→processor→roaster. Penonton awam langsung paham
  ini apa; juri langsung melihat mainnet + label demo jujur.
  Ini bukan template SaaS generik: palet kopi (cream/espresso/
  terracotta), serif Georgia, kartu paspor berjahit dashed —
  pilihan yang lahir dari subjeknya.
- **Status terbaca besar.** Verdict MATCH adalah headline serif
  clamp 1,45–1,75rem di kotak hijau; STATUS `verified` dan
  `4 / 4` tampil sebagai fakta besar, bukan baris kecil.
- **Satu aksi utama jelas.** Di section Verify hanya ada satu
  tombol primer "Verify live on-chain"; deep-link bahkan tidak
  butuh aksi sama sekali (auto-verify + auto-scroll ke Verify).
- **Jargon tidak mendominasi permukaan.** Detail teknis
  (`abci_query`, `vm/qeval`, qeval tak bertanda tangan) dilipat di
  `<details>` "How this check works (technical detail)" dan di
  proof-line kecil di bawah verdict. Permukaan utama berbahasa
  manusia: "Got a code on a sack or a bag? Follow its trail."
- **Alamat panjang tidak merusak layout.** URL gnoweb panjang di
  kartu cetak dan head hash 64 hex membungkus rapi
  (`overflow-wrap:anywhere`); terukur `scrollWidth == innerWidth`
  di 320, 360, dan 1280 — nol scroll horizontal. (Screenshot awal
  QC yang tampak terpotong adalah artefak `--window-size` Chromium
  <500px, dibuktikan salah oleh pengukuran CDP; bukan defect produk.)
- **Mobile sempit rapi.** Di 360px: nav menyusut jadi brand +
  tombol "Verify a batch", badge mainnet membungkus dua baris
  tanpa pecah, input+ tombol verify full-width ≥52px, tab demo
  full-width. Di 320px tetap tanpa overflow.
- **Kosong/error/sukses berbahasa manusia.** Sukses = MATCH +
  fakta batch. Tidak ditemukan = "No batch … on-chain" + arahan
  cek kode di karung. Invalid = "That code doesn't look right" +
  format yang benar. RPC mati (dari kode + probe): "Couldn't reach
  the mainnet RPC — no verdict", tidak pernah mengarang verdict.
- **Aksesibilitas dasar kuat** (checklist `accessibility-wcag`):
  `lang="en"`, skip link, landmark header/main/footer, hierarki
  h1→h2 bersih, label form terhubung + `aria-describedby`,
  hasil di `role="status" aria-live="polite"`, `:focus-visible`
  outline 3px, `prefers-reduced-motion` dihormati, target sentuh
  primer ≥48px. Kontras terhitung: ink/cream 15,80:1, muted/cream
  8,23:1, eyebrow terracotta/cream 5,42:1, putih/tombol terracotta
  5,72:1, leaf/badge 7,63:1, footer 10,12–11,02:1 — semua lolos
  AA teks normal (≥4,5:1).

### Temuan feel/UX (sebelum → sesudah, nilai ulang QC)

Perbandingan sebelum = commit `f4d63b7` (era testnet), sesudah =
`12a9fa0` (mainnet-first + feel/UX pass), dari diff + screenshot.

| Aspek | Sebelum (f4d63b7) | Sesudah (12a9fa0, teramati QC) | Nilai ulang |
|---|---|---|---|
| Identitas jaringan di 3 detik pertama | Label "Onyx testnet — mainnet pending … (not live on mainnet yet)" | Badge hero hijau "Live on Gno.land mainnet", brand "Coffee provenance · Mainnet", network-note besar di Verify + kartu cetak | **Sembuh** |
| Kesan produk vs demo | Demo dan testnet bercampur di permukaan | Stempel DEMO DATA di kartu hero, verdict DEMO berlabel, batch non-demo berlabel team-exercise persis di verdict | **Sembuh** |
| Jargon di permukaan | RPC/qeval disebut di prosa utama Verify | Dilipat ke `<details>` teknis + proof-line kecil | **Sembuh** |
| Alamat/hash panjang | Berisiko overflow (belum ada `overflow-wrap` menyeluruh) | `overflow-wrap:anywhere` di result/passport/footer; terukur nol overflow 320–1280 | **Sembuh** |
| Verdict sebagai status besar | Headline verdict lebih kecil | Serif clamp s.d. 1,75rem, fakta STATUS/STAGES besar | **Sembuh** |
| Kartu cetak/QR | URL testnet, tanpa QR di halaman | URL mainnet + label jaringan, **tetapi tetap tanpa gambar QR** padahal teksnya "Scan the trail" | **Belum sembuh → Medium-1** |
| Posisi verdict deep-link | Auto-scroll ke Verify | Sama; desktop headline verdict terlihat di tepi bawah viewport pertama, mobile verdict masih di bawah fold (form dulu) | **Sebagian → Low-5** |

## Temuan (severity)

### Critical / High
Tidak ada.

### Medium
- **Medium-1 — Kartu cetak berkata "Scan the trail" tetapi tidak ada
  QR yang bisa di-scan di halaman.** `index.html` tidak memuat gambar
  QR sama sekali (grep `qr` hanya komentar); aset
  `assets/qr-verify.svg/png` ada di repo dan payload-nya terbukti
  mainnet `:verify/DEMO-GAYO-01`, tetapi tidak ditampilkan di kartu
  cetak, dan hanya untuk batch DEMO. URL teks di kartu adalah
  `:batch/<CODE>` (bukan `:verify/…`), panjang, dan harus diketik
  manual oleh pembeli. Untuk produk yang cerita jualnya "QR di
  karung kopi", ini lubang feel/fungsi paling terasa di mata juri
  dan pengguna awam. Tidak menghalangi jalur juri 60 detik.
  Perbaikan minimal sebelum freeze bila sempat: tampilkan QR aset
  yang ada di kartu cetak untuk DEMO-GAYO-01 dan/atau ubah teks
  "Scan" menjadi jujur; jangan janjikan QR per-batch yang belum ada.

### Low / Note
- **Low-1 — Jam enabling GPAS tidak bisa ditunjuk.** Semua dokumen
  menulis "GPAS passed, enabling 2026-12-16T14:16:07Z", tetapi
  halaman GPAS menampilkan "Verdict at 2026-12-16T13:16:07Z" dan
  tidak menampilkan jam enabling. Realm terbukti live, jadi ini
  soal ketertelusuran angka, bukan status. Bila juri mengeklik GPAS,
  ia melihat 13:16. Samakan redaksi (mis. "GPAS verdict passed
  13:16:07Z, realm live sesudahnya") atau tunjuk sumber jam enabling.
- **Low-2 — Kata "fallback" di README menyesatkan.** README (3 tempat)
  menyebut testnet "labeled archive fallback", padahal frontend
  sengaja tanpa fallback otomatis; testnet hanya link arsip footer.
  Ubah jadi "labeled archive link" agar tidak menjanjikan perilaku
  yang tidak ada.
- **Low-3 — Dokumen basi yang bisa salah paste.** `docs/dorahacks-pack.md`
  masih berheader "DO NOT SUBMIT YET … Testnet is LIVE" (paket era
  testnet; yang berlaku `docs/dorahacks-mainnet-update.md`).
  `docs/frontend-mainnet-switch.md` berjudul "NOT yet published"
  padahal hosted terbukti mainnet. `STATUS.md` masih menulis frontend
  "publish berikutnya". Ketiganya tidak salah sebagai catatan
  sejarah, tetapi berisiko dibaca sebagai status kini oleh agen
  paste. Beri banner "superseded" satu baris di ketiganya.
- **Low-4 — Kartu cetak ikut berubah untuk batch yang tidak ada.**
  Sesudah `NOPE-404`, kartu cetak menampilkan kode NOPE-404, URL
  batch-nya, dan badge "JEJAKPANEN BATCH" seolah batch sah yang siap
  dicetak. Verdict-nya sendiri jujur; kartunya yang tidak. Idealnya
  kartu tidak diperbarui / diberi tanda "not found" untuk kode tak
  dikenal.
- **Low-5 — Di mobile, verdict deep-link masih di bawah fold.**
  Auto-scroll berhenti di awal section Verify; di 360×740 yang
  terlihat adalah judul, badge jaringan, penjelasan, dan form —
  headline MATCH baru terlihat setelah scroll ±1 layar (desktop:
  headline terlihat di tepi bawah viewport). Juri yang membuka
  deep-link dari ponsel bisa mengira belum ada hasil. Perbaikan
  kecil: scroll ke kotak hasil, bukan ke awal section, khusus
  jalur deep-link.
- **Low-6 — Saldo awal 50 GNOT tidak terbukti langsung oleh QC.**
  Saldo kini 37,3803 GNOT dan aritmetikanya konsisten, tetapi
  `tx_search` RPC mainnet 404 sehingga transfer organizer tidak
  bisa diverifikasi ulang dari RPC publik. Klaim "50 GNOT diterima"
  di README/DoraHacks bersandar pada catatan tim, bukan bukti yang
  bisa diklik juri. Bukan alasan menahan GO; jangan naikkan klaim
  melebihi itu.
- **Low-7 — Probe live tidak mengassert mainnet.** `frontend-probe.mjs
  --live` mengassert `VerifyChain(defaultCode)` di Onyx = true,
  tetapi untuk mainnet hanya "known state (absent or bool)" — probe
  akan tetap hijau bila mainnet mengembalikan false. QC membuktikan
  mainnet true secara manual dan smoke mengassert DEMO mainnet,
  jadi ini lubang regresi, bukan defect produk. Ketatkan asersi
  mainnet menjadi `= true` sebelum freeze.
- **Note a11y** — Tombol tab demo diawali emoji (🌋⛰️🍊) yang akan
  dibacakan screen reader; nama aksesibel tetap jelas karena teks
  kode mengikuti. Bahasa halaman Inggris (`lang="en"`) untuk produk
  kopi Indonesia: keputusan pasar yang sah untuk juri internasional,
  dicatat saja. Fokus keyboard dan urutan tab tidak diuji runtime
  penuh oleh QC (statis: elemen asli `<button>/<a>/<input>`, tanpa
  `tabindex>0`, skip link ada) — "needs manual verification" sesuai
  skill, bukan dianggap lolos diam-diam.

## Konsistensi klaim README / paket DoraHacks

- Tidak ada klaim aktor independen di mana pun yang QC baca. README
  dan `dorahacks-mainnet-update.md` menyatakan persis: GAYO-2026-01
  team exercise (organizer = deployer, 4 kunci aktor dipegang dan
  didanai tim), adopsi independen **zero**, DEMO- berlabel DEMO DATA
  di mainnet dan testnet. Ini cocok dengan fakta on-chain QC
  (organizer = deployer; aktor berbeda dari deployer tetapi
  kepemilikan kuncinya dinyatakan tim sendiri).
- Dua baris pertama Details di paket update persis format resmi:
  `Mainnet deployment link: https://gno.land/r/g1guny…tgjh/jejakpanen`
  dan `Mainnet realm or package path: gno.land/r/g1guny…tgjh/jejakpanen`,
  diikuti jalur juri 60 detik yang ketiga langkahnya QC buktikan
  bekerja (deep-link MATCH, gnoweb batch/verify 200, NOPE-404 jujur).
- Angka bukti di README/paket (tx, height, smoke 7/7 mainnet+testnet,
  19/19, 40/40, 180 kombinasi) tidak ada yang QC temukan disalin
  dari testnet ke mainnet; smoke mainnet QC jalankan sendiri 7/7.
  Pengecualian ketertelusuran: jam enabling GPAS (Low-1) dan saldo
  awal 50 GNOT (Low-6).
- Gerbang pra-paste paket update (§6) menurut QC: frontend hosted
  mainnet-first **terpenuhi**; tiga link jalur juri **terpenuhi**;
  fakta team-exercise/adopsi-nol **masih benar**; video potong ulang
  mainnet **belum terpenuhi** (hosted masih potongan lama menurut
  README sendiri) — paste jangan mengesankan video mainnet sebelum
  re-cut terbit, sesuai peringatan paket itu sendiri.

## Vonis

**GO untuk fase mainnet.** Realm live di mainnet dengan GPAS passed,
SeedDemo + batch team-exercise teratestasi penuh dan terverifikasi
hash-chain-nya, frontend hosted mainnet-first byte-identik dengan
commit 12a9fa0, deep-link/NOPE-404/label demo/team-exercise/arsip
testnet/QR payload semua berperilaku jujur, dan feel/UX sesudah
perbaikan lolos mata penonton-juri-awam (3 detik jelas, status
besar, satu aksi, jargon terlipat, nol overflow 320–1280, kontras
AA). Satu Medium (kartu cetak tanpa QR) dan tujuh Low/Note di atas
adalah pekerjaan poles sebelum freeze, bukan penghalang deploy,
update DoraHacks, atau deadline. QC tidak mengubah apa pun selain
dokumen ini dan tidak commit.
