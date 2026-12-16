# QC Audit Lawan Gnome Tavern — verifikasi sintesis PM

Lead Divisi QC, 15 Des 2026. Bahan yang diperiksa: `docs/audit-lawan.md`
(sintesis PM, 74 baris) terhadap 4 file divisi: `audit-intel-dorahacks.md`
(301 baris), `audit-intel-onchain.md`, `audit-analisis-kriteria.md`,
`audit-panel-eksternal.md`. QC tidak mengedit sintesis; perbaikan di bawah
wajib dilakukan PM.

## Vonis QC: NO-GO (2 High terbuka, 0 Critical)

Sintesis bersih dari tiga dosa terberat: tidak ada skor/ranking lawan yang
dikarang, tidak ada klaim mainnet/adopsi JejakPanen yang belum live, dan
peluang tidak dijanjikan sebagai kepastian. Hampir semua angka tertelusur
persis ke file divisi (tabel §2). Tetapi sintesis belum boleh jadi laporan
final karena (1) daftar "lawan terkuat" hanya mengambil satu divisi dan
mengabaikan lawan mainnet-live terverifikasi divisi lain, dan (2) angka
peluang PM + juara 1–2 tidak punya turunan/metode di file mana pun.
GO hanya setelah PM menutup 2 High di §1 dan QC memeriksa ulang.

## 1. Temuan

### Critical: tidak ada

### High

**H1 — Daftar lawan terkuat tidak direkonsiliasi antar-divisi; lawan
mainnet-live terverifikasi hilang dari sintesis.**
Sintesis §"Lawan terkuat" persis menyalin pengelompokan
`audit-intel-onchain.md` (5 jelas di atas: Realm Tap, Earmarked, Behalf,
Uhodl, Raris; 2 rapuh; 6 setara). Tetapi `audit-intel-dorahacks.md` §5
memverifikasi ≥10 build lain yang **sudah live mainnet HTTP 200 + repo**
pada 15 Des — Taproom (round mainnet nyata, 4 pemain, pot 4 GNOT),
Undercroft, Admit One, Lamplighter (dipakai Admit One), Hisaab, Keel,
Crier, Dead Man's Switch, Dragonhearth, Raris — dan tidak satu pun kecuali
Raris muncul di daftar lawan sintesis. Ini material: lawan yang sudah
mainnet-live adalah ancaman eligibilitas+slot yang paling nyata, sementara
daftar sintesis didominasi build testnet/mainnet-belum-terbukti (Realm Tap
mainnet 404, Behalf belum mainnet). Pembaca laporan final akan mengira
lapangan atas = 5 build testnet kuat, padahal ≥10 build sudah melewati
gerbang mainnet yang JejakPanen sendiri belum lewati. Sintesis juga tidak
menyelesaikan konflik antar-divisi, mis. Raris: DoraHacks mencatat homepage
mainnet HTTP 200, on-chain mencatat mainnet hanya klaim judul commit/README
Onyx; Behalf: DoraHacks "update repo 1 Des", on-chain push 14 Des.
*Perbaikan wajib PM:* tambahkan kelompok lawan mainnet-live terverifikasi
dari intel-dorahacks §5 ke sintesis (nama + bukti 1 baris + link), nyatakan
eksplisit bahwa dua divisi memprofilkan himpunan yang berbeda dan keduanya
lantai parsial dari 512, dan selesaikan/tandai konflik Raris & Behalf
sebagai belum terverifikasi — jangan pilih diam-diam salah satu versi.

