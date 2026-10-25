# Batch 2 — report (2026-10-24, twin only)

Members (11): Gamemaster, Ghost Of A Planegazer, Ghostly Apparition,
Gloombringer, Grodrik, Harbinger of Darkness, Hatebreeder, House Spider,
Human, illusion, Immune Azerus. Full machine report: `report.json`.

## Conversion (run_batch.py, corpse mapping + id-only bridge + article strip)
- converted_ok (7): Gamemaster, Ghostly Apparition, Gloombringer,
  Grodrik, Harbinger of Darkness, House Spider, Human
- corpse_broken (1): Ghost Of A Planegazer — corpse 30269 is in neither
  the tfs12 items.srv nor the fork items.xml (modern id beyond the 7.4
  set). Deploy-blocker: no corpse to drop loot in.
- loot_mismatch (2):
  - Hatebreeder (1): "Snake God's Sceptre" — no fork item. Other 22
    name-only ids resolved; corpse 11362 → 10445 "slain ghastly dragon".
  - illusion (1): "moldy cheese" — no fork item. Other 9 entries
    resolved via the article-strip fix (tfs12 .srv names carry "a ";
    the fork's are bare). Corpse 4121 kept (valid fork "dead goblin").
- blocked_format (1): Immune Azerus (lua template, no XML twin).
- All 10 looktypes match the census exactly.
- Tooling fixed during this batch (all in the post-processor + driver):
  - tfs12 declaration `encoding="UTF - 8"` (spaces) rejected by .NET
    XmlReader — normalized in the staged copy only.
  - Id-only loot bridge: source id → source pack's own items file
    (.xml or .srv) name → fork id. Validated on bone beast (avesta),
    Human + House Spider (extracted-7.4), illusion (tfs12 .srv).
  - Article stripping for tfs12 .srv names in the remap, bridge, and
    corpse paths + driver validation.

## Twin proof
- Boot 1820 ✔ (1810 + 10); loot warnings exactly the 1 expected
  (Hatebreeder string id). illusion's kept moldy-cheese id loads
  silently (wrong item, no warning — noted).
- Spawns 10/10 with exact looktypes (75, 319, 319, 12, 160, 244, 351,
  30, 1, 107).
- Sample kill (illusion, 2s, K1 solo): corpse 4121 "dead goblin"
  capacity 10 OPENED. Loot empty — expected: illusion's whole table
  sums to ~3.3% drop chance at RATE_LOOT 2, so an empty corpse is the
  96.7%-likely outcome. The corpse pipeline is proven; item mappings
  stand on the per-entry validation (9/10 + 1 known gap).
- Hatebreeder NOT killable by the trial knights: source speed "00"
  (stationary, faithful) + COMBAT_HEALING 33% × 1000ms for 2450–2535
  (~820 HP/s) vs ~100 HP/s knight DPS. Not a conversion defect.
- Harbinger (120000 HP, no healing) killable but too slow to bother
  (~10–20 min) for a 20%-chance single drop; skipped deliberately.

## Twin-operation lessons (shared twin, frequent restarts this evening)
- Knights log in at the town temple when their DB tile rejects login:
  (32098,32204,8) and (32098,32205,8) both fell back to temple, while
  (32096,32205,8) (the god's tile) works. Cause undetermined (map
  quirk); workaround is proven tiles + DB set_position immediately
  before the fight (logouts overwrite saved positions).
- Room-scan "not present" means the knights aren't in the room (they
  were displaced to temple), NOT that the monster wandered off — the
  god's survey showed all 7 "missing" monsters still in the room.
- A mid-proof twin restart clears all summons (room empty afterwards)
  and can move the shared GmTester character (god logged in at
  (32097,32206,7) after one restart). Re-proof after a restart, don't
  assume positions.
- `twin_db.py set_position` added (move an offline player's saved
  position); pymysql rowcount 0 means "already that value", not failure.

## Cleanup + baseline (verified)
- trial-batch-2/ removed, trial accounts/players deleted, restart:
  boot 1810 ✔, accounts 2, players 12, 0 trial rows, no batch warnings.
