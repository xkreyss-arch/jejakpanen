# QA Audit Lawan Gnome Tavern — reproduksi hitungan & konsistensi (15 Des 2026)

Lead Divisi QA, untuk PM. Bahan: `audit-lawan.md` (sintesis draf PM) +
`audit-intel-dorahacks.md`, `audit-intel-onchain.md`,
`audit-analisis-kriteria.md`, `audit-panel-eksternal.md`.
QA hanya memeriksa hitungan dan konsistensi antar-file; tidak mengubah
submission/repo/kode, tidak deploy, tidak membeli GNOT. Klaim sumber
(angka resmi, HTTP 200/404, isi README lawan) adalah wilayah QC —
di sini angka-angka itu diambil apa adanya lalu dihitung ulang.

## Vonis: **FAIL** (draf sintesis PM; data divisi pada dasarnya lolos)

Hitungan inti semuanya benar (kategori, total 80, rata-rata panel,
funnel, persen sampel). Yang gagal adalah sintesisnya: (1) daftar
"lawan terkuat" PM menghilangkan tier mainnet-live yang ditemukan
intel DoraHacks sendiri, (2) status mainnet Raris bertentangan
antar-file dan tidak direkonsiliasi, (3) proyeksi 83–86 tidak klop
dengan jumlah dampak per perbaikan yang ditulis di file yang sama,
(4) rentang pesaing efektif tidak bisa berlaku serentak dan
penyempitannya tidak dijelaskan, (5) jadwal 5 perbaikan tidak punya
urutan dependensi/spare eksplisit padahal gerbangnya 16 Des 20.00 WIB.
Semua bisa diperbaiki dengan edit teks PM — tidak perlu data baru.
Daftar wajib perbaiki ada di §4; sesudah itu QA ulang cukup cek
diff-nya saja.

---

## 1. Reproduksi hitungan

### 1.1 Kategori dari 512 — BENAR semua

| Kategori | % resmi | 512 × % | Dibulatkan | Klaim file | |
|---|---:|---:|---:|---:|---|
| DeFi | 31% | 158,72 | 159 | ~159 | ✓ |
| Games | 25% | 128,00 | 128 | ~128 | ✓ |
| Dev Tools | 19% | 97,28 | 97 | ~97 | ✓ |
| Governance | 7% | 35,84 | 36 | ~36 | ✓ |
| Social | 6% | 30,72 | 31 | ~31 | ✓ |
| Lainnya (sisa) | 12% | 61,44 | 61 | 61 (intel) | ✓ |

Jumlah persen = 100%; jumlah hasil bulat = 159+128+97+36+31+61 = 512
persis (kebetulan pembulatan yang bersih). 99% ber-video ≈ 507 build.
16/512 = 3,125% — klaim "~3% teratas" (analisis) benar; 512/16 = 32
per slot benar. Catatan kecil: sintesis PM mendaftar 5 kategori
(31+25+19+7+6 = 88%) tanpa menyebut sisa 12% — pembaca bisa
mengira itu seluruh lapangan. Tambahkan "lainnya ~12% (~61)".

### 1.2 Nilai ulang & panel — BENAR, kecuali proyeksi (lihat 1.4)

- Nilai ulang PM: 32+16+15+17 = **80** ✓. Technical 32 ≥ gerbang 30 ✓;
  80 < standar internal 85 ✓.
- Internal 34+17+16+18 = **85** ✓ (analisis menulis Docs "17→18";
  sebelum segmen nyata masuk totalnya 84 — konsisten, tapi sintesis
  PM hanya menulis 85 tanpa jejak 17→18; tidak salah).
- Nemotron lama 37+18+17+19 = **91** ✓; turun ke 70 dengan konteks
  lapangan = −21, sesuai narasi kedua file.
- Panel: Groq 25+12+14+15=66 ✓; Qwen 28+12+13+16=69 ✓;
  Nemotron 28+12+14+16=70 ✓; DeepSeek 30+14+12+18=74 ✓.
  Rata-rata (66+69+70+74)/4 = 279/4 = **69,75 → 69,8** ✓ (PM dan
  panel sama). Median (69+70)/2 = **69,5** ✓.
- Rata-rata per kriteria panel: Technical 27,75/40 (69%), Appeal
  12,5/20 (63%), Creativity 13,25/20 (66%), Docs/demo 16,25/20 (81%).
  Klaim "Appeal terlemah seragam (12–14), Docs/demo terkuat (15–18)"
  benar per rentang maupun per rata-rata ternormalisasi. ✓
