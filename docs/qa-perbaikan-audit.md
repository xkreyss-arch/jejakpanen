# QA Perbaikan Audit JejakPanen — Verifikasi Independen

Lead QA independen, tim PM eksekusi perbaikan audit, 15 Des 2026 ~11:31 WIB.
Semua di bawah diverifikasi sendiri dengan perintah yang dijalankan QA
(bukan mengutip laporan divisi). Tidak ada file lain yang diubah QA,
tidak ada commit.

## Vonis: PASS (dengan 2 catatan non-blocking)

Kelima butir tugas lolos. Catatan: (1) frontend hasil perbaikan masih
**lokal, belum ter-publish** ke GitHub Pages — deep-link `?code=` dan
label jaringan eksplisit baru hidup di publik setelah push/publish dan
wajib diverifikasi ulang di hosted sesudahnya; (2) `docs/pasca-mainnet-pack.md`
§2 masih mendeskripsikan keadaan frontend lama (tiga konstanta terpisah,
rencana toggle/fallback) yang sudah digantikan implementasi
`NETWORK_CONFIG` + `docs/frontend-mainnet-switch.md` — selaraskan sebelum
eksekusi 16 Des agar eksekutor tidak bingung. Keduanya tidak menggagalkan
butir yang diuji, tapi (1) menentukan kapan perbaikan benar-benar
terlihat juri.

---

## 1. README jalur juri — link hidup: PASS

`curl -sIL` (HEAD) + `curl -sL` (GET) atas semua URL di blok
"Judge path" README (baris 1–65):

| URL | HEAD | GET |
|---|---|---|
| `https://xkreyss-arch.github.io/jejakpanen/` (frontend) | 200 `text/html` | 200, 72.201 byte |
| `.../jejakpanen:verify/GAYO-2026-01` (verify page) | 405* | 200, 70.651 byte |
| `.../jejakpanen:batch/GAYO-2026-01` (timeline) | 405* | 200, 67.030 byte |
| `.../jejakpanen` (realm home) | 405* | 200, 65.388 byte |
| `https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4` | 200 `video/mp4` | 200, 5.230.423 byte |
| `https://github.com/xkreyss-arch/jejakpanen` | 200 | 200, 324.957 byte |
| `https://gno.land` | — | 200 |

\* gnoweb menjawab HEAD dengan 405; GET 200 — link hidup, bukan mati.

Isi halaman (bukan sekadar status): verify page memuat `GAYO-2026-01`
16×, `MATCH` 17×, `verified`; timeline memuat `GAYO-2026-01` 11× dan
keempat peran Farmer/Cooperative/Processor/Roaster + `verified`.
Link DoraHacks di README (`https://dorahacks.io/build/54584`): GET
dengan UA browser 200, 279.198 byte, `<title>JejakPanen | Buidls |
DoraHacks</title>` (curl polos kena 405 bot-filter — bukan link mati).
File bukti yang dirujuk tabel test-evidence ada: `realm/TEST-EVIDENCE.md`,
`docs/qc-report.md`, `ops/smoke-test.sh`.

## 2. Frontend lokal, label testnet, deep-link, identik: PASS

**Identik:** `cmp index.html web/index.html` exit 0; sha256 keduanya
`48673f783e9d5437d60830a7187e17c4b2ae1bd84e7d391ccb451c6750e3b577`
(76.968 byte).

**Termuat lokal:** `python3 -m http.server 18765`, lalu curl `/`,
`/index.html`, `/web/index.html`, `/?code=GAYO-2026-01`,
`/?code=NOPE-404`, `/?code=%3Cscript%3E` — semua HTTP 200,
76.968 byte, `text/html`. `node --check` atas `<script>` terekstrak: OK.
`grep -c innerHTML index.html` = 0.

**Perilaku nyata (bukan baca kode):** harness Node menjalankan script
asli `index.html` dengan stub DOM minimal dan `fetch` sungguhan ke RPC
Onyx (`vm/qeval` `VerifyChain`+`GetBatch`):

