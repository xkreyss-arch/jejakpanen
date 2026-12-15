# JejakPanen — Paket Eksekusi Pasca-Mainnet

Lead Paket Pasca-Mainnet, tim PM eksekusi perbaikan audit, 15 Des 2026.
Paket ini adalah **rencana eksekusi**, bukan eksekusi: tidak ada deploy,
pembelian, atau commit yang dilakukan saat paket ini ditulis.

Pemicu: batch GNOT organizer tiba — dicek **16 Des 2026 20.00 WIB** oleh
tugas terjadwal terpisah (`jejakpanen-mainnet-gnot-check`). Paket ini
dijalankan hanya setelah pemicu itu terkonfirmasi (saldo mainnet alamat
deployer benar-benar bertambah), atau setelah perintah baru Naufal.

Sumber: `STATUS.md`, `docs/audit-lawan.md`, `docs/audit-judgement.md`,
`docs/dorahacks-pack.md`, `ops/deploy-runbook.md`, `ops/OPS.md`,
`ops/smoke-test.sh`.

## Kenapa urutan ini (konteks audit, ringkas)

- Submission DoraHacks build **54584** sudah terkirim, status Under Review.
  Mainnet wajib sejak aturan 11 Des; juri menilai mainnet sebagai versi
  final. Tanpa mainnet live sebelum 18 Des 08.00 WIB, peluang top-16
  **0–1%**; mainnet saja **15–25%**; mainnet + aktor independen genuine +
  video rekaman nyata **25–40%** (vonis `docs/audit-judgement.md`).
- Karena itu deploy mainnet adalah gerbang biner dan langkah pertama;
  frontend, video, dan update DoraHacks semuanya bergantung padanya.
  Aktor independen adalah satu-satunya perbaikan yang mematahkan alasan
  tolak terkuat (self-attestation, konsensus panel 4/4).
- **Yang tidak boleh diubah** (audit): kode realm, format hash, urutan
  aktor, prefix `DEMO-`, penolakan koin, key deployer, URL yang sudah ada
  di submission. Jangan tambah escrow/stake sekarang. Jangan klaim
  mainnet/adopsi sebelum live dan terverifikasi.

## Peta waktu

| Waktu (WIB) | Milestone |
|---|---|
| 15–16 Des (sebelum GNOT) | Persiapan paralel §0 — tidak butuh GNOT |
| 16 Des 20.00 | Cek batch GNOT (tugas terjadwal terpisah) |
| 16 Des 20.00–22.00 | Jendela deploy mainnet (§1) |
| 16 Des malam – 17 Des | Frontend switch (§2), aktor (§5), video (§3), DoraHacks (§4) |
| **17 Des 18.00** | **FREEZE — berhenti mengubah apa pun** |
| 17 Des 18.00–20.00 | Spare revisi/verifikasi akhir saja (§6) |
| 17 Des 20.00 | Update final selesai |
| **18 Des 08.00** | **Deadline final resmi** (01.00 UTC) |

---

## 0. Persiapan sebelum GNOT tiba (paralel, tanpa risiko)

Semua ini aman dikerjakan 15–16 Des karena tidak mengklaim mainnet dan
tidak mengubah perilaku live:

1. **Frontend**: **sudah selesai** (15 Des) — config satu tempat
   `NETWORK_CONFIG` di `index.html` root sudah terimplementasi dengan
   default tetap Onyx testnet berlabel; prosedur switch yang berlaku
   ada di `docs/frontend-mainnet-switch.md` (ringkasan §2). Tidak ada
   refactor frontend yang tersisa sebelum GNOT; perilaku publik tidak
   berubah sampai switch diverifikasi.
2. **Video**: tulis shot list + naskah caption final (§3.2), siapkan
   perekaman layar (resolusi, zoom browser, profil bersih tanpa tab
   pribadi). Rekaman mainnet-nya sendiri menunggu §1 selesai.
3. **Aktor independen**: outreach dan kesepakatan peran (§5) bisa dimulai
   sekarang; atestasi mainnet-nya menunggu §1. Jangan janjikan imbalan
   yang mengikat isi atestasi.
