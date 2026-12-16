# JejakPanen — Rencana Video Mainnet (persiapan, belum rekam)

Video Lead, 16 Des 2026 malam WIB. **Persiapan saja**: realm mainnet
`gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen` belum
enable saat rencana ini ditulis (GPAS passed enabling
2026-12-16T14:16:07Z / 21:16 WIB), jadi tidak ada rekaman yang diambil,
tidak ada klaim mainnet live, dan video tayang tidak diganti. Eksekusi
dimulai hanya sesudah PM menyatakan SeedDemo + batch GAYO-2026-01
team-exercise mainnet selesai dan frontend
https://xkreyss-arch.github.io/jejakpanen/ mainnet-first terverifikasi.

Sumber: `docs/pasca-mainnet-pack.md` §3, `video/SCRIPT.md`,
`video/make_video.py`, `STATUS.md` (video lama 115,0 dtk, segmen rekaman
nyata 26 dtk). Skill desain yang dibaca dan dipakai untuk rencana ini:
**frontend-design** (hero = hal paling khas dalam 3 detik pertama,
tulisan dari sudut pandang pengguna, satu elemen berkesan, gerak hanya
menjawab aksi) dan **accessibility-wcag** (caption terbakar, kontras
teks ≥4,5:1, informasi tidak hanya dari warna, aman reflow/mobile).

