# Divisi Panel Model Eksternal — JejakPanen (perintah Naufal 15 Des 2026)

Penasihat/kritik saja, bukan builder. Bahan netral sama untuk semua: ringkasan proyek, skor Judgement internal, status live. Tanpa secret/data pribadi/alamat wallet non-publik.

## Probe live 15 Des 2026 ~08:55-09:00 WIB
- Groq openai/gpt-oss-120b: HIDUP (2 dtk).
- xKiro qwen/qwen3.8-max:free: HIDUP (10 dtk, prompt_tokens 554 bersih). xKiro z-ai/glm-5.3-flash-free: plan-only, tidak dipakai.
- Numes deepseek/deepseek-v4.1-flash:free: HIDUP (20 dtk, cost 0).
- NVIDIA z-ai/glm-5.3-flash: TIMEOUT 180 dtk tanpa output — down/lambat, fragmen tidak dihitung.
- OpenRouter z-ai/glm-5.3:free: 429 rate-limited upstream.
- Kilo nvidia/nemotron-3-ultra-550b-a55b:free: HIDUP (33 dtk, cost 0) — fallback juri kedua.
- Bansos/Yeta: DILARANG, tidak dipakai. Runcrate: tidak diandalkan.

## Panel 4 otak + vonis pertama (pasca-deploy live)
1. Kritik teknis — GPT-oss-120b (Groq): **OK**. Kelemahan: tanpa escrow/stake anti-attestasi palsu, recall organizer-only terpusat, validasi dokumen off-chain terbatas. Usul tercepat: RBAC. Catatan PM: RBAC sudah implisit via Actors[NextStage] per batch; escrow sengaja dihindari (risiko dana) — kritik dicatat, bukan penahan.
2. Juri kedua — Nemotron-3-Ultra-550B (Kilo free): **OK, 91/100** (technical 37, appeal 18, creativity 17, docs/demo 19). Lebih longgar dari Judgement internal 85; gerbang tetap 85 internal.
3. Kritik docs/demo — Qwen3.8-Max (xKiro free): **OK**. Kelemahan: pemisahan aktor tak terlihat di demo, frontend membuktikan read bukan write, recall kurang didemokan. Usul: klip/screenshot aktor terpisah + label recall.
4. Pencari celah — DeepSeek V4.1 Flash (Numes free): **OK**. Risiko top-16 terbesar: semua kunci aktor dipegang tim = self-attestation, belum bukti adopsi multipihak. Terobosan <1 hari: satu aktor non-tim memegang kunci sendiri dan attest batch asli.

## Gerbang panel
Satu NO lengkap dari otak hidup = loop revisi PM sebelum submit. Putaran 1: 4/4 OK, tidak ada NO. Kritik dicatat sebagai bahan poles; tidak menggantikan QC/QA/Judgement.
