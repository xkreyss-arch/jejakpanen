# Frontend mainnet switch — EXECUTED locally 16 Dec 2026, NOT yet published

> **Status update (16 Dec 2026 evening, Product Lead frontend):** organizer
> GNOT arrived (50 GNOT); realm addpkg to mainnet tx
> `DIkAh8fiY/VQyWfgBLjIY4M/jbEVsEYpMGleMfHF4BI=` at height 2326461; GPAS
> passed, enabling 2026-12-16T14:16:07Z (21:16 WIB). `NETWORK_CONFIG` in
> root `index.html` is flipped to Gno.land mainnet (`gnoland-1`,
> `https://rpc.gno.land:443`, `https://gno.land`, realm path unchanged,
> `defaultCode`/`teamExerciseCode` = `GAYO-2026-01` team-exercise batch,
> same code as testnet per PM), static prose updated, Onyx kept only as a
> labelled archive link in the footer (no automatic fallback), QR assets
> regenerated to the mainnet verify URL, `web/index.html` re-synced
> byte-identical, and `docs/frontend-probe.mjs` expectations updated to
> mainnet (offline probe 27 PASS / 0 FAIL). **Not pushed/published by this
> task.** SeedDemo is run by the PM after the realm enables, so a live
> mainnet `VerifyChain` verdict may fail until enable + SeedDemo complete
> — that is expected, not a frontend defect. The pre-switch procedure and
> evidence below are kept as the historical record / rollback reference.

Perbaikan audit #5 (docs/audit-lawan.md): frontend mainnet-first prep.
Status saat dokumen ini ditulis (15 Des 2026): **frontend tetap menunjuk
Onyx testnet dan melabelinya secara eksplisit. JejakPanen belum live di
mainnet** — deploy mainnet menunggu batch GNOT organizer (dicek 16 Des
20.00 WIB). Jangan membalik config sebelum prasyarat di bawah terpenuhi.

## Sumber frontend

- `index.html` (root repo) adalah yang disajikan GitHub Pages
  (branch `main`, root). `web/index.html` adalah salinannya.
- Keduanya **byte-identik** (md5 sama) dan harus tetap disinkronkan:
  edit root, lalu `cp index.html web/index.html`, verifikasi md5 sama.

## Yang berubah (prep ini)

1. **Satu blok config jaringan** `NETWORK_CONFIG` di awal `<script>`
   (menggantikan konstanta `REALM_ADDR`/`GNOWEB_BASE`/`RPC_BASE` yang
   tersebar). Isinya: `label`, `shortLabel`, `isTestnet`, `chainId`,
   `rpcBase`, `rpcHost`, `gnowebBase`, `realmPath`, `statusNote`,
   `defaultCode`, `teamExerciseCode`, `teamExerciseNote`,
   `publicFrontendUrl`.
   Semua panggilan RPC (`vm/qeval`), link gnoweb (demo card, verifier,
   kartu cetak/QR label, footer), teks status jaringan, dan pesan
   error/verdict diturunkan dari blok ini.
   Default sekarang: Onyx testnet (`onyx-1`,
   `https://rpc.onyx.testnets.gno.land:443`,
   `https://onyx.testnets.gno.land`), dengan label terlihat di halaman:
   *"Network: Onyx testnet — mainnet pending organizer GNOT batch
   (not live on mainnet yet)"* — di section Verify, di kartu
   cetak/QR label, dan label footer "Realm on Onyx testnet (gnoweb)".
2. **Deep-link `?code=<CODE>`**: membuka
   `https://xkreyss-arch.github.io/jejakpanen/?code=DEMO-GAYO-01`
   langsung memverifikasi batch itu (dan memilih tab demo bila kode
   demo). Tanpa parameter, halaman memverifikasi
   `NETWORK_CONFIG.defaultCode` saat tiba (sekarang `GAYO-2026-01`,
   batch team-exercise testnet; kode itu hanya tertulis di dalam
   `NETWORK_CONFIG` — tombol hint, label team-exercise, dan verifikasi
   saat tiba semuanya membaca config, tidak ada hardcode di luar). Saat verifikasi berjalan, URL disinkronkan
   via `history.replaceState` sehingga selalu bisa dibagikan; tombol
   "Copy verify deep link" ditambahkan di samping "Copy link".
   Keamanan: parameter mentah dibatasi panjang (maks 64 karakter sebelum
   diproses), dinormalisasi (trim + uppercase), dan wajib cocok
   `^[A-Z0-9-]{4,24}$`. Kode tidak valid ditolak dengan pesan generik
   **tanpa meng-echo parameter mentah**; seluruh rendering memakai
   `textContent` (tidak ada `innerHTML` di file), dan kode hanya masuk
   ekspresi qeval setelah lolos regex — tidak ada jalur XSS/injeksi dari
   `?code=`.