4. **DoraHacks**: siapkan teks update (§4) sebagai draf lokal; **jangan**
   tempel sebelum mainnet terverifikasi live.
5. **Deploy**: bekukan staging realm (§1.2) dan catat sha256 file realm
   yang akan dideploy, supaya "kode sama persis dengan testnet" bisa
   dibuktikan, bukan diklaim.

## 1. Deploy mainnet (estimasi 1–2 jam)

Eksekutor: OPS-LEAD (key + broadcast), sesuai `ops/deploy-runbook.md` §7.
Detail perintah, jalur broadcast dari VM ini (bridge lokal / sign offline
+ GET), dan troubleshooting ada di runbook — paket ini tidak mengulanginya,
hanya mengunci urutan dan gerbangnya.

### 1.1 Prasyarat keras

- [ ] Batch GNOT terkonfirmasi **on-chain**, bukan dari email/notifikasi:
      saldo mainnet (`gnoland-1`, RPC `https://rpc.gno.land:443`) alamat
      deployer **`g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh`** bertambah.
- [ ] **Key sama** dengan yang deploy testnet (syarat resmi organizer).
      Keybase terenkripsi dan password-nya tersimpan di lokasi aman di
      luar repo yang sudah tercatat internal — paket ini tidak menampilkan
      secret, mnemonic, password, atau path-nya, dan tidak ada langkah di
      paket ini yang membutuhkannya ditulis di mana pun.
- [ ] **Saldo cukup**: estimasi aktual dari deploy Onyx adalah
      **9–9,5 GNOT** total (addpkg deposit 5,64 + fee ~0,054; SeedDemo
      deposit 2,557 + fee 0,041; batch nyata + 4 atestasi deposit
      ~0,6–0,9 + fee ~0,06 — `ops/OPS.md` §7). **Siapkan ≥11 GNOT** agar
      satu kegagalan/redeploy koreksi dan batch aktor (§5) tidak
      menghabiskan saldo. Estimasi lama runbook (4,2–4,8 GNOT) sudah
      **usang** — jangan dipakai; angka aktual Onyx yang berlaku.
      Bila saldo < 9,5 GNOT: berhenti, lapor PM dengan angka persisnya
      sebelum broadcast apa pun (lihat juga cabang §6.2).
- [ ] Harga gas mainnet dicek live (`auth/gasprice`) sebelum sign;
      jangan asumsikan sama dengan Onyx.

### 1.2 Kode sama persis dengan testnet

- [ ] Staging bersih di luar repo, isinya hanya file produksi realm +
      `gnomod.toml` (runbook §2.3). File test/README tidak ikut — tiap
      byte membayar deposit.
- [ ] Isi file realm **byte-identik** dengan yang live di Onyx: bandingkan
      sha256 staging dengan sha256 sumber testnet yang tercatat; beda satu
      byte = berhenti dan lapor PM. Tidak ada "sekalian perbaikan kecil" —
      kode beku menjelang mainnet permanen.
- [ ] `module` di `gnomod.toml` staging persis path tujuan (§1.3).

### 1.3 Path permanen dicek sebelum deploy

Path tujuan: **`gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen`**
— permanen, tidak bisa diganti/ditimpa setelah live. Sebelum sign:

- [ ] Query `vm/qpkgmeta_json` path itu di mainnet menunjukkan `absent`
      (belum terpakai). Bila `inert`/`live`: berhenti, itu bukan deploy
      kita atau deploy sebelumnya belum tercatat — lapor PM.
- [ ] Baca ulang path karakter per karakter: huruf kecil semua, alamat =
      alamat key penanda tangan, tanpa trailing slash, chain/RPC mainnet
      (bukan Onyx, bukan alias `latest`).
- [ ] Simulasi dulu (`-simulate only` via bridge): baca `GAS USED`,
      `STORAGE FEE`, `TOTAL TX COST`; pakai gas-wanted saran dan
      gas-fee saran + 1 ugnot (pembulatan gnokey, runbook §3).

### 1.4 Deposit cap — pelajaran GPAS Onyx (jangan diulang)

