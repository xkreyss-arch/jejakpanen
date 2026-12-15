# JejakPanen — QC Report (QC-1, Divisi QC independen)

Target submit: 16 Des 2026 07.00 WIB. Gerbang QC: **nol defect Critical/High terbuka**.
Standar technical >= 30/40 (target kerja 32-34) — laporan ini adalah bukti penopang skor itu:
setiap klaim keamanan di README/submission harus bisa ditunjuk ke baris kode + test yang hijau di sini.

Aturan loop revisi (Naufal, 15 Des 08:12 WIB): temuan -> PM tugaskan pemilik + batas waktu ->
perbaikan -> QC uji ulang dari bukti baru -> ulangi selama jadwal muat. Vonis tanpa bukti
reproduksi mentah tidak sah, dua arah (GO maupun NO-GO). Setiap defect di laporan ini wajib
memuat: severity, bukti reproduksi (perintah + output mentah), akar masalah, pemilik perbaikan,
dan hasil uji ulang. Eskalasi ke Naufal hanya blocker khusus dia (hCaptcha, keputusan uang).

## Status & vonis

| Putaran | Waktu (WIB) | Objek yang diperiksa | Vonis QC |
|---|---|---|---|
| R0 — test plan adversarial + audit spesifikasi | 15 Des ~08:15 | INTERFACE.md v1 (kode realm belum ada saat putaran ini ditulis) | **NO-GO sementara** — belum ada kode untuk diverifikasi; 2 defect level-spesifikasi (QC-SPEC-1, QC-SPEC-2) harus diputus PM sebelum hash format membeku di deploy |
| R1 — review kode + probe eksploitasi | 15 Des ~08:21 | jejakpanen.gno 922 baris sha256 `33c9023f…8392`, jejakpanen_test.gno sha256 `8f3e67b5…0429` | **QC GO** untuk gerbang Critical/High: **0 Critical, 0 High** ditemukan. 5 Medium + 4 Low terbuka masuk loop revisi spare (bukan scope baru). Syarat deploy: smoke `Deployer()` pasca-deploy (QC-M5) — bila kosong, vonis deployment itu berbalik NO-GO |
| R2 — verifikasi perbaikan | 15 Des ~08:25 | jejakpanen.gno 1006 baris sha256 `f8100765…b888`, test sha256 `3cd9b0cc…eb8` | **QC GO** gerbang Critical/High: **0 Critical, 0 High**. QC-M1/M2/M3 + QC-L1 **tertutup terbukti**; QC-M4/M5 terbuka prosedural (gerbang deploy); QC-L2/L3 terbuka Low, QC-L4 tertutup di README, temuan baru QC-L5/L6 Low. Syarat deploy tetap: smoke `Deployer()` (QC-M5) + SeedDemo segera (QC-M4) |

Vonis R1 berdasarkan bukti yang dijalankan QC sendiri (di bawah), bukan klaim builder.
Jadwal revisi Naufal: spare hanya untuk revisi temuan; defect Medium di bawah ditargetkan
SPARE1/CP1 atau build r2, QC uji ulang di R2 sebelum deploy 15.00.

## Definisi severity

- **Critical** — sejarah bisa diubah/dipalsukan, atestasi oleh bukan aktor tahap, demo menyamar
  sebagai batch asli (atau sebaliknya), dana pengguna bisa terjebak/hilang, realm bisa diambil alih
  (SeedDemo oleh bukan deployer). Satu Critical terbuka = NO-GO mutlak.
- **High** — urutan tahap bisa dilompati/diulang, recall bisa dibatalkan/ditimpa, batch duplikat
  menimpa batch lama, hash-chain tidak mendeteksi tamper field yang diklaim terikat, markdown
  injection yang bisa memalsukan status VERIFIED/DEMO di Render, DoS murah yang membekukan realm
  untuk pengguna sah. Satu High terbuka = NO-GO.
- **Medium** — validasi longgar yang menggerus makna provenance (tanggal mustahil, field kosong,
  aktor = alamat realm yang membekukan batch), format machine-readable ambigu, cap global yang
  bisa di-spam, status semantik menyesatkan (VerifyChain true dibaca "terverifikasi").
- **Low** — pesan panic tidak bersih (index out of range), urutan list tidak deterministik,
  homograph/RTL spoofing nama, kebocoran info minor, inkonsistensi label.

## Temuan level-spesifikasi (R0, sebelum kode — paling murah diperbaiki sekarang)

### QC-SPEC-1 (Medium, berpotensi High bila README mengklaim lebih) — Genesis hash tidak mengikat metadata batch
INTERFACE.md: genesis = sha256(code|organizer|docHash|createdAt). Field Name, Region, Variety,
HarvestDate, WeightKg, dan keempat Actors **tidak** terikat hash mana pun; attestation hash juga
tidak mengikatnya. Klaim interface "Any tampered field changes recomputed hash" karenanya **salah**
untuk field-field itu. Di on-chain memang tidak ada fungsi edit, jadi ini bukan lubang eksploitasi
langsung — tetapi (a) klaim tamper-evidence produk jadi berlebihan di mata juri technical, dan
(b) bukti off-chain (QR/verifikasi pihak ketiga yang hanya memegang head hash) tidak membuktikan
berat/varietas/aktor. Recall (reason+timestamp) juga tidak terikat rantai.
**Rekomendasi (sebelum deploy, gratis sekarang, mustahil sesudahnya):** genesis mengikat semua
field batch + 4 aktor; recall dicatat sebagai entri hash lanjutan atau minimal RecallHash.
Pemilik: PM putuskan, CORE-BUILDER implementasi. Bila PM menolak, README wajib menurunkan klaim
menjadi persis field yang terikat — QC akan memeriksa kesesuaian klaim itu di R1/R2.

