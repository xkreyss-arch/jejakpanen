# Audit Intel Lawan — Gnome Tavern Hackathon (DoraHacks)

**Divisi Intel, 15 Des 2026 ~11:08–11:30 WIB.** Untuk PM saja.
Proyek kita: JejakPanen, https://dorahacks.io/build/54584 (Under Review, per PM).
Deadline final: 18 Des 2026 01:00 UTC / 08:00 WIB. Hadiah upfront: 16 slot
($2.000 / $1.000 / 14×$500), total pool $40.000 dalam GNOT termasuk retensi.

> DoraHacks tidak membuka skor/ranking. Dokumen ini tidak mengarang skor lawan.
> Setiap klaim dilabeli: **[FAKTA]** terverifikasi dengan URL, **[ESTIMASI]**
> dengan metode eksplisit, **[TIDAK DIKETAHUI]**.

---

## 1. Kesimpulan eksekutif

1. **[FAKTA — perubahan aturan paling penting]** Sejak 11 Des 2026, semua build
   **wajib live di mainnet Gno.land (`gnoland-1`)** untuk eligible dinilai/dapat
   hadiah. Organizer sudah melakukan *initial internal scoring*: batch GNOT
   pertama dikirim ke alamat deployer testnet build yang **lolos screening
   awal + GPAS**; menerima GNOT = lolos ke *core team review*. Batch kedua
   sekaligus terakhir dikirim **paling lambat 16 Des 2026 13:00 UTC** untuk
   build yang lolos GPAS + screening per **16 Des 2026 01:00 UTC (08:00 WIB)**.
   Build yang lolos sesudah itu harus cari GNOT mainnet sendiri. Juri menilai
   deployment mainnet sebagai versi final.
   Sumber: https://dorahacks.io/hackathon/gnome-tavern/detail (crawl 14 Des 2026).
   → Artinya funnel sebenarnya bukan "512 build vs 16 slot", melainkan
   **512 → lolos screening/GPAS → deploy mainnet sebelum 18 Des 01:00 UTC → 16 slot**.
   JejakPanen yang tersubmit 15 Des berada tepat di jendela batch kedua.
2. **[FAKTA]** Angka resmi terakhir: **512 builds, 706 hackers**, kategori
   DeFi 31%, Games 25%, Dev Tools 19%, Governance 7%, Social 6%, **99% punya
   demo video**; contoh build yang disorot organizer: Bitcoin light client,
   atomic swaps, spending controls untuk AI agents, version control dokumen DAO.
   Sumber: post @_gnoland, di-retweet @DoraHacks, cermin di
   https://instalker.org/DoraHacks (diakses 15 Des 2026).
3. **[ESTIMASI]** Pesaing efektif (eligible mainnet + repo + video + bukan
   filler) plausibel **40–120 build**; pesaing serius untuk 16 slot
   **30–70**; tier teratas yang benar-benar mengancam slot **~25–45**.
   Metode dan rentang di §6. Jadi peluang realistis ditentukan oleh (a) lolos
   batch GNOT/screening dan (b) mainnet live tepat waktu — bukan oleh 512.
4. **[FAKTA]** Lawan terkuat yang terverifikasi sudah live mainnet + repo publik
   + video antara lain Taproom, Undercroft, Admit One, Lamplighter, Hisaab,
   Keel, Crier, Dead Man's Switch, Dragonhearth, Raris (§5). Realm Tap
   (Bitcoin light client, yang disorot organizer) kuat di testnet tetapi link
   mainnet-nya mengembalikan **HTTP 404** saat dicek 15 Des — indikasi paket
   mainnet belum enabled (inert/GPAS), bukan bukti gagal permanen.
5. **[FAKTA]** JejakPanen berada di kategori kecil: Social hanya ~6% (~31 dari
   512). Di sampel GitHub 222 repo, hanya **1** repo bertema kopi lain
   (lelang kopi) dan tidak ada provenance kopi lain yang terlihat. Diferensiasi
   tema nyata, tetapi **[FAKTA]** tidak ada kuota per kategori di aturan —
   penilaian overall: Technical 40%, User appeal 20%, Creativity 20%,
   Docs/demo 20% (sumber detail page di atas).

---

## 2. Metode pengumpulan & batas data