- Peluang panel: rentang gabungan 5–30% ✓ (5–12 / 10–15 / 15–25 /
  15–30). Tapi "median ~15%" (PM) tidak persis: titik tengahnya
  8,5 / 12,5 / 20 / 22,5 → median titik tengah **16,25%**, rata-rata
  titik tengah 15,9%. "~15%" meremehkan ~1 pp — ubah jadi "~16%"
  atau tulis rentangnya saja.

### 1.3 Funnel & rentang pesaing efektif — aritmetika benar, sintesis tidak terderivasi

Metode A (intel §6): basis 512–600 × lolos screening 10–25% =
51,2–150 (klaim 51–150 ✓) × penyelesaian mainnet 60–85% =
30,6–127,5 (klaim **31–128** ✓).
Metode B: skor sinyal ≥4 = 65/222 = 29,3% (klaim 29% ✓); skor 5 =
21/222 = 9,5% ✓. Diskon bias ~50% → serius ≈14,5% ≈15% × 512 =
76,8 ≈ **77** ✓; tier atas 5–9% × 512 = 25,6–46,1 (klaim 26–46 ✓;
perhatikan rentang ini mencampur ujung terdiskon ~4,75% dan ujung
tanpa diskon 9,5% — sah sebagai rentang, tapi harus dinyatakan).
Link mainnet naik ke 15–30% × 512 = 76,8–153,6 (klaim 77–154 ✓).
Lantai terverifikasi ≥10 mainnet HTTP 200 ✓ dari tabel intel §5.

Sintesis **40–120 / 30–70 / 25–45** berada di dalam/di dekat ketiga
metode, tetapi penyempitannya (eligible 31–128 → 40–120; serius
~77 → 30–70) adalah penilaian PM, bukan hasil hitung — file
menyebutnya "triangulasi" seolah terderivasi. Labeli sebagai
penilaian. Dua masalah konsistensi rentang:

1. **Rentang tidak bisa berlaku serentak.** Definisi intel bersarang:
   tier atas ⊆ serius ⊆ eligible. Tetapi serius 30–70 dan tier atas
   25–45 memungkinkan tier (45) > serius (30); eligible 40–120 dan
   serius 30–70 memungkinkan serius (70) > eligible (40). Rentang ini
   hanya sah sebagai rentang marginal per lapis — nyatakan itu, atau
   persempit agar bersarang (mis. eligible 45–120, serius 30–70,
   tier 25–45 tetap butuh catatan marginal).
2. **Basis membeku di 512.** Intel sendiri mengestimasi final
   550–700 build (§3.2), tetapi funnel dan sintesis memakai 512–600.
   Pada 700: metode A ujung atas = 700×25%×85% ≈ 149 eligible;
   metode B serius ≈ 15%×700 = 105. Rentang sintesis akan bergeser
   naik. Nyatakan rentang ini berjangkar angka ~11 Des, atau hitung
   ulang pada basis 550–700.

### 1.4 Proyeksi 83–86 vs dampak per perbaikan — TIDAK KLOP

Komponen proyeksi analisis: T33 + A17–18 + C15–16 + D18–19 =
83–86 — penjumlahan komponennya benar. Tetapi dampak per perbaikan
yang ditulis di file yang sama menjumlah lebih besar:

