# Batch 3 — report (2026-10-24, twin only)

Members (11): Kitty, Lizard Gate Guardian, Lonely Deer, Lonely Polar
Bear, Lonely Rotworm, Lonely Scorpion, Lonely Snake, Lonely Souleater,
Mad Sheep, Mahatheb, Mr Gulos. Full machine report: `report.json`.

## Conversion
- converted_ok (8): Kitty, Lizard Gate Guardian, Lonely Deer, Lonely
  Polar Bear, Lonely Rotworm, Lonely Scorpion, Lonely Souleater, Mad
  Sheep
- converted_collision (1): Mahatheb — exact duplicate of
  quests/ancient_tombs/mahatheb.lua (same name AND same lookType 65).
  Deploy-exclude. Its file adds no new monster type: boot counted
  1820, not 1821 (1810 + 10 new; the duplicate merges).
- corpse_broken (2), both lootless so cosmetic-only:
  - Lonely Snake → 3998 "dead snake" (majority usage) — but NO fork
    dead-snake id has containerSize, so no container corpse exists in
    fork space at all; the fork's own snakes share the gap.
  - Mr Gulos → 3143 "golden trash" (single candidate), non-container,
    no alternative.
- Lonely Souleater fixed during this batch: source corpse "dissolved
  souleater" has no fork item; added the rename
  lonely souleater → Souleater (fork Souleater corpse 11675, container).
  This required a second fix: `_fork_monster_corpses` now also reads
  the name from `createMonsterType("X")` — new-format fork files
  (souleater.lua, mahatheb.lua) have no `monster.name =` line, so the
  old scan missed them entirely. Side effect, welcome: Mahatheb's
  corpse now keeps the fork's own 6004 "slain mummy" (same-name rule)
  instead of the earlier majority pick 4130.
- All 11 looktypes match the census exactly. Lizard Gate Guardian's
  8 loot entries all validated (gold 100%, 7643 60.7%, platinum
  21.4%, 5876 17.9%, 5881 14.3%, 10386 10.7%, 10384/10387 3.6%).

## Twin proof
- Boot 1820 ✔ (see Mahatheb note above); no loot warnings, no spawn
  warnings for any batch name.
- Spawns 11/11 with exact looktypes (125, 343, 31, 42, 26, 43, 28, 355,
  14, 65, 49). First round was on z=7 (the shared GmTester's saved
  position had moved there); the sample-kill round was re-done in the
  z=8 room after DB-setting GmTester back to (32096,32205,8).
- Sample kill (Lizard Gate Guardian, 44s, K2): corpse 10367 "dead
  lizard zaogun" capacity 10 OPENED with loot [5881, 7643, 3031 gold]
  — all inside the mapped fork set; absences (platinum 43%,
  5876 36%, 10386 21%, 10384/10387 7% each) are ordinary chance misses.
- Failed first LGG attempt (timeout, no kill): knights landed on
  different floors (K1 temple-fallback, K2 z=8) while LGG was on z=7.
  Lesson recorded: the god's floor sets the summon floor; knights
  must be DB-set to the same floor's proven tiles.

## Cleanup + baseline (verified)
- trial-batch-3/ removed, trial accounts/players deleted, restart:
  boot 1810 ✔, accounts 2, players 12, 0 trial rows.