| Jalur | Hasil |
|---|---|
| `https://dorahacks.io/hackathon/gnome-tavern/build` via browser.open | Halaman ter-crawl 14 Des 14:26 UTC hanya memuat metadata event + update mainnet; **daftar build tidak terindeks/terbaca** dari teks halaman. |
| curl langsung ke dorahacks.io (build, detail, tebakan API `/api/hackathon/...`, `/api/buidl/...`) | **HTTP 405 + AWS WAF Human Verification** untuk semua jalur. Tidak ada API publik yang bisa diakses read-only dari VM ini tanpa melewati CAPTCHA. |
| browser.search `site:dorahacks.io/build Gnome Tavern` | **0 hasil** — halaman build individual praktis tidak terindeks mesin pencari. Satu-satunya ID build lawan yang terverifikasi dari sumber publik: TabTally https://dorahacks.io/build/52275 (submit 28 Nov, Under Review saat itu; sumber solwhalelabs.com). |
| GitHub API search (read-only, tanpa token) | Query `"Gnome Tavern Hackathon"` = 191 repo, `"Gnome Tavern" gno` = 219, `gnome-tavern hackathon` = 193; digabung & dedupe = **222 repo unik, 215 owner**. README berhasil diambil 221/222 via raw.githubusercontent. |
| Pencarian web (X cermin, gnoweb onyx/mainnet, GitHub web, YouTube/Instagram) | Menambah build yang **tidak** tertangkap query GitHub di atas karena frasa hackathon hanya ada di README, bukan deskripsi repo — mis. Taproom, Behalf, Guardrail, Tavern Deeds, Raris, Tollgate. Jadi 222 adalah **lantai**, bukan total repo publik. |
| Cek HTTP langsung link mainnet gnoweb lawan terkuat | 10 dari 11 link `https://gno.land/r/...` = HTTP 200; Realm Tap mainnet = 404 (detail §5). |

**Batas data yang harus diingat PM:**

- **[TIDAK DIKETAHUI]** Jumlah build final per 15 Des (512 adalah angka
  ~11 Des, "one week left"), jumlah penerima batch GNOT pertama/kedua,
  ambang skor screening, skor/ranking build mana pun, dan apakah build
  GitHub tertentu benar-benar tersubmit di DoraHacks (repo publik ≠ submission).
- Sampel GitHub **bias ke builder serius** (repo publik + menyebut hackathon
  di deskripsi). Ekstrapolasi ke 512 harus didiskon; itu dilakukan di §6.
- README lawan bisa tertinggal dari status on-chain (link mainnet belum
  ditulis) atau sebaliknya mengklaim "live" yang belum enabled. Karena itu
  klaim mainnet tabel §5 dicek HTTP, bukan hanya dibaca dari README.
- Banyak realm onyx terindeks mesin pencari dengan README berisi status
  internal ("deploy pending faucet", "belum submit") — itu bukti pipeline
  builder, bukan bukti submission.

---

## 3. Fakta terverifikasi

### 3.1 Aturan & funnel resmi
- Periode submit 23 Nov 2026 01:00 UTC – 18 Des 2026 01:00 UTC; tanpa tema
  wajib; syarat: live testnet + **live mainnet (link di baris teratas
  Details)**, repo publik, komponen Gno asli, README, demo video, deskripsi
  singkat. Tidak eligible: mockup/slide, kode tidak ter-deploy, tanpa Gno
  asli, duplikat/copy/mass-generated. Nama tidak boleh berawalan "Gno".
  Sumber: https://dorahacks.io/hackathon/gnome-tavern/detail
- Screening awal sudah jalan sebelum 11 Des; batch GNOT 1 terkirim (satu
  pembayaran per alamat deployer testnet). Tidak menerima GNOT = skor awal
  kurang **atau** paket gagal GPAS testnet (tidak compile / token kurang);
  boleh submit versi perbaikan sebagai build baru, yang terbaru menggantikan.
  Batch 2 terakhir: lolos per 16 Des 01:00 UTC, terkirim ≤16 Des 13:00 UTC.
  Sumber sama.
- Kriteria: Technical 40 / User appeal 20 / Creativity 20 / Docs+demo 20.
  Sumber sama; dikonfirmasi ringkasan pihak ketiga
  https://competehub.dev/en/competitions/dorahacksgnome-tavern dan
  https://devgrantsdaily.com/items/2026-12-03-gnome-tavern-hackathon-gno-land-2026/

