# QA Mainnet — JejakPanen (independen)

Waktu cek: 16 Des 2026 21:24–21:26 WIB. QA mereproduksi bukti sendiri
(read-only, tanpa kunci, tanpa transaksi). File ini satu-satunya file yang
ditulis QA pada putaran ini; tidak ada commit oleh QA.

Realm: `gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen`
Chain: `gnoland-1` · RPC: `https://rpc.gno.land:443` · GPAS: `https://gpas.gno.land`

## Ringkasan

| # | Cek | Hasil |
|---|-----|-------|
| 1 | `ops/smoke-test.sh` mainnet | **PASS** 7/7, exit 0 |
| 2 | `node docs/frontend-probe.mjs --live` | **PASS** 31/31, exit 0 |
| 3 | Hosted frontend vs lokal (byte/md5 + HTTP) | **PASS** byte-identik |
| 4 | gnoweb mainnet home/batch/verify/demo | **PASS** HTTP 200 semua (5 URL) |
| 5 | Video URL lama HTTP 200 (isi tidak dinilai) | **PASS** HTTP 200 — masih file lama |
| 6 | Repo publik README mainnet tampil | **PASS** HTTP 200, mainnet tampil |
| 7 | Tambahan QA: `VerifyChain` mainnet langsung via RPC | **PASS** `true` (nyata + demo) |

## 1. Smoke test mainnet — PASS

Perintah:

```bash
RPC_URL=https://rpc.gno.land:443 GPAS_URL=https://gpas.gno.land \
EXPECT_CHAIN=gnoland-1 \
bash ops/smoke-test.sh g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh
```

Output persis (ringkas, tanpa baris kosong):

```text
== JejakPanen smoke test (read-only) ==
realm:  gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
rpc:    https://rpc.gno.land:443 (expect chain gnoland-1)
gpas:   https://gpas.gno.land
demo:   DEMO-GAYO-01
PASS rpc-status: network=gnoland-1 height=2327508 catching_up=false
PASS gpas: known to approver, status=passed
PASS qpkgmeta: live — {"path":"gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen","status":"live","creator":"g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh","height":2326461,"max_deposit":"7000000ugnot"}
PASS render-home: contains JejakPanen (1783 bytes)
PASS render-batch: DEMO-GAYO-01 page renders (2893 bytes)
PASS verify-chain: VerifyChain(DEMO-GAYO-01) = true
INFO batch-count: (4 int)
INFO demo-seeded: (true bool)
PASS deployer: Deployer() = g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh (SeedDemo caller check)
RESULT: PASS (7 pass, 0 fail)
EXIT=0
```

## 2. Frontend probe live — PASS

Perintah: `node docs/frontend-probe.mjs --live` → `31 PASS, 0 FAIL`, exit 0.

Output persis:

```text
PASS root and web/index.html byte-identical
PASS default is Gno.land mainnet (label)
PASS isTestnet false
PASS chainId gnoland-1
PASS RPC is mainnet
PASS gnoweb is mainnet
PASS statusNote says Gno.land mainnet
PASS testnet RPC not active
PASS realmUrl on mainnet
PASS batchUrl shape
PASS verifyUrl shape
PASS defaultCode set and valid
PASS default code appears only inside NETWORK_CONFIG
PASS teamExerciseCode is empty or a valid code
PASS team-exercise label only via config note
PASS deep-link valid accepted
PASS deep-link lowercase normalized
PASS deep-link XSS rejected
PASS deep-link quote-breakout rejected
PASS deep-link 500 chars rejected
PASS deep-link too short rejected
PASS deep-link newline rejected
PASS deep-link duplicate param takes first
PASS no param = not present
PASS no innerHTML in index.html
PASS deepLinkUrl https origin
PASS deepLinkUrl file:// falls back to public URL (no 'null/')
PASS CORS Onyx RPC allows Pages origin
PASS CORS mainnet RPC allows Pages origin
PASS qeval VerifyChain(defaultCode) on Onyx = true
INFO mainnet qeval state: realm present
PASS qeval mainnet state is a known state (absent or bool)
31 PASS, 0 FAIL
EXIT=0
```

Catatan QA: baris live mainnet probe hanya membuktikan "realm present /
known state", bukan `VerifyChain = true`. Celah itu ditutup cek tambahan #7
di bawah. Konfigurasi lokal terkonfirmasi: `label: "Gno.land mainnet"`,
`chainId: "gnoland-1"`, `rpcBase: "https://rpc.gno.land:443"`,
`gnowebBase: "https://gno.land"`, `defaultCode: "GAYO-2026-01"`,
`teamExerciseCode: "GAYO-2026-01"`.

## 3. Hosted frontend vs lokal — PASS

```text
local index.html bytes=80686 md5=5e10177ec5ea3df078da821852bf4be0 sha256=34ecb90a94e688c0e67c4a8d602cbd36cee11e8be362170549764648b4ca9fb1
hosted-frontend       HTTP=200 final=https://xkreyss-arch.github.io/jejakpanen/           bytes=80686 md5=5e10177ec5ea3df078da821852bf4be0 ctype=text/html; charset=utf-8
  byte-identical-local=True
hosted-frontend-index HTTP=200 final=https://xkreyss-arch.github.io/jejakpanen/index.html bytes=80686 md5=5e10177ec5ea3df078da821852bf4be0 ctype=text/html; charset=utf-8
  byte-identical-local=True
```

`web/index.html` lokal juga md5 sama: `5e10177ec5ea3df078da821852bf4be0`
(80686 byte). Artinya frontend mainnet-first yang dicek probe adalah file
yang benar-benar ter-hosting saat cek ini.

## 4. gnoweb mainnet — PASS (HTTP 200 semua)

