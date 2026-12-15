# JejakPanen — Seed Story (3 Demo Batches)

> **Single source of truth for demo data.** `SeedDemo` (realm), `web/index.html`,
> the README, and the demo video must all use the codes, names, regions,
> varieties, weights, harvest dates, and stage notes below — verbatim where a
> field is quoted. If anything changes, change it here first and tell PM.
>
> **Every person, cooperative, mill, and roastery below is fictional.**
> The regions, varieties, altitudes, and processes are real Indonesian coffee
> geography; the batches are not real coffee and must always be labelled
> **DEMO DATA**. Demo codes use the reserved `DEMO-` prefix, which real
> batches can never use (see `INTERFACE.md`), so a demo batch can never
> masquerade as a real one.

## The story in one paragraph (README / video opener)

*Jejak* means "trail" and *panen* means "harvest" in Indonesian. JejakPanen
gives an Indonesian coffee batch a trail anyone can follow: the farmer
(*petani*) who picked it, the cooperative (*koperasi*) that collected it, the
processor who milled it, and the roaster who received it each sign one
attestation, in that strict order, on Gno.land. Every attestation is
hash-chained to the one before it, so quietly rewriting history breaks the
chain — and anyone holding the batch code can check the whole trail in a
browser, no account and no wallet needed. There is no escrow and no money in
the realm: JejakPanen records *who claimed what, where, and when*; it never
holds funds and it never pretends an attestation proves the physical coffee
in a cup — it makes each claim attributable, ordered, and tamper-evident.

## The three demo batches at a glance

| Code | Name | Region | Variety | Process | Harvest | Weight |
|---|---|---|---|---|---|---|
| `DEMO-GAYO-01` | Gayo Highlands Wet-Hulled Lot (Demo) | Takengon, Central Aceh, Sumatra | Arabica Gayo 1 | Wet-hulled (*giling basah*) | 2026-10-18 | 420 kg |
| `DEMO-TORAJA-01` | Toraja Sapan Washed Lot (Demo) | Sapan, Tana Toraja, South Sulawesi | Arabica S795 | Fully washed | 2026-09-27 | 310 kg |
| `DEMO-BALI-01` | Kintamani Citrus Washed Lot (Demo) | Kintamani, Bangli, Bali | Arabica Kintamani | Wet process | 2026-08-16 | 260 kg |

Three islands, three processes, three journeys — Aceh's wet-hulled
highlands, Toraja's mountain washing stations, and Bali's citrus-intercropped
*subak abian* farms. Each batch ends `verified` after the roaster attests,
with the full four-stage trail readable on gnoweb at
`…/r/<REALM_ADDR>/jejakpanen:batch/<CODE>`.

### A note on dates (honesty for the video script)

The narrative dates below are the *story* timeline. On-chain attestation
timestamps will be the real chain time when `SeedDemo` runs — we do not fake
chain time. That is why each stage note begins with its story date
(`Demo timeline 2026-10-18: …`): the trail stays readable and the demo stays
honest. `HarvestDate` is the story harvest date from the table above.

### Document hashes (deterministic, reproducible)

`DocHash` values are SHA-256 of a labelled demo string, so anyone can
recompute them: `sha256("jejakpanen/demo/<CODE>/<stage>")` where `<stage>` is
`batch-document`, `farmer`, `cooperative`, `processor`, or `roaster`. In a
real deployment the hash would be of an off-chain receipt/photo; here it
hashes a label, which is exactly what a demo should do.

---

## Batch 1 — `DEMO-GAYO-01` · Gayo, Aceh (Sumatra)

**Exact `CreateBatch` fields**

- Code: `DEMO-GAYO-01`
- Name: `Gayo Highlands Wet-Hulled Lot (Demo)`
- Region: `Takengon, Central Aceh, Sumatra`
- Variety: `Arabica Gayo 1`
- HarvestDate: `2026-10-18`
- WeightKg: `420`
- DocHash: `6fe0ae130710f9abe0f19c4463b91e3b487ea7ebe645e3134cecfedecd6e0385`

**Story.** Around Takengon, at roughly 1,450 m, Gayo coffee is famous for
*giling basah* — wet-hulling, where parchment is hulled while still moist,
giving the deep, earthy, chocolate-heavy cup Sumatra is known for. Our demo
farmer picks only ripe red cherries and brings them to the cooperative the
same day; the wet mill does the rest, and sealed sacks travel to a Jakarta
roastery. Demo tasting note: dark chocolate, cedar, warm spice.

**Actors (all fictional, labelled demo)**

