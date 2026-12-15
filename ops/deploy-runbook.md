# JejakPanen — Deploy & Ops Runbook (OPS-ENG)

Sprint Gnome Tavern Hackathon. Target submit **16 Des 2026 07.00 WIB**;
jendela deploy Onyx **15 Des 15.00–16.30 WIB** (rundown revisi, spare
16.30–17.30 hanya untuk revisi temuan). Eksekutor deploy = **OPS-LEAD**
(key + faucet + broadcast). Runbook ini tidak memuat secret apa pun.
Status live & alamat: `ops/OPS.md`. Interface: `INTERFACE.md` (frozen v1).

Flag di bawah terverifikasi 15 Des 2026 dari binary terpasang
(`gnokey version: v1.8.1`, `gnokey maketx addpkg/call --help`,
`gnokey query --help`, `gnokey sign --help`) dan docs resmi
(docs.gno.land: interact-with-gnokey, getting-started, gas-fees,
gnoland-networks, interrealm-v2). Bukan karangan.

## 0. Konstanta

```bash
export PATH="$HOME/.gno/bin:$PATH"
export GNOROOT="$HOME/.gno/gno-v1.8.1"   # tarball tag v1.8.1; resep di realm/DESIGN.md
                                         # (binary rilis membakar GNOROOT CI /__w/gno/gno)
KEY=jejakpanen-dev
ADDR=g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh
PKG="gno.land/r/$ADDR/jejakpanen"
CHAIN=onyx-1
RPC=https://rpc.onyx.testnets.gno.land:443
GNOWEB=https://onyx.testnets.gno.land
GPAS=https://gpas.onyx.testnets.gno.land
```

| Jaringan | chainid | RPC | gnoweb | GPAS | faucet |
|---|---|---|---|---|---|
| Onyx testnet | `onyx-1` | `https://rpc.onyx.testnets.gno.land:443` | https://onyx.testnets.gno.land | https://gpas.onyx.testnets.gno.land | https://faucet.gno.land |
| Mainnet | `gnoland-1` | `https://rpc.gno.land:443` | https://gno.land | https://gpas.gno.land | tidak ada |

`rpc.latest.testnets.gno.land` / `gpas.latest.testnets.gno.land` adalah alias
testnet terkini (hari ini Onyx); runbook memakai nama eksplisit `onyx` agar
tidak bergeser diam-diam.

## 1. Jaringan VM ini — baca sebelum broadcast (terbukti 15 Des ~08:13–08:17 WIB)

- Egress VM wajib lewat proxy env (`https_proxy`). `curl` menghormatinya;
  **klien gnokey mengabaikannya** → `gnokey query/maketx -remote https://rpc...`
  gagal `tls: first record does not look like a TLS handshake`. Egress langsung
  diintersep (bukan TLS asli), jadi bukan salah RPC: RPC hidup via GET
  (`/status` → network `onyx-1`, height 1.866.820, `catching_up:false`).
- Proxy juga **flaky**: endpoint sama pernah 1,4 dtk dan pernah timeout >25 dtk.
  Semua perintah jaringan wajib retry; satu timeout ≠ gagal.
- Yang terbukti jalan dari VM: **GET** via curl — `/status`,
  `/abci_query?path="..."&data="<base64>"`, `/broadcast_tx_sync?tx=0x...`
  (uji dummy OPS-LEAD). POST JSON-RPC menggantung.

Dua jalur broadcast yang sah (OPS-LEAD pilih, catat di OPS.md):

**A. Sign offline + broadcast GET (rencana OPS-LEAD di OPS.md §4).**
```bash
# 1) buat tx tanpa broadcast (tidak butuh jaringan)
gnokey maketx addpkg -broadcast=false \
  -pkgpath "$PKG" -pkgdir <staging> \
  -gas-fee <fee>ugnot -gas-wanted <gas> -max-deposit <cap>ugnot \
  -chainid $CHAIN $KEY > addpkg.tx
# 2) baca account_number + sequence via GET abci_query auth/accounts/$ADDR
# 3) sign offline
gnokey sign -tx-path addpkg.tx -chainid $CHAIN \
  -account-number <n> -account-sequence <s> $KEY
# 4) broadcast tx tersign via GET (hex amino-JSON tx)
curl -sS -m 30 -G "$RPC/broadcast_tx_commit" --data-urlencode "tx=0x<hex>"
# 5) verifikasi: GET tx?hash=... dan/atau ops/smoke-test.sh $ADDR
```
Catatan: `-simulate only` butuh RPC → tidak jalan langsung dari VM; pakai
jalur B untuk simulasi, atau ukuran gas dari §3 lalu verifikasi hasil tx.
Jangan broadcast ulang membabi buta bila status tx belum jelas — cek
qpkgmeta/GPAS dulu (§4): package bisa saja sudah antre `inert`.