### 3.2 Skala & kategori (dari 512)
Perhitungan langsung dari persen resmi (pembulatan):

| Kategori | % | ≈ build |
|---|---:|---:|
| DeFi | 31% | 159 |
| Games | 25% | 128 |
| Dev Tools | 19% | 97 |
| Governance | 7% | 36 |
| Social | 6% | 31 |
| Lainnya (sisa) | 12% | 61 |

99% punya demo video → video **bukan** pembeda; yang membedakan adalah
kualitas teknis, mainnet live, dan keaslian ide. Pertumbuhan tercatat:
">125 builds" (awal Des, wearecommunity.io), ">300 submissions", lalu 512
pada ~11 Des. **[ESTIMASI]** final plausibel 550–700 build (ekstrapolasi
tren + lonjakan deadline; tidak ada angka resmi sesudah 512).

### 3.3 Sampel GitHub 222 repo (lantai daftar publik)
- Bahasa utama: Gno 171, TypeScript 19, JavaScript 10, HTML 9, Go 5,
  Python 2, Kotlin 1, tidak terdeteksi 5. 221/222 repo dibuat 23 Nov–15 Des 2026.
- 215 owner unik; hanya 6 owner punya >1 repo di sampel (maks 3). Artinya
  multi-entry per orang terlihat kecil di sampel publik, walau aturan
  membolehkan tim submit >1 proyek berbeda dan SolWhale Labs terang-terangan
  punya 3 entri (TabTally, Sealbook, Guardrail —
  https://github.com/solwhalelabs/guardrail).
- Star GitHub hampir nol untuk semua (hanya 3 repo ber-star: TavernLedger 5,
  dua repo 1 star) → star bukan sinyal kualitas di hackathon ini. Taproom
  (di luar sampel query) punya 6 star, tertinggi yang ditemukan.
- Sinyal README (dari 221 README): link onyx testnet 204 (92%), menyebut
  demo video 124 (56%), link video eksplisit (YouTube/Vimeo/mp4/Loom) 92
  (42%), link dorahacks 58 (26%), menyebut hasil test "x/y pass" 57 (26%),
  homepage/frontend (github.io/vercel/dll) di README 47 (21%), homepage di
  metadata repo 44/222 (20%), **link mainnet `gno.land/r/...` hanya 14 (6%)**
  per 15 Des pagi, eksplisit "belum ter-deploy/deploy pending" 17 (8%).
- Aktivitas: repo di-update ≥10 Des = 63/222 (28%), ≥12 Des = 39 (18%).
  Mayoritas repo publik berhenti di-update sebelum pengumuman mainnet 11 Des
  — konsisten dengan banyak build testnet-only yang kini harus mengejar
  mainnet atau gugur eligible.
- Ukuran repo median ~396 KB; terbesar Undercroft (~264 MB, termasuk aset).
  README median ~6.358 karakter; 151/221 README >5.000 karakter; hanya 3
  README <1.000 karakter. Dokumentasi sampel publik umumnya niat — filler
  telanjang bukan mayoritas di sampel ini (bias sampel, lihat §2).

### 3.4 Duplikasi tema (sinyal filler/kejenuhan)
Hitungan keyword nama+deskripsi di 222 repo (satu repo bisa kena >1 tema):
escrow 56 (25%), social/board 66 (30%), game 47 (21%), **bounty/quest board
44 (20%)**, DeFi/treasury/vault 38 (17%), tavern board/tab/split-bill 28
(13%), agent/AI 27 (12%), provenance/registry/notary 24 (11%), devtool 19
(9%), arisan/ROSCA 8, governance/poll 3, **kopi 1**.
→ Tema paling jenuh: bounty/quest board, escrow generik, tavern board,
split-bill/tab, arisan. Aturan mendiskualifikasi duplikat/mass-generated,
dan Creativity 20% menghukum tema jenuh. JejakPanen (provenance kopi
hash-chain) tidak bertabrakan dengan klaster mana pun di sampel.

---

## 4. Daftar build yang benar-benar terlihat

- **Terindeks di DoraHacks secara publik dari audit ini: praktis nol daftar.**
  Halaman `/build` tidak mengekspos daftar ke crawler/curl (WAF 405), dan
  `site:dorahacks.io/build` = 0 hasil. ID yang terverifikasi dari sumber
  luar: JejakPanen 54584 (dari PM), TabTally 52275 (solwhalelabs.com).
  **[TIDAK DIKETAHUI]** daftar 512 build, kategori/tag per build, status
  mainnet/testnet per build di DoraHacks — tidak bisa dienumerasi dari luar
  tanpa sesi browser manusia. Jika PM ingin daftar itu, jalurnya adalah
  browser live yang lolos WAF (di luar kemampuan subagen ini).
- **Terlihat di GitHub: 222 repo unik** (query di §2) **+ ≥10 repo kuat di
  luar query** (Taproom, Behalf, Guardrail, TabTally, Sealbook, Tavern
  Deeds, Raris, Tollgate, TavernLedger sudah di sampel, Rusty Flagon
  dzatm/gnome-tavern di sampel). Lantai repo publik terkait hackathon:
  **≥232**.
- **Terlihat di gnoweb onyx:** puluhan realm terindeks (deeds, gnometavern,
  tavern, tavern_dice, cellar_cask, tavernchest, gnotab, ballotbox,
  tavernbounties, stampbook, tankard, realmtap, dll). Sebagian README-nya
  sendiri menyatakan deploy/submit masih pending — jangan hitung sebagai
  submission.
- **Terlihat di X/web:** post resmi 512 build (di atas); video YouTube
  Undercroft https://www.youtube.com/watch?v=fUaORrXgj1I; reel Instagram
  Rusty Flagon https://www.instagram.com/reel/Dg1t4QPzqU3/ (guestbook+tip
  jar onyx, repo github.com/dzatm/gnome-tavern).