| Stage | Actor label | Location (exact) |
|---|---|---|
| 0 Farmer | Demo Farmer — Ibu Ratna (fictional) | `Demo farm, Takengon, Central Aceh` |
| 1 Cooperative | Koperasi Demo Tani Gayo (fictional) | `Demo cooperative collection point, Takengon` |
| 2 Processor | Demo Processor — Takengon Wet Mill (fictional) | `Demo wet mill, Takengon` |
| 3 Roaster | Demo Roaster — Jakarta Roastery (fictional) | `Demo roastery, Jakarta` |

**Stage notes (exact, each ≤ 280 chars) and attestation DocHash**

0. Farmer — `Demo timeline 2026-10-18: ripe red cherries hand-picked at about 1,450 m and delivered to the cooperative the same day. [DEMO DATA]`
   DocHash `4fb9c83d323f41abd43e03134f9a967ea06fa6de38334a8bb879daa265beeb15`
1. Cooperative — `Demo timeline 2026-10-19: 420 kg received, sorted and weighed at the collection point; lot sealed and tagged DEMO-GAYO-01. [DEMO DATA]`
   DocHash `f1b41f9f7dacc644719b6d806e201d562f786abe42af2ffd7ff738bdee964507`
2. Processor — `Demo timeline 2026-10-24: wet-hulled (giling basah) and dried to about 12% moisture; green coffee bagged in sealed sacks. [DEMO DATA]`
   DocHash `6645bf2ddf3a7cbb7447559e2e4c673edea2d9bf37f9f3c6160d1f5d39ea2bfd`
3. Roaster — `Demo timeline 2026-11-12: sealed sacks received and checked against the batch code; first roast profile logged. Chain complete. [DEMO DATA]`
   DocHash `0a8be0a3f449f2c11bbc538cf434946406a2508d994e7eb780c3a37ca519f0bb`

Status journey: `registered → in_transit → processing → verified`.

---

## Batch 2 — `DEMO-TORAJA-01` · Toraja, South Sulawesi

**Exact `CreateBatch` fields**

- Code: `DEMO-TORAJA-01`
- Name: `Toraja Sapan Washed Lot (Demo)`
- Region: `Sapan, Tana Toraja, South Sulawesi`
- Variety: `Arabica S795`
- HarvestDate: `2026-09-27`
- WeightKg: `310`
- DocHash: `8d5a3d98ddc978ffbfc6950dfd08076d18499ce02ee7b15190b575f39d27420a`

**Story.** In the highlands of Tana Toraja, smallholders around Sapan grow
Arabica at roughly 1,300 m among terraced hills. This demo lot is fully
washed at a mountain washing station and dried slowly on raised beds — the
cleaner, sweeter side of Sulawesi coffee — before travelling to a roastery
in Makassar, the island's port city. Demo tasting note: brown sugar, red
fruit, warm spice.

**Actors (all fictional, labelled demo)**

| Stage | Actor label | Location (exact) |
|---|---|---|
| 0 Farmer | Demo Farmer — Pak Yohanis (fictional) | `Demo farm, Sapan, Tana Toraja` |
| 1 Cooperative | Koperasi Demo Toraja (fictional) | `Demo cooperative collection point, Sapan` |
| 2 Processor | Demo Processor — Sapan Washing Station (fictional) | `Demo washing station, Sapan` |
| 3 Roaster | Demo Roaster — Makassar Roastery (fictional) | `Demo roastery, Makassar` |

**Stage notes (exact, each ≤ 280 chars) and attestation DocHash**

0. Farmer — `Demo timeline 2026-09-27: cherries hand-picked at about 1,300 m and carried down to the cooperative collection point. [DEMO DATA]`
   DocHash `1e088bfb544b73d4569fcbb79c0e5eeb2d841476cbc166b6f4e3db8c3c1abbf3`
1. Cooperative — `Demo timeline 2026-09-28: 310 kg received, floated and sorted; only dense, ripe cherries kept for the washed lot. [DEMO DATA]`
   DocHash `fd32428f61b44cb0880338a6943509c55c479b7e35e8787939d587901ec4a3bd`
2. Processor — `Demo timeline 2026-10-05: fully washed, fermented overnight and dried on raised beds to about 11% moisture. [DEMO DATA]`
   DocHash `a4b15f5d26e9ecbce821763359ae451aeff320f46f57ddd286228f275cddd0bc`
3. Roaster — `Demo timeline 2026-10-28: sealed sacks received in Makassar and checked against the batch code; sample roast logged. [DEMO DATA]`
   DocHash `9dfe373d2b039597895d9a42831562396ffb0351ca900b783082b32e8d8c1427`