### QC-SPEC-2 (Medium) — Preimage hash ambigu karena delimiter `|` pada field bebas
Location dan Note adalah teks bebas yang boleh mengandung `|`. Pasangan (location="A|B", note="C")
dan (location="A", note="B|C") menghasilkan preimage attestation yang identik -> hash sama untuk
isi berbeda. Sekali lagi bukan eksploitasi on-chain (data tersimpan tidak bisa diubah), tapi
melemahkan sifat bukti hash dan mudah ditemukan juri technical. **Rekomendasi:** encoding
length-prefixed untuk setiap field bebas (mis. `len:value`) di genesis maupun attestation.
Sekalian putuskan bersama QC-SPEC-1 sebagai satu perubahan format hash.

### QC-SPEC-3 (Low) — Status batch sebelum atestasi pertama tidak terdefinisi
Interface mendefinisikan status *setelah* tahap 0..3, tapi tidak untuk NextStage=0 (baru dibuat,
belum diatestasi petani): apakah `registered` atau status tersendiri (mis. `awaiting_farmer`)?
Builder akan menebak; Render/GetBatch harus konsisten. PM tetapkan satu string; QC uji persis itu.
Hal sama untuk custody holder saat recalled dan saat NextStage=0 (interface: aktor tahap berikut —
berarti petani; tegaskan).

### QC-SPEC-4 (Medium, keputusan produk) — Cap global 500 = vektor spam-brick; SeedDemo bisa kehabisan slot
Siapa pun boleh CreateBatch; 500 batch sampah (biaya hanya gas/storage) membekukan realm selamanya
(tidak ada hapus), dan bila itu terjadi sebelum SeedDemo, demo tidak pernah bisa dibuat
(498 batch + SeedDemo 3 batch juga melampaui cap — perilaku parsialnya tidak terdefinisi).
Mitigasi murah: (a) SeedDemo dijalankan deployer segera setelah deploy (prosedur ops, dicatat QA),
(b) reservasi slot: batch non-demo dibatasi 497 sampai demo ter-seed, (c) cap per-organizer
(mis. 50) untuk menaikkan biaya spam. Minimal (a)+(b). QC uji perilaku di batas 497/498/500.

### QC-SPEC-5 (Low) — GetBatch/GetTimeline pipe-delimited ambigu
Name/Location/Note boleh mengandung `|` dan newline; output pipe-delimited jadi tidak bisa
di-parse mesin secara andal (field injection ke konsumen hilir). Putuskan: tolak `|` + karakter
kontrol di semua field teks bebas saat input (paling sederhana, sekaligus menutup sebagian
markdown injection), atau escape di getter. QC lebih suka penolakan di input untuk `|`/kontrol,
escape markdown tetap wajib di Render.

Catatan kepercayaan (bukan defect, wajib jujur di README): organizer menunjuk aktor tanpa
persetujuan aktor dan bisa menguasai keempat kunci aktor sendiri; code bersifat first-come
(squatting code koperasi sah oleh penyerang mungkin). Mitigasi produk: Render/verify menampilkan
alamat organizer + aktor **lengkap** (bukan hanya terpotong) agar verifikator membandingkan dengan
alamat resmi koperasi. QC memeriksa ini di R1.

## Test plan adversarial (R1 — dijalankan QC sendiri, bukan dikutip dari builder)

Metode: (1) review baris demi baris realm/jejakpanen.gno terhadap checklist statis di bawah;
(2) jalankan test builder apa adanya, catat output mentah; (3) probe eksploitasi QC di salinan
/tmp realm + file test tambahan (tidak menyentuh build tim), termasuk tamper state langsung
karena test se-package bisa mengakses state tak-terekspor; (4) setiap kegagalan probe = defect
dengan reproduksi minimal. Simulasi caller di Gno test: helper wajib mengambil `cur realm`,
memanggil testing.SetRealm/SetOriginCaller langsung di frame yang sama lalu cross(cur) di helper
itu juga (override bersifat frame-scoped; helper berlapis kehilangan override — jebakan yang bisa
membuat test otorisasi hijau palsu, QC waspadai di test builder).

### A. Otorisasi & identitas caller
| ID | Serangan / kasus | Hasil yang wajib |
|---|---|---|
| QC-AUTH-1 | Attest oleh alamat acak bukan aktor tahap berjalan | panic, state utuh (NextStage/head/attestations tak berubah) |
| QC-AUTH-2 | Attest oleh aktor tahap lain (roaster saat giliran petani = lompat; petani mengulang setelah tahap 0) | panic dua-duanya |
| QC-AUTH-3 | Cross-realm: realm lain memanggil Attest/CreateBatch/Recall/SeedDemo, termasuk bila alamat realm pemanggil = aktor/organizer/deployer yang sah | panic — IsUserCall() wajib di **setiap** mutator; IsUser() tidak cukup (ephemeral realm `maketx run` lolos IsUser) |
| QC-AUTH-4 | Caller palsu via parameter: tidak ada parameter alamat caller/organizer/actor-di-atestasi yang dipercaya; identitas hanya cur.Previous().Address(); grep unsafe.OriginCaller tidak dipakai untuk otorisasi | tidak ditemukan jalur parameter |
| QC-AUTH-5 | Recall oleh bukan organizer; oleh organizer batch lain; oleh aktor tahap | panic |
| QC-AUTH-6 | SeedDemo oleh bukan deployer (termasuk organizer batch asli pertama) | panic |
| QC-AUTH-7 | Deployer ditangkap di init(cur realm) dari Previous, bukan hardcode alamat, bukan OriginCaller; deployer tak pernah nol yang membuat SeedDemo terbuka | review kode + test caller=deployer lolos, selainnya panic |
| QC-AUTH-8 | Permukaan ekspor: grep `^func [A-Z]`, `^var [A-Z]`, tipe ekspor yang dikembalikan — tidak ada mutator/helper ekspor di luar interface (mis. Reset/SetDeployer/createBatch publik), tidak ada getter mengembalikan pointer/slice state internal yang bisa dimutasi realm lain | hanya fungsi interface yang ekspor; getter mengembalikan string/bool/int |