Di Onyx, addpkg pertama **ditolak GPAS**: deposit yang dibutuhkan
**5.640.800 ugnot** melebihi cap `-max-deposit 5500000ugnot` yang dipasang;
redeploy path sama dengan cap **7.000.000 ugnot** lolos GPAS dan live
(`ops/OPS.md` §7, `STATUS.md` 15 Des ~08:35 WIB).

Aturan mainnet dari pelajaran itu:

- [ ] `-max-deposit` addpkg **≥ 7.000.000 ugnot** (di atas kebutuhan
      aktual 5.640.800 dengan ruang; kode sama = kebutuhan sama, selama
      parameter deposit mainnet tidak berubah — konfirmasi dari simulasi).
- [ ] Cap SeedDemo juga di atas aktualnya: deposit SeedDemo Onyx
      **2.557.200 ugnot**, jadi cap runbook lama 2.000.000 **kurang** —
      pakai **≥ 3.000.000 ugnot**, sesuaikan hasil simulasi.
- [ ] Cap tiap call batch/atestasi di atas kebutuhan simulasi masing-masing,
      bukan angka hafalan. Cap terlalu kecil = tx parkir inert/ditolak dan
      membakar waktu jendela 20.00–22.00; cap adalah plafon, bukan biaya —
      yang terkunci hanya deposit aktual.

### 1.5 Urutan eksekusi dan gerbang

1. **addpkg** mainnet (key sama, chain `gnoland-1`). Catat tx hash +
   height + gas used + storage fee.
2. **GPAS + qpkgmeta**: `https://gpas.gno.land/?path=<path>` menunjukkan
   `passed` dan `vm/qpkgmeta_json` menunjukkan `"status":"live"`.
   Inert > beberapa menit: baca alasan di GPAS (runbook §4), jangan
   broadcast ulang membabi buta sebelum status tx jelas.
3. **`Deployer()` cocok**: query `Deployer()` harus mengembalikan persis
   `g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh`. Tidak sama = **STOP**,
   jangan SeedDemo (akan panic), eskalasi PM/CORE (runbook §5.1).
4. **SeedDemo segera** setelah live + Deployer() cocok — jangan ditunda
   (QC-M4: jendela realm live tanpa demo ter-seed adalah permukaan yang
   membingungkan juri dan membuka risiko orang lain mengisi duluan;
   SeedDemo deployer-only dan idempotent). Catat tx hash.
5. **Batch non-demo mainnet**: satu alur nyata penuh (CreateBatch +
   4 atestasi berurutan). Bila aktor independen (§5) sudah siap, batch
   inilah yang memuat atestasinya — jangan buat batch tim terpisah lalu
   batch aktor kedua bila saldo ketat; satu batch yang benar lebih baik
   daripada dua batch (hemat deposit ~0,6–0,9 GNOT). Bila aktor belum
   siap, buat batch tim dengan label jujur team-exercise seperti di
   testnet; batch aktor menyusul sebagai batch kedua bila saldo ≥11
   mencukupi. Frontend (§2) butuh kode batch mainnet yang ada untuk
   verifikasi default — kode inilah yang dipakai.
6. **Smoke test mainnet** (read-only, aman diulang):
   ```bash
   RPC_URL=https://rpc.gno.land:443 GPAS_URL=https://gpas.gno.land \
   EXPECT_CHAIN=gnoland-1 \
   ops/smoke-test.sh g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh
   ```
   Wajib `RESULT: PASS` (RPC network `gnoland-1`, GPAS known/passed,
   qpkgmeta live, render home + batch demo, `VerifyChain` demo = true,
   `Deployer()` cocok).
7. **Verifikasi gnoweb mainnet**: `https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen`
   dan halaman `:batch/<KODE>` + `:verify/<KODE>` (demo dan non-demo)
   semuanya **HTTP 200** dan menampilkan isi yang benar (label DEMO DATA
   pada batch demo, timeline 4 atestasi, status verified).
8. **Catat bukti** di `ops/OPS.md` (tanpa secret): semua tx hash + height,
   gas/deposit aktual, status GPAS/qpkgmeta, output smoke PASS, link
   gnoweb. Ini bahan §2–§4; tidak ada langkah berikutnya yang boleh
   mengklaim mainnet sebelum catatan ini ada.

