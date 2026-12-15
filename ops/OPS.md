# JejakPanen — OPS (Deploy & Ops, OPS-LEAD)

Target submit 16 Des 2026 07.00 WIB; screening/GPAS cutoff 08.00 WIB.
File ini TIDAK memuat secret apa pun (mnemonic/password/private key tidak pernah ditulis di repo).

## 1. Toolchain (terverifikasi 15 Des 2026 ~08:12 WIB)

- Installer resmi gnolang/gno (dibaca PM, checksum terverifikasi), pin **v1.8.1**, terpasang di `~/.gno/bin/`:
  `gno`, `gnokey`, `gnodev`, `gnoweb` (installer selesai ~08:12 WIB).
- `gno version` → `gno version: v1.8.1`; `gnokey version` → `gnokey version: v1.8.1`.
- Pakai: `export PATH="$HOME/.gno/bin:$PATH"`.
- **GNOROOT**: binary rilis membakar `GNOROOT=/__w/gno/gno` (path CI, tidak ada di VM ini).
  Source tree v1.8.1 tersedia di `~/workspace/gnome-tavern/gno-src` (tag `v1.8.1`, commit `296f29a`,
  stdlib di `gnovm/stdlibs`). Bila perintah `gno` butuh stdlib/source (test/lint/dev), set:
  `export GNOROOT="$HOME/workspace/gnome-tavern/gno-src"`.
- Onyx: chainid `onyx-1`, RPC `https://rpc.onyx.testnets.gno.land:443`,
  gnoweb `https://onyx.testnets.gno.land`. Status RPC hidup 15 Des ~08:17 WIB:
  network `onyx-1`, height 1.866.792, `catching_up: false`.

## 2. Key testnet deployer (dibuat 15 Des ~08:11 WIB)

- Nama key gnokey: `jejakpanen-dev` (keybase terenkripsi di `~/.config/gno`, khusus testnet).
- **Alamat publik: `g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh`**
- Realm path permanen nanti: `gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen`
  (periksa dua kali sebelum addpkg — path tidak bisa diganti/redeploy).
- Password keybase: acak kuat, disimpan mode 600 di `~/.config/jejakpanen/key-password`
  (di luar repo). Mnemonic tidak pernah dicetak (`gnokey add -nobackup`).
- Saldo saat cek 15 Des ~08:14 WIB: **0 ugnot, akun belum ada on-chain**
  (ABCI GET `bank/balances/<addr>` → `Data: ""`).

## 3. BLOCKER FAUCET — butuh 1 klik Naufal (eskalasi maks 09.00 WIB)

Faucet Onyx di https://faucet.gno.land (hub hidup, "Onyx Faucet" chain `onyx-1` tersedia;
nominal 100/200/300 GNOT) mewajibkan **hCaptcha** di browser. Agen tidak membypass captcha.

Instruksi 1 klik untuk Naufal:
1. Buka https://faucet.gno.land → pilih **Onyx Faucet**.
2. Tempel alamat: `g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh`
3. Pilih **100 GNOT** (cukup: deploy ±3 GNOT storage deposit + gas kecil), selesaikan hCaptcha, submit.
4. Kabari PM/OPS — OPS verifikasi saldo via RPC lalu deploy segera.

## 4. Catatan jaringan VM (penting untuk broadcast)

- `gnokey query/maketx -remote https://rpc.onyx.testnets.gno.land:443` dari VM ini GAGAL:
  klien gnokey mengabaikan egress proxy (`tls: first record does not look like a TLS handshake`),
  dan egress proxy menggantung HTTP POST (terbukti: POST JSON-RPC `status` timeout, GET jalan).
- Yang TERBUKTI jalan dari VM: GET RPC via curl — `/status`, `/abci_query?path=...`,
  dan `/broadcast_tx_sync?tx=0x...` (uji dummy 0x00 → error decode sesuai harapan, endpoint hidup).
- Rencana broadcast tanpa POST: buat+sign tx offline
  (`gnokey maketx addpkg -broadcast=false ...` lalu `gnokey sign -account-number <n> -account-sequence <s> -chainid onyx-1`,
  account number/sequence dibaca via GET `abci_query auth/accounts/<addr>` setelah terdanai),
  lalu kirim tx tersign via GET `broadcast_tx_commit?tx=0x<hex>`. Verifikasi hasil via GET `tx?hash=...` / abci_query.
  (Bila maketx offline menolak, alternatif: relay HTTP lokal 127.0.0.1 yang meneruskan query GET;
  broadcast tetap via GET. Jangan redeploy membabi buta bila status tx belum jelas — package inert/antre dicek dulu.)

## 5. Rencana deploy (setelah terdanai + realm hijau dari CORE/QC)

1. Salin `realm/` ke staging di luar repo (jangan edit `realm/`), ganti baris module di `gnomod.toml`
   staging menjadi `module = "gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen"`.
2. `gnokey maketx addpkg -pkgpath gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen -pkgdir <staging> -gas-fee <fee>ugnot -gas-wanted <gas> -max-deposit <cap>ugnot -chainid onyx-1 ... jejakpanen-dev`
   (fee wajib `ugnot`; lantai harga gas 1 ugnot/1000 gas; storage deposit 100 ugnot/byte —
   paket saat ini ±33,9 KB → deposit ±3,4 GNOT; 100 GNOT faucet jauh cukup.)
3. Cek GPAS/live: buka `https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen`
   (GPAS = screening organizer bahwa paket compile + live di testnet; bukti = realm ter-render di gnoweb).
4. Smoke test: Render home, `SeedDemo`, satu transaksi nyata (CreateBatch/Attest), catat tx hash/link di sini.

## 6. Status

- [x] Toolchain v1.8.1 terpasang + terverifikasi
- [x] Key `jejakpanen-dev` dibuat, alamat publik di atas
- [ ] Faucet terdanai — BLOCKED hCaptcha, menunggu Naufal (lihat §3)
- [ ] Deploy Onyx — menunggu dana + realm hijau
- [ ] GPAS live + smoke test — menunggu deploy
- Tx hash: belum ada. Mainnet: TIDAK (tanpa perintah/GNOT organizer). Beli GNOT: TIDAK.