### B. Urutan tahap & siklus hidup
| ID | Kasus | Hasil yang wajib |
|---|---|---|
| QC-STAGE-1 | Happy path 0->1->2->3: status berurutan persis interface di tiap langkah, custody holder benar, head hash berubah tiap atestasi, VerifyChain true di tiap titik | sesuai |
| QC-STAGE-2 | Attest setelah verified (NextStage=4) | panic bersih (bukan index-out-of-range Actors[4] — cek batas sebelum akses), state utuh |
| QC-STAGE-3 | Attest code tak dikenal; code kosong; code lowercase dari batch yang ada | panic bersih, tidak membuat batch implisit |
| QC-STAGE-4 | Attest gagal di tengah validasi (docHash invalid dll) setelah sebagian mutasi | tidak ada mutasi parsial: NextStage, jumlah atestasi, head hash identik sebelum/sesudah (uji eksplisit, jangan asumsi rollback) |
| QC-STAGE-5 | CreateBatch duplikat code persis; duplikat setelah batch asal recalled; duplikat setelah verified | panic, batch asal tidak tertimpa (cek duplikat sebelum insert) |
| QC-STAGE-6 | Code prefix DEMO- oleh pengguna biasa: "DEMO-X1", "DEMO-" saja, varian yang lolos charset | panic semua; code "DEMO" tanpa hyphen dan "XDEMO-1" — perilaku sesuai keputusan PM, konsisten |
| QC-STAGE-7 | Recall: dua kali (alasan kedua menimpa?), setelah verified, sebelum atestasi pertama, code tak dikenal | recall pertama permanen; kedua panic; alasan/timestamp pertama tidak berubah; recall setelah verified sesuai keputusan (QC: izinkan — keamanan pangan), sejarah tetap terbaca |
| QC-STAGE-8 | Attest setelah recall di setiap tahap; CreateBatch code sama setelah recall | panic; panic (QC-STAGE-5) |
| QC-STAGE-9 | SeedDemo: panggilan kedua; setelah demo di-recall lalu SeedDemo lagi; saat batch count 497/498/500; demo tidak bisa diatestasi aktor demo-nya untuk mengubah timeline | idempoten persis: tidak ada duplikat, tidak ada penulisan ulang timeline, tidak ada kebangkitan batch recalled; perilaku cap sesuai QC-SPEC-4 |
| QC-STAGE-10 | Batch demo: label DEMO di Render home + batch + verify, flag demo terlihat di GetBatch, timeline lengkap 4 tahap, VerifyChain true, aktor demo distinct non-nol dan alamat bech32 valid bentuknya | semua label hadir; tidak ada jalur batch asli memperoleh Demo=true |

### C. Hash-chain & integritas
| ID | Kasus | Hasil yang wajib |
|---|---|---|
| QC-HASH-1 | Tamper langsung state (probe se-package): ubah Note/Location/DocHash/Actor/Stage/Timestamp/Height satu atestasi | VerifyChain false untuk tiap field |
| QC-HASH-2 | Tamper PrevHash, Hash, HeadHash; hapus atestasi tengah; tukar urutan dua atestasi; potong atestasi terakhir; tambah atestasi kelima palsu | VerifyChain false semua |
| QC-HASH-3 | Tamper genesis inputs: DocHash batch, Organizer, CreatedAt; dan (bila QC-SPEC-1 diterima) Name/WeightKg/Actors | VerifyChain false |
| QC-HASH-4 | VerifyChain code tak dikenal / kosong | false (bukan panic) — halaman verify untuk code salah tidak boleh 500 |
| QC-HASH-5 | Encoding preimage: stage & timestamp desimal via strconv (bukan string(int) rune bug), alamat string penuh, hex lowercase 64; hitung ulang satu hash di luar realm (sha256sum/python) dari field GetTimeline dan cocokkan | cocok byte-per-byte dengan rumus interface (atau rumus revisi QC-SPEC-1/2) |
| QC-HASH-6 | Ambiguitas delimiter QC-SPEC-2: dua atestasi berbeda isi dengan preimage sama | setelah fix: hash berbeda; sebelum fix: tercatat sebagai defect terbuka |
| QC-HASH-7 | Semantik: VerifyChain true pada batch 0 atestasi tidak ditampilkan sebagai "VERIFIED" di Render; label verified hanya NextStage=4 + rantai valid + tidak recalled; banner recall mengalahkan label verified | wording Render diperiksa string-nya |