---

## 5. Tabel lawan terkuat (bukti live/repo/video)

Kriteria masuk tabel: repo publik + bukti live (mainnet dicek HTTP 200 pada
15 Des, kecuali ditandai) + video/demo teridentifikasi. Urutan bukan ranking
skor — pengelompokan kasar berdasarkan kelengkapan bukti.

| Build | Kategori | Repo / link | Bukti live | Video |
|---|---|---|---|---|
| **Taproom** | Games | https://github.com/arifintahu/taproom · https://taproom.arifintahu.com | Mainnet `gno.land/r/g1vxsg6ht4nklaud70yaszcgkhc9ttancr9nlzzq/taproom/v2` HTTP 200; frontend mainnet default, Adena, round mainnet nyata 15 Des (4 pemain, pot 4 GNOT) per README; 6 star | Tidak terverifikasi di audit ini |
| **Undercroft** | Games | https://github.com/duongnq2798/undercroft | Mainnet `gno.land/r/g1qxrget3ve4rcvg89m4cl39r5h6waxr5xy624ee/undercroft` HTTP 200; dungeon di mana tiap room = realm orang lain; pengukuran gas/tx mainnet terdokumentasi | YouTube (README: film mainnet 13 Des, 3m14s) + https://www.youtube.com/watch?v=fUaORrXgj1I |
| **Realm Tap** | DeFi/Dev Tools | https://github.com/VuBui6667/realm-tap | Bitcoin light client in Gno + btcpay + swap GNOT↔BTC + Sats Gnomes, live onyx https://onyx.testnets.gno.land/r/g1wfpq2adp2wyrylesqrqyxjnav5jjzcphf9clma/realmtap/v5 ; **mainnet link v6 HTTP 404 saat dicek** (belum enabled?) | Tidak ditemukan link video di README |
| **Admit One** | Social/Consumer | https://github.com/sontrh/admit-one | Mainnet `.../admitone/v2` HTTP 200, live mainnet sejak 15 Des per README; tiket event escrow + resale cap + refund; Judges' table event | https://youtu.be/eZUCVWMy2w8 |
| **Lamplighter** | Dev Tools | https://github.com/sontrh/lamplighter | Mainnet `.../lamplighter/registry/v2` HTTP 200 sejak 15 Des; scheduled callbacks berbayar untuk realm lain, dipakai Admit One (adopsi antar-build nyata) | https://youtu.be/wRI9C4O5Lt8 |
| **Hisaab** | Social/DeFi ringan | https://github.com/predestinator/hisaab | Mainnet `gno.land/r/g1vclc6nsjpmwvs2g4karww26ws6hdfze6qz83f7/hisaab/v1` HTTP 200 + tx deploy/call mainnet disebut di README; ledger IOU/udhaar | https://youtu.be/0v3ARcUa3UU |
| **Keel** | DeFi/Agent | https://github.com/Mofofk/keel | Mainnet `.../keel/v1` HTTP 200, dashboard mainnet read-only + onyx interaktif; credit rating + lending vault agen | https://youtu.be/2EUijfITHEk |
| **Crier** | Dev Tools/Social | https://github.com/codeswithroh/crier | Mainnet `.../crier/v3` HTTP 200 (+package notice, questboard, circle); inbox antar-realm, web app + MCP + Telegram bridge | https://youtu.be/ssDqJQ1iBpA |
| **Dead Man's Switch** | DeFi/Vault | https://github.com/RaphaelC4/Dead-Mans-Switch | Mainnet `gno.land/r/nym-deadswitch001/vault` HTTP 200, demo vault 8 GNOT nyata | https://youtu.be/27-fGSGdQ_Y |
| **Dragonhearth** | Games | https://github.com/Velt89/dragonhearth | Mainnet `gno.land/r/g1cduf2hpkm8tu5gmz8t53u9l980w697m3af4j75/dragonhearth` HTTP 200; GRC721 dragon progression | https://youtu.be/0ECKimduzs0 |
| **Raris** | DeFi/Agent | https://github.com/Agozie180/Raris | Homepage repo = mainnet `gno.land/r/g1z5h6r0fcx4wfd4ueky9d09alg5ljehfhtgl7z2/raris/v2` HTTP 200; treasury + spending controls + GnoSwap limit orders | Tidak terverifikasi |
| **Behalf** | Dev Tools/Agent | https://github.com/RezaRahemtola/behalf | Live onyx per README, web app behalf.reza.dev; A2A + x402/MPP + signed grants; **mainnet belum** ("mainnet next", update repo 1 Des) | Demo link di README (tidak dicek) |
| **Tavern Deeds** | Games/DeFi | https://github.com/galaxygaming9999-hub/tavern-deeds | Live onyx + web app https://tavern-deeds.vercel.app; Harberger-tax village 144 lot, 22 test; mainnet tidak terverifikasi | Tidak terverifikasi |
| **Tavern Chest** | Governance/Tools | https://github.com/lahdlahd/tavern-chest | Realm onyx terindeks https://onyx.testnets.gno.land/r/g1f7r7p3z2wd2felzllg8aus4lccetus89jxzrfd/tavernchest$source ; kompetisi berhadiah ter-juri in-realm, 21/21 test; README lama bilang testnet-only (pra-aturan mainnet) | Rencana video <3 mnt di checklist; belum terverifikasi |
| **Guardrail / TabTally / Sealbook** (SolWhale, 3 entri) | Dev Tools/Social | https://github.com/solwhalelabs/guardrail | Guardrail live onyx `guardrail2`; TabTally tersubmit DoraHacks build/52275 (28 Nov); spending-policy registry = tema "spending controls for AI agents" yang disorot organizer; mainnet tidak terverifikasi | Tidak terverifikasi |