Status journey: `registered → in_transit → processing → verified`.

---

## Batch 3 — `DEMO-BALI-01` · Kintamani, Bali

**Exact `CreateBatch` fields**

- Code: `DEMO-BALI-01`
- Name: `Kintamani Citrus Washed Lot (Demo)`
- Region: `Kintamani, Bangli, Bali`
- Variety: `Arabica Kintamani`
- HarvestDate: `2026-08-16`
- WeightKg: `260`
- DocHash: `a834c034a32abb7ffeb7036e430aaae8455cd5811be4fd93561b9cedd437247d`

**Story.** On the volcanic slopes of Kintamani, at roughly 1,250 m, coffee
grows intercropped with citrus under the *subak abian* — Bali's traditional
dryland farmer groups, cousins of the famous rice-terrace *subak*. This demo
lot is wet-processed by the group and roasted in Denpasar, a short journey
from farm to cup that still crosses four hands. Demo tasting note: orange
zest, honey, a hint of lemongrass.

**Actors (all fictional, labelled demo)**

| Stage | Actor label | Location (exact) |
|---|---|---|
| 0 Farmer | Demo Farmer — Ibu Made Ayu (fictional) | `Demo farm, Kintamani, Bangli, Bali` |
| 1 Cooperative | Subak Abian Demo Kintamani (fictional) | `Demo subak abian collection point, Kintamani` |
| 2 Processor | Demo Processor — Kintamani Washing Station (fictional) | `Demo washing station, Kintamani` |
| 3 Roaster | Demo Roaster — Denpasar Roastery (fictional) | `Demo roastery, Denpasar` |

**Stage notes (exact, each ≤ 280 chars) and attestation DocHash**

0. Farmer — `Demo timeline 2026-08-16: cherries hand-picked at about 1,250 m among citrus trees and delivered to the subak abian. [DEMO DATA]`
   DocHash `fd41486fab9e25960d0ef2828a3a8266e73da1f5cfc33071a700dcb852585645`
1. Cooperative — `Demo timeline 2026-08-17: 260 kg received and sorted by the subak abian demo group; lot tagged DEMO-BALI-01. [DEMO DATA]`
   DocHash `d1d6b6e28f4522b5dbb0900f4862616dc254e1f4cf3c9ca504802edf632c3dcd`
2. Processor — `Demo timeline 2026-08-24: wet-processed and sun-dried on raised beds; green coffee sealed for the trip to Denpasar. [DEMO DATA]`
   DocHash `f323cb6559497aa3f4cad00e7f393755fc71e7dde88487ccdbdb9642e33a6b6e`
3. Roaster — `Demo timeline 2026-09-15: sealed sacks received in Denpasar and checked against the batch code; first roast logged. [DEMO DATA]`
   DocHash `e24ccfd3f670e1e9700b9d323a536b77725230f9e40ae85fcca4164bba41e10f`

Status journey: `registered → in_transit → processing → verified`.

---

## How each surface uses this file

- **SeedDemo (realm):** create the three batches with the exact fields above,
  `Demo=true`, all four attestations written by the privileged bootstrap,
  visible `DEMO DATA` label in Render. Idempotent; deployer-only; once.
- **web/index.html:** the three demo cards and the interactive passport use
  the same codes, names, regions, varieties, harvest dates, weights,
  processes, altitudes, and tasting notes. Verify form builds
  `https://onyx.testnets.gno.land/r/<REALM_ADDR>/jejakpanen:batch/<CODE>`.
- **README:** open with the one-paragraph story, then the at-a-glance table.
  Never present a demo actor as a real person or partner.
- **Video:** one batch per beat — Gayo for *giling basah*, Toraja for the
  washing station, Bali for *subak abian* — then type `DEMO-GAYO-01` into
  the verify form live and land on the on-chain timeline. Say "demo data"
  out loud once; the label is a feature, not fine print.

## Consistency checklist (before submit)

- [ ] Codes identical everywhere: `DEMO-GAYO-01`, `DEMO-TORAJA-01`, `DEMO-BALI-01`
- [ ] Names/regions/varieties/harvest dates/weights match the tables above
- [ ] Every demo surface shows a visible **DEMO DATA** label
- [ ] No fictional actor presented as real; no real partner claimed
- [ ] Verify links use `batch/<CODE>` on `onyx.testnets.gno.land`
- [ ] Field caps respected: name ≤ 80, region/variety ≤ 60, location ≤ 80,
      note ≤ 280, code 4–24 chars of `A-Z0-9-`, DocHash 64 lowercase hex