### D. Batas input (semua field, dua sisi batas)
| ID | Field | Kasus |
|---|---|---|
| QC-IN-1 | code | len 3/4/24/25; lowercase; underscore/spasi/titik/slash; "----"; "-ABC"; "ABC-"; unicode; kosong |
| QC-IN-2 | name/region/variety | len 80/81, 60/61, 60/61 (byte vs rune: string multibyte tepat di batas); kosong; hanya spasi |
| QC-IN-3 | location/note | len 80/81, 280/281; kosong (location wajib isi? note boleh kosong — sesuai keputusan); hanya spasi |
| QC-IN-4 | recall reason | kosong, hanya spasi, 280/281 |
| QC-IN-5 | docHash (batch + atestasi) | 63/64/65 char; uppercase hex; non-hex 'g'..'z'; prefix 0x; kosong |
| QC-IN-6 | harvestDate | "2026-13-01", "2026-02-31", "2025-02-29" vs "2024-02-29", "0000-00-00", "9999-99-99", format "15-12-2026", "2026/12/15", tanpa zero-pad "2026-1-5", tanggal masa depan jauh — minimal kalender valid ditegakkan, bukan hanya bentuk |
| QC-IN-7 | weightKg | 0, -1, 1, 100000, 100001, nilai ekstrem int64 |
| QC-IN-8 | actors | satu nol ("" dan alamat nol bech32 g1qqq...), tiap pasangan duplikat (6 pasangan), aktor = organizer (keputusan: izinkan satu tahap?), aktor = alamat realm sendiri (membekukan batch — tolak), alamat bentuk invalid (prefix salah, panjang salah) |
| QC-IN-9 | teks bebas | karakter kontrol \x00-\x1f, newline/CR, `\|`, backtick, unicode RTL-override/zero-width — ditolak di input atau di-escape tuntas di semua output (QC-SPEC-5) |
| QC-IN-10 | cap batch | batch ke-500 lolos, ke-501 panic; cap dicek sebelum insert; SeedDemo di dekat cap (QC-STAGE-9) |

### E. Render & injection
| ID | Kasus | Hasil yang wajib |
|---|---|---|
| QC-REN-1 | Name/note/location/reason berisi: `# VERIFIED`, `**bold**`, `[klik](javascript:...)`, `![img](url)`, `<script>`, tabel `\| --- \|`, backtick/code fence, newline + heading palsu, `---` | semua tampil literal ter-escape; tidak ada heading/link/gambar/tabel yang terbentuk; tidak ada label status palsu yang bisa disuntik |
| QC-REN-2 | Path Render: "", "batch/<ada>", "batch/<tak ada>", "verify/<tak ada>", "batch/", "batch/CODE/extra", "BATCH/CODE", path sangat panjang, path berisi markdown/HTML yang di-reflect | halaman not-found yang bersih (bukan panic/500), input path tidak di-reflect mentah |
| QC-REN-3 | Render home saat 0, 3 (demo), dan mendekati 500 batch | daftar ter-cap sesuai interface (angka cap eksplisit), ukuran output & gas wajar, urutan deterministik (bukan urutan iterasi map) |
| QC-REN-4 | GetBatch/GetTimeline/ListCodes/BatchCount pada batch tak dikenal & realm kosong | hasil kosong/false yang terdefinisi, bukan panic; field demo/recalled/status/nextStage hadir di GetBatch |
| QC-REN-5 | Alamat organizer/aktor tampil lengkap di batch+verify (mitigasi squatting, lihat catatan kepercayaan) | alamat penuh ada di output |

### F. Koin, gas, storage, DoS
| ID | Kasus | Hasil yang wajib |
|---|---|---|
| QC-COIN-1 | Koin terlampir (-send) ke CreateBatch, Attest, Recall, SeedDemo masing-masing; denom selain ugnot; jumlah 0 | panic sebelum mutasi state untuk jumlah >0 denom apa pun (cek OriginSend.IsZero, bukan hanya ugnot); tanpa koin lolos. Urutan guard: IsUserCall dulu, baru baca OriginSend (envelope hanya tepercaya pada direct user call) |
| QC-COIN-2 | Koin dikirim langsung ke alamat realm via bank send | tercatat sebagai keterbatasan inheren (tidak ada jalur tarik) di README; bukan defect kode |
| QC-DOS-1 | Spam CreateBatch sampai cap oleh satu alamat (QC-SPEC-4) | perilaku sesuai mitigasi yang diputus PM; minimal terdokumentasi |
| QC-DOS-2 | Render/ListCodes/VerifyChain pada state maksimum (500 batch) | tidak ada loop tak terbatas; VerifyChain O(4); render ter-cap |
| QC-DOS-3 | Storage per batch maksimum (semua field di cap) x 500 | estimasi ukuran tercatat; tidak ada slice/map yang tumbuh tanpa batas selain batches (attestations <=4 by construction, dibuktikan QC-STAGE-2) |
| QC-DOS-4 | Tidak ada panggilan eksternal/banker/callback di mutator (reentrancy permukaan nol) | grep bersih; state ditulis sebelum/ tanpa interaksi eksternal |

### G. Checklist statis review baris demi baris (R1)
- [ ] Setiap mutator: guard IsUserCall -> guard koin -> validasi -> mutasi, urutan konsisten.
- [ ] Tidak ada `std` package (interface melarang); import hanya yang perlu; tidak ada OriginCaller untuk otorisasi.
- [ ] Semua state tak-terekspor; tidak ada referensi internal yang bocor (QC-AUTH-8).
- [ ] Cek duplikat/cap/batas tahap sebelum insert/akses indeks; tidak ada jalur panic index/slice.
- [ ] Konversi int->string untuk hash via strconv; hex lowercase; rumus hash persis keputusan akhir QC-SPEC-1/2.
- [ ] Escape markdown satu fungsi terpusat dipakai semua field pengguna di semua halaman Render (tidak ada field yang lupa: name, region, variety, location, note, recallReason, code di path).
- [ ] Waktu/height dari runtime chain (bukan parameter pengguna); timestamp atestasi monoton masuk akal.
- [ ] `gno fmt` bersih, `gno lint` bersih, `gno test` hijau — output mentah ditempel di laporan R1.
- [ ] Test builder benar-benar menguji penolakan (assert panic + state utuh), bukan hanya happy path; helper caller tidak hijau-palsu (frame-scoped override).

## Log defect & loop revisi

