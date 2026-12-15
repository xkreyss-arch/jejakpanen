# JejakPanen visual assets

| File | What |
|------|------|
| `thumbnail.png` | 1280×720 submission thumbnail (regenerate: `python3 make_assets.py`) |
| `logo.svg` | Logo, bean + chain links (same command) |
| `qr-verify.svg` / `qr-verify.png` | QR to the public verification page |
| `qrgen.py` | Vendored QR encoder — written in-house, stdlib-only, no CDN |
| `test_qrgen.py` | Round-trip self-check for the encoder |
| `art.py` | Shared palette/drawing helpers (also used by `../video/`) |

## QR target

```
https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen:verify/DEMO-GAYO-01
```

Live on Onyx testnet (realm deployed, DEMO-GAYO-01 seeded + verified). PNG/SVG verified byte-identical to the encoder output for the URL above. Regenerate anytime with:

```sh
cd assets && python3 qrgen.py "https://onyx.testnets.gno.land/r/<ADDR>/jejakpanen:verify/DEMO-GAYO-01" qr-verify.svg qr-verify.png
```

Then re-run `cd ../video && python3 make_video.py` so the demo video shows
the real QR, and scan-test the printed code with a phone before submitting.

## QR encoder audit notes

- Byte mode, error-correction level M, versions 1–10 (max 213 bytes) —
  enough for any gnoweb verify URL.
- No third-party code: GF(256)/Reed–Solomon, masking with spec penalty
  rules, format/version BCH all implemented in `qrgen.py` (~340 lines).
- Verified: `python3 test_qrgen.py` re-extracts the payload and EC bytes
  from the finished matrix for every version 1–10 and asserts an exact
  round-trip; format/version bit strings match known-answer values.
- PNG output uses PIL if present, else a pure-stdlib PNG writer.
