# Batch 4 — report (2026-10-24/25, twin only)

Members (11): Museum Stone Golem, Nightslayer, Nutterfly, Old
Cockroach, Oodok Witchmaster, Overcharged Energy Element, Pink
Butterfly, Poisonthrower, purple butterfly, raid orc, Regenerating
Mass. Full machine report: `report.json`.

## Conversion
- converted_ok (4): Nightslayer, Old Cockroach, Oodok Witchmaster,
  Overcharged Energy Element
- loot_mismatch (1): Museum Stone Golem — "power ring": fork has TWO
  power rings (3050, 3087), both attributed, so the tiebreak cannot
  pick; kept the source-space id 2166 (loads silently, wrong item).
  Same class as spellbook/skull. Its corpse is fine: "split stone
  golem" 6005 has no fork name match, but 6005 IS the fork's own
  "dead stone golem" (container, decayTo 4133) — unmapped but
  coincidentally valid.
- corpse_broken (3), all lootless so cosmetic-only:
  - Nutterfly (source file otserv-archive "blue butterfly.xml";
    converted name is "Nutterfly", no collision) → 4378 "dead
    butterfly", non-container, no fork container-butterfly exists.
  - Pink Butterfly (otserv-archive XML; converted name is
    "Butterfly") → 4992 "exotic butterfly" via the Butterfly
    equivalent, non-container. ALSO exact-collision (below).
  - purple butterfly → 4992 "exotic butterfly" via the same
    equivalent, non-container. Name stays lowercase "purple
    butterfly" (no fork collision); lookType 213, same as Pink.
- converted_collision (2):
  - Pink Butterfly → name "Butterfly" collides exactly with the
    fork's Butterfly. Deploy-exclude.
  - Poisonthrower → exact collision with
    data/monsters/traps/poisonthrower.lua (the fork already has it).
    Converted file matches it (looktypeex 1560, item-based look).
    Deploy-exclude.
  - raid orc → name "orc", case-only vs the fork's "Orc". Boot
    proved the collision is REAL: 10 files added only 7 types
    (1817, not 1818) — the loader treats type names
    case-insensitively, so "orc" adds nothing. Deploy-exclude
    (or a rename decision for Jared).
- blocked_format (1): Regenerating Mass (lua only, no XML twin).
- Corpse mappings validated: Nightslayer 3058→6081 (dead human,
  container), Old Cockroach 4296→7763 (dead cockroach, container 8,
  decayTo 0), Oodok 6055 kept (dead dworc, container 10, decayTo
  4369), Overcharged 8966→8138 (remains of an elemental, container)
  via the Overcharged Energy Elemental rename equivalent, raid orc
  4001 kept (dead orc, container).
- All looktypes match the census (67, 152, 227, 229, 214, 290, 213,
  None/1560, 213, 5). Raid orc's census looktype was unrecorded;
  converted 5 matches Orc's.

## Twin proof
- Boot 1817 ✔ three times (1810 + 7 new types; Pink/Poisonthrower
  dups +0, raid orc case-collision +0). No loot warnings for batch
  names; no world-spawn warnings for the Butterfly/Poisonthrower
  duplicates (neither has world spawns — unlike batch 1's Beholder).
- Spawns 10/10 with exact looktypes. Round 1: 6 appeared, 4
  room-blocked ("There is not enough room."). The god sits on the
  room's west edge, so /m only reaches the 5 in-room adjacent tiles
  (one stack allowed 6 in round 1). After an external restart
  emptied the room, the 4 remaining were summoned first and all
  appeared.
- Sample kill (Oodok Witchmaster, 1s, fresh knight TrialKnight4):
  corpse "dead dworc" 6055→4369 decay chain working, capacity 10,
  loot [3403, 3116, 268, 266, 3035 platinum, 3031 gold] — all inside
  the mapped fork set (gold 100%, platinum 91%, 268/266 ~50% each;
  3116/3403 are 2.3%-chance hits, lucky). Evidence:
  `fight_oodok2.json`, `open_oodok.json`.

## Twin-operation lessons (new this batch)
- Stale-knight trap: TrialKnight/TrialKnight2 stopped landing on
  their DB positions (temple fallback despite correct DB rows).
  Fresh characters (TrialKnight3/4, new accounts 900003/900004)
  landed correctly on the same tiles. Rule: when a trial knight
  starts temple-falling, mint a fresh pair instead of debugging
  the stale one. `twin_db.py create_knights2/delete_trials2`;
  `batch_fight.py` and `clear_room.py` accept FIGHT_ACCTS.
- Logout overwrites position: every script logout saves the logout
  position, so `set_position` must immediately precede every fight.
- The twin was SIGKILLed twice mid-batch (00:07:44, 00:13:32 UTC,
  status 9/KILL, systemd auto-restart) — looks like OOM pressure
  (VM load ~20, 141 MB free at check). Work in short bursts;
  `spawn_proof.py` filtered runs append to the existing JSON, so
  partial progress survives a kill.
- `spawn_proof.json` structure is `display -> {observed: {cid, pos,
  looktype, looktypeex}, ...}` — not flat looktype keys.

## Cleanup + baseline (verified)
- trial-batch-4/ removed, both knight pairs deleted, restart:
  boot 1810 ✔, accounts 2, players 12, 0 trial rows,
  players_online empty.
