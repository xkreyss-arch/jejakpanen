# Audit Judgement — JejakPanen vs Lapangan Gnome Tavern

Lead Divisi Judgement, 15 Des 2026. Bahan: `audit-lawan.md`,
`audit-intel-dorahacks.md`, `audit-intel-onchain.md`,
`audit-analisis-kriteria.md`, `audit-panel-eksternal.md`.
Standar Naufal: total 85/100, technical minimal 30/40.
Nilai di bawah adalah nilai **terhadap lapangan dan cara juri kemungkinan
membacanya**, bukan nilai usaha internal. Skor lawan tidak dikarang —
DoraHacks tidak membuka skor/ranking; adu memakai bukti lawan yang
terprofilkan.

## Vonis ringkas

| | Nilai |
|---|---|
| **Nilai akhir Judgement (kondisi sekarang: testnet live, belum mainnet)** | **74/100** |
| Technical | **30/40** |
| User appeal | **14/20** |
| Creativity | **14/20** |
| Docs & demo | **16/20** |
| Standar total 85 | **TIDAK LOLOS** (kurang 11 poin) |
| Gerbang technical ≥30 | **LOLOS TIPIS** — tepat di garis, bukan aman |

Ini bukan vonis "produk jelek". JejakPanen menang melawan median lapangan
di semua kriteria dan punya ceruk nyata. Tetapi 85 adalah standar tinggi,
dan melawan lapangan berisi 512 build dengan lawan protokol yang jauh lebih
dalam, nilai jujurnya hari ini 74. Bahkan skenario perbaikan terbaik di
bawah (§4c) hanya memproyeksikan 79–80 — tetap di bawah 85. Yang
diperjuangkan secara realistis adalah slot Builder Award top-16, bukan
standar 85 dan bukan juara.

## 1. Uji dua nilai yang sudah ada

### Nilai ulang PM 80 (32/16/15/17) — arah benar, masih terlalu tinggi

PM sudah benar menurunkan dari internal 85, tetapi 80 masih berjangkar pada
penilaian internal. Tiap kriteria 1–2 poin terlalu murah terhadap bukti
lawan:

- **Technical 32** berarti 80% di kriteria yang dimenangi lawan sekelas
  Realm Tap (Bitcoin light client SPV + swap, ≥100 commit, 7/11 invoice
  terbayar), Earmarked (48 test klaim README, 8 realm, MCP), Behalf
  (A2A/x402, session key, ≥100 commit), Uhodl (47 test + mutation testing,
  primitif cross-realm), Raris (limit order GnoSwap). JejakPanen adalah
  registry hash-chain satu realm ~922 baris yang rapi — bukan kedalaman
  protokol. 80% untuk itu tidak bertahan.
- **Appeal 16** berarti 80% untuk produk dengan **nol adopsi independen**
  dan semua kunci aktor dipegang tim, melawan lawan yang sudah punya
  aktivitas mainnet nyata (Taproom: round mainnet 4 pemain pot 4 GNOT;
  Lamplighter dipakai Admit One; Realm Tap invoice terbayar). Cerita kuat
  tidak sama dengan bukti pakai.
- **Creativity 15** (75%) untuk pola provenance supply-chain yang klasik,
  dengan tetangga mekanisme Sealbook/Proofloom/Sinopia sudah ada di
  lapangan. Pembeda kita eksekusi dan konteks lokal, bukan kebaruan.
- **Docs/demo 17** (85%) padahal video 115 detik hanya 26 detik rekaman
  layar nyata, di lapangan yang 99%-nya ber-video, dan link mainnet —
  versi yang dinilai juri — belum ada.

### Panel eksternal rata-rata 69,8 — arah benar, sedikit terlalu keras

Panel (Groq 66, Qwen 69, Nemotron 70, DeepSeek 74; rata-rata per kriteria
T 27,8 / A 12,5 / C 13,3 / D 16,3) menilai terhadap lapangan, dan itu
koreksi yang sehat terhadap internal 85 — model yang sama (Nemotron)
turun dari 91 ke 70 begitu konteks 512 build/16 slot diberikan. Tetapi
panel hanya menerima ringkasan netral, bukan bukti penuh: probe QC 40/40,
sweep 180, genesis mengikat semua field hash-bound, recall overlay
permanen, penolakan koin, dan frontend RPC live tidak masuk bahan mereka.
Panel juga menghukum satu cacat yang sama — self-attestation — di tiga
kriteria sekaligus (Technical, Appeal, Docs). Juri nyata mungkin melakukan
hal yang sama, jadi hukuman itu tidak boleh dihapus, tetapi Groq
Technical 25 terlalu rendah untuk realm live GPAS lolos + 19/19 test +
uji adversarial.