| ID | Severity | Ringkasan | Bukti reproduksi | Akar masalah | Pemilik + batas | Perbaikan | Uji ulang QC | Status |
|---|---|---|---|---|---|---|---|---|
| QC-SPEC-1 -> QC-M1 | Medium | Genesis hash tak mengikat metadata+aktor; klaim interface berlebihan | R0 baca interface; R1 probe tamper 9 field VerifyChain=true | Desain format hash v1 + wording | PM putus + CORE-FIX | Genesis ikat semua field batch+4 aktor; wording kode/verify/README jujur soal 3 item tak terikat | R2 probe tamper genesis semua false + recompute python cocok | **Tertutup R2** |
| QC-SPEC-2 | Medium | Preimage ambigu delimiter `\|` di location/note | R0 contoh pasangan; R1 probe pipe/bidi ditolak di input | Encoding tanpa length-prefix | CORE-BUILDER | `\|`+kontrol+bidi ditolak requireClean | Probe R1 panic pesan benar | **Tertutup R1** |
| QC-SPEC-3 | Low | Status NextStage=0 tak terdefinisi | INTERFACE.md bagian stages | Spesifikasi belum lengkap | CORE-BUILDER | status `awaiting_farmer` | Probe R1 status0 benar | **Tertutup R1** |
| QC-SPEC-4 -> QC-M4 | Medium | Cap 500 spam-brick + SeedDemo kehabisan slot | R0 analisis; R1/R2 probe cap 498/500/501 | Cap global tanpa reservasi (grep 497: tidak ada di kode) | PM + OPS seed segera | Prosedur deploy: SeedDemo segera pasca-deploy sebelum pengumuman | R2 regresi cap PASS, seed@498 panic bersih tanpa parsial | Terbuka (prosedural) |
| QC-SPEC-5 | Low | Pipe-delimited getter ambigu oleh `\|`/newline di field bebas | Analisis interface (R0) | Format output vs charset input tak selaras | CORE-BUILDER | Penolakan `\|`/kontrol di input | Probe R1 | **Tertutup R1** |

| QC-M2 | Medium | Aktor nol-bech32 + alamat realm diterima, batch beku | Probe R1 panic=false x2 | Shape-check bukan validasi alamat | CORE-FIX | IsValid() + tolak zero + tolak alamat realm (cur.Address()) | R2: 5 alamat buruk x 4 posisi = 20 panic pesan benar, 0 batch bocor | **Tertutup R2** |
| QC-M3 | Medium | Harvest masa depan 2099 diterima | Probe R1 panic=false | Validasi kalender tanpa batas atas relatif | CORE-FIX | Tolak > chain-today UTC+1 hari | R2 chain 2026-12-15: 15/16 diterima, 17/2027/2099 panic | **Tertutup R2** |
| QC-M5 | Medium | Capture deployer init belum terbukti on-chain | Deployer()="" di test R1+R2 | Test VM tanpa deployer | OPS/QA smoke pasca-deploy | Query Deployer() wajib = deployer sebelum SeedDemo/pengumuman | Belum bisa diuji sebelum deploy | Terbuka (gerbang deploy) |
| QC-L1 | Low | Guard stage renderVerify/GetTimeline | Review R1 | Indeks tanpa guard | CORE-FIX | stageNameSafe + designatedActorSafe | R2 stage 99/-1/4: timeline/verify/batch/home panic=false, MISMATCH+unknown | **Tertutup R2** |
| QC-L2 | Low | GetBatch/GetTimeline panic code tak dikenal | Probe R2 panic=true x2 | Getter mustBatch vs VerifyChain/Render ramah | CORE-BUILDER/SUB-WRITER | Terdokumentasi di komentar kode; README belum menyebut | R2 terkonfirmasi masih panic | Terbuka Low |
| QC-L3 | Low | Custody batch recalled = aktor tahap berikut | Probe R1/R2 custody=farmer saat recalled | custodyOf abaikan Recalled | CORE-BUILDER | — | R2 terkonfirmasi (status recalled, custody farmer) | Terbuka Low |
| QC-L4 | Low | Model kepercayaan organizer/aktor + squatting code | Review R1 | Desain | SUB-WRITER | README 'Trust model, stated plainly' + alamat lengkap di Render | R2 baca README sha b9f0e775 + probe organizer-as-actor diterima | **Tertutup R2** (dokumentasi) |
| QC-L5 (baru R2) | Low | NextStage=-1 tamper: GetBatch/renderBatch panic via custodyOf Actors[-1]; statusOf default 'verified' | Probe R2 nextStage=-1 panic=true x2, VerifyChain=false | Guard L1 belum mencakup NextStage negatif | CORE-BUILDER (spare opsional) | custodyOf/statusOf guard rentang | Hanya terjangkau tamper state, mutator tak bisa menulisnya | Terbuka Low |
| QC-L6 (baru R2) | Low | INTERFACE.md:51 'Any tampered field changes recomputed hash' masih berlebihan (recall/demo/height tak terikat) | Baca INTERFACE R2; kode/verify/README sudah jujur | Wording interface tertinggal revisi M1 | PM | Samakan wording interface dengan README honest-limits | — | Terbuka Low |

Detail bukti per defect ada di bagian Hasil R1 di bawah.
Tidak ada defect yang ditutup berdasarkan klaim builder — hanya setelah QC menjalankan ulang
probe yang sama terhadap kode hasil perbaikan dan menempel output barunya di sini.

## Hasil R1 (15 Des ~08:21 WIB) — bukti mentah