| Skenario | Hasil teramati |
|---|---|
| `?code=GAYO-2026-01` (valid) | class `result show ok`; "✓ MATCH — hash chain verified live on-chain", Status `verified`, 4/4 stages, head hash `d0ff81cc…3315`; URL disinkronkan `/?code=GAYO-2026-01#verify` |
| `?code=NOPE-404` (well-formed, tak dikenal) | class `warn`; "No batch “NOPE-404” on-chain… VerifyChain returned false… “not found”, not a tampered chain" + proof-line `(false bool)` — jujur, tanpa verdict karangan |
| `?code=<script>alert(1)</script>` (invalid/XSS) | class `err`; "That code doesn't look right… 4–24 characters A–Z, 0–9, hyphens"; input dikosongkan, parameter mentah **tidak di-echo**, tidak ada panggilan qeval |
| `?code=ab` (terlalu pendek) | sama: ditolak generik, tanpa echo |
| tanpa parameter | default memverifikasi `GAYO-2026-01` → MATCH ok (perilaku lama dipertahankan) |

**Label testnet jujur:** di semua skenario `network-note` dan kartu
cetak menampilkan persis "Network: Onyx testnet — mainnet pending
organizer GNOT batch (not live on mainnet yet)"; `NETWORK_CONFIG`
`isTestnet: true`, `chainId: "onyx-1"`, RPC/gnoweb Onyx. Grep klaim
mainnet di `index.html` hanya menemukan negasi ("NOT live on mainnet
yet") dan komentar instruksi switch masa depan — tidak ada klaim
mainnet live.

**Catatan publish (non-blocking untuk butir ini, penting untuk juri):**
hosted GitHub Pages saat QA berjalan masih versi lama (72.201 byte vs
lokal 76.968). Harness yang sama atas HTML hosted membuktikan: default
arrival tetap MATCH `verified` 4/4 dan label testnet hadir di prosa,
tetapi `?code=` **diabaikan** (selalu verifikasi default) dan belum ada
`network-note` eksplisit. Jadi jalur juri README benar hari ini, namun
perbaikan deep-link/label baru terasa publik setelah push — verifikasi
ulang hosted (byte + harness) sesudah publish, sebelum mengklaimnya.

## 3. `docs/submission-update-pack.md` struktur paste: PASS

Parser blok fenced ` ```text ` (4 blok: §A baris 37–62, §B 68–139,
§C 165–237, §D 243–251):

- **§B diawali persis 5 baris link**, berurutan: Testnet deployment
  link / Testnet realm path / Public repository / Demo video /
  Frontend, lalu baris kosong, lalu `## Judge path`. Placeholder di §B:
  **tidak ada** (`<<...>>` kosong). Klaim "live on mainnet" di §B:
  **tidak ada** — teksnya eksplisit "Not on mainnet yet… live on the
  Onyx testnet only".
- **§C diawali persis 2 baris mainnet placeholder**:
  `Mainnet deployment link: <<MAINNET_GNOWEB_URL>>` dan
  `Mainnet realm or package path: <<MAINNET_REALM_PATH>>`, disusul
  5 baris testnet/repo/video/frontend. Placeholder §C tepat tiga:
  `<<MAINNET_GNOWEB_URL>>`, `<<MAINNET_REALM_PATH>>`,
  `<<MAINNET_BATCH_CODE>>`.
- **Klaim mainnet live:** satu-satunya kalimat "JejakPanen is live on
  Gno.land mainnet" ada di dalam blok §C, yang judulnya "HANYA setelah
  mainnet terverifikasi live" dengan 5 syarat paste wajib (deploy +
  SeedDemo/smoke lolos, frontend sudah mainnet, placeholder diisi nilai
  terverifikasi, adopsi-nol dicek ulang, 2 baris pertama persis).
  §A/§B/§D (yang di-paste sekarang) tidak memuat klaim mainnet maupun
  placeholder. Header pack juga menegaskan "mainnet BELUM live…
  jangan tambahkan klaim itu saat paste" dan verifikasi pasca-simpan.
- Konsistensi kode demo §B/§D (`DEMO-GAYO-01`, `DEMO-TORAJA-01`,
  `DEMO-BALI-01`) cocok dengan `index.html` dan README.

## 4. `docs/pasca-mainnet-pack.md` freeze/deadline/aktor: PASS

40 checkbox `- [ ]` di dokumen. Bukti grep:

