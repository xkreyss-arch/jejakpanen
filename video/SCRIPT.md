# JejakPanen — Demo Video Script (English, ≤2:00, mainnet cut)

Rendered demo: `jejakpanen-demo.mp4` (1280×720, 1:47.5, captioned, no
voiceover required — narration below is burned in as captions).
Storyboard: `docs/video-mainnet-plan.md`. Regenerate with
`python3 make_video.py` (frames in `frames-mainnet/`, live captures in
`live-mainnet/`, needs ffmpeg + PIL only).

Honest labeling: shots 2–5 and 8 (67 s of 107.5 s, 62%) are **real
captures of the live mainnet product** — hosted frontend
(xkreyss-arch.github.io/jejakpanen, `?code=GAYO-2026-01` /
`?code=DEMO-GAYO-01`, verdict MATCH waited for in the DOM before
capture) and gnoweb mainnet `:batch/GAYO-2026-01` /
`:verify/GAYO-2026-01`, banner-labelled "LIVE — …". GAYO-2026-01 is a
team exercise (all four actor keys held by the team — visible on
screen); no independent-actor or adoption claim is made. Shot 7 is a
terminal frame rendered from the **verbatim output of a real mainnet
simulation** run by the PM: `gnokey maketx call Attest GAYO-2026-01
-simulate only -chainid gnoland-1` from the roaster key, repeating
the attestation after the chain was already complete. The live
mainnet realm rejected it — `Data: jejakpanen: batch GAYO-2026-01
chain is already complete`, `panic: … chain is already complete`,
`Attest at gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen/jejakpanen.gno:163`,
suggested gas-wanted 2241780, TX HASH empty. Banner-labelled
"SIMULATED AGAINST MAINNET — rejected, not broadcast": nothing was
broadcast and no password is shown. With shot 7, mainnet evidence is
77 s of 107.5 s (72%): 67 s live captures + 10 s mainnet-simulation
terminal. Shots 1,
6, 9, 10 are illustrations; shot 9 (recall) is labelled illustration
on screen — no live batch is recalled. Closing QR targets
`https://xkreyss-arch.github.io/jejakpanen/?code=GAYO-2026-01`
(generated with `assets/qrgen.py`, `live-mainnet/qr-mainnet.png`).
Previous testnet cut preserved as `jejakpanen-demo-testnet-backup.mp4`.

| # | Time | Shot (visual) | Caption (burned in) |
|---|------|---------------|---------------------|
| 1 | 0:00–0:03 | Illustration: bean + name, "Live on Gno.land mainnet" | "This coffee bag can prove where it came from." |
| 2 | 0:03–0:13 | **LIVE** frontend verdict GAYO-2026-01: ✓ MATCH, verified, 4/4, Network: Gno.land mainnet | "No wallet. No account. This check is running live on Gno.land mainnet." |
| 3 | 0:13–0:22 | **LIVE** frontend "Four hands, four signatures" timeline | "Four people handled this coffee. Each one signed their step, in order." |
| 4 | 0:22–0:39 | **LIVE** gnoweb mainnet `:batch/GAYO-2026-01` trail (farmer/cooperative attestations) | "The same record, on the public chain explorer. Nobody can quietly edit it later." |
| 5 | 0:39–0:55 | **LIVE** gnoweb mainnet `:verify/GAYO-2026-01`: Chain verdict MATCH, verified 4/4 | "Every step is sealed to the one before it. Change one word, and the seal breaks." |
| 6 | 0:55–1:04 | Illustration: hash-chain diagram, tamper breaks seal | "That seal is a hash. It proves the record was not changed — not that the first claim was true." |
| 7 | 1:04–1:14 | **Mainnet simulation** terminal: roaster repeats Attest GAYO-2026-01 (`-simulate only`, gnoland-1), realm rejects "chain is already complete", TX HASH empty (banner: simulated, not broadcast) | "Try to sign twice? The realm says no — this chain is already complete." |
| 8 | 1:14–1:26 | **LIVE** frontend DEMO-GAYO-01: ✓ MATCH · DEMO DATA | "Demo batches are labelled DEMO, in public. Real batches never wear that label." |
| 9 | 1:26–1:36 | Illustration: RECALLED stamp, history readable | "If something goes wrong, a batch can be recalled in public — history is never deleted." |
| 10 | 1:36–1:48 | Illustration closing: URL + realm path + QR to `?code=GAYO-2026-01` | "Check any bag yourself: xkreyss-arch.github.io/jejakpanen — JejakPanen, trace the harvest." |

Production notes: slow zoompan on every shot, 0.5 s xfades, synthesized
pad audio (no licensed music, no paid services). Captions 27 px cream
on near-black (contrast ≫4.5:1), verdict/labels never under the
caption bar; meaning never by colour alone (MATCH/DEMO/rejected are text).