Objek: `realm/jejakpanen.gno` 922 baris, sha256 `33c9023fb41e9b5079eafb61f8756846507f99383d59db457cae6bfea4ad8392`.
Metode: review baris demi baris; `gno fmt -diff .` exit 0; `gno lint .` exit 0; test CORE-TEST
dijalankan QC: **16/16 PASS** (`ok . 3.65s`); probe adversarial QC 13 test di salinan /tmp realm
(sumber: `docs/qc-probes_test.gno.txt`, ekstensi .txt agar tidak masuk build): **13/13 PASS**
(`ok . 6.57s`). Setiap assert-panic probe mencatat pesan panic mentah dan gagal bila panic terjadi
karena alasan harness yang salah ("direct user calls only" di luar kasus cross-realm) — jebakan
frame SetRealm-di-dalam-closure-revive ditemukan dan diperbaiki di harness QC sendiri sebelum
vonis; harness CORE-TEST diperiksa dan benar (SetRealm inline di body test).

Yang terbukti aman (pesan panic mentah sesuai penyebabnya, state utuh sesudah gagal):
otorisasi aktor per tahap (lompat/ulang/orang asing/organizer), cross-realm ke 4 mutator,
koin terlampir ugnot + denom lain ke 4 mutator, duplikat code (termasuk setelah recall),
prefix DEMO- ditolak, charset/panjang code, semua batas input dua sisi (nama/region/variety/
location/note/reason/docHash/weight/tanggal kalender termasuk leap year), aktor duplikat 3
pasangan + kosong + bentuk alamat rusak, recall hanya organizer + irreversibel + alasan wajib +
attest-setelah-recall ditolak + recall-setelah-verified bekerja, SeedDemo hanya deployer +
idempoten + label DEMO di home/batch/verify/GetBatch + reseed tidak menghidupkan demo recalled,
cap 500 (501 ditolak; SeedDemo di 498 ditolak bersih tanpa parsial; home render ter-cap 50 baris,
6.998 byte pada 500 batch), markdown injection (link javascript:, script, heading, fence ```)
ter-escape di home/batch/verify, bidi/zero-width ditolak di input, path Render rusak = not-found
bersih, VerifyChain code tak dikenal = false.

Hash-chain: tamper 13 field terikat (note/location/docHash/actor/stage/timestamp/prevHash/hash/
headHash/docHash-batch/organizer/createdAt/nextStage) + reorder + truncate + append palsu
**semuanya terdeteksi** (VerifyChain=false, pulih setelah restore). Hitung ulang eksternal cocok
byte-per-byte: genesis preimage QC-X01 -> python sha256 `1b7f8ec1…ab5` = hash realm; attestation
preimage -> `de906c27…044` = hash realm.

### Defect R1

**QC-M1 (Medium) — Field tak terikat hash + dua klaim palsu di permukaan produk.**
Probe tamper state: ubah name/region/weightKg/harvestDate/aktor-roaster-belum-atestasi/height/
createdHeight/demo-flag/recalled+reason -> `VerifyChain=true` untuk semuanya (output mentah
`QC-OBSERVE unbound-tamper … VerifyChain=true` x9). Itu QC-SPEC-1 yang terkonfirmasi empiris.
DESIGN.md sudah jujur soal batas ini, tetapi komentar package baris 12 ("Rewriting any recorded
field breaks the chain") dan halaman verify ("No recorded field has been altered since it was
attested") mengklaim sebaliknya — juri technical yang membaca kode akan menemukan kontradiksinya.
Akar: rumus genesis interface v1 + wording yang tidak mengikuti DESIGN.md.
Perbaikan (pilih satu, PM putuskan; QC sarankan yang pertama selagi belum deploy):
(a) ikat semua field batch + 4 aktor ke genesis preimage (aman dari ambiguitas karena `|`
ditolak di input), sekalian height ke attestation dan hash recall — perubahan interface via PM,
builder + CORE-TEST menyesuaikan rumus; atau (b) perbaiki wording di komentar package, halaman
verify, dan README menjadi persis field yang terikat. Pemilik: PM + CORE-BUILDER, target SPARE1/build r2.

**QC-M2 (Medium) — Aktor alamat-nol bech32 dan alamat realm sendiri diterima -> batch beku.**
Probe: `future/zero/realm` — aktor `g1qqq…` (40 char) `panic=false`, aktor = alamat package realm
sendiri `panic=false`; batch tercipta tapi tahap itu tidak akan pernah bisa diatestasi (tidak ada
kunci; realm tidak bisa user-call), code tersandera permanen. `validateAddressShape` hanya cek
bentuk, bukan checksum. Akar: shape-check menggantikan validasi alamat.
Perbaikan murah dan terbukti: `address.IsValid()` adalah validasi checksum bech32 — probe QC:
zero=false, typo-checksum=false, malformed=false, valid=true. Wajibkan `IsValid()` untuk 4 aktor
+ tolak alamat realm sendiri (`cur.Address()` diteruskan ke validateActors). Pemilik: CORE-BUILDER.

**QC-M3 (Medium) — Tanggal panen masa depan diterima.** Probe: harvestDate `2099-01-01`
`panic=false`. Provenance yang mengklaim panen masa depan menggerus kredibilitas data.
Perbaikan: tolak harvestDate > hari ini UTC + 1 hari toleransi zona waktu (WIB mendahului UTC).
Pemilik: CORE-BUILDER.

**QC-M4 (Medium, desain) — Cap global 500 bisa di-spam; SeedDemo bisa kehabisan slot**
(QC-SPEC-4, terkonfirmasi perilaku cap-nya benar tapi tidak ada reservasi). Mitigasi wajib
prosedural: OPS menjalankan SeedDemo segera setelah deploy sebelum mengumumkan realm.
Opsional kode: batch non-demo dibatasi 497 selama demo belum ter-seed. Pemilik: PM + OPS (+builder bila opsi kode).

**QC-M5 (Medium, risiko deploy) — Capture deployer di init belum terbukti on-chain.**
Di `gno test`, `Deployer()` = `""` (tidak ada deployer di test VM). Bukti pola ini bekerja
on-chain: dokumentasi interrealm (MsgAddPackage: PreviousRealm = deployer di init) dan realm
Onyx lain memakai `init(cur realm){ owner = cur.Previous().Address() }`. Tetapi bila capture
gagal di deploy nyata, SeedDemo beku permanen dan path realm tidak bisa di-deploy ulang.
Gerbang wajib OPS/QA: query `Deployer()` segera setelah addpkg, harus = alamat deployer,
sebelum SeedDemo dan sebelum pengumuman. Catatan untuk PM: isi SeedDemo konstan dan terlabel,
jadi fallback "deployer kosong -> siapa pun boleh seed sekali" risikonya kecil bila PM mau
mengubah interface; QC tidak memintanya selama smoke test lolos. Pemilik: OPS-LEAD/QA-1.

**Low:** QC-L1 `renderVerify`/`GetTimeline` mengindeks `Actors[a.Stage]`/`stageNames[a.Stage]`
tanpa guard (hanya terjangkau state tamper; panic Render lebih buruk dari vonis MISMATCH —
temuan R2 CORE-LEAD, belum diperbaiki di hash ini). QC-L2 `GetBatch`/`GetTimeline` panic untuk
code tak dikenal sementara VerifyChain/Render ramah — pastikan README konsisten. QC-L3
`custodyOf` batch recalled tetap mengembalikan aktor tahap berikut (GetBatch custody menyesatkan).
QC-L4 kepercayaan: organizer boleh jadi aktor dan menguasai 4 kunci; code first-come bisa
di-squat — Render sudah menampilkan alamat lengkap organizer/aktor (mitigasi terverifikasi),
README wajib menyatakan model kepercayaan ini apa adanya. DocHash boleh dipakai ulang antar
tahap/batch (catatan, bukan defect).

### Status temuan spesifikasi R0 setelah R1
QC-SPEC-2 **tertutup**: `|` + kontrol + bidi ditolak di input, preimage tidak ambigu (probe
name-pipe/note-pipe/bidi panic dengan pesan benar). QC-SPEC-3 **tertutup**: status NextStage=0 =
`awaiting_farmer`, konsisten di statusOf/GetBatch/Render. QC-SPEC-5 **tertutup**: penolakan `|`/
newline di input membuat format pipe-delimited bersih. QC-SPEC-1 -> QC-M1. QC-SPEC-4 -> QC-M4.

## Hasil R2 (15 Des ~08:25 WIB) — verifikasi perbaikan, bukti mentah

Objek: `realm/jejakpanen.gno` 1006 baris sha256
`f81007653192ef34d7a1da0e7ab0aaeb508947c3cfbc80a1c8fe5f91f7ffb888` (persis sha yang
disebut PM), `jejakpanen_test.gno` sha256 `3cd9b0cc…eb8`. Metode sama seperti R1,
tidak percaya klaim CORE-FIX: (1) `gno fmt -diff .` exit 0, `gno lint .` exit 0;
(2) test builder dijalankan QC sendiri: **19 PASS / 0 FAIL** (`ok . 3.09s`);
(3) probe adversarial QC R1 diperbarui (chain time 2026-12-15 12:00 UTC via
`testing.SetContext` di `qcReset`, ekspektasi observe dibalik jadi assert) + 6 test
R2 baru, di salinan /tmp realm saja: **19/19 PASS** (`ok . 4.57s`). Sumber probe:
`docs/qc-probes_test.gno.txt` (721 baris, diperbarui R2). GNOROOT=~/.gno/gno-v1.8.1,
PATH ~/.gno/bin.

Jebakan harness baru yang ditemukan & dihindari QC (catat untuk QA): `cur.Address()`
di dalam test **berubah setelah `testing.SetRealm(...)`** — menangkap alamat realm
setelah staging user menghasilkan alamat user itu (probe pertama QC gagal persis di
sini: "realm-addr-actor: expected panic, got success" karena yang ditangkap alamat
organizer, dan organizer-as-actor memang legal). Alamat realm wajib ditangkap
sebelum SetRealm pertama; sesudah itu probe realm-actor panic dengan pesan benar.
Ini artefak harness test, bukan perilaku on-chain (`cur.Address()` on-chain selalu
alamat realm sendiri).

### QC-M1 — TERTUTUP (dengan koreksi ekspektasi "9 field")
Tamper state genesis-bound kini **semuanya VerifyChain=false** dan pulih setelah
restore: name, region, variety, weightKg, harvestDate, aktor roaster belum-atestasi,
aktor farmer, code (8 assert baru) di atas 13 field terikat R1 yang tetap terdeteksi.
Recompute eksternal cocok byte-per-byte dengan rumus INTERFACE revisi:
genesis preimage `jejakpanen/genesis|QC-R2G1|Kopi QC|Gayo, Aceh|Arabica|2026-10-01|100|<org>|<farmer>|<coop>|<proc>|<roaster>|aaa…|1797336000`
-> python sha256 `447a231e…c42c` = head realm; attestation preimage -> `59b6c8a5…bf0`
= hash realm.
**Koreksi jujur atas ekspektasi brief:** dari 9 field observe R1, yang berbalik false
adalah 5 (name/region/weightKg/harvestDate/aktor). Empat sisanya tetap
`VerifyChain=true` — output mentah R2: `unbound-tamper att-height/createdHeight/
demo-flag/recalled-flag+reason VerifyChain=true`. Itu bukan kegagalan fix: keempatnya
bukan field genesis (overlay recall, label demo, block height) dan kini dinyatakan
terbuka sebagai tidak hash-bound di komentar package, halaman verify, README
"Honest limits", dan DESIGN.md (dicek QC pada README sha `b9f0e775…`, yang berubah
di tengah pemeriksaan R2 oleh DOCS-FIX — vonis memakai versi terbaru itu). Dua klaim
palsu R1 ("Rewriting any recorded field", "No recorded field has been altered")
sudah diganti wording "hash-bound field" + pengecualian eksplisit. Sisa: INTERFACE.md:51
masih berbunyi "Any tampered field changes recomputed hash" -> QC-L6 Low, pemilik PM.

### QC-M2 — TERTUTUP
5 alamat buruk (zero-bech32, typo-checksum, alamat realm `g1hhwdj…` IsValid=true,
malformed, kosong) x 4 posisi aktor = 20/20 panic pesan benar, BatchCount tetap 0.
Contoh mentah: `farmer actor address is the zero address; nobody can attest that
stage`, `…is not a valid g1 bech32 address (checksum check failed)`, `…is this
realm's own address; a realm cannot attest`. SeedDemo tetap lolos (aktor turunan
valid, bukan alamat realm) — regresi probe SeedDemo PASS.

