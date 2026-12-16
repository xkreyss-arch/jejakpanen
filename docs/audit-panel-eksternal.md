# Audit Panel Model Eksternal — posisi kompetitif JejakPanen (15 Des 2026 ~11:08–11:15 WIB)

Bahan netral sama untuk semua (tanpa secret/kontak pribadi): JejakPanen = provenance kopi Indonesia, hash-chain attestation 4 aktor berurutan di realm Gno.land, live testnet GPAS lolos, frontend verifikasi tanpa wallet, video 115 dtk, repo publik, 19/19 test, belum mainnet (menunggu GNOT organizer), batch non-demo team exercise, belum adopsi independen, semua akun aktor dipegang tim. Lapangan: 512 builds, DeFi 31%/Games 25%/DevTools 19%/Social 6%, lawan kuat Bitcoin light client, atomic swaps, AI spending controls, Uhodl. Bobot 40/20/20/20, 16 slot upfront.
Tiap model diminta: (1) nilai per kriteria, (2) peluang top-16 %, (3) 3 perbaikan terbesar sebelum 18 Des 08.00 WIB, (4) alasan terkuat juri menolak. Bansos/Yeta tidak dipakai.

## Probe live hari ini
- Groq `openai/gpt-oss-120b`: HIDUP, ~4 dtk, prompt_tokens 474.
- xKiro `qwen/qwen3.8-max:free`: HIDUP, ~18 dtk, prompt_tokens 555 (sebanding 554 kemarin untuk prompt sejenis — bersih, tanpa suntikan). Prompt netral saja.
- Kilo `nvidia/nemotron-3-ultra-550b-a55b:free`: HIDUP, ~24 dtk, prompt_tokens 477, cost 0.
- Numes `deepseek/deepseek-v4.1-flash:free`: HIDUP tapi berat reasoning — 2 percobaan pertama output kosong (reasoning menghabiskan 1.200 lalu 4.000 token, sempat 429 capacity exhausted di tengah retry). Percobaan ke-3 dengan prompt versi ringkas (isi sama, maks 250 kata) berhasil ~74 dtk, cost 0. Catatan: prompt Numes tidak identik kata-per-kata dengan 3 model lain.

## Hasil per model (verbatim ringkas)

### 1. Groq GPT-oss-120b — TOTAL 66/100, peluang top-16 5–12%
- Technical 25/40 – testnet + 19/19 tes, tapi bergantung GNOT belum tersedia dan seluruh akun aktor dikelola tim; skalabilitas/keamanan belum teruji.
- Appeal 12/20 – relevan, tapi tanpa adopsi nyata nilai praktis masih hipotetik.
- Creativity 14/20 – hash-chain berurutan + verifikasi tanpa wallet cukup inovatif, konsep serupa sudah ada di supply-chain blockchain.
- Docs & Demo 15/20 – repo publik, video 115 dtk, tes jelas; kurang dokumentasi integrasi nyata, tidak ada audit independen.
- Peluang 5–12%: skor 66 = kuartil menengah dari 512; kompetitor live mainnet + mitra industri akan mendominasi.
- Perbaikan: (1) deploy mainnet dengan GNOT resmi; (2) libatkan ≥1 aktor independen upload data nyata; (3) UI mobile-friendly + API terbuka/QR scan batch ID.
- Alasan menolak: "Semua data provenance dikontrol sepenuhnya oleh tim proyek, sehingga tidak ada bukti independen bahwa sistem dapat menghasilkan kepercayaan yang dijanjikan."

### 2. xKiro Qwen3.8-Max free — TOTAL 69/100, peluang top-16 10–15%
- Technical 28/40, Appeal 12/20, Creativity 13/20, DocsDemo 16/20.
- Technical: hash-chain 4 aktor lolos GPAS + 19/19 solid, arsitektur terpusat (semua akun tim) merusak klaim desentralisasi inti.
- Appeal: narasi nyata mudah dipahami non-kripto, kalah seksi dari DeFi/AI.
- Creativity: realm Gno untuk supply chain fisik berani di luar zona nyaman lapangan, konsep provenance umum.
- DocsDemo: repo/test/video sangat baik, nilai anjlok karena batch murni latihan internal tanpa data dunia nyata.
- Peluang 10–15%: 16/512 ≈ 3,1%; harus mengalahkan narasi teknis berat, status team exercise + nol adopsi sulit masuk radar sebagai produk siap pakai.
- Perbaikan: (1) rekam transaksi end-to-end dengan ≥1 aktor eksternal sungguhan; (2) skrip migrasi/simulasi mainnet di README (parameter yang berubah testnet→mainnet); (3) perbarui video/GIF repo menonjolkan verifikasi publik tanpa wallet dalam 10 detik pertama.
- Alasan menolak: "Sistem provenance terdesentralisasi kehilangan seluruh alasan eksistensinya jika keempat aktor dikendalikan satu entitas yang sama, menjadikan hash-chain tersebut tak lebih dari database biasa yang dibungkus biaya gas."