Target final: **112 detik, 1280×720, caption terbakar, URL sama**
(https://xkreyss-arch.github.io/jejakpanen/jejakpanen-demo.mp4),
**±78 detik (70%) rekaman layar nyata mainnet**, satu penolakan
negatif, sisanya ilustrasi transisi singkat. Video lama tetap tayang
sampai video baru lolos QC §5 dan URL publik terverifikasi — tidak
pernah ada jendela 404.

## 1. Storyboard detik-per-detik final

Prinsip feel: penonton awam paham "kopi ini bisa dicek asal-usulnya,
tanpa akun" dalam 3 detik pertama; verdict adalah elemen terbesar di
layar; jargon (hash, realm, attestation) hanya muncul sesudah manfaat
jelas, dan selalu diterjemahkan ke bahasa manusia di caption yang sama.
Caption persis di bawah adalah teks final yang dibakar (Inggris, bahasa
juri; kalimat pendek, satu ide per caption).

| Detik | Jenis | Visual | Caption persis (terbakar) | Teks besar di layar |
|---|---|---|---|---|
| 0–3 | Ilustrasi (frame judul ringkas, bukan kartu penuh) | Biji kopi + nama, langsung potong ke frontend | "This coffee bag can prove where it came from." | JejakPanen — trace the harvest |
| 3–13 | **Rekaman nyata** frontend mainnet `?code=GAYO-2026-01`, verdict tampil, kamera diam lalu zoom pelan ke verdict | Halaman live, label "Gno.land mainnet" terbaca, verdict MATCH besar | "No wallet. No account. This check is running live on Gno.land mainnet." | Banner: LIVE — recorded from xkreyss-arch.github.io/jejakpanen |
| 13–23 | **Rekaman nyata** frontend, scroll pelan ke timeline 4 tahap | Farmer → Cooperative → Processor → Roaster, 4/4 | "Four people handled this coffee. Each one signed their step, in order." | Banner sama |
| 23–38 | **Rekaman nyata** gnoweb mainnet `:batch/GAYO-2026-01`, scroll timeline | URL `gno.land/.../jejakpanen:batch/GAYO-2026-01` terbaca di banner; 4 atestasi + catatan | "The same record, on the public chain explorer. Nobody can quietly edit it later." | Banner: LIVE — gnoweb mainnet :batch/GAYO-2026-01 |
| 38–53 | **Rekaman nyata** gnoweb `:verify/GAYO-2026-01`, scroll per-langkah | Verdict MATCH + hash per langkah | "Every step is sealed to the one before it. Change one word, and the seal breaks." | Banner: LIVE — gnoweb mainnet :verify/GAYO-2026-01 |
| 53–63 | Ilustrasi diagram rantai 10 dtk (satu-satunya diagram) | 5 kotak genesis→roaster, satu kata berubah merah | "That seal is a hash. It proves the record was not changed — not that the first claim was true." | Tamper one word → the seal breaks |
| 63–78 | **Rekaman nyata** penolakan negatif (terminal bersih, §2 shot 5) | Perintah atestasi salah-aktor → pesan penolakan realm tampil, di-zoom | "Wrong person, wrong turn? The record refuses. Watch it say no." | Banner: LIVE — mainnet rejection (lihat label §2) |
| 78–90 | **Rekaman nyata** frontend/gnoweb batch demo | Label DEMO DATA besar terbaca | "Demo batches are labelled DEMO, in public. Real batches never wear that label." | Banner: LIVE — demo batch, labelled |
| 90–100 | Ilustrasi recall (berlabel ilustrasi, seperti sekarang) | Stempel RECALLED, sejarah tetap terbaca | "If something goes wrong, a batch can be recalled in public — history is never deleted." | RECALLED — visible forever (illustration) |
| 100–112 | Ilustrasi penutup + QR mainnet hasil regenerasi frontend | URL frontend + path realm besar, QR | "Check any bag yourself: xkreyss-arch.github.io/jejakpanen — JejakPanen, trace the harvest." | xkreyss-arch.github.io/jejakpanen · gno.land/r/g1guny…/jejakpanen |

Hitungan: rekaman nyata 10+10+15+15+15+12 = **77 dtk dari 112 (69%)**;
ilustrasi 35 dtk. Semua transisi xfade 0,5 dtk sudah termasuk di
hitungan kasar ini — durasi render final wajib ≤120 dtk di ffprobe,
target 110–114.

Yang dibuang dari video lama: kartu masalah 12 dtk, kartu
register-batch ilustrasi, kartu scan-QR ilustrasi, roadmap chips
("mainnet when the community is ready" sudah basi dan tidak boleh
tayang sesudah mainnet). Cerita masalah cukup 3 detik pertama.

## 2. Shot rekaman nyata yang diambil sesudah live

Semua shot: viewport 1280×720, profil browser bersih (user-data-dir
baru di /tmp), tanpa tab/notifikasi pribadi, tanpa secret apa pun di
layar, tunggu verdict selesai render sebelum mulai (bukan spinner),
label jaringan mainnet dan URL harus terbaca — itu buktinya, jangan
di-crop hilang. Simpan mentah di `video/live-mainnet/` (folder baru,
jangan timpa `video/live/` testnet).

1. **Frontend verdict** — `https://xkreyss-arch.github.io/jejakpanen/?code=GAYO-2026-01`,
   diam 4 dtk pada verdict, lalu zoom/crop pelan ke verdict+label
   mainnet. Syarat: verdict MATCH mainnet, bukan error RPC. Bila
   frontend menampilkan error, berhenti — itu temuan untuk PM/frontend,
   bukan bahan video.
2. **Frontend timeline** — halaman sama, scroll halus ke 4 tahap,
   berhenti di roaster.
3. **Gnoweb batch** — `https://gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:batch/GAYO-2026-01`,
   scroll timeline penuh.
4. **Gnoweb verify** — `.../jejakpanen:verify/GAYO-2026-01`, mulai di
   verdict, scroll 2–3 langkah hash.
5. **Penolakan negatif** — lihat penilaian di bawah.
6. **Batch demo berlabel** — frontend `?code=DEMO-GAYO-01` (atau kode
   demo mainnet persis dari SeedDemo PM), label DEMO DATA terbaca.
   Jangan rekam sebelum PM mengonfirmasi kode demo mainnet; jangan
   asumsikan sama dengan testnet.

### Penolakan negatif: simulasi berlabel vs broadcast salah-aktor

| Opsi | Cara | Biaya | Risiko |
|---|---|---|---|
| A. Simulasi berlabel (REKOMENDASI) | `gnokey maketx call ... Attest ... -simulate only` via bridge lokal (runbook §3: simulate butuh RPC, dari VM lewat bridge `http://127.0.0.1:26657`), key sekali-pakai non-aktor, batch GAYO-2026-01 yang sudah verified (atestasi tambahan memang harus ditolak: urutan selesai / bukan aktor). Rekam terminal: perintah (tanpa password/secret) + pesan penolakan. Caption/banner wajib: "Simulated against mainnet — the realm rejects it before broadcast." | 0 GNOT | Rendah. Satu-satunya risiko: juri membaca simulasi sebagai kurang nyata — dimitigasi label jujur + pesan penolakan adalah pesan realm yang sama. |
| B. Broadcast nyata salah-aktor | Tx sungguhan dari key non-aktor yang didanai fee kecil; realm menolak di blok, state tidak berubah. | Fee kecil (orde 0,01–0,05 GNOT; angka persis dari simulasi dulu) + dana fee ke key sekali-pakai | Sedang: butuh saldo mainnet deployer untuk mendanai key buangan (saldo ketat ±9,5 GNOT kebutuhan), jalur broadcast VM (bridge/sign offline) lebih rapuh, tx gagal tetap tercatat publik selamanya di alamat buangan, dan merekam proses sign berisiko menampilkan prompt password. Keuntungan: "nyata" tanpa label simulasi. |

**Rekomendasi PM: opsi A.** Penolakan yang dibuktikan sama (logika
realm menolak aktor/urutan salah), biaya nol, tidak menyentuh saldo
mainnet yang ketat, tidak ada risiko secret di layar. Opsi B hanya
bila PM menilai label simulasi merugikan lebih dari risikonya dan
saldo sesudah SeedDemo+batch terbukti longgar. Apa pun opsinya:
jangan pernah pakai key aktor asli untuk percobaan salah, dan jangan
klaim broadcast bila simulasi.

## 3. Cara teknis menghasilkan rekaman dari VM ini (tool terbukti)

Diperiksa 16 Des 2026 malam di VM ini:

- **ffmpeg/ffprobe 8.1.2** ada (`/usr/bin`), filter `xfade`, `zoompan`,
  `drawtext` tersedia. Video lama terprobe: 1280×720, h264+aac,
  115,000 dtk, 5.230.423 byte.
- **PIL 10.2.0** ada (frame ilustrasi + caption, jalur `make_video.py`).
- **Chromium headless ada dan terbukti**: binary Playwright
  `~/.cache/ms-playwright/chromium-1187/chrome-linux/chrome`
  (juga `chromium_headless_shell-1187`, dan `/opt/meta-chromium/chrome`
  "Muse Browser 158.0.8127.123"). Uji nyata malam ini: screenshot
  file lokal 1280×720 berhasil (11.210 byte, dimensi terverifikasi
  PIL). Ini jalur yang sama yang menghasilkan `video/live/*.png`
  15 Des (3 file, masing-masing 1280×720).
- **Tidak ada** library Playwright/Puppeteer (python maupun node),
  tidak ada `websocket`/`websockets` python. Node v24.22.1 punya
  `fetch` + `WebSocket` bawaan.
- Aset lama: `video/live/{frontend-top,frontend-verify,gnoweb-verify}.png`
  (testnet — tidak dipakai lagi kecuali pembanding crop),
  `video/frames/frame-01..11.png`, `assets/qr-verify.png` (QR testnet —
  wajib QR mainnet hasil regenerasi frontend, jangan pakai yang ini).

Dua jalur rekaman, urutan coba:

1. **Gerak nyata via CDP mentah (coba dulu, spike maks 20 menit)**:
   jalankan Chromium headless dengan `--remote-debugging-port`,
   kendalikan dari Node bawaan (fetch ke `/json`, WebSocket CDP):
   `Page.navigate`, tunggu verdict via `Runtime.evaluate` polling teks,
   `Page.startScreencast` (jpeg, tiap frame) sambil
   `Runtime.evaluate` scroll halus / `Input.dispatchMouseEvent`.
   Frame screencast dirangkai ffmpeg jadi klip shot. Ini rekaman
   gerak sungguhan tanpa install apa pun. Belum terbukti di VM ini —
   spike membuktikan atau gugur dalam 20 menit, jangan habiskan
   jendela freeze untuk ini.
2. **Fallback terbukti: screenshot berurutan + zoompan.** Ambil
   screenshot 1280×720 (dan varian scroll-offset via
   `--window-size=1280,1600` lalu crop, atau anchor `#` halaman)
   dengan perintah yang sudah terbukti:
   `chrome --headless=new --no-sandbox --disable-gpu --hide-scrollbars
   --window-size=1280,720 --virtual-time-budget=8000
   --screenshot=shot.png <url>`
   (`--virtual-time-budget` memberi waktu fetch RPC verdict selesai;
   naikkan bila verdict belum tampil, dan verifikasi PNG berisi
   verdict sebelum lanjut). Gerak dibuat ffmpeg `zoompan` sangat
   pelan (zoom 1,00→1,08) + xfade antar-shot — persis pola
   `live_scene()` lama, hanya lebih banyak shot dan lebih lama.
   Jujur di banner: "recorded from …" tetap benar untuk tangkapan
   halaman live; jangan tulis "screen recording" bila ini stills.

Terminal penolakan: rekam sebagai teks terminal yang dirender PIL
dari output asli perintah (tempel verbatim, font mono, zoom ke baris
penolakan) atau screenshot terminal headless — output harus asli,
tidak dikarang, password tidak pernah tampil (simulate tidak
membutuhkan broadcast; bila gnokey meminta password key buangan,
prompt-nya jangan direkam).

## 4. Langkah edit/render ffmpeg persis

Adaptasi `make_video.py` (perubahan di §6, belum diedit). Render:

1. Frame ilustrasi + frame live ber-banner+caption dihasilkan PIL
   1280×720 ke `video/frames-mainnet/` (folder baru).
2. Tiap shot jadi klip: still → `zoompan` pelan; screencast →
   rangkaian frame `ffmpeg -framerate 12 -i f%04d.jpg`.
3. Rangkai xfade 0,5 dtk antar-klip, fps=30, format yuv420p —
   pola filter_complex yang sudah ada di `make_video.py:main()`.
4. Audio: pad sintetis yang sama (`make_pad`), volume rendah;
   tidak ada TTS/voiceover (caption yang bercerita).
5. Encode persis seperti sekarang:
   `ffmpeg -y -i ... -c:v libx264 -preset veryfast -crf 20 -c:a aac -b:a 96k -shortest jejakpanen-demo.mp4`
   ke file sementara dulu (`video/jejakpanen-demo-mainnet.mp4`),
   QC §5, baru ganti file tayang di URL yang sama + push.
6. Verifikasi publik: `curl -sI` URL video = HTTP 200,
   `content-type: video/mp4`; putar/unduh cek durasi. Simpan salinan
   video lama sampai cek publik hijau.

## 5. QC video (sebelum mengganti yang tayang)

- [ ] `ffprobe`: durasi 110–114 dtk (keras ≤120), 1280×720, h264+aac.
- [ ] Putar penuh sekali tanpa jeda: 3 detik pertama jelas ini apa;
      verdict terbaca besar di detik 3–13; satu aksi utama (cek
      sendiri) jelas di penutup.
- [ ] Caption tidak menutup verdict, label DEMO, pesan penolakan,
      atau URL — caption bar bawah 118px seperti sekarang, shot live
      di-crop di atasnya (pola `live_scene`).
- [ ] URL frontend + path realm terbaca utuh di penutup (≥28px,
      kontras cream di gelap ≥4,5:1); alamat panjang tidak overflow —
      path ditampilkan terpotong tengah `g1guny…/jejakpanen` hanya di
      ilustrasi penutup, URL utuh yang bisa diketik adalah frontend.
- [ ] Mobile crop aman: cek frame kunci di crop tengah 9:16 dan
      lebar 390px — verdict, caption, label mainnet tetap terbaca;
      teks penting tidak di 10% tepi kiri/kanan.
- [ ] Kejujuran label: banner LIVE hanya di shot nyata; ilustrasi
      recall berlabel ilustrasi; penolakan berlabel simulasi bila
      opsi A; tidak ada kata "testnet" tersisa di caption/banner;
      tidak ada klaim adopsi/aktor independen.
- [ ] Tidak ada secret, tab pribadi, notifikasi, atau alamat key
      buangan yang bisa disalahbaca sebagai aktor asli.
- [ ] QR penutup = QR mainnet baru, decode round-trip ke frontend
      `?code=GAYO-2026-01` terverifikasi sebelum render final.
- [ ] File lama tersimpan; URL publik HTTP 200 `video/mp4` sesudah
      publish; DoraHacks tidak perlu diubah (URL sama).

## 6. Perubahan yang dibutuhkan di make_video.py (BELUM diedit)

Dicatat saja — frontend agent lain sedang bekerja, hindari konflik;
edit dilakukan saat eksekusi video sesudah live:

1. `CAPTIONS` + `DURATIONS` diganti storyboard §1 (10 shot,
   durasi [3,10,10,15,15,10,15,12,10,12] = 112 sebelum xfade;
   sesuaikan hitungan xfade 0,5 agar final 110–114).
2. `SCENES`: buang scene2 (masalah), scene3 (register), scene6
   (scan QR ilustrasi), scene7 (sudah pensiun); scene1 dipadatkan
   jadi pembuka 3 dtk tanpa chip "Onyx testnet · demo data";
   scene5 (diagram rantai) dipertahankan dengan caption kejujuran
   hash baru; scene8 recall dipertahankan; scene9 penutup diganti
   URL+QR mainnet (buang chip roadmap).
3. `live_scene()` diarahkan ke `video/live-mainnet/*.png` baru
   (frontend-verdict, frontend-timeline, gnoweb-batch, gnoweb-verify,
   rejection, frontend-demo) dengan banner mainnet §1; crop_top
   tiap shot ditentukan dari PNG asli sesudah live, bukan ditebak.
4. Tambah gerak: klip still diberi `zoompan` pelan di filter chain
   (atau input klip screencast CDP bila spike §3 berhasil) —
   `main()` saat ini hanya loop still + xfade.
5. Output sementara `jejakpanen-demo-mainnet.mp4`; file tayang
   diganti hanya sesudah QC §5. `SCRIPT.md` diperbarui mengikuti
   storyboard final pada saat yang sama.

## 7. Risiko terbesar

1. **Verdict frontend mainnet tidak tampil bersih saat rekam**
   (RPC lambat/CORS/error, atau frontend belum final karena agent
   lain masih kerja) — shot pembuka bergantung padanya. Mitigasi:
   rekam sesudah PM/frontend menyatakan mainnet-first terverifikasi;
   `--virtual-time-budget` besar + verifikasi PNG; gnoweb shot bisa
   direkam duluan sambil menunggu frontend.
2. **Spike CDP gagal** dan gerak nyata tidak tersedia — mitigasi
   fallback stills+zoompan yang sudah terbukti; batasi spike 20 menit.
3. **Kode demo mainnet / label team-exercise berubah** dari asumsi
   (SeedDemo PM) — caption shot demo dan penutup dikunci hanya
   sesudah konfirmasi PM, jangan render final dari tebakan.
4. Waktu: render+QC ±1 jam sesudah shot lengkap; freeze 17 Des
   18.00 WIB — shot harus lengkap paling lambat 17 Des siang agar
   spare revisi tetap ada.