### QC-M3 — TERTUTUP
Chain time distage 2026-12-15 12:00 UTC: harvest 2026-12-15 dan 2026-12-16
(toleransi UTC+1) diterima + VerifyChain true; 2026-12-17, 2027-01-01, 2099-01-01
panic `harvestDate may not be in the future`. Batas dua sisi persis seperti dirancang.

### QC-L1 — TERTUTUP; residual baru QC-L5 (Low)
Stage tamper 99/-1/4: GetTimeline/Render(verify)/Render(batch)/Render(home)
semuanya panic=false, timeline memuat `|unknown|`, verify memuat MISMATCH,
VerifyChain=false, restore pulih. Atestasi ditambah jadi 5 (tamper): reads
panic=false, VerifyChain=false.
Residual sekeluarga (QC-L5, Low, tamper-only): NextStage=-1 membuat GetBatch dan
Render(batch) panic via `custodyOf` mengindeks Actors[-1], dan statusOf jatuh ke
default "verified" (halaman verify tetap MISMATCH, jadi tidak memalsukan vonis).
NextStage=99 aman. Mutator tidak bisa menulis NextStage negatif; perbaikan guard
rentang di custodyOf/statusOf murah bila spare ada, bukan syarat gerbang.

### Regresi penuh (semua probe R1 dijalankan ulang)
Happy path 4 tahap, otorisasi aktor (lompat/ulang/asing/organizer), cross-realm
4 mutator, koin 4 mutator, duplikat+DEMO-reserved+charset code, batas input dua
sisi, recall organizer-only+irreversibel, SeedDemo deployer-only+idempoten+label
DEMO+reseed tidak menghidupkan recalled, cap 500 (501 panic; seed@498 panic bersih
tanpa parsial; home ter-cap 50 baris/7.011 byte), bidi ditolak. Injection: payload
`[klik](javascript:…) **VERIFIED** <script>` di name kini muncul mentah **hanya**
pada baris preimage genesis di dalam code fence halaman verify (perlu untuk
recompute persis), ter-escape di semua tempat lain; fence-breakout diuji dengan
run 6 backtick di name+note -> fence yang dihasilkan 7 backtick (CodeFence
memanjangi melewati run terpanjang), tidak ada heading injection. Catatan: raw
`<script>` di dalam fenced code block bergantung renderer gnoweb meng-escape HTML
di code block (perilaku standar markdown); QC tidak bisa membuktikan renderer
gnoweb dari `gno test` — QA smoke pasca-deploy wajib melihat halaman verify batch
bernama payload bila ingin bukti visual, risiko dinilai Low.