Diambil dengan `curl` (percobaan pertama via Python `urllib` gagal
`IncompleteRead` pada kelima URL — artefak transport/proxy, bukan status
HTTP; `curl` menyelesaikan body utuh, jadi hasil curl yang dipakai):

```text
https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
  HTTP=200 bytes=65201 ctype=text/html; charset=utf-8 time=0.929656s
  contains: JejakPanen, GAYO-2026-01, DEMO-GAYO-01, verified
https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/GAYO-2026-01
  HTTP=200 bytes=66847 ctype=text/html; charset=utf-8 time=0.830125s
  contains: GAYO-2026-01 (11x), verified
https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/GAYO-2026-01
  HTTP=200 bytes=70468 ctype=text/html; charset=utf-8 time=0.806512s
  contains: GAYO-2026-01 (16x), verified
https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/DEMO-GAYO-01
  HTTP=200 bytes=67437 ctype=text/html; charset=utf-8 time=0.879021s
  contains: DEMO-GAYO-01 (12x), verified
https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/DEMO-GAYO-01
  HTTP=200 bytes=71109 ctype=text/html; charset=utf-8 time=0.963674s
  contains: DEMO-GAYO-01 (17x), verified
```

## 5. Video URL lama — PASS HTTP, isi TIDAK dinilai

Video baru sedang dibuat tim lain; sesuai tugas QA tidak menilai isinya.

```text
video-lama HTTP=200 final=https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4 bytes=5230423 md5=64266105433c71f9ea58dcb9efcf384a ctype=video/mp4
lokal jejakpanen-demo.mp4: 5230423 byte, md5=64266105433c71f9ea58dcb9efcf384a
```

Artinya pada saat cek ini URL tersebut **masih menyajikan file video lama**
(md5 identik dengan file lokal lama). Setelah video baru terbit di URL yang
sama, cek ini wajib diulang (HTTP + byte/md5 berubah + isi dinilai tim
video/QC), karena bukti di atas tidak membuktikan video baru apa pun.

## 6. Repo publik README mainnet — PASS

```text
repo            HTTP=200 final=https://github.com/xkreyss-arch/jejakpanen bytes=347112 ctype=text/html; charset=utf-8
  repo-html contains 'Mainnet': 24x, 'mainnet': 91x,
  'gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen': 68x
repo-readme-raw HTTP=200 final=https://raw.githubusercontent.com/xkreyss-arch/jejakpanen/main/README.md bytes=31588 md5=cd7dde43f4794b85797b3db3e0267ea7 ctype=text/plain; charset=utf-8
  README contains 'mainnet': 41x, 'Mainnet': 12x,
  'gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen': 25x,
  'gnoland-1': 1x, 'GAYO-2026-01': 19x
  README-line: **mainnet** chain (RPC `vm/qeval` → `VerifyChain` + `GetBatch`; no wallet, no
lokal README.md: 31588 byte, md5=cd7dde43f4794b85797b3db3e0267ea7 (identik dengan raw publik)
```

## 7. Tambahan QA: VerifyChain mainnet langsung — PASS

Read-only `vm/qeval` ke `https://rpc.gno.land:443` (menutup kelemahan baris
live probe di #2):

```text
gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen.VerifyChain("GAYO-2026-01") -> (true bool)
gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen.VerifyChain("DEMO-GAYO-01") -> (true bool)
gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen.BatchCount() -> (4 int)
```

## Celah verifikasi (belum terbukti oleh cek ini)

1. **Browser nyata belum diuji QA**: tidak ada render DOM, klik tombol
   verify, verdict visual di layar, console error, atau layout mobile yang
   diamati langsung. Probe adalah harness Node atas kode asli `index.html`
   + CORS/qeval live; hosted byte-identik membuktikan file yang sama
   terbit, bukan bahwa tampilannya benar di browser juri.
2. **QR belum dipindai ponsel fisik**; payload/deep-link hanya terbukti
   secara programatik lewat probe (`deepLinkUrl`, validasi `?code=`).
3. **Video baru belum terbukti**: URL lama masih file lama (lihat #5);
   isi, durasi, dan rekaman layar mainnet video baru di luar cek ini.
4. **Update DoraHacks build 54584 tidak dicek** pada putaran QA ini
   (di luar daftar cek yang ditugaskan); tampilnya dua baris mainnet +
   jalur juri 60 detik masih butuh verifikasi tersendiri.
5. **Aktor independen non-tim tidak dicek** di sini; `BatchCount=4` dan
   `VerifyChain=true` tidak membuktikan siapa aktornya.
6. **Feel/UX visual tidak dinilai QA** pada putaran ini (butuh browser
   nyata; lihat celah 1).

## Vonis QA

**PASS bersyarat** untuk bukti rilis mainnet yang dicek: realm live di
`gnoland-1` (GPAS `passed`, qpkgmeta `live`, deployer cocok, SeedDemo
ter-seed, `VerifyChain` nyata+demo `true`), frontend mainnet-first
ter-hosting byte-identik dengan lokal dan lolos probe live 31/31, gnoweb
home/batch/verify/demo HTTP 200, README publik mainnet tampil dan identik
dengan lokal. Tidak ada FAIL pada cek yang dijalankan.

Syarat sebelum disebut rilis final tuntas:

1. Video baru terbit di URL yang sama, lalu cek #5 diulang (HTTP, md5
   berubah dari `64266105433c71f9ea58dcb9efcf384a`, isi dinilai pemiliknya).
2. Verdict browser nyata + pindai QR ponsel fisik (celah 1–2) dilakukan
   dan dicatat.
3. Update DoraHacks build 54584 diverifikasi tampil (celah 4).

Bila salah satu syarat itu gagal, vonis ini tidak menutupinya dan QA wajib
uji ulang dari bukti baru.
