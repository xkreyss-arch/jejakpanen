# JejakPanen — QA Release Checklist (QA-1, independen)

Target submit: **16 Des 2026 07.00 WIB**; screening/GPAS cutoff 16 Des 08.00 WIB;
deadline final 18 Des 08.00 WIB. Interface: `INTERFACE.md` FROZEN v1 (15 Des ~08:10 WIB).
QA menjaga proses/release gate, bukan selera juri, tidak menulis fitur, tidak mengedit
artefak divisi lain. Setiap PASS wajib bukti diverifikasi QA sendiri (output perintah /
URL / status HTTP), bukan klaim builder.

Status: `PASS` = bukti QA sendiri lulus · `FAIL` = bukti menunjukkan gagal ·
`BLOCKED` = artefak/akses belum ada · `PENDING` = belum dicek ulang setelah artefak ada.

**Vonis QA saat ini: NO-GO** (awal sprint 15 Des ~08:11 WIB — artefak belum ada,
toolchain belum terpasang; lihat tabel). Vonis diperbarui tiap verifikasi ulang.

## Checklist

| # | Item | Cara verifikasi QA (persis) | Status | Bukti (output/URL/HTTP, waktu WIB) |
|---|---|---|---|---|
| 1 | Toolchain versi terpin: Gno v1.8.1 (Onyx v1.8.1-rc.1, commit sama), gnokey, go | `PATH=$HOME/.gno/bin:$PATH gno version; gnokey version` | PASS | 15 Des 08:13 WIB: `gno version: v1.8.1`, `gnokey version: v1.8.1` di `~/.gno/bin/` (+gnodev, gnoweb). Catatan: tidak di PATH default; `go` tetap tidak ada (tidak wajib bila gno binary jalan). Akar temuan awal: installer baru selesai ~08:09-08:12, bukan gagal. |
| 2 | `gno fmt` reproduksi dari nol (fresh extract, bukan workdir builder) | salin `realm/` ke tmp bersih → `gno fmt -d .` (atau perintah resmi toolchain terpasang) exit 0, diff kosong | PASS | Regresi 15 Des 08:21 WIB fresh copy `/tmp/qa-jejakpanen/realm` (realm 922 baris + test 42.972 B): `GNOROOT=$HOME/.gno/gno-v1.8.1 gno fmt -diff .` exit 0, 0 byte. (08:19 sempat FAIL diff hapus import `chain` tak terpakai di test yg sedang ditulis — sudah diperbaiki builder, terbukti bersih 08:21.) Tanpa GNOROOT binary gagal load stdlibs `/__w/gno/gno` — resep env wajib ada di README/ops final. |
| 3 | `gno lint` reproduksi dari nol | tmp bersih → `gno lint ./...` exit 0, nol temuan | PASS | Regresi 08:21 WIB fresh copy: `gno lint .` exit 0, 0 byte. |
| 4 | `gno test` reproduksi dari nol | tmp bersih → `gno test ./...` exit 0; catat jumlah test PASS/FAIL persis | PASS | Regresi terakhir 15 Des 08:25 WIB fresh copy setelah QC-M1 genesis-binding fix: `gno fmt -diff .` exit 0/0B, `gno lint .` exit 0/0B, `gno test -v .` exit 0 **19 PASS / 0 FAIL** `ok . 2.91s` (naik dari 16/16 08:21). Perintah: `export PATH="$HOME/.gno/bin:$PATH" GNOROOT="$HOME/.gno/gno-v1.8.1"; cd realm; gno fmt -diff .; gno lint .; gno test -v .` — tanpa jaringan. |
| 5 | Regresi: ulangi fmt/lint/test setelah tiap perbaikan besar yang QA ketahui | ulang #2–#4, catat tanggal/jam + hasil; perubahan hasil = FAIL sampai hijau lagi | PASS (putaran ini) | Regresi: 08:17 fmt/lint PASS test belum ada; 08:19 FAIL transien (import chain/testutils, file ditulis); 08:21 16/16 PASS; 08:25 pasca QC-M1/M2/M3 fix 19/19 PASS fmt/lint bersih. Ulangi tiap perbaikan besar + pra-freeze. |
| 6 | README tanpa placeholder tertinggal | grep `TBD\| FAIL (sisa placeholder) | 08:25 WIB README TODO-LIVE turun 13->7 kemunculan (baris 21,23,285,324-326,385): frontend hosting, video link, DoraHacks, LICENSE di repo. Alamat realm sudah nyata. Pemilik SUB-WRITER/PM; QA grep=0 di final. |<addr>` = 0 di final; semua link HTTP 200 | FAIL (pra-deploy, loop revisi) | 15 Des 08:13 WIB: README.md ada (16.776 B) tapi grep menemukan `TODO-LIVE` di baris 13,16,197,209,225,234,256-261,316 + `<REALM-ADDRESS>`, `<REPO-URL>`, `<DEMO-CODE>`. Akar: disengaja pra-deploy (baris 263 mengaku placeholder by design). Pemilik revisi: SUB-WRITER setelah OPS deploy; QA uji ulang grep=0. |
| 7 | Repo GitHub publik hidup | `curl -sI https://github.com/<owner>/jejakpanen` HTTP 200 tanpa auth; API `visibility=public`; branch/commit terakhir cocok artefak lokal | FAIL (publik tapi kosong) | 08:22 WIB QA via `gh api repos/xkreyss-arch/jejakpanen`: `visibility=public, private=false, size=0, default_branch=main`; contents API 404 `This repository is empty`. Akar: belum push (integrasi PM). Pemilik SUB-LEAD/PM; QA cek ulang isi+commit setelah push. |
| 8 | Repo tanpa secret | grep pola secret di seluruh repo publik/lokal: private key, mnemonic, `*.pem`, `.env`, token, keystore; cek `.gitignore`; riwayat commit tidak memuat secret | PENDING (lokal bersih sejauh ini) | 15 Des 08:15 WIB scan lokal: tidak ada `*.pem/.env/keystore/mnemonic` file; grep private-key/mnemonic hanya kena checklist ini + `.gitignore` (anti-secret lengkap: .env, *.pem/key, keyring, ops/*.log, dll). Repo publik belum ada — scan ulang repo+riwayat wajib sebelum GO. |
| 9 | Link testnet Render hidup (Onyx) | `curl -s -w HTTP https://onyx.testnets.gno.land/r/<addr>/jejakpanen` = 200 + isi memuat JejakPanen/batch; RPC `https://rpc.onyx.testnets.gno.land:443/status` network `onyx-1` | FAIL (belum deploy; RPC hidup) | 08:22 WIB QA jalankan sendiri `bash ops/smoke-test.sh g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh` (read-only): `PASS rpc-status network=onyx-1 height=1866879 catching_up=false`; `FAIL qpkgmeta absent (nothing deployed)`. Jadi Render belum hidup; akar saldo faucet 0/hCaptcha, bukan RPC mati. |
| 10 | GPAS live | bukti GPAS dari OPS + QA buka link/status GPAS sendiri; realm terdaftar/terindeks, alamat cocok #9 | FAIL (belum GPAS) | Smoke sama: `FAIL gpas: package not known to approver yet (404)`. Ulangi setelah deploy+GPAS; smoke script exit harus 0 penuh. |
| 11 | SeedDemo tampil berlabel | Render home + `batch/DEMO-…`: 3 batch demo, prefix `DEMO-`, label DEMO DATA terlihat di Render (dan frontend bila menampilkan) | BLOCKED | Realm belum deploy (smoke qpkgmeta absent) sehingga SeedDemo on-chain belum tampil. Bukti lokal: test SeedDemo PASS + label DEMO (item 22). |
| 12 | `VerifyChain` true di chain | query/call read-only ke realm Onyx untuk tiap kode demo (+ batch nyata bila ada): hasil `true` persis; catat perintah + output | BLOCKED | VerifyChain on-chain belum bisa dipanggil (realm absent). Bukti lokal test PASS; QA panggil via smoke/abci_query setelah deploy untuk 3 kode DEMO. |
| 13 | Frontend terbuka | buka `web/index.html` (file lokal + URL publik bila dihost): HTTP 200/tampil, hero, cara kerja, 3 kartu demo, form verify; tanpa CDN/dependensi eksternal (grep `http` src/href) | PENDING (alamat nyata, belum live) | 08:19 WIB: `REALM_ADDR = "g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh"` (alamat deployer OPS), 3 kartu DEMO-*, tanpa CDN. Sisa: tag `pending deploy`/`placeholder` di footer (baris 747-749) + halaman belum dihost/dibuka publik. Pemilik PROD-LEAD/PM integrasi pasca-deploy. |
| 14 | Link verifikasi frontend benar | isi kode contoh → link terbentuk persis `https://onyx.testnets.gno.land/r/<addr>/jejakpanen:batch/<CODE>` dengan `<addr>` = alamat deploy nyata (bukan placeholder `REALM_ADDR`); buka link = 200 + batch benar | PENDING (bentuk benar, target belum live) | Link terbentuk `https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/<CODE>` dari konstanta nyata. Belum bisa dibuka 200 karena realm belum deploy (faucet hCaptcha blocker Naufal, saldo 0 per STATUS 08:16). |
| 15 | QR menuju URL benar | decode QR artefak final: payload persis URL verify nyata; buka = 200 | PASS payload / PENDING live | 08:19 WIB QA regenerasi QR sendiri ke `/tmp` dgn URL `https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/DEMO-GAYO-01`: sha256 SVG+PNG **identik byte-per-byte** dgn `assets/qr-verify.*` (SVG 64f68393…, PNG 8d6c9ebe…) — payload terbukti URL verify nyata, bukan placeholder. Sisa: buka payload setelah deploy (200) + `assets/README.md` masih menulis peringatan PLACEHOLDER basi (revisi PROD-VISUAL). |
| 16 | Video bisa diputar, durasi 2–3 menit | `ffprobe` (atau metadata) durasi 120–180 dtk; file/URL dibuka & diputar (bukan hanya ada); audio/subtitle bila diklaim; link publik HTTP 200 | FAIL vs spek tugas / perlu vonis PM | File stabil sejak 08:18 WIB: ffprobe h264 1280x720 + aac, **durasi 105,2 dtk (1:45)**, 4.047.916 B, bisa diprobe/diputar. Spek tugas QA: 2-3 menit (120-180 dtk) -> di bawah. Pembanding: STATUS/JUDGE loop menyebut target video <=2 mnt. Akar: dua target berbeda. Loop revisi: PM putuskan target resmi; bila 2-3 mnt tetap, PROD-VISUAL perpanjang >=120 dtk; QA probe ulang. Link publik video belum ada. |
| 17 | Thumbnail ada | file thumbnail ada, terbuka sebagai gambar, dimensi/format dicatat, sesuai yang diunggah ke DoraHacks | PASS (file; unggahan dicek final) | 15 Des 08:15 WIB: `assets/thumbnail.png` PNG 1280x720, 110.875 B, terbuka via `file`. Cocokkan dengan yang diunggah DoraHacks di gerbang final. |
| 18 | Paket DoraHacks lengkap | `docs/dorahacks-pack.md`: judul, deskripsi, kategori, link repo publik, link testnet Render, link video, thumbnail, tech stack, cara verifikasi; semua link dicek HTTP 200; tidak ada TBD | FAIL (pra-deploy) | 15 Des 08:15 WIB: `docs/dorahacks-pack.md` ada (16.898 B) tapi `<<PLACEHOLDER_*>>` di baris 47-53,117-122,153,165 (testnet/mainnet/video/frontend/team/wallet). Akar: menunggu deploy+video. Pemilik: SUB-LEAD; QA cek semua link HTTP + grep placeholder=0. |
| 19 | Nama tanpa prefix "Gno" | nama produk/paket/judul = JejakPanen / `jejakpanen`; grep judul README/frontend/paket: tidak ada nama berawalan Gno (penyebutan teknologi Gno.land di isi bukan nama produk) | PASS (sebagian) | INTERFACE+STATUS: "JejakPanen", paket `jejakpanen`. Cek ulang di README/frontend/paket final. |
| 20 | Deadline & screening cutoff dipatuhi | submit tercatat sebelum 16 Des 07.00 WIB (target) dan < 08.00 WIB (cutoff screening); bukti timestamp submit DoraHacks; hard freeze 06.00 WIB | PENDING | 15 Des 08:11 WIB, masih dalam jadwal rundown. |
| 21 | Konsistensi link antar-artefak | alamat realm sama persis di README, frontend `REALM_ADDR`, QR, paket DoraHacks, video/deskripsi; kode demo sama di semua tempat | BLOCKED | Belum ada artefak. |
| 22 | Tidak ada escrow / mutator menolak koin (klaim INTERFACE) | bukti test CORE-TEST hijau di #4 yang mencakup penolakan koin + `IsUserCall` + aktor salah + urutan tahap; QA baca nama test & output, bukan klaim | PASS (bukti test) | 16 test QA-reproduksi mencakup: koin terlampir ditolak 4 mutator (`TestAttachedCoinsRejectedOnAllMutators`), non-user-call ditolak, aktor salah/skip/repeat, duplikat+prefix DEMO-, recall irreversibel, tamper hash-chain 8 mutasi -> VerifyChain false, markdown injection escaped, cap 500. Semua PASS 08:21 WIB. |

## Aturan vonis

- **GO** hanya bila semua item wajib PASS dengan bukti QA sendiri (item yang memang
  tidak berlaku, mis. QR diganti kartu copyable sesuai INTERFACE, dicatat alasannya).
- Satu FAIL/BLOCKED pada item wajib = **NO-GO**, sebut item persisnya.
- Setelah perbaikan besar: regresi #2–#4 + item terdampak wajib diulang sebelum GO.

## Log verifikasi QA

- 15 Des 2026 ~08:11 WIB — cek awal: workspace hanya `INTERFACE.md`, `STATUS.md`,
  direktori kosong. `gno`/`go` tidak di PATH. Checklist disusun. Vonis awal: **NO-GO**.
- 15 Des ~08:13 WIB — aturan baru Naufal diterima: gagal QA = loop revisi
  (temuan -> PM tugaskan pemilik+batas -> perbaikan -> uji ulang bukti baru), vonis
  wajib bukti mentah+reproduksi+akar+alternatif, hitung mundur dari 16 Des 07.00 WIB.
  Temuan terverifikasi: toolchain PASS v1.8.1 di `~/.gno/bin` (akar: installer baru
  selesai); README ada tapi TODO-LIVE placeholder (akar: pra-deploy, disengaja);
  QR encoder round-trip PASS tapi payload masih REPLACE_WITH_REALM_ADDR.
  Jaringan: curl ke RPC Onyx/gnoweb/api.github.com timeout 15 dtk (HTTP 000) dan
  example.com >20 dtk lewat egress proxy — penjelasan alternatif: proxy lambat,
  BUKAN bukti layanan mati (STATUS mencatat RPC hidup 08:06, height 1.866.671).
  QA akan uji ulang HTTP dengan timeout lebih panjang/browser fetch sebelum vonis link.
  Sisa waktu ke target submit: ~22 jam 47 mnt. Vonis: **NO-GO** (realm/frontend/
  deploy/video/paket belum ada) — masuk loop revisi, bukan lapor mentah.
- 15 Des ~08:21 WIB — regresi penuh: fmt/lint exit 0 bersih, test 16/16 PASS (fresh copy, GNOROOT resep). QR payload terbukti identik URL verify alamat nyata. Frontend REALM_ADDR nyata. Video stabil 105,2 dtk (konflik target 2-3 mnt vs <=2 mnt, butuh vonis PM). Blocker deploy: faucet hCaptcha (khusus Naufal, sudah dieskalasi OPS 08:16), saldo 0 -> Render/GPAS/SeedDemo/VerifyChain on-chain belum bisa diverifikasi. Repo publik dibuat tapi kosong/belum push (STATUS 08:14). Sisa ke submit 16 Des 07.00: ~22 jam 39 mnt; rundown revisi spare ~6,5 jam diterima. Vonis: **NO-GO** — item gagal/blocked persis: #6 README TODO-LIVE, #7 repo belum push, #9-12 on-chain belum deploy, #16 durasi video vs spek, #18 paket placeholder. Semua masuk loop revisi pemilik masing-masing.
- 15 Des ~08:25 WIB — regresi pasca QC-M1: 19/19 PASS. README TODO-LIVE 7. Vonis tetap **NO-GO** (deploy/GPAS/repo-push/video-link/paket belum). Blocker khusus Naufal: faucet hCaptcha.