Catatan pola lawan kuat: (1) sudah mainnet **sebelum** deadline dengan
aktivitas nyata, bukan sekadar deploy kosong; (2) frontend/web app di luar
gnoweb (Taproom, Undercroft, Crier, Behalf); (3) adopsi antar-realm
(Lamplighter dipakai Admit One; Realm Tap btcpay untuk realm lain) — ini
menyentuh kriteria retensi "adoption" dan kesan teknis; (4) Judges' table /
jalur demo khusus juri (Admit One, Doorlist).

---

## 6. Estimasi pesaing efektif (metode eksplisit)

Definisi: **eligible** = lolos screening/GPAS + mainnet live sebelum
18 Des 01:00 UTC + repo + video. **Serius** = eligible + kualitas cukup
untuk realistis berebut 16 slot. **Tier atas** = bukti sekelas tabel §5.

Tiga triangulasi independen:

**A. Funnel screening (asumsi dinyatakan).** Basis 512–600 build.
Asumsi lolos screening awal 10–25% (organizer membiayai deploy mainnet dari
kantongnya; batch per alamat; ambang tidak diketahui — rentang lebar
disengaja) → 51–150. Asumsi penyelesaian mainnet dari yang lolos 60–85%
(ada yang gagal GPAS enable, kehabisan waktu, atau tidak sadar aturan)
→ **eligible ≈ 31–128**.

