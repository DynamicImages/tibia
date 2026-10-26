# Batch 6 — report (2026-10-25, twin only)

Members (10): The Ruthless Herald, Thief, Tibia Bug, Tzumrah The
Dazzler, Undead Jester, Weak Eclipse Knight, Weak Gloombringer, Weak
Harbinger of Darkness, Weak Spawn of Despair, World Bug. Full machine
report: `report.json`.

## Conversion
- converted_ok (6): The Ruthless Herald, Thief, Weak Eclipse Knight,
  Weak Gloombringer, Weak Harbinger of Darkness, Weak Spawn of
  Despair
- loot_mismatch (2):
  - Tibia Bug (2/3): "Surprise Bag (Blue)" 6570 and "Surprise Bag
    (Red)" 6571 — NO fork item with those names at all (the fork
    lacks surprise bags). Kept source ids (load silently, wrong
    items). Corpse 5990 "dead bug" kept_valid, container.
  - Undead Jester (4/17): "Part of a Jester Doll" × 4 (source
    9696–9699) vs fork's FOUR parts (8781–8784) — all four share
    one name, so no mapping is evidence-backed; all four kept
    (NOT guessed by order). Other 13 entries resolved. Corpse 6081
    majority_usage, container.
- loot_unverified (1): World Bug — same two surprise bags
  (6570/6571) from an id-only source; the bridge resolved the
  names ("surprise bag (blue/red)") but the fork lacks them, so
  kept. Same root cause as Tibia Bug, different status label
  (id-only vs named source). Corpse 5990 kept_valid.
- corpse_broken (1): Tzumrah The Dazzler — "slain enlightened
  cultist" 20391 has no fork candidates and no fork name; kept
  20391 (dangling id, not in fork items.xml). Its 2 loot entries
  remapped fine. Deploy-blocker for the corpse only.
- All 10 looktypes match the census (237, 134, 45, 193, 273, 234,
  12, 244, 322, 45). Weak variants share their strong counterparts'
  looks (Gloombringer 12, Harbinger 244, Spawn 322), as expected.
  Tibia Bug and World Bug share lt 45 and corpse 5990 — twin
  entries, same surprise-bag gap.
- No collisions in this batch.

## Twin proof
- Boot 1820 ✔ (1810 + 10, no collisions). No loot warnings for
  batch names (all kept ids load silently).
- Spawns 10/10 NAME-MATCHED with exact looktypes. Round 1: 5
  appeared, 4 room-blocked, and World Bug FALSELY "appeared" via
  the looktype fallback (it matched the already-present Tibia Bug,
  same lt 45). The fallback is now guarded: it only matches a cid
  that appeared with this summon (`before_lt` set). Round 2 (after
  the fix): Weak Harbinger 244 and World Bug 45 both appeared by
  NAME (stacked on Tibia Bug's tile). The round-1 World Bug entry
  is void; the round-2 name match is the proof.
- Sample kill (Undead Jester, 355 HP, fresh knight TrialKnight8):
  corpse "dead human" 6081 capacity 10 OPENED at (32099,32205,8)
  — Jester had wandered east out of the room and was chased down
  there — loot [3578], the 59.3% top drop, inside the mapped fork
  set. The 4 kept doll parts (3.8% each) did not roll, as expected
  most of the time. Evidence: `fight_jester.json`.
- Weak Spawn of Despair sample attempt FAILED (300s, no kill):
  both knights spent the fight walking (166 walk packets, 1 attack
  each) chasing a wandered target they never cornered. Lesson:
  the fight harness only kills targets that stay put or die fast
  — wanderers defeat the greedy chase. The batch sample was
  switched to Jester (355 HP, dies in a few landed hits) instead.
  Weak Spawn itself is converted_ok (loot + corpse fine); only
  its sample kill failed, for harness reasons.
- Thief kill (60 HP) succeeded; Herald/Tibia Bug kills failed
  with NO MONSTER (knights temple-fell on immediate re-login —
  ghost-blocked, see batch 5 lesson). Room-management kills must
  use fresh knights, not just-logged-out ones.

## Twin-operation lessons (new this batch)
- God-survey creature lists are UNRELIABLE for verdicts: stale
  entries persist (removals can't be told from item removals),
  looktypes go 0/stale for known creatures, and cids recycle.
  The survey "found" two World Bugs and wrong looktypes (Tzumrah
  60, Tibia Bug 60) that meant nothing. Verdicts come only from
  spawn_proof name-matches at summon time, boot counts, and kill
  evidence — never from a survey dump.
- /m stacking is now well-attested (5 cases: batch-4
  Poisonthrower, batch-5 Dragon/Knight/Whopper, batch-6
  Harbinger/World Bug). "Not enough room" is NOT simply "all
  adjacent tiles full" — the exact placement rule is still
  unknown, but stacking means a room-blocked result is worth one
  retry, not a verdict.

## Cleanup + baseline (verified)
- trial-batch-6/ removed, all knight pairs deleted, restart:
  boot 1810 ✔, accounts 2, players 12, 0 trial rows,
  players_online empty.