### 3. Kilo Nemotron-3-Ultra free — TOTAL 70/100, peluang top-16 15–25%
- Technical 28/40, Appeal 12/20, Creativity 14/20, DocsDemo 16/20.
- Technical: hash-chain + realm solid, test penuh; terpotong belum mainnet + akun aktor tersentralisasi.
- Appeal: masalah nyata + UX tanpa wallet menarik; turun drastis karena nol adopsi + data demo buatan tim.
- Creativity: attestation berurutan realm-based fresh di ekosistem Gno, pola multi-sig linear standar industri.
- DocsDemo: repo, 19/19, video jelas; kurang trust model + dispute resolution aktor jahat.
- Peluang 15–25%: skor 70 kuartil atas teknis, tapi kategori RWA/supply chain jarang favorit juri vs DeFi/Games 56%; lawan light client/atomic swaps punya technical moat + composability lebih berat.
- Perbaikan: (1) deploy mainnet + migrasi akun aktor ke multi-sig/DAO sederhana; (2) satu batch nyata non-tim dengan bukti fisik (QR/nota/foto) terhubung on-chain sebagai case study; (3) halaman "Threat Model & Trust Assumptions" + alur dispute/challenge.
- Alasan menolak: "Masih simulasi closed-loop tim tanpa skin in the game ekonomis (mainnet) maupun trust anchor fisik (adopsi aktor independen), sehingga tidak membedakan diri dari hello world provenance yang sudah puluhan kali dibangun di hackathon sebelumnya."

### 4. Numes DeepSeek V4.1 Flash free — TOTAL 74/100, peluang top-16 15–30%
- Technical 30/40, Appeal 14/20, Creativity 12/20, DocsDemo 18/20.
- Technical: realm/hash-chain/testnet-GPAS/19-19 solid; belum mainnet, verifikasi bergantung deployment tim, semua akun aktor tim.
- Appeal: use case jelas, frontend tanpa wallet mudah didemokan; bukti masih latihan tim.
- Creativity: rangkaian aktor relevan dengan Gno, provenance hash-chain bukan pendekatan baru.
- DocsDemo: repo/video/test/GPAS memudahkan penilaian; belum artefak mainnet + demo tamper meyakinkan.
- Peluang 15–30%: eksekusi + bukti demo lengkap, Social hanya ±6% lapangan; diferensiasi lemah, adopsi nol, kredibilitas aktor terkonsentrasi.
- Perbaikan: (1) ≥1 aktor/verifikator eksternal transaksi testnet akun sendiri, publikasikan bukti verifikasinya; (2) mode uji tamper di frontend + tautan explorer/QR + langkah verifikasi publik di README; (3) runbook/deploy script mainnet + konfirmasi status GNOT, cantumkan batas testnet-only + bukti GPAS eksplisit.
- Alasan menolak: "Provenance belum kredibel karena seluruh akun aktor dipegang tim dan tidak ada adopsi/verifikasi independen, sehingga tampak seperti demo internal, bukan sistem kepercayaan nyata."

## Sintesis
- Skor total: 66 / 69 / 70 / 74 — rata-rata 69,8, median 69,5. Jauh di bawah vonis Nemotron kemarin 91/100: begitu konteks lapangan (512 build, 16 slot, lawan berat) diberikan, model yang sama turun ke 70. Nilai internal Judgement 85 juga di atas seluruh panel hari ini — panel menilai terhadap lapangan, bukan terhadap proyek sendiri.
- Peluang top-16: 5–12% / 10–15% / 15–25% / 15–30%. Konsensus kasar: belasan persen, bukan favorit. Appeal seragam terlemah (12,12,12,14); DocsDemo terkuat relatif (15–18).
- Alasan menolak: 4/4 model menunjuk hal yang sama — semua akun aktor dipegang tim + nol adopsi independen = self-attestation. Ini satu-satunya kritik yang bulat tanpa kecuali.
- Konsensus perbaikan (urut kekuatan konsensus):
  1. **Satu aktor eksternal sungguhan** memegang akun sendiri dan attest batch nyata, didokumentasikan end-to-end (4/4 model, selalu peringkat 1–2). Ini mematahkan alasan menolak utama sekaligus menaikkan Appeal + Technical.
  2. **Kesiapan mainnet yang terlihat** (4/4): deploy bila GNOT tiba; bila belum, runbook/skrip migrasi + batas testnet-only eksplisit di README agar juri melihat production-readiness, bukan ketergantungan pasif.
  3. **Bukti verifikasi publik yang menonjol di 10 detik pertama** (3/4): QR scan batch, tautan explorer, mode uji tamper, GIF/video yang membuka dengan verifikasi tanpa wallet; ditambah halaman trust model/dispute (Kilo) menjawab "kalau roaster curang bagaimana".
- Yang TIDAK disarankan panel: fitur teknis baru besar (escrow, multisig penuh) — Kilo menyebut multisig, tapi 3 model lain mengarahkan sisa 3 hari ke bukti adopsi + presentasi kesiapan, bukan arsitektur baru.