**B. Ekstrapolasi sampel GitHub.** Skor sinyal sederhana per repo (link
onyx, link video, hasil test, README >5k, homepage, update ≥10 Des):
skor ≥4 = 65/222 (29%), skor 5 = 21/222 (9,5%). Sampel bias serius, jadi
diskon ~50% saat diterapkan ke 512: serius ≈ 15% × 512 ≈ **77** (batas
atas longgar), tier atas ≈ 5–9% × 512 ≈ **26–46**. Link mainnet di README
baru 6% per 15 Des pagi tetapi pasti naik 15–17 Des (batch 2 + deadline);
jika naik ke 15–30% dari basis build, eligible ≈ 77–154 — konsisten dengan
ujung atas metode A, tetapi README lag membuat angka ini kasar.

**C. Lantai terverifikasi.** ≥10 build mainnet HTTP 200 + repo (+video
sebagian besar) sudah terverifikasi bernama di §5, dan itu hanya dari
pencarian publik parsial. Lantai keras tier atas ≥10; jumlah sebenarnya
pasti kelipatan dari yang terlihat.

**Sintesis [ESTIMASI]:**
- Eligible mainnet pada deadline: **40–120 build**.
- Serius berebut 16 slot: **30–70**.
- Tier atas sekelas §5: **25–45**.
- Implikasi: slot $500 terakhir diperebutkan kira-kira 2–4 build serius
  per slot; bukan 512/16 = 32 per slot. Gerbang penentu terdekat adalah
  batch GNOT 16 Des dan mainnet live — build sebagus apa pun yang gagal
  mainnet = tidak eligible, apa pun skor testnet-nya.

**[TIDAK DIKETAHUI]** yang bisa menggeser estimasi: tingkat lolos screening
sebenarnya, apakah organizer melonggarkan mainnet di akhir, jumlah build
final, dan kualitas build yang tidak punya jejak publik (repo tanpa frasa
hackathon, submit diam-diam).

---

## 7. Implikasi untuk JejakPanen (intel saja, bukan keputusan)

1. **Jendela batch 2 adalah titik kritis terdekat**: lolos GPAS+screening
   per 16 Des 08:00 WIB → GNOT terkirim ≤16 Des 20:00 WIB → deploy mainnet
   dengan key yang sama → dua baris mainnet di teratas Details sebelum
   18 Des 08:00 WIB. Tanpa itu, eligible gugur menurut aturan tertulis.
2. Pembeda JejakPanen yang tidak dimiliki klaster jenuh: tema provenance
   kopi (1 pesaing kopi lain di sampel, itu pun lelang), kategori Social
   kecil, hash-chain + VerifyChain yang bisa dicek juri tanpa wallet,
   frontend verifikasi live via RPC. Lawan terkuat menang di mainnet
   activity + frontend + adopsi; JejakPanen perlu bukti mainnet yang
   sama-sama hidup (batch nyata terverifikasi di mainnet, bukan deploy
   kosong) agar tidak kalah di Technical/User appeal.
3. Video bukan pembeda (99% punya); yang membeda adalah demo yang
   menunjukkan verifikasi bekerja dan kegagalan saat data diubah — sesuai
   bobot Docs/demo 20%.
4. Risiko nama/aturan: "JejakPanen" aman dari larangan awalan "Gno".
   Risiko duplikasi tema: rendah berdasarkan sampel.

---

## 8. Sumber utama

- Aturan + update mainnet + funnel screening:
  https://dorahacks.io/hackathon/gnome-tavern/detail
- Angka 512/706/kategori/99% video: https://instalker.org/DoraHacks
  (cermin post @_gnoland/@DoraHacks)
- Ringkasan pihak ketiga: https://competehub.dev/en/competitions/dorahacksgnome-tavern ·
  https://devgrantsdaily.com/items/2026-12-03-gnome-tavern-hackathon-gno-land-2026/ ·
  https://hack123.henryht.sh/en/h/gnome-tavern-hackathon-gnoland-2026
- GitHub API search + README raw (222 repo, §2–§3); repo lawan §5.
- Cek HTTP mainnet gnoweb lawan §5, 15 Des 2026.
- TabTally build/52275: https://solwhalelabs.com/news/how-solwhale-labs-builds-solana-tools/

*Audit read-only. Tidak ada submission/repo/kode JejakPanen yang diubah,
tidak ada deploy, tidak ada pembelian, tidak ada kontak pribadi/kredensial
yang disentuh.*