**B. Bridge lokal 127.0.0.1 (terbukti OPS-ENG: `gnokey query auth/gasprice`
sukses lewat bridge).** Relay TCP lokal yang CONNECT lewat proxy env,
TLS ke upstream, dan menulis ulang header `Host` (tanpa rewrite upstream
menjawab 404). Skrip ±50 baris Python stdlib, membaca proxy dari env —
tidak ada kredensial di file; jangan pernah mencetak env proxy ke log/repo.
Setelah bridge jalan di port 26657:
```bash
gnokey query auth/gasprice -remote http://127.0.0.1:26657
gnokey maketx addpkg ... -remote http://127.0.0.1:26657 -chainid $CHAIN $KEY
```
Bridge hanya untuk sesi deploy, matikan setelahnya. Bila bridge dipakai,
`-simulate only` dan broadcast normal gnokey kembali tersedia.

## 2. Pra-deploy (gerbang, semua wajib hijau)

1. Realm hijau: `gno fmt -diff .` kosong, `gno lint .`, `gno test -v .`
   (dengan GNOROOT di atas), QC nol Critical/High.
2. Saldo deployer cukup (§3): cek read-only
   `gnokey query bank/balances/$ADDR -remote <rpc/bridge>` atau
   `ops/smoke-test.sh` tidak mengecek saldo — pakai abci GET
   `bank/balances/<addr>`. Faucet: §6.1.
3. **Staging bersih**: `addpkg` mengunggah semua `.gno`/`.toml`/`.md` di
   `-pkgdir` (termasuk `_test.gno` dan README bila ada) — tiap byte membayar
   storage deposit dan gas. Salin hanya file produksi ke staging di luar repo:
   ```bash
   STAGE=$(mktemp -d)
   cp realm/jejakpanen.gno "$STAGE/"
   # gnomod.toml staging: module HARUS persis pkgpath tujuan
   printf 'module = "%s"\n\ngno = "0.9"\n' "$PKG" > "$STAGE/gnomod.toml"
   ls -la "$STAGE"; wc -c "$STAGE"/*
   ```
   Nama package di `jejakpanen.gno` (`package jejakpanen`) harus sama dengan
   elemen terakhir pkgpath. Namespace alamat sendiri tidak perlu registrasi.
4. Path belum terpakai: `ops/smoke-test.sh $ADDR` harus menunjukkan
   `qpkgmeta: absent` sebelum deploy pertama. Path publik **tidak bisa**
   di-redeploy/diganti — periksa `$PKG` dua kali sebelum sign.

## 3. Ukuran gas & deposit (rumus + angka realm kita)

Aturan resmi: lantai harga gas **1 ugnot / 1000 gas** (cek live:
`gnokey query auth/gasprice` → `{"gas":"1000","price":"1ugnot"}` di Onyx
15 Des); `-gas-fee` adalah fee flat utuh dalam `ugnot` (bukan `gnot`),
rasio fee/gas-wanted harus mencapai harga gas; **storage deposit
100 ugnot/byte** state yang ditambah; `-max-deposit <n>ugnot` membatasi
deposit yang boleh dikunci (tanpa flag, plafon chain `default_deposit`
100.000.000ugnot). Fee dibayar utuh sekali masuk blok, termasuk bila tx
gagal di blok; simulasi default (`-simulate test`) menolak sebelum blok
tanpa biaya.

Realm saat runbook ditulis: `jejakpanen.gno` 34.002 byte + `gnomod.toml`
405 byte ≈ **34,4 KB payload** (ukuran final mengikuti hasil build r2 —
hitung ulang `wc -c` staging sebelum deploy).

| Komponen | Rumus | Estimasi 34,4 KB |
|---|---|---|
| Gas addpkg | ±1.800 gas/byte payload (puncak rentang terukur mainnet 1.014–1.781) | ±62.000.000 gas |
| Gas fee addpkg | gas-wanted ÷ 1000 ugnot (lantai) | ±62.000 ugnot = **0,062 GNOT** |
| Storage deposit addpkg | byte state × 100 ugnot (orde payload) | ±3.440.000 ugnot = **±3,44 GNOT** |
| SeedDemo (3 batch × 4 attestasi) | state ±5–8 KB × 100 + gas call | ±0,5–0,8 GNOT deposit + <0,01 fee |
| CreateBatch + 4× Attest nyata | state ±2–4 KB × 100 + 5 fee call | ±0,2–0,4 GNOT + <0,05 fee |
| **Total Onyx** | | **±4,2–4,8 GNOT** (faucet 100 GNOT jauh cukup) |

