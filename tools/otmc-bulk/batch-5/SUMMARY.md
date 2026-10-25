# Batch 5 — report (2026-10-25, twin only)

Members (11): Servant Golem, Shadow of Boreth, Shadow of Lersatio,
Shadow of Marziel, slime2, Somewhat Beatable Dragon, Spawn of
Despair, Spirit of Light, The Black Knight, The Old Orc, The Old
Whopper. Full machine report: `report.json`.

## Conversion
- converted_ok (9): Servant Golem, Shadow of Boreth, Shadow of
  Lersatio, Shadow of Marziel, Somewhat Beatable Dragon, Spawn of
  Despair, Spirit of Light, The Old Orc, The Old Whopper
- corpse_broken (1): slime2 — corpse 1496→2127 "poisonous gas"
  via the Slime rename equivalent, non-container. The fork's own
  Slime uses 2127 too, so this is a faithful mapping to a
  fork-shared gap; slime2 has no loot, cosmetic only.
- loot_mismatch (1): The Black Knight (21 loot entries, 20 bridged
  from the id-only source via the source items file):
  - "knight axe": FIVE fork candidates (666, 685, 785, 802, 3318),
    none single-attributed → kept source id 2430 (loads silently,
    wrong item). Same ambiguous class as spellbook/skull/power ring.
  - id-only 7589: no name in the source items file → kept,
    unverifiable.
  - Corpse 3128→18074 via the Black Knight equivalent — and the
    fork's own Black Knight boss uses 18074, which is NOT in fork
    items.xml (dangling corpse id, fork-shared defect like
    Condensed Sin's 11317). Faithful mapping, fork gap.
- Corpse mappings validated: Servant Golem 9801→8887 (dead worker
  golem, container 10, decayTo 8888), Shadow trio 8937→8109
  (remains of a vampire lord, container), Somewhat Beatable Dragon
  corpse 0 (source has none; same as batch 2's Human), Spawn of
  Despair 9923→9009 (dead hellspawn, container), Spirit of Light
  6324 kept (slain hellfire fighter, container), The Old Orc
  2862→6008 (dead orc, container 10, decayTo 4148), The Old Whopper
  7740→5962 (dead cyclops, container).
- All 11 looktypes match the census (304, 287, 287, 287, 19, 39,
  322, 294, 131, 7, 277). No collisions in this batch.

## Twin proof
- Boot 1821 ✔ (1810 + 11, no collisions). No loot warnings for
  batch names (The Black Knight's kept ids load silently).
- Spawns 11/11 with exact looktypes. Round 1: 5 appeared, 6
  room-blocked. The remaining 6 were summoned in waves as tiles
  freed: Old Orc + Spawn of Despair + Spirit of Light, then
  Somewhat Beatable Dragon (stacked onto Despair's tile), then
  Black Knight + Old Whopper (both stacked onto Spirit's tile).
  /m DOES stack onto occupied tiles sometimes — the "not enough
  room" rule is not simply "all adjacent tiles full" (batch 4's
  Poisonthrower and batch 5's Dragon/Knight/Whopper all stacked).
- Sample kill (The Old Orc, 125 HP, fresh knight TrialKnight5
  solo): corpse "dead orc" 6008 capacity 10 OPENED, loot [3031
  gold, 2853 bag] — bag is the 100% drop, gold 65% (capped at
  RATE_LOOT 2); both inside the mapped fork set. The bag's
  children (3577/3299/3273/3412) sit inside the bag and were not
  enumerated. Evidence: `fight_oldorc.json`.
- Servant Golem is UNKILLABLE BY DESIGN: its source flags say
  `attackable = false`. A 300s knight assault did zero damage —
  faithful conversion, not a defect. It can never be cleared by
  combat; room management must route around it.
- Shadow of Lersatio wandered OUT of the room (to x=32099) during
  the clear attempt and was left alive — already spawn-proven, and
  its tile doesn't block anything. Wanderers need not be chased.

## Twin-operation lessons (new this batch)
- Ghost-blocked re-logins: a knight whose session ended abruptly
  cannot re-log to the same tile until the server reaps the ghost
  (minutes; K4's ghost blocked a fight login with "connection
  closed by server"). Rule: mint a fresh pair instead of waiting.
  Pairs used this batch: K3/K4 (clears), K5/K6 (Old Orc sample),
  K7/K8 (Servant attempt). `twin_db.py` now has create_knights3;
  K7/K8 were minted by an inline script (no delete_trials4 — their
  delete was inline SQL in the cleanup step).
- clear_room.py's 180s-per-target cap is real: it burned 400s+
  on the Shadow trio (2 killed, 1 wandered off). batch_fight.py
  (proven pattern) is the reliable killer; clear_room is only for
  stationary, attackable targets.
- The god ALWAYS lands on its DB tile on re-login (its ghost
  reaps between runs, minutes apart); knights fail only on
  immediate re-login to a just-vacated tile.

## Cleanup + baseline (verified)
- trial-batch-5/ removed, all four knight pairs deleted, restart:
  boot 1810 ✔, accounts 2, players 12, 0 trial rows,
  players_online empty.