3. **QR label jujur**: kartu cetak (label QR) kini memuat baris jaringan
   eksplisit dari `NETWORK_CONFIG.statusNote`. Aset QR yang ada
   (`assets/qr-verify.svg/png`) menunjuk URL verify Onyx testnet dan
   `assets/README.md` menyatakannya ("Live on Onyx testnet") — jujur
   untuk keadaan sekarang; wajib diregenerasi saat switch (di bawah).
4. Kode realm tidak diubah. Tidak ada klaim mainnet di mana pun.

## Cara switch ke mainnet nanti (satu tempat + checklist)

Prasyarat — SEMUA harus terpenuhi dulu:

- [ ] Batch GNOT organizer tiba (atau perintah baru Naufal); jangan beli
      GNOT tanpa perintah.
- [ ] Realm ter-deploy di mainnet dengan key deployer yang sama, GPAS
      mainnet lolos, `Deployer()` terbukti, SeedDemo + batch nyata +
      smoke test mainnet PASS (ops/deploy-runbook.md §7).
- [ ] Probe CORS RPC mainnet diulang dari origin Pages (lihat bukti di
      bawah — `Access-Control-Allow-Origin: *` teramati 15 Des, tapi
      verifikasi ulang saat switch, jangan diasumsikan).

Langkah switch:

1. Di `index.html`, ubah **hanya** nilai `NETWORK_CONFIG` menjadi:
   `label: "Gno.land mainnet"`, `shortLabel: "mainnet"`,
   `isTestnet: false`, `chainId: "gnoland-1"`,
   `rpcBase: "https://rpc.gno.land:443"`, `rpcHost: "rpc.gno.land"`,
   `gnowebBase: "https://gno.land"`, `realmPath` **tidak berubah**
   (path permanen sama), `statusNote: "Network: Gno.land mainnet"`,
   `defaultCode: "<kode batch non-demo mainnet terverifikasi>"`
   (**jangan** asumsikan kode testnet terbawa — bila kode mainnet
   beda, frontend yang tidak diubah akan membuka verifikasi kode
   testnet dan menampilkan "not found" di detik pertama jalur juri),
   dan `teamExerciseCode`/`teamExerciseNote`: isi hanya bila batch
   mainnet itu benar-benar team exercise (semua kunci aktor dipegang
   tim); bila aktor independen genuine mengatestasi dengan kunci
   sendiri, set `teamExerciseCode: ""` agar label team-exercise
   **tidak** tampil untuk batch-nya. `publicFrontendUrl` tidak
   berubah. Nilai persis ini juga tertulis di komentar blok config.
2. Perbarui prosa statis yang masih menyebut testnet:
   `grep -n "Onyx\|onyx.testnets" index.html` — section Verify intro,
   Trust ("Testnet first"), FAQ, footer (link explorer + fineprint),
   noscript. Link footer realm dan label jaringan ter-update otomatis
   dari config; sisanya teks statis. Sekaligus pastikan tidak ada
   kode batch lama tertinggal di luar config:
   `grep -n "GAYO-2026-01" index.html` wajib **0 hasil** sesudah
   switch (sebelum switch: hanya 2 baris di dalam `NETWORK_CONFIG`,
   yaitu `defaultCode` dan `teamExerciseCode`).
3. Regenerasi QR ke URL mainnet dan perbarui `assets/README.md`:
   `cd assets && python3 qrgen.py "https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/DEMO-GAYO-01" qr-verify.svg qr-verify.png`
   lalu scan-test dengan ponsel.