Angka pasti hanya dari simulasi: jalankan perintah deploy yang sama dengan
`-simulate only` (via bridge) dan baca `GAS USED`, `STORAGE FEE`,
`TOTAL TX COST`, serta baris INFO `suggested, with 5% margin` — pakai
gas-wanted saran itu dan **gas-fee tercetak + 1 ugnot** (pembulatan gnokey
bisa 1 ugnot di bawah rasio yang diminta chain). Set
`-max-deposit 5000000ugnot` (5 GNOT) untuk addpkg: di atas estimasi deposit
dengan ruang, jauh di bawah plafon chain, dan menolak kejutan.

## 4. Deploy Onyx (OPS-LEAD)

```bash
# simulasi dulu (bridge, §1B) — tidak menyentuh chain, sequence tidak naik
gnokey maketx addpkg \
  -pkgpath "$PKG" -pkgdir "$STAGE" \
  -gas-fee 70000ugnot -gas-wanted 70000000 -max-deposit 5000000ugnot \
  -simulate only -chainid $CHAIN -remote http://127.0.0.1:26657 $KEY
# broadcast: angka dari simulasi (gas-wanted saran, fee saran +1ugnot),
# atau jalur sign-offline §1A dengan angka yang sama
gnokey maketx addpkg \
  -pkgpath "$PKG" -pkgdir "$STAGE" \
  -gas-fee <fee-simulasi+1>ugnot -gas-wanted <gas-saran> \
  -max-deposit 5000000ugnot \
  -chainid $CHAIN -remote http://127.0.0.1:26657 $KEY
```
Tanpa `-send`: realm menolak koin terlampir di semua mutator (tanpa escrow),
dan addpkg tidak perlu mengirim GNOT ke realm. Sukses = `OK!` + `TX HASH` +
`PKGPATH`. Catat tx hash, height, gas used, storage fee di OPS.md —
**storage fee Onyx ini adalah dasar estimasi mainnet paling akurat** (§7).

### GPAS / status inert → live
Package baru diparkir `inert` (tidak di-typecheck/dieksekusi) sampai approver
oracle (GPAS) meng-enable-nya, biasanya hitungan detik. Selama inert,
Render/call/query biasa menjawab seolah package tidak ada.
- On-chain truth: `gnokey query vm/qpkgmeta_json -data "$PKG" -remote <rpc>`
  → `"status":"live" | "inert" | "absent"` (+ `creator` saat live).
- Alasan penolakan: buka `https://gpas.onyx.testnets.gno.land/?path=$PKG`
  (form "Exact package path"). 200 + baris status `passed` = lolos;
  404 "No package … is known" = belum terlihat approver. Halaman depan GPAS
  menunjukkan mode (`automatic`) dan "Last pass" — bila mode degraded/manual
  atau last-pass basi, antrean approver yang bermasalah, bukan realm kita.
- `ops/smoke-test.sh $ADDR` mengecek keduanya sekaligus.
- Inert > 1 menit: baca alasan di GPAS; penyebab umum: import package yang
  ikut terparkir, gagal typecheck/lint terhadap rilis chain, deposit kurang.
  Perbaiki, lalu redeploy ke path yang sama dengan key yang sama selagi masih
  inert/ditolak (path live publik tidak bisa ditimpa). Masih buntu setelah
  itu: Discord Gno.land dengan pkgpath + tx hash persis.

## 5. Smoke test pasca-deploy

Read-only, aman diulang, tanpa key:
```bash
ops/smoke-test.sh $ADDR   # exit 0 = semua PASS
```
Mengecek: RPC `/status` (network/height/catching_up), GPAS, qpkgmeta
live/inert/absent, Render home + `batch/DEMO-GAYO-01`, `VerifyChain`
demo, `BatchCount`, `DemoSeeded`, dan `Deployer() == $ADDR`.

Urutan mutasi demo (OPS-LEAD, sekali jalan, catat semua tx hash):
1. **Cek `Deployer()` dulu** (smoke test melakukannya). Spec interrealm v2
   resmi: di bawah policy inert, `init()` jalan di tx enable approver tetapi
   previous realm saat init adalah **creator**, bukan approver — jadi
   `deployer` harus `$ADDR`. Ada komentar realm lain di Onyx yang mengklaim
   sebaliknya (soal OriginCaller); bukti empiris `Deployer()` yang menang.
   Bila tidak sama: STOP, jangan SeedDemo (akan panic), eskalasi PM/CORE.