Posisi Judgement: **74 — 6 poin di bawah PM, 4,2 poin di atas panel.**
Lebih dekat ke panel, karena juri membaca permukaan produk seperti panel,
bukan usaha internal seperti kita.

## 2. Nilai per kriteria dan alasannya

### Technical 30/40 — lolos gerbang tepat di garis

Menopang: realm Onyx live dan GPAS lolos; 19/19 test; probe QC 40/40 dan
sweep 180; hash-binding penuh termasuk genesis; mutator menolak koin;
VerifyChain dengan preimage terbuka sehingga siapa pun bisa recompute
off-chain; recall overlay permanen, bukan hapus; frontend verifikasi live
via RPC. Ini rekayasa yang benar dan teruji — di atas median lapangan
dengan margin lebar.

Menarik turun: scope sempit (registry CRUD-plus-hash, bukan mekanisme
protokol baru); tidak ada composability/cross-realm primitive seperti
`HasLocked` Uhodl, callback Lamplighter, atau btcpay Realm Tap; atestasi
palsu tidak berbiaya karena tanpa stake/escrow; recall organizer-only
terpusat; hash dokumen off-chain tidak membuktikan isi dokumen; SeedDemo
privileged; repo sangat baru (dibuat 15 Des, 5 commit) terbaca kurang
iterasi di samping lawan ≥100 commit; dan versi yang dinilai juri —
mainnet — **belum ada**. Deployment self-attestation juga menggerus klaim
kepercayaan secara teknis di mata pembaca, walau kodenya sendiri mendukung
pemisahan kunci.

30 adalah nilai batas yang jujur: kualitas rekayasa mencegah nilai lebih
rendah, kedalaman lawan mencegah nilai lebih tinggi. Catatan risiko:
rata-rata panel untuk Technical adalah 27,8 — di bawah gerbang. Bila juri
menghukum self-attestation dan ketiadaan mainnet sekeras panel, gerbang
30 bisa gagal di mata mereka walau lolos di penilaian ini.

### User appeal 14/20 — kriteria terlemah, sesuai konsensus panel

Menopang: cerita kopi Indonesia mudah dipahami non-crypto; kategori
Social hanya ~6% (~31 dari 512) dan ceruk provenance kopi praktis kosong
(hanya 1 repo kopi lain di sampel 222, itu pun lelang; tidak ada pesaing
langsung supply-chain/petani ditemukan); verifikasi tanpa wallet <2 menit
adalah jalur pengguna nyata yang jarang dimiliki entri infra/dev-tool.

Menarik turun: batch non-demo adalah team exercise, semua akun aktor
dipegang tim, adopsi independen nol — ini alasan tolak terkuat dan
satu-satunya kritik bulat 4/4 panel. Jalur tulis (atestasi) butuh gnokey,
belum ramah petani/koperasi nyata. Lawan terkuat menang di bukti pakai
mainnet. Ceruk kosong membantu diferensiasi, tetapi **tidak ada kuota
kategori** — Social kecil bukan slot yang disediakan. PM 16 terlalu
tinggi; panel 12–14 lebih dekat ke cara juri membaca bukti pakai. 14
memberi kredit cerita tanpa mengarang adopsi.

### Creativity 14/20 — diferensiasi nyata, kebaruan terbatas

Menopang: sudut lokal Indonesia di tengah lapangan DeFi 31%/Games 25%
yang jenuh duplikasi (escrow 25%, bounty/quest 20%, tavern board/tab 13%,
arisan 8 repo di sampel); rantai 4 aktor berurutan; recall overlay
permanen; kejujuran label DEMO- dan team-exercise.

Menarik turun: provenance on-chain adalah pola klasik blockchain;
hash-chain atestasi adalah penerapan rapi, bukan penemuan; mekanisme
tetangga sudah ada (Sealbook notary/attestation/revoke, Proofloom
provenance software, Sinopia commit-reveal). Lawan seperti spending
controls agen AI dan light client menawarkan mekanisme yang lebih baru.
Menang tipis vs median, kalah vs terkuat.

### Docs & demo 16/20 — terkuat relatif, belum tuntas

