# Judgement Mainnet — Nilai Ulang JejakPanen Sesudah Mainnet

Lead Divisi Judgement, 16 Des 2026 malam WIB. Basis: `docs/audit-judgement.md`
(74/100 = 30/14/14/16, kondisi testnet), `docs/qc-mainnet.md` (GO, 0
Critical/High), `docs/qa-mainnet.md` (PASS bersyarat), dan fakta mainnet
terverifikasi yang diberikan PM. Standar internal Naufal: total 85/100,
technical minimal 30/40.

Nilai di bawah adalah nilai **terhadap lapangan dan cara juri kemungkinan
membacanya**, bukan nilai usaha internal. Skor lawan tidak dikarang —
DoraHacks tidak membuka skor/ranking.

## Vonis ringkas

| | Nilai |
|---|---|
| **Nilai akhir Judgement sesudah mainnet** | **77/100** |
| Technical | **31/40** |
| User appeal | **14/20** |
| Creativity | **14/20** |
| Docs & demo | **18/20** |
| Standar total 85 | **TIDAK LOLOS** (kurang 8 poin) |
| Gerbang technical ≥30 | **LOLOS** (31, satu poin di atas garis — lebih aman dari audit, belum nyaman) |
| Peluang top-16 (Builder Award) | **20–30%** |
| Peluang juara 1–2 | **1–2%** |

Satu syarat menggantung pada angka 77: update DoraHacks build 54584 (dua
baris mainnet teratas Details + jalur juri 60 detik) sedang diterapkan PM
dan **belum terverifikasi tampil** saat nilai ini ditulis. Selama belum
tampil, nilai yang benar-benar terlihat juri adalah **76/100** (Docs &
demo 17) dan peluang top-16 turun ke kisaran **5–12%** — bukan nol,
karena mainnet tetap bisa ditemukan lewat README/frontend, tetapi link
resmi yang diminta aturan adalah permukaan pertama yang juri baca.
Begitu update terverifikasi tampil, 77 dan 20–30% berlaku penuh.

Posisi terhadap proyeksi audit: audit memproyeksikan mainnet saja ~76
(15–25%) dan mainnet + aktor independen + video nyata 79–80 (25–40%).
Kenyataan mendarat di tengah yang tidak diproyeksikan persis: mainnet
**dan** video nyata **dan** frontend mainnet-first ber-feel/UX, tetapi
**tanpa** aktor independen. 77 adalah interpolasi jujur dari situ —
video dan frontend menutup celah demo, ketiadaan aktor independen
menahan Appeal dan kredibilitas di tempatnya.

## 1. Yang benar-benar berubah vs yang tidak

### Berubah, terbukti

- **Eligibilitas mainnet: dari tidak ada menjadi ada.** Batch GNOT
  organizer 50 tiba — itu sendiri berarti lolos screening awal. Realm
  live di `gnoland-1`, GPAS passed, addpkg di height 2326461. Ini
  perubahan terbesar, dan sifatnya biner: audit memberi skenario
  mainnet gagal peluang 0–1%; gerbang itu sekarang terlewati.
- **Batch non-demo teratestasi penuh di mainnet.** SeedDemo jalan,
  `GAYO-2026-01` verified 4/4 tahap, smoke test 7/7, `VerifyChain`
  true untuk batch nyata dan demo. QC dan QA mereproduksi sendiri dari
  RPC/gnoweb/hosted frontend, bukan dari klaim dokumen.
- **Frontend menunjuk mainnet dan terasa seperti produk.** Hosted,
  mainnet-first: badge mainnet besar, verdict MATCH terbaca besar,
  deep-link `?code=` auto-verify, QR label, label DEMO dan
  team-exercise tampil di verdict, arsip testnet berlabel, rapi di
  mobile sempit, jargon terlipat. QC GO 0 Critical/High; QA PASS
  bersyarat (syaratnya: video baru terbit + cek ulang, verdict browser
  nyata + pindai QR fisik, update DoraHacks terverifikasi).