2. **SeedDemo** (deployer only, idempotent — panggilan ulang no-op):
   ```bash
   gnokey maketx call -pkgpath "$PKG" -func SeedDemo \
     -gas-fee <fee>ugnot -gas-wanted <gas> -max-deposit 2000000ugnot \
     -chainid $CHAIN -remote <rpc/bridge> $KEY
   ```
   Ukuran gas call: `-simulate only` dulu; patokan awal gas-wanted
   10.000.000 / fee 10.000ugnot untuk call berat, 2.000.000/2.000ugnot call
   ringan (rekomendasi docs), selalu sesuaikan hasil simulasi.
3. **Satu alur nyata penuh**: `CreateBatch` oleh organizer, lalu `Attest`
   4 tahap berurutan oleh 4 actor key berbeda (farmer → cooperative →
   processor → roaster; caller harus persis `Actors[NextStage]`, tahap tidak
   bisa dilompati/diulang). Siapkan 4 key actor + dana kecil tiap key untuk
   gas+deposit attest-nya (±0,2 GNOT/key di Onyx cukup). Argumen call:
   satu `-args` per argumen, berurutan sesuai signature INTERFACE.md;
   alamat actor sebagai string `g1...`, `weightKg` angka polos, tanpa
   `-send` (mutator menolak koin). Contoh tahap pertama:
   ```bash
   gnokey maketx call -pkgpath "$PKG" -func CreateBatch \
     -args "GAYO-2026-01" -args "<name>" -args "<region>" -args "<variety>" \
     -args "2026-12-01" -args 420 -args "<docHash-hex64-lowercase>" \
     -args <farmer-g1> -args <coop-g1> -args <processor-g1> -args <roaster-g1> \
     -gas-fee <fee>ugnot -gas-wanted <gas> -max-deposit 1000000ugnot \
     -chainid $CHAIN -remote <rpc/bridge> $KEY
   gnokey maketx call -pkgpath "$PKG" -func Attest \
     -args "GAYO-2026-01" -args "<location>" -args "<note>" \
     -args "<docHash-hex64-lowercase>" \
     -gas-fee <fee>ugnot -gas-wanted <gas> -max-deposit 1000000ugnot \
     -chainid $CHAIN -remote <rpc/bridge> <farmer-key>
   # ulangi Attest dengan coop/processor/roaster key, berurutan
   ```
4. Verifikasi akhir: `ops/smoke-test.sh $ADDR` PASS; buka
   `$GNOWEB/r/$ADDR/jejakpanen`, `...:batch/DEMO-GAYO-01`,
   `...:verify/DEMO-GAYO-01`, dan batch nyata; query manual bila perlu:
   ```bash
   gnokey query vm/qrender -data "$PKG:batch/DEMO-GAYO-01" -remote <rpc/bridge>
   gnokey query vm/qeval -data "$PKG.VerifyChain(\"DEMO-GAYO-01\")" -remote <rpc/bridge>
   gnokey query vm/qeval -data "$PKG.BatchCount()" -remote <rpc/bridge>
   ```
   `vm/qeval` hanya tipe primitif dan tanda kutip string wajib di-escape.

## 6. Troubleshooting

1. **Faucet hCaptcha** — https://faucet.gno.land wajib captcha manusia;
   agen tidak membypass. Eskalasi 1 klik ke Naufal (sudah dilakukan OPS-LEAD,
   OPS.md §3): pilih Onyx Faucet, tempel `$ADDR`, 100 GNOT. Faucet
   rate-limited per alamat; bila ditolak, tunggu cooldown, jangan ganti-ganti
   alamat (path realm terikat alamat deployer). Verifikasi saldo via query
   sebelum deploy; token tiba hitungan detik setelah submit.
2. **Package antre inert** — §4 GPAS. Bedakan tiga keadaan: `absent`
   (tx belum/tidak mendarat — cek tx hash & saldo, jangan redeploy buta),
   `inert` (mendarat, menunggu/ditolak approver — baca GPAS), `live`
   (siap SeedDemo). Call yang gagal sesaat setelah addpkg biasanya hanya
   menunggu enable; tunggu dan ulangi.
3. **Path salah** — gejala: `absent` terus, GPAS 404, Render 404. Periksa
   berurutan: pkgpath persis `gno.land/r/<addr>/jejakpanen` (huruf kecil,
   tanpa trailing slash), `module` di gnomod.toml staging sama persis,
   alamat namespace = alamat key penanda tangan, chain/RPC tidak tertukar
   testnet-mainnet, dan query tidak memakai alias `latest` yang sudah
   bergeser. Salah path saat addpkg = package terparkir/live di path yang
   salah dan tidak bisa dipindah; path benar masih bebas untuk deploy ulang
   (biaya deposit kedua), jadi verifikasi `$PKG` sebelum sign adalah gerbang.