**H2 — Peluang PM dan juara 1–2 tidak tertelusur; uplift melebihi panel
tanpa turunan.**
Panel eksternal memberi top-16: 5–12 / 10–15 / 15–25 / 15–30%
(`audit-panel-eksternal.md`). Sintesis mengutip rentang itu benar, lalu
menambah angka sendiri: "PM draf 10–25% bila mainnet live, naik ke 20–35%
bila aktor independen + video nyata" dan "Juara 1–2: <1–2%". Tidak ada
file divisi yang menurunkan angka-angka ini: analisis-kriteria tidak
memberi %, intel tidak memberi %, panel tidak memberi peluang bersyarat
maupun peluang juara. Uplift 20–35% bahkan melampaui batas atas panel
tertinggi (30%) tanpa metode. Label "draf PM, vonis final Judgement"
mengurangi, tapi tidak menghapus, masalahnya: angka tanpa turunan di
laporan ke Naufal terbaca sebagai hasil audit. Notasi "<1–2%" juga ambigu
(<1% atau 1–2%?). "Median ~15%" untuk panel juga tanpa metode (median
titik-tengah rentang = ~16%; median batas bawah/atas = 12,5%/20%).
*Perbaikan wajib PM:* pilih satu — (a) hapus angka peluang PM & juara dari
sintesis dan serahkan seluruhnya ke Judgement dengan metode tertulis, atau
(b) tulis turunan eksplisitnya (basis panel mana, uplift per perbaikan dari
mana, kenapa juara sekian) dan labeli **[ESTIMASI PM]**. Perbaiki notasi
juara dan sebut metode median, atau ganti "median ~15%" dengan rentang
panel apa adanya.

### Medium

**M1 — Klaim lawan terkuat di sintesis tanpa link bukti langsung.**
Sintesis hanya menulis "(bukti di file divisi)"; satu-satunya URL di seluruh
file adalah submission dan repo JejakPanen. Link memang ada di file divisi
(repo/realm tiap lawan di onchain; tabel §5 dorahacks), jadi tertelusur,
tetapi laporan final yang berdiri sendiri wajib membawa link per lawan
terkuat, minimal untuk 5 "jelas di atas" + kelompok mainnet-live H1.
*Perbaikan:* tambahkan link repo/realm di baris tiap lawan terkuat.