4. `cp index.html web/index.html`, cek md5 identik.
5. Probe ulang dengan harness tersimpan (di bawah) —
   `node docs/frontend-probe.mjs --live` — sesuaikan ekspektasi
   harness bila default sudah mainnet, lalu QC/QA probe verdict
   sebelum push. Rollback = kembalikan nilai config Onyx (termasuk
   `defaultCode`/`teamExerciseCode` testnet) dan `cp` ulang ke
   `web/index.html`.

Catatan fallback: prep ini sengaja **tidak** menambahkan fallback
otomatis testnet↔mainnet — satu jaringan aktif yang berlabel jelas
lebih jujur daripada verdict yang diam-diam berasal dari chain lain.
Bila setelah switch ingin menautkan realm testnet lama sebagai arsip,
tambahkan link statis berlabel "Onyx testnet (archive)" di footer.

## Bukti probe (harness tersimpan — QC-PA-6)

Klaim probe di dokumen ini sekarang bisa diaudit ulang dari repo:
harness-nya tersimpan di `docs/frontend-probe.mjs`. Harness
mengekstrak `NETWORK_CONFIG` + helper asli dari `index.html` root
(bukan re-implementasi) dan mengujinya.

```bash
node docs/frontend-probe.mjs          # offline
node docs/frontend-probe.mjs --live   # + probe live read-only
```

Hasil jalan 15 Des 2026 (sesudah perbaikan QC-PA-2/PA-5):

- Offline: **27 PASS, 0 FAIL** — root = `web/index.html` byte-identik;
  default Onyx testnet (`isTestnet: true`, `chainId: "onyx-1"`, RPC/
  gnoweb Onyx, statusNote "mainnet pending … not live on mainnet");
  `defaultCode` valid dan hanya muncul di dalam `NETWORK_CONFIG`;
  deep-link: valid diterima, lowercase dinormalisasi, XSS
  (`<script>…`) ditolak, quote-breakout qeval ditolak, 500 karakter
  ditolak, terlalu pendek ditolak, newline ditolak, duplikat
  `?code=` ambil pertama; `innerHTML` 0; `deepLinkUrl` di `file://`
  jatuh ke `publicFrontendUrl` (bukan `null/…`).
- `--live`: **31 PASS, 0 FAIL** — tambahan: CORS
  `Access-Control-Allow-Origin: *` dari origin Pages pada
  `rpc.onyx.testnets.gno.land` **dan** `rpc.gno.land`; qeval
  `VerifyChain(defaultCode)` read-only di Onyx → `(true bool)`;
  qeval yang sama di mainnet → `InvalidPkgPathError` (realm memang
  belum ada di mainnet — konfirmasi switch belum boleh dibalik;
  harness melaporkan keadaan ini eksplisit, bukan mengasumsikannya).
- `node --check` pada `<script>` terekstrak: SYNTAX OK (cek terpisah
  dari harness).
- `python3 -m http.server` + curl `/`, `/index.html`, `/web/index.html`,
  `/?code=DEMO-GAYO-01`: semua HTTP 200, label jaringan jujur hadir
  (cek manual 15 Des; harness tidak mengulang cek server lokal ini).

Probe live bersifat read-only (tanpa sign/broadcast). CORS mainnet
yang teramati hari ini bukan jaminan saat switch — jalankan ulang
`--live` sebagai prasyarat switch.

## Risiko

- Prosa statis testnet (langkah 2) mudah terlewat saat switch →
  halaman bisa berlabel mainnet di config tapi masih berkata testnet
  di teks; grep checklist di atas wajib.
- CORS mainnet teramati hari ini bukan jaminan saat switch → probe
  ulang prasyarat (`node docs/frontend-probe.mjs --live`).
- `defaultCode`/`teamExerciseCode` mudah terlewat saat switch →
  frontend mainnet membuka kode testnet ("not found") atau melabeli
  batch aktor genuine sebagai team exercise. Langkah 1–2 checklist
  di atas (termasuk grep kode lama = 0) wajib; harness juga gagal
  bila kode default muncul di luar `NETWORK_CONFIG`.
- `history.replaceState` mengubah URL saat tiba (menambah `?code=`);
  dibungkus try/catch untuk `file://`/iframe sandbox.
- Deep-link tidak valid menampilkan pesan "doesn't look right" dan
  tidak memverifikasi batch default — disengaja, agar link rusak tidak
  menyamar sebagai verdict batch lain.