**Gerbang §1 lolos** = smoke PASS + gnoweb HTTP 200 + `Deployer()` cocok
+ SeedDemo ter-seed. Gagal di titik mana pun: frontend tetap testnet,
video lama tetap tayang, DoraHacks tidak disentuh — laporkan ke PM dengan
bukti, bukan dengan klaim.

## 2. Frontend switch ke mainnet (estimasi <1 jam — prep sudah selesai)

**Prosedur yang berlaku: `docs/frontend-mainnet-switch.md`.** Bagian ini
hanya ringkasan gerbangnya; bila ada perbedaan, dokumen switch yang
menang. Keadaan sekarang (15 Des 2026, sudah terimplementasi dan
terprobe — bukan rencana):

- File yang disajikan GitHub Pages
  (https://xkreyss-arch.github.io/jejakpanen/) adalah **`index.html`
  root repo**. `web/index.html` adalah **salinannya** — keduanya
  byte-identik dan wajib tetap begitu: edit root, lalu
  `cp index.html web/index.html`, verifikasi md5 sama. **Jangan
  mengedit `web/index.html` saja** — halaman publik tidak akan berubah.
- Satu blok `NETWORK_CONFIG` di awal `<script>` `index.html` root
  menentukan jaringan: `label`, `shortLabel`, `isTestnet`, `chainId`,
  `rpcBase`, `rpcHost`, `gnowebBase`, `realmPath`, `statusNote`,
  `defaultCode`, `teamExerciseCode`, `teamExerciseNote`,
  `publicFrontendUrl`. Semua panggilan RPC, link gnoweb, label
  jaringan, kode batch yang diverifikasi saat tiba, dan label
  team-exercise diturunkan dari blok ini. Default sekarang **Onyx
  testnet berlabel eksplisit** ("Network: Onyx testnet — mainnet
  pending organizer GNOT batch (not live on mainnet yet)") —
  mainnet belum live, jangan dibalik sebelum gerbang §1 lolos.
- **Tidak ada fallback otomatis dan tidak ada toggle jaringan** —
  itu keputusan yang sudah diambil dan terimplementasi: satu jaringan
  aktif yang berlabel jelas lebih jujur daripada verdict yang
  diam-diam berasal dari chain lain. Jangan membangun fallback/
  toggle di jendela deploy. Bila RPC mainnet tidak terjangkau,
  halaman menyatakan itu (pesan error jujur), bukan mengganti
  jaringan diam-diam. Rollback = kembalikan nilai config Onyx
  (termasuk `defaultCode`/`teamExerciseCode` testnet), `cp` ulang ke
  `web/index.html`, lalu laporkan.

### 2.1 Langkah switch (sesudah gerbang §1 lolos)

Checklist lengkap + nilai persis ada di
`docs/frontend-mainnet-switch.md`; urutan wajibnya:

- [ ] Prasyarat dokumen switch terpenuhi semua: GNOT tiba (jangan
      beli tanpa perintah Naufal), realm mainnet live dengan key
      sama + GPAS lolos + `Deployer()` terbukti + SeedDemo + batch
      nyata + smoke mainnet PASS, probe CORS RPC mainnet diulang
      dari origin Pages.
- [ ] Di **`index.html` root**, ubah hanya nilai `NETWORK_CONFIG` ke
      mainnet (`label: "Gno.land mainnet"`, `isTestnet: false`,
      `chainId: "gnoland-1"`, `rpcBase: "https://rpc.gno.land:443"`,
      `gnowebBase: "https://gno.land"`, `realmPath` tidak berubah,
      `statusNote: "Network: Gno.land mainnet"`), **termasuk**
      `defaultCode` = kode batch non-demo mainnet yang benar-benar
      ada dan terverifikasi (§1.5 langkah 5 — jangan asumsikan kode
      testnet terbawa) dan `teamExerciseCode`/`teamExerciseNote`
      hanya bila batch itu benar-benar team exercise; bila aktor
      independen genuine (§5) mengatestasi dengan kunci sendiri, set
      `teamExerciseCode: ""` agar batch-nya tidak dilabeli latihan tim.
- [ ] Perbarui prosa statis yang masih menyebut testnet:
      `grep -n "Onyx\|onyx.testnets" index.html` (Verify intro,
      Trust, FAQ, footer, noscript). Pastikan kode batch lama tidak
      tertinggal: `grep -n "GAYO-2026-01" index.html` wajib **0 hasil**
      sesudah switch (sebelum switch hanya 2 baris di dalam
      `NETWORK_CONFIG`).
- [ ] Regenerasi QR ke URL mainnet + perbarui `assets/README.md`,
      scan-test dengan ponsel (perintah persis di dokumen switch).
- [ ] `cp index.html web/index.html`, cek md5 identik. **Switch tidak
      tayang sebelum salinan ini dan push/publish selesai** —
      verifikasi halaman hosted sesudahnya (label mainnet, verdict
      batch mainnet), bukan hanya file lokal.

### 2.2 Probe sebelum dan sesudah switch

- [ ] Jalankan harness tersimpan: `node docs/frontend-probe.mjs
      --live` (read-only; mengekstrak config/helper asli dari
      `index.html`). Sebelum switch ekspektasinya: default Onyx,
      CORS kedua RPC mengizinkan origin Pages, `VerifyChain` Onyx
      true, mainnet `InvalidPkgPathError`. Sesudah switch sesuaikan
      ekspektasi harness ke mainnet dan buktikan `VerifyChain` +
      `GetBatch` batch mainnet benar dari origin Pages.
- [ ] Probe deep-link `?code=<KODE-MAINNET>` membuka verifikasi kode
      itu langsung (jalur QR/juri), dan kode tidak dikenal
      menampilkan pesan jujur, bukan verdict karangan.
- [ ] QR/label mengarah ke frontend/verify batch mainnet; verifikasi
      round-trip decode sesudah regenerasi.

## 3. Video potong ulang (estimasi 2–3 jam, sesudah §1–§2)

Video sekarang 115 detik, hanya ~26 detik rekaman layar nyata — celah
demo yang disorot audit di lapangan 99% ber-video. Video baru:

- **URL sama persis**: https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4
  — file diganti di tempat yang sama, URL di submission tidak berubah.
  Video lama tetap tayang sampai video baru terverifikasi; jangan pernah
  ada jendela URL 404.
- **Durasi ≤ 2 menit** (target 105–115 detik), 1280×720, caption terbakar,
  tanpa login untuk membuka.
- **Mayoritas durasi = rekaman layar nyata mainnet** (frontend mainnet +
  gnoweb mainnet), bukan ilustrasi caption. Ilustrasi hanya untuk transisi
  dan diagram hash-chain singkat.

### 3.1 Storyboard wajib

| Detik | Isi |
|---|---|
| 0–10 | **Verifikasi tanpa wallet di 10 detik pertama**: buka frontend mainnet, verdict `VerifyChain` batch mainnet tampil live. Caption: "No wallet. Verified live on Gno.land mainnet." |
| 10–35 | Timeline batch di **gnoweb mainnet** (`:batch/<KODE>`): 4 atestasi berurutan farmer → cooperative → processor → roaster, label jaringan mainnet terlihat di URL/halaman. |
| 35–60 | Halaman `:verify/<KODE>`: hash-chain per langkah, preimage terbuka; caption jujur soal apa yang dibuktikan hash dan apa yang tidak. |
| 60–85 | **Satu penolakan negatif nyata**: atestasi dari alamat salah atau urutan salah **ditolak** realm, pesan penolakan terlihat di layar (terminal/gnoweb). |
| 85–105 | Batch demo berlabel DEMO DATA + recall overlay permanen (tidak menghapus sejarah); kejujuran label dinyatakan, bukan disembunyikan. |
| 105–115 | Penutup: URL frontend + path realm mainnet terbaca jelas; ajakan verifikasi sendiri. |

### 3.2 Aturan rekaman

- [ ] Rekam dari profil browser bersih; tidak ada tab/notifikasi pribadi,
      tidak ada secret/password/mnemonic yang pernah tampil — termasuk di
      terminal penolakan negatif (pakai key non-aktor sekali pakai untuk
      percobaan salah-alamat; percobaan yang ditolak tidak mengubah state,
      biayanya hanya fee kecil — atau, bila memakai `--simulate only`,
      labeli di caption sebagai simulasi, jangan diklaim broadcast nyata).
- [ ] Alamat/URL mainnet harus terbaca di rekaman (itu buktinya); jangan
      crop sampai label jaringan hilang.
- [ ] Verifikasi file final sebelum mengganti yang tayang: `ffprobe`
      durasi ≤120 detik, putar penuh sekali, cek caption tidak menutupi
      verdict/penolakan, lalu cek URL publik HTTP 200 `video/mp4` setelah
      publish. Simpan salinan video lama sampai cek publik hijau.

## 4. Update DoraHacks build 54584 (sesudah §1 terverifikasi live)

**Hanya setelah gerbang §1 lolos.** Mengedit Details mengklaim mainnet
sebelum live adalah klaim palsu dan membakar kepercayaan juri; urutan ini
tidak bisa ditukar.

### 4.1 Dua baris mainnet teratas Details — format resmi persis

Dua baris pertama Details, persis format ini, sebelum baris testnet:

```
Mainnet deployment link: https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
Mainnet realm or package path: gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen
```

- [ ] Baris testnet tetap dicantumkan sesudahnya (bukti screening; jangan
      dihapus), lalu repo, video (URL sama §3), frontend (URL sama §2).
- [ ] Perbarui teks yang menjadi basi oleh mainnet: "Try it" menunjuk
      mainnet lebih dulu, tech stack menambah `Gno.land mainnet
      (gnoland-1)`, roadmap/retention tidak lagi berkata "deploy setelah
      batch GNOT tiba". README repo diperbarui dengan isi yang sama.
- [ ] Batch aktor independen (§5) hanya disebut bila benar-benar genuine
      dan sudah live di mainnet, dengan link batch-nya; bila tidak ada,
      kejujuran team-exercise yang sudah ada dipertahankan apa adanya.

### 4.2 Jalur juri 60 detik

Tepat sesudah baris-baris link, sebelum deskripsi panjang, tambahkan blok
"Judge path (60 seconds)" — verify 1-2-3 tanpa wallet:

```
## Judge path (60 seconds, no wallet)
1. Open https://xkreyss-arch.github.io/jejakpanen/?code=<KODE-MAINNET> — the page runs VerifyChain + GetBatch live against Gno.land mainnet RPC and shows the verdict.
2. Open the same batch on gnoweb mainnet: https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/<KODE-MAINNET> — four attestations in order, hash-chained.
3. Open https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/<KODE-MAINNET> — per-step hashes with open preimages, recomputable off-chain.
Tests: 19/19 passing, gno fmt/lint clean (realm/TEST-EVIDENCE.md). Trust model, stated up front: attestations are signed by the four designated actor keys in strict order; the organizer designates actors and can recall (permanent public overlay, never deletion); no escrow, mutators reject coins; demo batches are labeled DEMO DATA.
```

- [ ] `<KODE-MAINNET>` diganti kode batch mainnet nyata (§1.5 langkah 5)
      dan ketiga link diklik/dicek HTTP 200 dari sesi bersih sebelum
      disimpan.
- [ ] Sesudah simpan: buka ulang halaman build 54584 sebagai pengunjung,
      baca dua baris teratas + jalur juri persis seperti juri membacanya,
      screenshot/catatan bukti untuk PM. Submission **tidak** dibuat baru
      untuk update ini — edit build yang sama (hanya submission terbaru
      yang dinilai; build baru tanpa alasan membuang riwayat screening).

## 5. Aktor independen genuine (estimasi 2–4 jam)

Ini perbaikan berdampak terbesar sesudah mainnet (Appeal + kredibilitas
Technical), dan yang paling mudah berbalik merugikan bila direkayasa.

### 5.1 Kriteria genuine — semua wajib

- [ ] **Non-tim**: orang/organisasi di luar tim dan di luar lingkaran dekat
      yang bisa terbaca sebagai titipan (keluarga/teman yang diminta
      "tolong klik" bukan aktor independen).
- [ ] **Berkunci sendiri**: aktor membuat dan memegang key-nya sendiri;
      tim tidak pernah memegang, membuatkan, atau mengetahui secret-nya.
      Atestasi ditandatangani dari perangkat/akun aktor sendiri. (Mengirim
      sedikit GNOT untuk gas ke alamat aktor adalah onboarding normal dan
      dinyatakan jujur bila ditanya; memegang kuncinya bukan.)
- [ ] **Peran nyata**: peran atestasi sesuai pekerjaan aktor sebenarnya
      (roaster mengatestasi sebagai roaster, koperasi sebagai koperasi).
      Jangan menugaskan peran fiktif demi melengkapi rantai.
- [ ] **Batch nyata terdokumentasi end-to-end di mainnet**: batch kopi
      sungguhan (asal, varietas, tanggal panen, berat sesuai dokumen
      nyata), docHash dari dokumen/foto nyata yang aktor pegang, atestasi
      aktor masuk di mainnet dalam urutan tahap yang benar, dan alurnya
      bisa diceritakan apa adanya di Details/README: siapa perannya
      (nama organisasi/peran publik seizin aktor), batch apa, link
      mainnet-nya. Atestasi harus di **mainnet** agar dihitung juri —
      testnet saja tidak cukup.
- [ ] Izin publikasi: aktor menyetujui peran/organisasinya disebut publik.
      **Kontak pribadi aktor tidak pernah ditampilkan** di submission,
      repo, video, atau paket ini.

### 5.2 Bila tidak genuine — LEWATI

- Aktor rekayasa (orang dekat tanpa peran nyata, kunci dipegang tim,
  batch karangan) **lebih buruk daripada tidak ada**: mengubah kejujuran
  team-exercise — aset kita — menjadi kecurigaan fabrikasi
  (`docs/audit-judgement.md` §5). Bila kriteria §5.1 tidak terpenuhi
  penuh, langkah ini dilewati tanpa pengganti sandiwara, dan waktu
  dialihkan ke §2/§3.
- Batas keputusan: bila aktor genuine belum terkunci kesepakatannya pada
  **17 Des 12.00 WIB**, anggap tidak ada dan bekukan rencana tanpa aktor —
  jangan kejar aktor di jam-jam freeze.
- Satu aktor genuine cukup; jangan menunda deploy/frontend/video menunggu
  empat aktor independen.

## 6. Freeze, spare, dan cabang kegagalan

### 6.1 Checklist freeze

- [ ] **17 Des 18.00 WIB: berhenti mengubah apa pun** — realm (sudah beku
      sejak awal), frontend, video, README, Details DoraHacks. Tidak ada
      "satu perbaikan kecil lagi" sesudah jam ini.
- [ ] **17 Des 18.00–20.00: spare revisi/verifikasi akhir saja** — hanya
      memperbaiki yang terbukti rusak oleh verifikasi (link mati, label
      jaringan salah, video tidak terputar), lalu verifikasi ulang.
      Bukan scope baru, bukan fitur baru.
- [ ] Verifikasi akhir dalam spare: smoke test mainnet PASS lagi; gnoweb
      mainnet home/batch/verify HTTP 200; frontend default mainnet
      (root = `web/index.html` byte-identik) + verdict live benar, satu
      jaringan aktif berlabel tanpa fallback/toggle; video URL sama terputar
      ≤2 menit; build 54584 dua baris mainnet teratas + jalur juri 60
      detik benar; repo publik dan README konsisten dengan yang live.
- [ ] **18 Des 08.00 WIB deadline final**: sesudah 17 Des 20.00 tidak ada
      perubahan terencana; yang tersisa hanya pemantauan. Bila verifikasi
      akhir menemukan kerusakan fatal sesudah freeze, perbaiki yang rusak
      saja dan catat alasannya — deadline tidak menunggu.

### 6.2 Cabang bila GNOT tidak tiba

Batch final dikirim organizer **paling lambat 16 Des 20.00 WIB** untuk
build yang lolos GPAS + screening awal per 16 Des 08.00 WIB; tidak ada
batch sesudahnya. Bila cek 20.00 menunjukkan saldo mainnet tidak bertambah:

1. **Verifikasi dulu, jangan simpulkan**: cek saldo alamat deployer di
   mainnet sekali lagi beberapa jam kemudian (pengiriman bisa bertahap),
   pastikan alamat yang dicek persis alamat deployer testnet, dan realm
   testnet tetap live + GPAS passed (bukti screening kita).
2. **Jangan beli GNOT tanpa perintah Naufal.** Keputusan uang adalah milik
   Naufal; paket ini tidak mengotorisasi pembelian berapa pun.
3. **Laporan bukti + opsi ke Naufal/PM**, berisi: bukti saldo tidak
   bertambah (query + waktu cek), status testnet/GPAS, dan opsi dengan
   biaya/risiko masing-masing:
   - (a) beli GNOT sendiri secukupnya (≥11 GNOT; harga dan jalur beli
     dicek live saat itu, tidak dikarang di paket ini) lalu jalankan
     paket ini apa adanya — satu-satunya opsi yang menyelamatkan
     eligibilitas penuh;
   - (b) tanya organizer (Discord #gnome-tavern-hackathon) dengan
     pkgpath testnet + alamat deployer, bila ada dugaan kesalahan
     pengiriman;
   - (c) terima tanpa mainnet: peluang top-16 0–1%, submission testnet
     tetap berdiri apa adanya, tidak ada klaim mainnet yang dibuat.
4. Selama menunggu keputusan: persiapan §0 yang tersisa tetap jalan
   (shot list, aktor — frontend config/switch prep sudah selesai,
   §2) supaya bila GNOT tiba/keputusan beli datang,
   rantai kritis §7 langsung bergerak tanpa pemanasan ulang.

Cabang kegagalan lain: deploy mainnet gagal di tengah (inert ditolak,
saldo kurang di tengah jalan) — berhenti di gerbang §1, frontend/video/
DoraHacks tidak mengklaim mainnet, laporkan bukti + sisa saldo + opsi ke
PM. Path yang sudah live tidak bisa ditarik; path yang inert/ditolak bisa
dideploy ulang dengan key sama setelah penyebabnya diperbaiki (runbook §4).

## 7. Rantai kritis dan estimasi jam

Estimasi dari audit (`docs/audit-lawan.md` revisi QA-6): total usaha
8–15 jam-orang, muat sebelum 17 Des 20.00 WIB.

| Langkah | Estimasi | Bergantung pada |
|---|---|---|
| §1 Deploy mainnet + SeedDemo + batch + smoke | 1–2 jam | GNOT tiba |
| §2 Frontend switch mainnet | <1 jam | §1 lolos (prep config sudah selesai 15 Des; tinggal balik `NETWORK_CONFIG` root + `cp` ke `web/` + probe — `docs/frontend-mainnet-switch.md`) |
| §3 Video potong ulang | 2–3 jam | §1 + §2 (rekaman frontend/gnoweb mainnet) |
| §5 Aktor independen (outreach s.d. atestasi mainnet) | 2–4 jam | Outreach bisa §0; atestasi sesudah §1 |
| §4 DoraHacks + README + jalur juri | 1–2 jam | §1 lolos (draf bisa §0) |

**Rantai kritis pasca-GNOT: §1 deploy → §2 frontend → §3 video = ±4–7 jam**
berurutan. §5 dan §4 berjalan paralel di sela-selanya (aktor mengatestasi
begitu §1 live; draf DoraHacks ditempel begitu gerbang §1 lolos, tidak
menunggu video). Dengan GNOT tiba 16 Des 20.00, rantai kritis selesai
paling lambat 17 Des siang pada estimasi terburuk — menyisakan buffer
sebelum freeze 17 Des 18.00. Buffer itu untuk kegagalan nyata (GPAS
antre, CORS mainnet, render video), bukan untuk scope baru.

Urutan prioritas bila waktu menyempit: §1 (biner) → §4 dua baris mainnet
(eligibilitas terbaca juri) → §2 → §3 → §5. Yang tidak boleh dikorbankan
demi kecepatan: gerbang verifikasi §1, kejujuran label jaringan/demo/
team-exercise, dan kriteria genuine §5.