**M2 — "0 star repo dicek" bertentangan antar-divisi.**
Sintesis: "Adopsi organik lemah di semua pihak (0 star repo dicek)" —
menyalin on-chain ("star GitHub 0 di semua repo yang dicek"). Tetapi
intel-dorahacks mencatat Taproom 6 star dan 3 repo ber-star di sampel 222
(TavernLedger 5, dua repo 1 star). Kesimpulan "adopsi lemah" tetap sah,
angka dalam kurung salah sebagai pernyataan universal.
*Perbaikan:* kualifikasi cakupan ("0 star di repo yang dicek divisi
on-chain; tertinggi ditemukan 6 star") atau hapus angka star.

**M3 — "Panel eksternal 4/4 OK" di Fakta dasar ambigu dengan panel audit.**
Fakta dasar mencantumkan "panel eksternal 4/4 OK" (panel pra-submit lama),
sedangkan sintesis yang sama mengutip panel audit hari ini yang menilai
66–74/100. Tanpa pembeda waktu/konteks, pembaca melihat kontradiksi.
Juga Fakta dasar (submission Under Review, realm GPAS lolos, Judgement
85 = 34/17/16/18, QC GO, QA PASS) tidak dirujuk ke file sumbernya di
sintesis; on-chain sendiri menandai sebagian klaim JejakPanen "dari brief
PM, bukan diverifikasi ulang". Angka-angkanya konsisten dengan
analisis-kriteria (85; docs 17→18) dan on-chain (realm Onyx GET 200,
mainnet 404 — sintesis benar tidak mengklaim mainnet).
*Perbaikan:* labeli "panel pra-submit 4/4 OK" vs "panel audit 15 Des",
dan beri rujukan sumber 1 baris untuk Fakta dasar.

**M4 — Label fakta/estimasi/tidak-diketahui belum konsisten di sintesis.**
Divisi intel melabeli tiap klaim [FAKTA]/[ESTIMASI]/[TIDAK DIKETAHUI] dan
V/K/?; sintesis hanya melabeli "Estimasi pesaing efektif" dan "tidak
diketahui" untuk daftar DoraHacks. Klaim lawan campuran bukti disajikan
setara: Earmarked "48 test" sudah benar dilabeli "klaim README", tetapi
mis. mutation testing Uhodl (brief PM + judul commit), ≥100 commit
(terverifikasi API), 7/11 invoice (state on-chain terindeks, organik vs
demo tak terbedakan) tidak dibedakan. Estimasi final 550–700 build dan
ketidakpastian tingkat lolos screening dari intel-dorahacks juga hilang,
padahal itu yang bisa menggeser funnel.
*Perbaikan:* beri label ringkas per kelompok klaim dan satu baris
[TIDAK DIKETAHUI] utama (jumlah final, penerima batch GNOT, ambang
screening, kualitas build tanpa jejak publik).

### Low

- **L1 — Pengelompokan lawan sedikit digeser naik.** On-chain: Sinopia
  "setara–di atas", Guardrail & Cellar & Cask "setara–di bawah". Sintesis:
  Sinopia "di atas tapi rapuh", Guardrail & Cellar & Cask "setara".
  Arahnya konservatif (lawan terlihat lebih kuat), bukan mengarang, tapi
  samakan dengan sumber atau catat alasannya.
- **L2 — Dampak perbaikan dipangkas tanpa catatan.** Analisis: #2 juga
  T +0–1, #3 juga A +0–1; sintesis hanya mencantumkan dampak utama.
  Tidak salah, tapi lengkapi agar proyeksi 83–86 bisa direproduksi QA.
- **L3 — Placeholder & daftar file belum final.** Bagian "## Hasil audit
  (diisi PM setelah…)" masih kosong di atas sintesis; daftar file divisi
  hanya memberi jumlah baris untuk intel-dorahacks (301 — terverifikasi
  benar) dan belum mencantumkan file QC/QA/Judgement. Hapus placeholder
  dan lengkapi sebelum final.
- **L4 — "Ceruk Social kecil dan kosong"** — "kosong" hanya terbukti
  untuk provenance kopi di sampel GitHub; Social keseluruhan ~31 build
  tidak terenumerasi. Persempit redaksi jadi "ceruk provenance
  kopi/supply-chain tidak ditemukan pesaing langsungnya di sampel".

## 2. Verifikasi angka sintesis → sumber (lulus)

| Klaim sintesis | Sumber divisi | Hasil |
|---|---|---|
| 512 builds, 706 hackers; DeFi 31% (~159), Games 25% (~128), Dev Tools 19% (~97), Governance 7% (~36), Social 6% (~31); 99% ber-video | intel-dorahacks §1, §3.2 (512 ~11 Des, cermin post resmi) | ✓ persis, termasuk pembulatan |
| Daftar per-build tidak terenumerasi (WAF 405; site: search 0) | intel-dorahacks §2, §4 | ✓ |
| Sampel 222 repo unik/215 owner, 3 query, +≥10 di luar query = lantai ≥232 | intel-dorahacks §2, §4 | ✓ |
| Link Onyx 92%, video eksplisit 42%, link mainnet 6% (15 Des pagi), eksplisit belum deploy 8%, update ≥10 Des 28% | intel-dorahacks §3.3 (204/221, 92, 14, 17, 63/222) | ✓ |
| Mainnet wajib sejak 11 Des; juri menilai mainnet; batch 2 lolos per 16 Des 08.00 WIB, terkirim ≤16 Des 20.00 WIB | intel-dorahacks §1, §3.1 (16 Des 01:00/13:00 UTC) | ✓ konversi WIB benar |
| Eligible 40–120; serius 30–70; tier atas 25–45 | intel-dorahacks §6 sintesis estimasi (triangulasi A/B/C) | ✓ dilabeli estimasi |
| Escrow 25%, bounty/quest 20%, tavern board/tab 13%, arisan 8 repo, kopi 1 repo lain | intel-dorahacks §3.4 | ✓ |
| Tidak ada pesaing langsung provenance kopi; terdekat Sealbook/Proofloom/Sinopia; tanpa kuota kategori | intel-onchain §pesaing sejenis; intel-dorahacks §1.5 | ✓ dengan caveat "tidak ditemukan ≠ tidak ada" (lihat L4) |
| 5 jelas di atas + bukti ringkasnya (≥100 commit Realm Tap/Behalf, 7/11 invoice, mainnet Realm Tap 404, 48 test klaim README + 8 realm + MCP Earmarked, mutation Uhodl, GnoSwap Raris) | intel-onchain tabel #1–5 + estimasi posisi | ✓ (kelengkapan: lihat H1) |
| Pola tier atas: mainnet aktivitas nyata, frontend luar gnoweb, adopsi antar-realm, jalur demo juri | intel-dorahacks §5 catatan pola | ✓ |
| Adu kriteria + nilai ulang 32/16/15/17 = 80; technical ≥30 lolos; 85 = gerbang submit | analisis-kriteria §1–2 | ✓ persis |
| Panel Groq 66 (5–12%), Qwen 69 (10–15%), Nemotron 70 (15–25%, turun dari 91), DeepSeek 74 (15–30%), rata-rata 69,8; Appeal 12–14 terlemah, Docs/demo 15–18 terkuat | panel-eksternal hasil + sintesis (279/4 = 69,75 → 69,8) | ✓ |
| Proyeksi perbaikan 83–86 | analisis-kriteria §2 | ✓ |
| 5 perbaikan: isi, dampak utama, usaha (1–2 / 2–4 / 2–3 / 1–2 / 2–4 jam), konsensus panel 4/4 untuk aktor independen, self-attestation alasan tolak terkuat | analisis-kriteria §3 #1–5; panel-eksternal sintesis | ✓ (pangkasan dampak: L2) |
| Tidak boleh diubah (kode/hash/urutan/prefix DEMO-/penolakan koin beku; tanpa escrow/stake; key sama; tanpa klaim mainnet/adopsi; tanpa submission/URL baru) | analisis-kriteria §3 | ✓ |
| Video 26/115 dtk rekaman nyata | analisis-kriteria §1 Docs/demo | ✓ |
| Deadline final 18 Des 08.00 WIB | semua divisi (18 Des 01:00 UTC) | ✓ |

## 3. Cek khusus yang diminta PM

1. **Tiap angka tertelusur?** Ya untuk semua angka di tabel §2; tidak untuk
   peluang PM/juara/median (H2).
2. **Skor/ranking lawan dikarang?** Tidak. Tidak ada skor lawan di
   sintesis; pengelompokan kualitatif berasal dari on-chain (geser kecil
   L1). Nilai 80 dan panel adalah nilai JejakPanen sendiri.
3. **Fakta vs estimasi vs tidak diketahui dibedakan?** Sebagian (M4).
   Estimasi funnel dan ketidaktahuan daftar DoraHacks dilabeli; klaim
   lawan dan peluang PM belum.
4. **Klaim lawan terkuat punya link bukti?** Di file divisi ya, di
   sintesis tidak (M1, diperberat H1).
5. **Klaim mainnet/adopsi JejakPanen belum live?** Tidak ada. Sintesis
   eksplisit: deploy menunggu GNOT, "jangan klaim mainnet/adopsi sebelum
   live", peluang mendekati 0 bila mainnet gagal. Konsisten dengan
   on-chain (mainnet JejakPanen 404 saat dicek 15 Des).
6. **Peluang dijanjikan?** Tidak dijanjikan sebagai kepastian — bersyarat
   dan diberi rentang. Masalahnya bukan janji, tapi turunan (H2).

## 4. Syarat GO

PM merevisi `audit-lawan.md`: tutup H1 (rekonsiliasi lawan mainnet-live +
konflik antar-divisi) dan H2 (turunan peluang atau serahkan ke Judgement),
sekalian M1–M4 dalam revisi yang sama. QC memeriksa ulang revisi itu;
GO hanya bila nol Critical/High terbuka. QA dan Judgement tetap berjalan
sesuai rundown — vonis peluang final milik Judgement, bukan sintesis PM.

## Re-check QC putaran 1 — vonis GO (15 Des 2026)

Bahan re-check: bagian "Revisi PM putaran 1" di akhir `docs/audit-lawan.md`
(yang dinyatakan menggantikan sintesis draf yang bertentangan), laporan QC
di atas, dan `docs/audit-judgement.md`. Pemeriksaan hanya atas temuan
H1/H2 + M1–M4 putaran 1.

**Vonis re-check: GO — nol Critical/High terbuka.**

| Temuan | Status | Bukti penutupan |
|---|---|---|
| H1 (High) | **TERTUTUP** | Revisi memisahkan dua himpunan parsial secara eksplisit: Himpunan A (Intel On-chain: Realm Tap, Earmarked, Behalf, Uhodl, Raris) dan Himpunan B (Intel DoraHacks, mainnet-live HTTP 200: Taproom, Undercroft, Admit One, Lamplighter, Hisaab, Keel, Crier, Dead Man's Switch, Dragonhearth, Raris; lantai ≥10). Konflik Raris diselesaikan terbuka dengan alasan (bukti HTTP 200 menang, status mainnet-live), bukan dipilih diam-diam; konflik Behalf (update 1 vs 14 Des) ditandai belum terselesaikan dan dinyatakan tidak material. Label setara Sinopia/Guardrail/Cellar & Cask juga dikembalikan ke pengelompokan on-chain (menutup L1). |
| H2 (High) | **TERTUTUP** | Peluang draf PM (10–25%, uplift 20–35%, juara <1–2%) dinyatakan DICABUT sebagai tanpa turunan dan diganti vonis Judgement persis: nilai 74/100 (30/14/14/16), standar 85 tidak lolos (kurang 11; terbaik 79–80), technical 30 lolos tipis (rata-rata panel 27,8; mainnet live ~31), peluang top-16/juara 1–2 per skenario (a) 0–1%/0–0,5%, (b) 15–25%/0,5–2%, (c) 25–40%/1–3%. Median panel dikoreksi menjadi titik tengah ~16%. Proyeksi 83–86 juga dicabut, diganti ~76 / ~79–80. |
| M1 (Medium) | Tertutup sebagian | Link bukti dirujuk per himpunan (Himpunan B ke `docs/audit-intel-dorahacks.md`, Himpunan A ke `docs/audit-intel-onchain.md`), tetapi link repo/realm per lawan terkuat belum dibawa langsung ke `audit-lawan.md` sebagaimana diminta M1. Sisa Medium: laporan final yang berdiri sendiri sebaiknya menyalin link per lawan; tidak menghalangi GO. |
| M2 (Medium) | **TERTUTUP** | "0 star semua" dikoreksi: Taproom 6 star, TavernLedger 5 star, mayoritas repo dicek 0 star; kesimpulan adopsi organik lemah dipertahankan dengan kualifikasi benar. |
| M3 (Medium) | Tertutup sebagian | Dua panel dibedakan eksplisit di revisi: panel eksternal audit 15 Des (66–74, rata-rata 69,8, peluang 5–30%) vs panel pra-submit 4/4 OK tanpa konteks lapangan. Sisa Medium: baris Fakta dasar masih berbunyi "panel eksternal 4/4 OK" tanpa label pra-submit, dan rujukan sumber Fakta dasar belum ditambahkan; pembaca harus membaca revisi untuk pembedanya. Tidak menghalangi GO. |
| M4 (Medium) | Tertutup sebagian | Label ketidakpastian kunci ditambahkan: rentang lawan efektif 40–120/30–70/25–45 dinyatakan penilaian triangulasi bukan derivasi dan ujungnya tidak berlaku serentak; basis 512 adalah angka ~11 Des dengan final diestimasi 550–700; Uhodl "47 test" ditandai belum terverifikasi (terverifikasi 29+3 + commit mutation testing); sisa kategori 12% (~61) dinyatakan. Sisa Medium: label [FAKTA]/[ESTIMASI]/[TIDAK DIKETAHUI] per kelompok klaim dan daftar [TIDAK DIKETAHUI] utama (penerima batch GNOT, ambang screening, kualitas build tanpa jejak publik) belum ditulis eksplisit. Tidak menghalangi GO. |

Catatan syarat pemakaian: sintesis draf lama masih tercetak di atas revisi
di `audit-lawan.md` (termasuk daftar lawan lama, peluang PM, dan proyeksi
83–86). GO ini berlaku hanya dengan klausul revisi "MENGGANTIKAN bagian
sintesis draf di atas yang bertentangan" — laporan final ke Naufal wajib
memakai versi revisi/Judgement, bukan mengutip draf lama sendirian.

Kesimpulan: 2 High tertutup, 0 Critical, sisa hanya 3 Medium parsial
(M1 link langsung, M3 label di Fakta dasar, M4 label eksplisit) yang tidak
mengubah vonis. **QC GO.**
