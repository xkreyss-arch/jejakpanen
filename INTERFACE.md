# JejakPanen — Interface Contract (FROZEN v1, 15 Dec 2026 ~08:10 WIB)

PM-frozen. Changes only via PM; note any change here with timestamp.

## Product
JejakPanen: Indonesian coffee provenance with hash-chain attestations on Gno.land.
No money escrow. No admin edit/delete of history. Name must NOT use "Gno" prefix.

## Realm package
- Package name: `jejakpanen`
- Path: `gno.land/r/<deployer-g1-address>/jejakpanen` (namespace = deployer address)
- Chain testnet: Onyx `onyx-1`, RPC https://rpc.onyx.testnets.gno.land:443, gnoweb https://onyx.testnets.gno.land
- Toolchain pin: Gno v1.8.1 (Onyx runs v1.8.1-rc.1, same commit; mainnet v1.8.1)
- API style: crossing functions `func F(cur realm, ...)`, caller = `cur.Previous().Address()`,
  require `cur.Previous().IsUserCall()` for every mutator. No `std` package.
  Reject attached coins on all mutators (no escrow; funds must never get stuck).

## Roles / stages (strict order, no skip, no repeat)
Stage index: 0=farmer, 1=cooperative, 2=processor, 3=roaster.
Batch status derived: registered -> in_transit -> processing -> roasted -> verified;
`recalled` is terminal overlay set only by organizer with reason, permanently visible.
- After stage 0 attested: status `registered`
- After stage 1: `in_transit`
- After stage 2: `processing`
- After stage 3: `verified` (roaster attestation completes chain; Render also shows "roasted" step)
Custody holder = address of next expected stage actor (or last attester when verified).

## Data model
Batch:
- Code string (unique, anti-duplicate; charset A-Z0-9-, len 4..24)
- Name, Region, Variety strings (len caps below)
- HarvestDate string YYYY-MM-DD (validated shape)
- WeightKg int64 (1..100000)
- DocHash string (hex sha256, 64 chars, lowercase) — off-chain document/photo hash
- Organizer address (creator)
- Actors [4]address (farmer, cooperative, processor, roaster; all non-zero, distinct)
- CreatedAt int64 (unix), CreatedHeight int64
- NextStage int (0..4; 4 = complete)
- Recalled bool, RecallReason string, RecalledAt int64
- HeadHash string (current hash-chain head, hex sha256)
- Attestations []Attestation (max 4 stage attestations + genesis is implicit in creation)

Attestation:
- Stage int, Actor address, Location string, Note string, DocHash string (hex64)
- PrevHash string, Hash string (hex64)
- Timestamp int64 (unix), Height int64

Hash-chain rule:
- Genesis hash = sha256("jejakpanen/genesis|" + code + "|" + name + "|" + region + "|" + variety + "|" + harvestDate + "|" + weightKg + "|" + organizer + "|" + farmer + "|" + cooperative + "|" + processor + "|" + roaster + "|" + docHash + "|" + createdAt)  [PM revision 15 Dec after QC-M1: bind ALL recorded fields]
- Attestation hash = sha256(prevHash + "|" + code + "|" + stage + "|" + actor + "|" + location + "|" + note + "|" + docHash + "|" + timestamp)
- HeadHash updates to attestation hash. Any tampered hash-bound field changes recomputed hash. Not hash-bound (declared openly): recall overlay, demo label, block heights.
- Export `VerifyChain(code) bool` recomputes genesis + all attestations.

## Crossing functions (mutators)
- `CreateBatch(cur realm, code, name, region, variety, harvestDate string, weightKg int64, docHash string, farmer, cooperative, processor, roaster address) string`
  Returns batch code. Panics on: invalid input, duplicate code, non-distinct/zero actors, batch cap reached.
- `Attest(cur realm, code string, location, note, docHash string) string`
  Caller must equal Actors[NextStage]; panics on wrong actor, complete chain, recalled batch.
  Returns new head hash.
- `Recall(cur realm, code, reason string) string`
  Organizer only; reason required; irreversible; history stays readable.
- `SeedDemo(cur realm) string`
  Organizer/deployer only (first caller becomes demo seeder? NO — only realm deployer recorded in init).
  Creates 3 clearly-labeled demo batches with full timelines IF they do not exist yet; idempotent.
  Demo batches use deployer + 3 derived demo actor addresses? PROBLEM: attestation requires distinct
  actor keys. Solution: SeedDemo is a privileged bootstrap that writes demo attestations directly
  (bypassing per-actor calls) and marks batches `Demo=true`, rendered with a visible DEMO DATA label.
  Only deployer may call it, only once (flag), demo codes prefixed `DEMO-`.
  Real batches can never use `DEMO-` prefix (reserved) so demo can never masquerade as real.

## Read functions (no crossing)
- `Render(path string) string` — "" = home (batch list + how to verify);
  "batch/<CODE>" = full timeline page; "verify/<CODE>" = verification summary + chain status.
- `GetBatch(code string) string` — pipe-delimited machine-readable summary.
- `GetTimeline(code string) string` — one attestation per line, pipe-delimited.
- `VerifyChain(code string) bool`
- `BatchCount() int`, `ListCodes() string` (newline-joined, capped render)

## Input caps
- code 4..24, name <=80, region <=60, variety <=60, location <=80, note <=280,
  recall reason <=280, docHash exactly 64 lowercase hex.
- Max batches: 500. Max attestations per batch: 4 (by construction).
- Escape markdown in all user strings at Render time.

## Frontend (static, no build step)
- `web/index.html` single file, no external dependencies/CDN.
- Shows: hero, how it works, 3 demo batch cards, verify-by-code form that builds
  gnoweb Render link `https://onyx.testnets.gno.land/r/<addr>/jejakpanen:batch/<CODE>`
  (placeholder addr until deploy, single JS const `REALM_ADDR`).
- QR: generate QR as inline SVG via tiny vendored encoder written by team (no CDN),
  or if too costly, a copyable verification link + printable card. QR target = verify URL.

## Links (fill as they go live)
- Testnet realm: https://onyx.testnets.gno.land/r/g1gunyhp08dcg72nrdhtsgzpt92raadzuz7dtgjh/jejakpanen (LIVE, GPAS passed, 15 Des 2026)
- Mainnet realm: TBD (only if organizer sends GNOT or Naufal orders)
- GitHub repo: https://github.com/xkreyss-arch/jejakpanen
- Demo video: TBD
- DoraHacks submission: TBD (PM verdict + main-agent verification first)