- **Video sekarang mayoritas bukti mainnet.** Potong ulang 107,5 detik,
  71,6% bukti mainnet: 62% rekaman layar live mainnet ditambah segmen
  penolakan. Bandingkan audit: 26 dari 115 detik rekaman nyata.
  Catatan jujur yang wajib dijaga di semua teks: segmen penolakan
  adalah **simulasi berlabel** (atestasi ulang ditolak "chain is
  already complete", tidak di-broadcast), bukan transaksi penolakan
  live. Selama labelnya terbaca jelas di video, ini kejujuran yang
  dinilai positif; bila ada teks yang mengesankannya penolakan live,
  itu berubah menjadi risiko kredibilitas.

### Tidak berubah sama sekali

- **Self-attestation.** Keempat kunci aktor `GAYO-2026-01` tetap
  dipegang dan didanai tim; organizer = deployer. Aktor independen
  tidak ada — outreach belum dikirim, menunggu persetujuan Naufal.
  Ini tetap alasan tolak terkuat, dan satu-satunya kritik bulat 4/4
  panel eksternal di audit. Mainnet memindahkan self-attestation dari
  testnet ke mainnet; ia tidak menyembuhkannya.
- **Adopsi nol.** Tidak ada pengguna, koperasi, atau pembeli nyata yang
  memakai JejakPanen. Cerita kopi Indonesia tetap cerita, bukan bukti
  pakai.
- **Kedalaman teknis dan kebaruan.** Kode realm sama persis dengan yang
  diaudit: registry hash-chain satu realm yang rapi, tanpa
  composability/cross-realm primitive, tanpa biaya atestasi palsu
  (tanpa stake/escrow — keputusan yang benar untuk sprint ini, tetapi
  tetap batas), recall organizer-only, hash dokumen off-chain tidak
  membuktikan isi dokumen. Lawan protokol teratas (Realm Tap,
  Earmarked, Behalf, Uhodl, Raris) tetap jelas di atas di 60% bobot
  Technical + Creativity.
- **Jalur tulis belum ramah pengguna nyata.** Atestasi tetap butuh
  gnokey. Yang ramah adalah jalur baca/verifikasi tanpa wallet — dan
  itu memang jalur yang juri pakai.

## 2. Nilai per dimensi (rubrik 40/20/20/20)

### Technical 31/40 — naik 1 dari audit, gerbang lebih aman

Naik karena versi yang dinilai juri sekarang benar-benar ada: realm
mainnet live GPAS passed, SeedDemo + batch 4/4 verified, smoke 7/7,
frontend verifikasi live via RPC mainnet, QC/QA independen
mereproduksi. Audit sendiri memproyeksikan mainnet menaikkan Technical
30 → ~31; kenyataan sesuai proyeksi itu, tidak lebih.

Tidak naik ke 32 karena tidak ada yang berubah di substansi teknis:
scope tetap sempit, tidak ada primitive baru, repo tetap sangat baru,
dan pemisahan kunci aktor — yang kodenya dukung — tetap tidak
terdemonstrasi oleh aktor yang benar-benar terpisah. Memberi 32 akan
berarti membayar dua kali untuk fakta yang sama (mainnet live) yang
sudah dibayar di eligibilitas dan Docs.

Risiko sisa: panel eksternal rata-rata memberi Technical 27,8 saat
testnet. Mainnet + bukti QC/QA seharusnya mengangkat bacaan juri di
atas 30, tetapi juri yang menghukum self-attestation sekeras panel
masih bisa membaca dimensi ini di 29–30. Gerbang lolos di penilaian
ini; ia tidak lolos dengan margin yang membuat kita bisa santai.

### User appeal 14/20 — tidak naik, dan itu keputusan sadar

Frontend ber-feel/UX dan badge mainnet membuat produk lebih mudah
dipahami dalam tiga detik pertama, dan verifikasi tanpa wallet di
mobile adalah jalur pengguna nyata. Itu mencegah Appeal turun dan
membuat cerita kopi Indonesia terbaca sebagaimana mestinya.

Tetapi Appeal di rubrik ini pada akhirnya menanyakan bukti ada yang
memakai/membutuhkan, dan jawabannya tetap: adopsi independen nol,
semua aktor tim, jalur tulis butuh gnokey. Audit memproyeksikan Appeal
16 **hanya** pada skenario aktor independen genuine; skenario itu
tidak terjadi. Menaikkan Appeal ke 15 atas dasar tampilan yang lebih
baik akan mengaburkan perbedaan antara "terlihat meyakinkan" dan
"dipakai orang" — persis inflasi yang audit koreksi dari nilai
internal. 14 dipertahankan: kredit untuk cerita dan ceruk provenance
kopi yang praktis kosong, tanpa mengarang adopsi. Ini tetap dimensi
terlemah dan penahan utama peluang.

### Creativity 14/20 — tidak berubah

Mainnet, video, dan feel/UX adalah eksekusi, bukan kebaruan. Sudut
lokal Indonesia, rantai 4 aktor berurutan, recall overlay permanen,
dan kejujuran label DEMO/team-exercise tetap pembeda nyata melawan
median lapangan yang jenuh DeFi/Games duplikasi. Provenance on-chain
tetap pola klasik dengan tetangga mekanisme (Sealbook, Proofloom,
Sinopia) sudah ada. Tidak ada alasan jujur menaikkan atau menurunkan
dimensi ini karena peristiwa mainnet.

### Docs & demo 18/20 — naik 2, dimensi terkuat

Naik karena dua celah yang ditunjuk audit tertutup: video dari 26/115
detik rekaman nyata menjadi 71,6% bukti mainnet pada URL yang sama,
dan frontend hosted mainnet-first dengan deep-link, QR label, verdict
besar, dan jalur juri 60 detik — juri tidak lagi berisiko memverifikasi
versi testnet atau menonton demo ilustrasi. README dan paket update
jujur soal team-exercise dan adopsi nol; QC mengonfirmasi tidak ada
klaim aktor independen di mana pun.

Tidak naik ke 19 karena: segmen penolakan video adalah simulasi
berlabel, bukan penolakan live; update DoraHacks belum terverifikasi
tampil (selama itu, dimensi ini 17 dan total 76); dan sisa temuan
poles QC (kartu cetak/QR, verdict mobile di bawah fold, kartu untuk
kode tak dikenal, redaksi jam GPAS dan kata "fallback", dokumen basi
yang berisiko salah paste) menunjukkan permukaan demo belum sepenuhnya
bersih. 18 adalah nilai sesudah update DoraHacks terverifikasi; itu
pekerjaan PM yang sedang berjalan, bukan asumsi gratis.

## 3. Peluang jujur

| Kondisi | Nilai | Top-16 | Juara 1–2 |
|---|---|---|---|
| Mainnet live + video nyata + frontend mainnet-first, **update DoraHacks terverifikasi tampil**, tanpa aktor independen (kondisi target freeze) | **77** | **20–30%** | **1–2%** |
| Sama, tetapi update DoraHacks belum/gagal tampil benar | 76 terlihat juri | 5–12% | 0,5–1% |
| Pembanding audit: mainnet saja (video lama) | ~76 | 15–25% | 0,5–2% |
| Pembanding audit: mainnet + aktor independen + video nyata | 79–80 | 25–40% | 1–3% |

Dasar rentang 20–30%: pesaing serius 30–70 untuk 16 slot (audit),
JejakPanen di pinggir bawah kelompok serius dengan ≥10 lawan
mainnet-live beraktivitas dan 5 lawan teknis jelas di atas dari yang
terlihat saja. Video nyata dan frontend ber-feel menggeser posisi ke
sekitar batas slot — juri sekarang melihat produk mainnet yang bisa
dicoba dalam 60 detik dan demo yang membuktikannya — tetapi alasan
tolak bulat panel (self-attestation + adopsi nol) tetap utuh, sehingga
rentang tidak naik ke wilayah skenario aktor independen (25–40%).
Titik tengah kasar ~24%: kira-kira satu dari empat. Itu penantang
serius untuk slot terakhir Builder Award, bukan favorit.

Juara 1–2 tetap 1–2%: untuk juara harus mengalahkan lawan yang jelas
di atas di Technical + Creativity (60% bobot) sekaligus, dan tidak ada
yang berubah di dua dimensi itu selain +1 Technical dari mainnet.
Video dan frontend tidak menutup jarak struktural tersebut.

## 4. Sisa perbaikan berdampak sebelum freeze 17 Des 18.00 WIB

Urut dampak, hanya yang realistis muat tanpa menyentuh kode realm,
format hash, urutan aktor, prefix DEMO-, atau penolakan koin:

1. **Verifikasi update DoraHacks tampil (dampak terbesar, biner).**
   Dua baris pertama Details persis format resmi mainnet, diikuti
   jalur juri 60 detik, tersimpan dan **terlihat** — dicek dari
   tampilan publik, bukan hanya editor. Ini yang mengubah 76-terlihat
   menjadi 77 dan peluang 5–12% menjadi 20–30%. Tanpa ini, semua
   perbaikan lain di bawah bernilai kecil.
2. **Verifikasi video terbit di URL yang sama.** File hosted benar
   potong ulang 107,5 detik (byte/md5 berubah dari file lama), 10
   detik pertama menunjukkan verifikasi mainnet, dan label simulasi
   pada segmen penolakan terbaca jelas. Pastikan tidak ada teks di
   README/DoraHacks yang menyebut penolakan itu live. Ini menutup
   syarat pertama QA PASS bersyarat.
3. **Tutup syarat QA/QC permukaan juri.** Verdict di browser nyata +
   pindai QR dengan ponsel fisik; kartu cetak benar-benar menampilkan
   QR yang bisa di-scan (temuan Medium QC — bila sudah diperbaiki,
   buktikan di hosted, bukan di lokal); verdict deep-link di mobile
   tidak terkubur di bawah fold; kartu cetak tidak tampil seolah sah
   untuk kode tak dikenal. Semua poles frontend kecil, dampaknya
   langsung ke kesan tiga detik pertama juri.
4. **Sapu konsistensi klaim (murah, mencegah luka sendiri).** Samakan
   redaksi jam GPAS dengan yang tampil di halaman GPAS, ganti kata
   "fallback" testnet menjadi "archive link", beri banner superseded
   pada dokumen era testnet yang berisiko salah paste, ketatkan probe
   live agar mengassert `VerifyChain` mainnet = true. Juri yang
   mengeklik dan menemukan angka tidak cocok membaca itu sebagai
   sinyal keandalan, bukan sekadar typo.
5. **Aktor independen: hanya bila genuine, dan jangan kejar dengan
   mengorbankan freeze.** Outreach belum dikirim dan pengiriman butuh
   persetujuan Naufal per target; peluang aktor genuine mengatestasi
   sebelum freeze dinilai tim outreach ~14% bahkan bila dikirim
   kemarin. Bila persetujuan dan balasan genuine datang, satu aktor
   berkunci sendiri adalah satu-satunya perbaikan yang menaikkan
   Appeal (14 → 16) dan total ke ~79. Bila tidak, lewati dan catat —
   aktor rekayasa lebih buruk daripada tidak ada, karena mengubah
   kejujuran team-exercise, aset kita, menjadi kecurigaan fabrikasi.

Yang **tidak** dilakukan sebelum freeze: fitur teknis baru
(escrow/stake/multisig), perubahan kode realm, redesign penuh. Risiko
bug, dana terkunci, dan melewati freeze jauh melebihi poinnya; kode
mainnet bersifat permanen dan sudah terverifikasi apa adanya.

## 5. Vonis PM-ready

- **Nilai akhir: 77/100 (31/14/14/18)**, berlaku penuh begitu update
  DoraHacks terverifikasi tampil; 76/100 yang terlihat juri selama
  belum.
- **Standar internal 85: TIDAK LOLOS**, kurang 8 poin. Mainnet menutup
  celah eligibilitas dan demo, bukan celah adopsi dan kedalaman
  protokol yang membuat 85 tidak tercapai. Ini bukan kegagalan sprint:
  85 adalah gerbang internal yang sudah dilewati untuk submit;
  terhadap lapangan, nilai jujurnya 77.
- **Gerbang technical 30: LOLOS** di 31 — lebih aman dari audit (30
  tepat di garis), tetap tipis terhadap juri yang menghukum
  self-attestation sekeras panel eksternal.
- **Peluang: top-16 20–30%, juara 1–2 1–2%**, bersyarat update
  DoraHacks tampil benar sebelum freeze 17 Des 18.00 WIB.
- Satu kalimat untuk PM: JejakPanen sekarang adalah entri mainnet
  yang sah, bisa dicoba juri dalam 60 detik, dan didemokan dengan
  bukti nyata — penantang serius slot terakhir Builder Award dengan
  peluang kira-kira satu dari empat; yang menahannya bukan lagi
  mainnet atau demo, melainkan self-attestation dan adopsi nol yang
  tidak berubah, dan pekerjaan tersisa sebelum freeze adalah
  memastikan juri benar-benar melihat yang sudah dibangun (DoraHacks,
  video terbit, QR/verdict di perangkat nyata), bukan membangun hal
  baru.