- Versi analisis §3 (dampak #1–#5): #1 T+1 D+1; #2 A+1–2 T+0–1;
  #3 D+1–2 A+0–1; #4 D+1 T+0–1; #5 A+1 D+0–1. Jumlah nominal =
  **+6 s.d. +12** → total 86–92 (sebelum cap per kriteria), bukan
  83–86 (+3 s.d. +6).
- Versi ringkas PM: #1 T+1 D+1; #2 A+1–2; #3 D+1–2; #4 D+1; #5 A+1.
  Jumlah nominal = **+6 s.d. +8** → 86–88. Minimum nominal (86)
  sama dengan maksimum proyeksi (86).
- Creativity proyeksi 15–16: tidak ada perbaikan #1–#5 yang
  berdampak C (hanya #8 di luar lima besar, C+0–1). Kenaikan C+1
  tidak bersumber.
- Per kriteria: dampak T nominal +1 s.d. +3 (proyeksi T tetap 33 =
  +1 saja); A nominal +2 s.d. +4 (proyeksi +1 s.d. +2); D nominal
  +3 s.d. +5 (proyeksi +1 s.d. +2).

Diskon tumpang-tindih memang masuk akal (empat perbaikan menyentuh
Docs/demo yang sama; #1 dan #5 sama-sama mengalihkan frontend;
#1 dan #4 sama-sama menyentuh README) — tetapi file tidak
menyatakannya, sehingga pembaca yang menjumlah akan menemukan
inkonsistensi. Perbaiki salah satu: nyatakan faktor realisasi
(~50–75% dari nominal karena tumpang-tindih) atau turunkan dampak
per item. Tetapkan C = 15 kecuali ada sumbernya.

### 1.5 Peluang vs 16 slot — arah benar, jembatan logika hilang

Patokan peluang setara (16 dibagi lapis): eligible 40–120 →
13–40%; serius 30–70 → 23–53%; tier atas 25–45 → 36–64% *bila*
JejakPanen anggota tipikal lapis itu. Panel 5–30% dan draf PM
10–25% berada di bawah patokan serius — arahnya konsisten dengan
posisi "di bawah tier atas, menang vs median". Klaim intel "slot
terakhir diperebutkan 2–4 build serius per slot": 30/16 = 1,9 dan
70/16 = 4,4 → 2–4 ✓.

Yang hilang: bila tier atas benar 25–45 build **di atas** JejakPanen,
masuk 16 besar menuntut 9–29 dari mereka gugur (mainnet gagal,
docs/demo lemah, varians juri) — sintesis tidak menjelaskan
mekanisme itu, sehingga 10–25% (apalagi 20–35% pasca-perbaikan,
yang menyentuh patokan bawah lapis serius) terbaca tanpa jembatan.
Tambahkan satu-dua kalimat mekanisme attrisi itu, atau turunkan
rentang. Juara 1–2 "<1–2%" tidak punya metode di file mana pun
(panel hanya menilai top-16) — labeli estimasi PM tanpa metode,
jangan sejajarkan dengan angka panel.

### 1.6 Angka sampel & lain-lain — BENAR

- Sampel GitHub: onyx 204/221 = 92,3% → 92% ✓; video eksplisit
  92/221 = 41,6% → 42% ✓; mainnet 14/221 = 6,3% → 6% ✓; belum
  deploy 17/221 = 7,7% → 8% ✓; update ≥10 Des 63/222 = 28,4% →
  28% ✓; 222 + ≥10 di luar query = lantai ≥232 ✓. Bahasa utama
  berjumlah 222 ✓. Denominator 221 (README terbaca) vs 222 (repo)
  dipakai benar di intel; sintesis PM tidak menyebut denominator —
  tidak salah, tapi persennya warisan 221.
- Duplikasi tema: escrow 56/222 = 25,2% → 25% ✓; bounty/quest
  44/222 = 19,8% → 20% ✓; tavern board/tab 28/222 = 12,6% → 13% ✓;
  arisan 8 repo ✓; kopi 1 ✓.
- Hadiah: $2.000 + $1.000 + 14×$500 = $10.000 upfront, 16 slot ✓
  (pool $40.000 termasuk retensi, konsisten antar-file).
- Video 26/115 dtk rekaman nyata = 22,6% — konsisten analisis & PM.
- DeFi+Games 31+25 = 56% (panel Nemotron) ✓.
- Tavern Index 35 proyek: rincian kategori onchain berjumlah
  4+4+4+4+4+3+3+3+2+1+3 = 35 ✓.
- `audit-intel-dorahacks.md` 301 baris seperti dicatat PM ✓.

---

## 2. Konsistensi antar-file

### 2.1 Nama lawan — daftar PM menghilangkan tier mainnet-live intel (TEMUAN UTAMA)

Sintesis PM: jelas di atas = Realm Tap, Earmarked, Behalf, Uhodl,
Raris; rapuh = Proofloom, Sinopia; setara = Sealbook, TabTally,
Guardrail, TavernBoard, Cellar & Cask, Sealed Ballot. Ini persis
pengelompokan onchain (5+2+6 dari 15 terprofilkan; Tavern Index &
BallotBox di bawah tidak disebut PM — wajar).

Tetapi intel DoraHacks §5 memverifikasi **≥9 build lain sudah live
mainnet HTTP 200** yang tidak muncul sama sekali di sintesis PM
maupun tabel onchain: **Taproom** (round mainnet nyata 4 pemain,
pot 4 GNOT), **Undercroft, Admit One, Lamplighter, Hisaab, Keel,
Crier, Dead Man's Switch, Dragonhearth** (+ Raris, lihat 2.2).
PM memang menulis pola generik "mainnet aktivitas nyata, frontend
di luar gnoweb, adopsi antar-realm, jalur demo khusus juri" — pola
itu justru berasal dari build-build yang tidak dinamainya.
Akibatnya pembaca sintesis mengira lapangan di atas JejakPanen =
5–7 build, padahal lantai terverifikasi mainnet-live saja ≥10 dan
sebagian (Taproom, Undercroft, Admit One+Lamplighter) punya bukti
aktivitas/adopsi yang tidak dimiliki 5 nama PM. Ini menggerus
dasar peluang 10–25% (§1.5). PM wajib memasukkan tier ini ke
sintesis (nama + status mainnet), walau tanpa memprofilkan ulang.

Sebaliknya, 4 dari 5 "jelas di atas" PM **belum terverifikasi
mainnet** di file mana pun (Realm Tap 404; Uhodl 404; Behalf
"mainnet next"; Earmarked Onyx) — hanya Raris yang (menurut intel)
sudah mainnet. Sintesis tidak menyatakan ini; peluang PM hanya
dikondisikan pada mainnet JejakPanen sendiri, padahal attrisi
mainnet lawan adalah separuh mekanisme peluangnya (lihat §1.5).

Pergeseran kecil pengelompokan PM vs onchain: Guardrail
"setara–di bawah" → "setara"; Cellar & Cask "setara–di bawah" →
"setara"; Sinopia/Minhwa "setara–di atas" → "di atas tapi rapuh".
Pembulatan ke atas yang sistematis — kembalikan label onchain atau
nyatakan alasannya. Nama lain konsisten (Realm Tap/RealmTap path
`realmtap` sama; Sealed Ballot = sealwax; Cellar & Cask sama).

### 2.2 Status mainnet/testnet per nama yang tumpang-tindih

| Build | Intel DoraHacks | Onchain | Sintesis PM | |
|---|---|---|---|---|
| Realm Tap | mainnet 404 | Onyx V, mainnet 404 V | 404 disebut | ✓ konsisten |
| Behalf | mainnet belum | Onyx K/V | tidak disebut | ✓ (tapi nyatakan) |
| Guardrail/TabTally/Sealbook | mainnet tak terverifikasi | Onyx V | tidak disebut | ✓ |
| **Raris** | **mainnet `raris/v2` HTTP 200** | **"mainnet K, klaim sepihak sampai ada path yang bisa dibuka"** | tidak disebut | ✗ **BERTENTANGAN** |
| JejakPanen | — | Onyx 200, mainnet 404 | belum mainnet | ✓ |
| Earmarked, Uhodl, Proofloom, Sinopia | tidak diprofilkan | Onyx (Uhodl mainnet 404 V) | status tak disebut | celah sintesis |
| Taproom dkk (9 nama) | mainnet 200 | tidak diprofilkan | tidak disebut | celah sintesis (§2.1) |

Raris: bukti intel (path mainnet bernama + HTTP 200, 15 Des) lebih
kuat daripada "klaim sepihak" onchain — pernyataan onchain
tersalip data intel. PM harus merekonsiliasi eksplisit: Raris =
mainnet live terverifikasi intel; kalimat onchain dianggap
kedaluwarsa. Tanpa itu dua file divisi saling membatalkan di depan
pembaca laporan final.

Klaim PM "adopsi organik lemah di semua pihak (0 star repo
dicek)" terlalu umum: intel menemukan Taproom 6 star, TavernLedger
5 star, dua repo 1 star di sampel. Benar untuk repo yang dicek
onchain, salah sebagai pernyataan lapangan. Persempit redaksinya.

### 2.3 Angka test Uhodl 47 vs 29+3 — belum terverifikasi, dipakai sebagai fakta

Onchain jujur: "Brief PM: 47 test + mutation testing; posting lama:
29 test Uhodl + 3 Gift Jar" (= 32; selisih 15). Mutation testing
terverifikasi judul commit 12 Des (GitHub API V), tetapi **jumlah
47 tidak terverifikasi di file mana pun** — sumbernya brief PM
sendiri. Analisis kriteria lalu memakainya tanpa label: "Uhodl:
47 test + mutation testing" sebagai alasan Technical KALAH.
Kenaikan 32 → 47 sejak posting lama itu plausibel (commit 12 Des),
tetapi plausibel ≠ terverifikasi. Labeli "47 (klaim brief, belum
terverifikasi; terverifikasi ≥32 dari posting lama + mutation
testing dari commit)" di analisis dan di mana pun angka itu
dipakai. Sintesis PM sendiri aman (tidak menyebut angka Uhodl;
Earmarked 48 test sudah dilabeli "klaim README" ✓).

### 2.4 Tanggal & deadline — BENAR semua

| Peristiwa | UTC | WIB (UTC+7) | Disebut di |
|---|---|---|---|
| Deadline final | 18 Des 01.00 | **18 Des 08.00** ✓ | semua file sama |
| Lolos screening/GPAS batch 2 per | 16 Des 01.00 | **16 Des 08.00** ✓ | intel, PM |
| Batch GNOT terkirim ≤ | 16 Des 13.00 | **16 Des 20.00** ✓ | intel, PM, analisis #1 |
| Target perbaikan selesai | — | 17 Des 20.00 (12 jam sebelum deadline) | analisis, PM |
| Mainnet wajib sejak | 11 Des | 11 Des | intel, PM |

Tidak ada selisih konversi. Satu nuansa yang belum dinyatakan
sintesis: "JejakPanen masuk jendela batch GNOT 2" adalah jendela
waktu, bukan jaminan lolos — submission 15 Des berarti screening
menilai dalam ~24 jam sebelum cutoff 16 Des 08.00 WIB. Peluang PM
sudah mengkondisikan pada mainnet live, tetapi rencana perbaikan
#1 berbunyi "deploy saat GNOT tiba 16 Des 20.00" tanpa cabang
"bila batch tidak tiba" (cari GNOT sendiri = keputusan Naufal,
audit ini dilarang membeli). Cabang itu wajib ada di laporan
final, walau hanya satu kalimat eskalasi.

### 2.5 Adu kriteria antar-file — konsisten

Analisis vs sintesis PM: Technical KALAH/MENANG jelas, Appeal
IMBANG, Creativity KALAH/MENANG tipis, Docs KALAH tipis/MENANG —
sama persis. Panel konsensus aktor eksternal 4/4 ✓ (selalu
peringkat 1–2), kesiapan mainnet 4/4 ✓ (Groq/Nemotron deploy,
Qwen skrip migrasi, DeepSeek runbook — "kesiapan" adalah
generalisasi yang sah dan panel file menyatakannya). Alasan tolak
4/4 self-attestation ✓ verbatim di panel file. Bahan panel tidak
memakai Bansos/Yeta ✓ dinyatakan. Prompt DeepSeek tidak identik
kata-per-kata — dicatat jujur di panel file; sintesis PM tidak
mengulang catatan itu, tambahkan setengah kalimat agar rata-rata
panel tidak terbaca sebagai 4 pengukuran identik.

---

## 3. Lima perbaikan: usaha, dependensi, spare

Usaha analisis: #1 1–2 jam, #2 2–4, #3 2–3, #4 1–2, #5 2–4 →
total **8–15 jam-orang**. Jendela kalender: 15 Des ~11.14 →
17 Des 20.00 WIB = ~56¾ jam; tetapi #1 tergerbang GNOT
16 Des 20.00, jadi jendela pasca-gerbang hanya **24 jam**
(16 Des 20.00 → 17 Des 20.00), dan target 17 Des 20.00 sendiri
memberi buffer 12 jam ke deadline final. Total usaha muat —
**asal** pekerjaan pra-gerbang dan urutan dependensi dinyatakan.
Saat ini tidak dinyatakan, dan urutan daftar (#1–#5 = prioritas)
bukan urutan pengerjaan:

1. **#5 harus mendahului #3, bukan sebaliknya.** Video #3 merekam
   "frontend mainnet verify tanpa wallet" — frontend mainnet-first
   (#5, termasuk cek CORS RPC mainnet) adalah prasyarat rekaman.
   Rantai kritis pasca-GNOT: #1 (1–2) → #5 (2–4) → #3 (2–3) =
   **5–9 jam sekuensial**, belum termasuk sentuhan akhir #4
   (baris mainnet README/Details hanya bisa final sesudah #1).
2. **#2 tidak menyebut chain.** Aktor independen yang attest hanya
   di testnet meninggalkan versi mainnet (yang dinilai juri) tetap
   self-attested. Idealnya aktor attest di mainnet sesudah #1,
   atau dua kali (testnet untuk bukti awal, mainnet untuk yang
   dinilai). Koordinasi aktor eksternal 2–4 jam adalah satu-satunya
   usaha yang tidak bisa diparalelkan/dipercepat agen — mulai
   rekrutmennya pra-gerbang, eksekusi attest-nya pasca-#1.
3. **Tumpang-tindih usaha #1/#5 dan #1/#4.** #1 sudah mencakup
   "README/frontend dialihkan"; #5 dan #4 mengerjakan permukaan
   yang sama lebih dalam. Pisahkan: #1 = alih minimal yang benar
   (link + default), #5 = deep-link/QR/fallback/probe, #4 = jalur
   juri. Tanpa pemisahan, total 8–15 menghitung ganda sebagian —
   konservatif, tapi membingungkan jadwal.
4. **Spare revisi belum ada di rencana perbaikan.** Rundown audit
   punya spare eksplisit; rencana 5 perbaikan tidak. Skenario
   terburuk semua dikerjakan pasca-gerbang sekuensial = 15 jam
   dalam 24 jam yang mencakup malam — muat di kertas, tanpa ruang
   untuk kegagalan deploy/probe CORS/aktor batal. Dengan pemisahan
   pra/pasca yang benar: pra-gerbang (15–16 Des) = draf #4,
   persiapan #5 (deep-link/QR), rekrutmen #2 (3–6 jam, jendela
   ~32¾ jam — longgar); pasca-gerbang = rantai kritis 5–9 jam +
   attest #2 + finalisasi #4. Tetapkan freeze eksplisit, mis.
   **17 Des 17.00 WIB freeze, 17.00–20.00 spare revisi**, buffer
   12 jam sesudahnya hanya untuk keadaan darurat eligibilitas.
5. **Cabang GNOT tidak tiba** (lihat §2.4) mengubah seluruh jadwal
   — tanpa cabang itu rencana hanya berlaku di dunia batch lolos.

Urutan dependensi yang benar untuk ditulis PM:
pra-gerbang #4-draf + #5-siap + #2-rekrut → **#1 mainnet** →
#5 alih+probe → #2 attest mainnet + #3 video (paralel) → #4 final
→ freeze + spare.

---

## 4. Wajib diperbaiki PM sebelum laporan final

1. **Masukkan tier mainnet-live intel ke sintesis lawan terkuat**
   (Taproom, Undercroft, Admit One, Lamplighter, Hisaab, Keel,
   Crier, Dead Man's Switch, Dragonhearth — mainnet HTTP 200
   15 Des) dan nyatakan status mainnet 5 nama "jelas di atas"
   (4 belum terverifikasi mainnet, Raris sudah). Tanpa ini daftar
   lawan dan dasar peluang menyesatkan.
2. **Rekonsiliasi Raris**: mainnet live terverifikasi intel
   (`raris/v2` HTTP 200); kalimat "klaim sepihak" onchain
   dinyatakan kedaluwarsa di sintesis.
3. **Klopkan proyeksi 83–86 dengan dampak per item**: nyatakan
   diskon tumpang-tindih (~50–75% realisasi nominal +6 s.d. +8/+12)
   atau revisi dampak; tetapkan Creativity 15 (atau beri sumber
   +1). Perbaiki juga "median panel ~15%" → ~16%.
4. **Labeli rentang pesaing sebagai penilaian marginal**
   (tier ⊆ serius ⊆ eligible tidak berlaku serentak pada rentang
   tertulis) dan nyatakan jangkar basis 512 (~11 Des) vs estimasi
   final 550–700 — atau hitung ulang. Tambahkan mekanisme attrisi
   yang menjembatani tier atas 25–45 → peluang top-16 10–25% /
   20–35%; labeli juara 1–2 <1–2% sebagai estimasi tanpa metode.
5. **Labeli Uhodl 47 test sebagai klaim brief belum terverifikasi**
   (terverifikasi: 29+3=32 posting lama + mutation testing commit
   12 Des) di analisis kriteria.
6. **Tulis jadwal 5 perbaikan berdependensi + spare**: pra/pasca
   gerbang 16 Des 20.00, rantai #1→#5→#3, attest #2 di mainnet,
   pemisahan usaha #1/#5/#4, freeze + spare revisi eksplisit
   sebelum 17 Des 20.00, dan cabang bila batch GNOT tidak tiba
   (eskalasi keputusan GNOT ke Naufal, bukan asumsi tiba).
7. Kecil tapi wajib rapi: sisa kategori 12% (~61) disebut;
   redaksi "0 star" dipersempit ke repo yang dicek onchain;
   label setara Guardrail/Cellar & Cask/Sinopia dikembalikan ke
   versi onchain atau diberi alasan; catatan prompt DeepSeek
   tidak identik disebut di sintesis.

Yang **tidak** perlu diubah: seluruh aritmetika §1.1, §1.2
(selain median peluang), §1.3 metode A/B, §1.6, konversi tanggal,
adu kriteria, dan konsensus panel. Sesudah 7 perbaikan di atas,
QA ulang cukup memeriksa diff sintesis — tidak perlu audit ulang
file divisi.

---

## Re-check putaran 1 (15 Des 2026) — vonis: **FAIL tipis** (5/7 tertutup penuh, 2 parsial)

Bahan: bagian "Revisi PM putaran 1" di `audit-lawan.md` +
`audit-judgement.md`. Klausul revisi ("MENGGANTIKAN bagian sintesis
draf di atas yang bertentangan") diterima QA sebagai cara perbaikan
yang sah untuk isi sintesis PM — draf lama yang masih terbaca di
atasnya dianggap tersalip, bukan kontradiksi aktif. Tetapi klausul
itu hanya menjangkau sintesis di `audit-lawan.md`; ia tidak
menyunting file divisi lain. Di situlah dua sisa di bawah berada.
Semua sisa adalah edit teks satu baris; tidak perlu data baru,
tidak mengubah vonis Judgement.

| # | Poin QA putaran 1 | Status | Bukti / sisa |
|---|---|---|---|
| 1 | Tier mainnet-live disebut + status mainnet 5 nama teratas | **TERTUTUP** | Himpunan B menamai 10 mainnet-live HTTP 200 (Taproom, Undercroft, Admit One, Lamplighter, Hisaab, Keel, Crier, Dead Man's Switch, Dragonhearth, Raris), lantai ≥10 dinyatakan; himpunan A menyatakan hanya Raris terverifikasi mainnet, Realm Tap 404, Earmarked/Behalf/Uhodl belum terverifikasi. Konflik tanggal Behalf ditandai belum terselesaikan dan dinyatakan tidak material — diterima. |
| 2 | Raris direkonsiliasi | **TERTUTUP** | Eksplisit: bukti HTTP 200 `raris/v2` intel menang atas label "klaim sepihak" on-chain; status Raris = mainnet-live. |
| 3 | Proyeksi 83–86 diklopkan/dicabut | **TERTUTUP** | 83–86 DICABUT; diganti proyeksi Judgement ~76 (mainnet saja) dan ~79–80 (skenario terbaik), dampak dinyatakan tumpang-tindih tidak dijumlah linear. Hitungan Judgement terverifikasi QA: 30+14+14+16=74; 31+14+14+17=76; 31–32+16+14+18=79–80; kurang 11 dari 85 benar; rata-rata technical panel 27,8 benar. "Median panel ~15%" terkoreksi jadi median titik tengah ~16%. Peluang draf PM (10–25%, uplift 20–35%, juara <1–2%) ikut dicabut dan diganti rentang berskenario Judgement yang bermetode — menutup juga tuntutan mekanisme attrisi §1.5/§4.4. |
| 4 | Rentang lawan dilabeli penilaian marginal + jangkar basis | **TERTUTUP** | Dinyatakan penilaian triangulasi bukan derivasi; ujung rentang tidak berlaku serentak (tier ⊆ serius ⊆ eligible); basis 512 angka ~11 Des, final diestimasi 550–700. |
| 5 | Uhodl 47 test dilabeli belum terverifikasi | **PARSIAL** | Di revisi `audit-lawan.md` sudah benar: angka brief BELUM terverifikasi, terverifikasi 29+3 posting lama + commit mutation testing 12 Des. Tetapi §4.5 menuntut label itu **di analisis kriteria**, dan di sana (`audit-analisis-kriteria.md` baris 17) "Uhodl: 47 test + mutation testing" masih tanpa label; hal yang sama di `audit-judgement.md` baris 43. Pembaca dua file itu masih menerima 47 sebagai fakta. Perbaikan: tambah "(klaim brief, belum terverifikasi; terverifikasi 29+3)" di kedua tempat, atau satu kalimat di revisi PM yang menyatakan label itu berlaku untuk semua file audit. |
| 6 | Jadwal berdependensi + freeze/spare + cabang GNOT tidak tiba | **TERTUTUP** (inti) | Urutan kerja dinyatakan: rantai kritis pasca-GNOT #1→#5→#3 (5–9 jam), #2 attest wajib di mainnet, #4 bisa pra-GNOT, total 8–15 jam-orang muat sebelum 17 Des 20.00 WIB; freeze 17 Des 18.00, 18.00–20.00 spare revisi/verifikasi; cabang batch tidak tiba: jangan beli GNOT tanpa perintah Naufal, siapkan laporan bukti + opsi biaya/risiko, peluang 0–1%. Catatan minor tidak memblokir: rekrutmen #2 dan persiapan #5 pra-gerbang serta pemisahan usaha #1/#5/#4 (§3 QA) belum ditulis eksplisit — disarankan ditambah satu kalimat, bukan syarat PASS. |
| 7 | Koreksi kecil | **PARSIAL** | Tertutup: sisa kategori 12% (~61) disebut; redaksi "0 star" dipersempit (Taproom 6, TavernLedger 5, mayoritas 0). Belum tertutup: (a) catatan prompt DeepSeek tidak identik kata-per-kata tidak disebut di sintesis/revisi — rata-rata panel masih terbaca sebagai 4 pengukuran identik bagi pembaca `audit-lawan.md` saja; (b) label Guardrail/Cellar & Cask ditulis "setara dengan bukti video/adopsi tipis", belum kembali persis ke label baris on-chain "setara–di bawah" (Sinopia sudah benar: setara–di atas rapuh). Perbaikan: setengah kalimat untuk (a), dua kata untuk (b). |

### Syarat PASS re-check berikutnya

Tiga edit teks saja: (1) label Uhodl 47 di analisis + judgement
(atau kalimat payung di revisi PM), (2) catatan prompt DeepSeek
tidak identik di revisi PM, (3) label Guardrail/Cellar menjadi
"setara–di bawah". Sesudah itu QA cukup memeriksa diff tiga edit
tersebut; tidak ada hitungan, peluang, atau vonis Judgement yang
berubah oleh perbaikan ini. Sampai edit itu masuk, status QA
tetap FAIL — tipis dan murni redaksional, tetapi dua poin wajib
putaran 1 belum tertutup di tempat yang dituntut.

---

## Re-check putaran 2 (15 Des 2026) — vonis: **PASS**

Bahan: bagian "Revisi PM putaran 2 (menjawab QA re-check FAIL tipis)"
di `audit-lawan.md` baris 106–111, diperiksa terhadap syarat PASS
re-check putaran 1 (tiga edit teks) dan file sumbernya.

| # | Syarat PASS putaran 1 | Status | Bukti |
|---|---|---|---|
| 1 | Label Uhodl 47 di analisis + judgement, atau kalimat payung di revisi PM | **TERTUTUP** | Kalimat payung eksplisit (baris 107): angka "Uhodl 47 test" di file divisi mana pun — disebut nama `audit-analisis-kriteria.md` dan `audit-judgement.md` — adalah angka brief BELUM terverifikasi; terverifikasi 29+3 test + commit mutation testing 12 Des; vonis Judgement dinyatakan tidak berubah karenanya. QA grep mengonfirmasi hanya dua tempat tanpa label yang tersisa persis yang dinamai kalimat payung (analisis baris 17, judgement baris 43); `audit-intel-onchain.md` baris 21 sudah berlabel "Brief PM:" sejak awal. Alternatif kalimat payung memang opsi yang QA tawarkan di putaran 1 — terpenuhi apa adanya. |
| 2 | Catatan prompt DeepSeek tidak identik di revisi PM | **TERTUTUP** | Baris 108: berhasil pada percobaan ke-3 dengan prompt versi ringkas isi sama (2× output kosong + 429 sebelumnya), prompt tidak identik persis dengan model lain. Klop kata-per-kata dengan catatan `audit-panel-eksternal.md` baris 10. Rata-rata panel tidak lagi terbaca sebagai 4 pengukuran identik. |
| 3 | Label Guardrail/Cellar & Cask menjadi "setara–di bawah" | **TERTUTUP** | Baris 109: dikembalikan ke pengelompokan on-chain, setara-di bawah JejakPanen (bukti video/adopsi tipis). Klop dengan label baris on-chain: Guardrail "Setara–di bawah" (baris 26), Cellar & Cask "Setara–di bawah" (baris 29). |

Dua bullet tambahan revisi putaran 2 diperiksa sekilas, tidak
bertentangan dengan temuan QA: label kelompok klaim
[FAKTA]/[ESTIMASI]/[TIDAK DIKETAHUI] (baris 110) dan penegasan
"panel eksternal 4/4 OK" = panel pra-submit tanpa konteks lapangan,
panel audit terpisah 66–74 (baris 111) — keduanya konsisten dengan
revisi putaran 1 dan file panel.

Tidak ada hitungan, peluang, atau vonis Judgement yang berubah oleh
revisi ini, sesuai prediksi re-check putaran 1. Ketiga syarat PASS
tertutup penuh. **QA: PASS.** Audit lawan lolos gerbang QA; sisa
keputusan (deploy mainnet saat GNOT tiba, aktor independen, video)
adalah eksekusi perbaikan, bukan lagi temuan audit.