- **Freeze:** peta waktu + §6.1 — "17 Des 18.00 FREEZE — berhenti
  mengubah apa pun", spare 17 Des 18.00–20.00 hanya perbaikan yang
  terbukti rusak oleh verifikasi (bukan scope baru), update final
  selesai 17 Des 20.00, verifikasi akhir dirinci (smoke PASS ulang,
  gnoweb 200, frontend default mainnet + fallback berlabel, video
  ≤2 menit, 2 baris mainnet + jalur juri, README konsisten).
- **Deadline:** "18 Des 08.00 Deadline final resmi (01.00 UTC)";
  pemicu GNOT dicek 16 Des 20.00 WIB, jendela deploy 20.00–22.00,
  cabang §6.2 bila GNOT tidak tiba (verifikasi ulang saldo, **jangan
  beli GNOT tanpa perintah Naufal**, opsi a/b/c berbukti ke PM).
- **Aktor genuine (§5):** kriteria semua-wajib — non-tim (di luar
  lingkaran dekat), **berkunci sendiri** (tim tidak pernah
  memegang/mengetahui secret; kirim GNOT gas = onboarding yang
  dinyatakan jujur), peran nyata sesuai pekerjaan, batch nyata
  terdokumentasi end-to-end **di mainnet** dengan docHash dokumen
  nyata, izin publikasi, kontak pribadi aktor tidak pernah
  ditampilkan. Bila tidak genuine: **LEWATI** tanpa sandiwara (§5.2,
  rekayasa dinilai lebih buruk daripada tidak ada); batas keputusan
  17 Des 12.00 WIB; satu aktor cukup, jangan tunda rantai kritis.

Catatan minor (non-blocking): §2 pack masih menyebut tiga konstanta
lama (`REALM_ADDR`/`GNOWEB_BASE`/`RPC_BASE` — grep di `index.html`
sekarang: sudah diganti satu `NETWORK_CONFIG`) dan merencanakan
toggle/fallback testnet, sedangkan implementasi +
`docs/frontend-mainnet-switch.md` sengaja memilih satu jaringan aktif
berlabel tanpa fallback otomatis. Selaraskan §2 dengan dokumen switch
sebelum 16 Des supaya tidak ada dua instruksi bertentangan.

## 5. Kontak pribadi / secret di file baru + diff: PASS

Cakupan: `git diff` (README, STATUS, index.html, web/index.html) +
seluruh file untracked baru (8 `docs/audit-*.md`,
`docs/frontend-mainnet-switch.md`, `docs/pasca-mainnet-pack.md`,
`docs/submission-update-pack.md`, `docs/qc-perbaikan-audit.md`) —
3.266 baris hasil gabungan dipindai pola: email, `wa.me`/WhatsApp,
telepon `+62`/`08…`, `BEGIN … PRIVATE KEY`, mnemonic/seed phrase,
private/api key, `password=`/`secret=`/`token=`, Bearer, `ghp_`/
`github_pat_`/`sk-…`, Discord/Telegram handle, path keystore/`/home/`.

Hasil: **nol** email, **nol** nomor telepon, **nol** token/key/secret
bernilai. Satu-satunya hit kata kunci adalah kata "secret/mnemonic/
password" di dalam kalimat larangan menampilkannya (pasca-mainnet
§1.1, §3.2; qc-perbaikan-audit) — bukan nilai rahasia. Alamat `g1…`
yang muncul adalah alamat publik deployer/realm (memang untuk
dipublikasikan). Nama "Naufal" muncul sebagai pemberi perintah di
dokumen internal, tanpa kontak apa pun.

---

## Ringkasan butir

| # | Butir | Vonis |
|---|---|---|
| 1 | README jalur juri: frontend/verify/timeline hidup | PASS |
| 2 | Frontend lokal termuat, label testnet jujur, `?code=` valid/invalid benar, root = web identik | PASS (publish hosted menyusul) |
| 3 | Submission pack §B 5 baris link, §C 2 baris placeholder, tanpa klaim mainnet live saat ini | PASS |
| 4 | Pasca-mainnet: freeze/deadline/aktor genuine lengkap | PASS (selaraskan §2) |
| 5 | Tanpa kontak pribadi/secret di file baru + diff | PASS |

**Vonis akhir: PASS.** Syarat tindak lanjut sebelum perbaikan diklaim
ke juri: push/publish frontend + README, lalu ulangi cek hosted
(byte identik dengan lokal, `?code=` valid/invalid, label jaringan).