Menopang: README lengkap dan jujur, pack submission rapi, frontend live
bisa dicoba juri tanpa wallet, video 115 detik sudah jadi, batas produk
dinyatakan apa adanya. Vs median menang jelas.

Menarik turun: hanya 26/115 detik rekaman layar nyata — sisanya ilustrasi
caption, dan di lapangan 99% ber-video, video ilustrasi terbaca sebagai
demo belum sepenuhnya nyata; pemisahan aktor dan recall belum terlihat di
demo; dua baris mainnet di teratas Details belum ada karena mainnet belum
live. Panel memberi 15–18 di kriteria ini; 16 di tengahnya dan adil.

## 3. Posisi terhadap lapangan

- 512 build / 706 hackers (angka resmi ~11 Des; final tidak diketahui,
  plausibel 550–700). Daftar per-build DoraHacks tidak terenumerasi dari
  luar — yang tidak terlihat bisa menambah lawan di atas.
- Lawan efektif hasil triangulasi intel: eligible mainnet 40–120, serius
  berebut 16 slot **30–70**, tier atas **25–45**. Bukan 512/16 mentah;
  funnelnya 512 → screening/GPAS → mainnet live sebelum 18 Des 08.00 WIB
  → 16 slot.
- Dari yang terprofilkan: **5 jelas di atas** (Realm Tap, Earmarked,
  Behalf, Uhodl, Raris), 2 di atas tapi rapuh bukti (Proofloom, Sinopia),
  6 setara (Sealbook, Guardrail, TabTally, TavernBoard, Cellar & Cask,
  Sealed Ballot), sisanya di bawah. Di luar profil itu, ≥10 lawan sudah
  terverifikasi mainnet live HTTP 200 dengan aktivitas nyata (Taproom,
  Undercroft, Admit One, Lamplighter, Hisaab, Keel, Crier, Dead Man's
  Switch, Dragonhearth, Raris) — JejakPanen belum mainnet, jadi hari ini
  kalah eligibilitas dari mereka semua.
- Pola tier atas: mainnet aktivitas nyata, frontend di luar gnoweb,
  adopsi antar-realm, jalur demo khusus juri. Adopsi organik lemah di
  semua pihak (0 star hampir semua repo) — itu satu-satunya kabar baik:
  ketiadaan adopsi kita tidak seunik yang terlihat, tetapi lawan teratas
  tetap punya bukti pakai yang kita tidak punya.

Kesimpulan posisi: di atas median dengan margin lebar, di pinggir bawah
kelompok serius, di bawah tier atas. Top-16 mungkin, bukan favorit.

## 4. Peluang jujur per skenario

Definisi skenario ketat; peluang bersyarat pada definisi itu, bukan
ramalan umum.

**(a) Mainnet gagal** — tidak live di `gnoland-1` sebelum 18 Des 08.00
WIB, atau link mainnet tidak benar di Details.
**(b) Mainnet live saja** — deploy tepat waktu key sama kode sama,
SeedDemo + smoke lolos, link benar; aktor tetap tim, video tetap lama.
**(c) Mainnet + aktor independen + video nyata** — (b) ditambah satu aktor
non-tim genuine memegang kunci sendiri mengatestasi batch nyata
terdokumentasi end-to-end, dan video potong ulang mayoritas rekaman layar
nyata mainnet termasuk satu penolakan negatif, URL sama.

| Skenario | Proyeksi nilai | Top-16 (Builder $500) | Juara 1–2 |
|---|---|---|---|
| (a) Mainnet gagal | 74, tetapi tidak eligible | **0–1%** | **0–0,5%** |
| (b) Mainnet live saja | ~76 (31/14/14/17) | **15–25%** | **0,5–2%** |
| (c) Mainnet + aktor independen + video nyata | ~79–80 (31–32/16/14/18) | **25–40%** | **1–3%** |

Dasar rentang: pesaing serius 30–70 untuk 16 slot berarti acak di
kelompok serius saja 23–53%, tetapi JejakPanen berada di bawah median
kelompok itu (5 lawan jelas di atas dari yang terlihat saja, tier atas
25–45, ≥10 lawan mainnet-live beraktivitas) — karena itu (b) didiskon ke
15–25%, sejalan median panel ~15% dan draf PM 10–25%. Skenario (c)
mematahkan alasan tolak bulat panel (self-attestation) dan menutup celah
demo, menggeser posisi ke sekitar batas slot — 25–40%, bukan di atas 50%,
karena jarak struktural Technical+Creativity (60% bobot) ke lawan
protokol tidak tertutup oleh aktor dan video. Juara 1–2 tetap kecil di
semua skenario: untuk juara harus mengalahkan lawan yang jelas di atas di
60% bobot sekaligus, dan tidak ada skenario perbaikan 2 hari yang mengubah
itu. Skenario (a) mendekati nol karena aturan tertulis mewajibkan mainnet
dan juri menilai mainnet sebagai versi final; sisa 0–1% hanya untuk
kemungkinan organizer melonggarkan aturan di akhir, bukan untuk kualitas
produk.