4. **CLA** — sebagian jaringan mewajibkan Contributor License Agreement;
   docs resmi: saat ini **off di semua jaringan**. Bila addpkg gagal
   `has not signed the required CLA`, sign sekali di realm `r/sys/cla`
   jaringan itu lalu ulangi. Jangan sign CLA atas nama orang lain.
5. **`insufficient fees`** — rasio fee/gas-wanted di bawah harga gas blok;
   naikkan `-gas-fee` (query `auth/gasprice` untuk lantai terkini) atau
   turunkan gas-wanted ke angka saran simulasi. **`out of gas`** —
   gas-wanted kekecilan; simulasi ulang. **`not enough deposit`** —
   `-max-deposit` (atau saldo) di bawah deposit yang dibutuhkan; error
   menyebut angka persisnya, naikkan cap secukupnya.
6. **gnokey TLS/proxy** — §1. Bukan tanda RPC mati; buktikan dengan
   `curl $RPC/status` (GET) sebelum menyimpulkan apa pun.
7. **Sequence/account mismatch saat sign offline** — baca ulang
   `auth/accounts/$ADDR` sesaat sebelum sign; tiap tx yang mendarat menaikkan
   sequence. Tx yang statusnya tidak jelas: cek qpkgmeta/tx hash dulu,
   baru putuskan broadcast ulang dengan sequence baru.

## 7. Kesiapan mainnet (hanya bila organizer kirim GNOT / perintah baru)

**Jangan beli GNOT. Jangan deploy mainnet tanpa GNOT dari organizer atau
perintah baru Naufal.** Bila pemicu itu datang (rundown: cek batch GNOT
16 Des 20.00, deploy 20.00–22.00, update link selesai 17 Des 20.00):

- Key sama (`jejakpanen-dev`, alamat sama → pkgpath sama persis
  `gno.land/r/$ADDR/jejakpanen`), yang berubah hanya
  `-chainid gnoland-1 -remote https://rpc.gno.land:443`
  (bridge §1B diarahkan ke `rpc.gno.land:443` bila dari VM ini).
  Mainnet tanpa faucet; saldo harus sudah ada sebelum mulai.
- Ulangi persis urutan Onyx: staging bersih → `-simulate only` di mainnet →
  addpkg → GPAS mainnet (https://gpas.gno.land/?path=$PKG) + qpkgmeta →
  `Deployer()` → SeedDemo → alur nyata → smoke test mainnet:
  ```bash
  RPC_URL=https://rpc.gno.land:443 GPAS_URL=https://gpas.gno.land \
  EXPECT_CHAIN=gnoland-1 ops/smoke-test.sh $ADDR
  ```
- **Estimasi biaya mainnet** (harga gas & deposit sama dengan Onyx per
  docs/parameter saat ini; verifikasi `auth/gasprice` mainnet sebelum sign):
  addpkg ±0,062 GNOT fee + ±3,44 GNOT deposit; SeedDemo ±0,5–0,8 deposit;
  alur nyata ±0,2–0,4 deposit; fee call total <0,06.
  **Total ±4,2–4,8 GNOT; minta/ siapkan ≥6 GNOT** agar satu kegagalan
  simulasi-ke-blok atau redeploy koreksi tidak menghabiskan saldo.
  Angka final diganti dengan `STORAGE FEE` + `GAS USED` aktual Onyx
  (byte yang sama di chain yang sama aturannya) begitu deploy Onyx selesai.
  Deposit terkunci selama state hidup, bukan terbakar; fee gas terbakar.
- Setelah live mainnet: update link DoraHacks + README + `web/index.html`
  (`REALM_ADDR` sama, basis URL gnoweb menjadi `https://gno.land/r/$ADDR/jejakpanen`)
  dan catat tx hash mainnet di OPS.md. Link testnet tetap dicantumkan
  sebagai bukti screening; jangan hapus.

## 8. Bukti yang wajib dicatat (OPS.md, tanpa secret)

Tx hash + height addpkg/SeedDemo/CreateBatch/4×Attest, gas used & storage
fee tiap tx, status GPAS/qpkgmeta, output `ops/smoke-test.sh` PASS, link
gnoweb home/batch/verify. Mnemonic/password/private key tidak pernah masuk
repo, log, atau chat.