### Status defect lain
- **QC-M4 Terbuka (Medium, prosedural):** tidak ada reservasi slot di kode (grep
  497 kosong); mitigasi tetap prosedur OPS SeedDemo segera setelah deploy sebelum
  pengumuman. Perilaku cap-nya sendiri benar (regresi di atas).
- **QC-M5 Terbuka (Medium, gerbang deploy):** `init deployer=""` di gno test R2,
  sama seperti R1. Smoke `Deployer()` pasca-addpkg wajib = alamat deployer sebelum
  SeedDemo; bila kosong vonis deployment berbalik NO-GO.
- **QC-L2 Terbuka Low:** GetBatch/GetTimeline code tak dikenal panic=true (R2),
  terdokumentasi di komentar kode, README belum menyebutnya.
- **QC-L3 Terbuka Low:** batch recalled status `recalled` tapi custody tetap aktor
  tahap berikut (probe R2 custody=farmer) — label "Custody (next signer)" menyesatkan.
- **QC-L4 Tertutup (dokumentasi):** README "Trust model, stated plainly" menyatakan
  organizer menunjuk aktor tanpa consent, bisa menguasai 4 kunci, code first-come
  bisa di-squat, dan halaman menampilkan alamat lengkap; probe R2 organizer-as-farmer
  memang diterima (sesuai desain yang kini dinyatakan).
- **QC-L6 baru Low:** wording INTERFACE.md:51 (lihat QC-M1).

### Vonis R2
**QC GO untuk gerbang Critical/High: 0 Critical, 0 High terbuka.** QC-M1/M2/M3/L1
tertutup dengan bukti reproduksi QC sendiri; tidak ada defect baru di atas Low.
Terbuka: 2 Medium prosedural/gerbang-deploy (M4 seed-segera, M5 smoke Deployer —
keduanya wajib dieksekusi OPS/QA saat deploy, kegagalan M5 membalikkan vonis
deployment) + 4 Low (L2, L3, L5, L6) masuk loop revisi spare, bukan penahan deploy.