## 5. Syarat yang paling menaikkan / menurunkan peluang

Menaikkan, urut dampak:

1. **Mainnet live tepat waktu dan benar** (batch GNOT 16 Des ≤20.00 WIB,
   key sama, kode sama, SeedDemo+smoke, dua baris mainnet teratas
   Details, README/frontend menunjuk mainnet). Ini biner: tanpa ini
   peluang runtuh ke ~0 apa pun nilainya; dengan ini saja peluang naik
   dari 0–1% ke 15–25%.
2. **Satu aktor independen genuine berkunci sendiri** mengatestasi batch
   nyata. Konsensus 4/4 panel, peringkat perbaikan 1–2 di semua model.
   Ini satu-satunya perbaikan yang mematahkan alasan tolak utama dan
   menaikkan Appeal sekaligus kredibilitas Technical.
3. **Video mayoritas rekaman nyata mainnet** — verifikasi tanpa wallet di
   10 detik pertama, timeline gnoweb, satu penolakan negatif (salah
   alamat/urutan ditolak). Menutup kesan "demo ilustrasi" di lapangan
   99% ber-video.
4. Jalur juri 60 detik + frontend mainnet-first (deep-link `?code=`, QR):
   poin kecil tapi murah, dan mencegah juri memverifikasi versi testnet.

Menurunkan, urut dampak:

1. **Mainnet gagal/terlambat/salah tunjuk** — termasuk frontend atau
   Details masih menunjuk testnet, atau path mainnet salah (permanen,
   tidak bisa ditarik). Ini penurunan terbesar, ke ~0.
2. **Aktor "independen" yang terlihat direkayasa** (orang dekat tanpa
   peran nyata, kunci tetap dipegang tim). Lebih buruk daripada tidak ada:
   mengubah kejujuran team-exercise — aset kita — menjadi kecurigaan
   fabrikasi. Bila tidak genuine, lewati.
3. **Tidak menerima batch GNOT** karena screening/GPAS — memutus jalur
   mainnet resmi; skenario (b)/(c) mengasumsikan GNOT tiba.
4. Juri membaca repo baru 5 commit + team exercise sebagai produk belum
   jadi, sementara lawan mainnet beraktivitas nyata — risiko persepsi
   yang hanya bisa dilawan bukti (poin 2–3 di atas), bukan klaim.

Yang tidak mengubah peluang secara berarti: fitur teknis baru besar
(escrow/stake/multisig) dalam 2 hari — risiko bug dan dana terkunci jauh
melebihi poinnya, dan kode realm harus beku menjelang mainnet permanen.

## 6. Vonis akhir

- **Nilai akhir: 74/100 (30/14/14/16)** pada kondisi sekarang.
- **Standar 85: TIDAK LOLOS.** Kurang 11 poin; proyeksi skenario terbaik
  (c) 79–80 pun tidak mencapainya. Internal 85 adalah gerbang submit yang
  sudah dilewati, bukan nilai terhadap lapangan — audit ini mengoreksinya,
  bukan membatalkan keputusan submit.
- **Gerbang technical 30: LOLOS TIPIS**, tepat di garis pada penilaian
  ini, dan bisa gagal di mata juri yang menghukum self-attestation +
  belum mainnet sekeras panel (rata-rata panel 27,8). Mainnet live
  menaikkannya ke ~31 dan membuat gerbang lebih aman.
- **Peluang:** top-16 0–1% bila mainnet gagal, 15–25% bila mainnet live
  saja, 25–40% bila ditambah aktor independen genuine + video rekaman
  nyata. Juara 1–2: 0–0,5% / 0,5–2% / 1–3% pada skenario yang sama.
- Satu kalimat: JejakPanen layak bersaing memperebutkan slot terakhir
  Builder Award bila mainnet beres, dan menjadi penantang serius — tetap
  bukan favorit — bila aktor independen dan video nyata ikut masuk;
  tanpa mainnet, tidak ada yang diperjuangkan.
