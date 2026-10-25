# Deployment-needs review (2026-10-25, read-only analysis)

Question: does live actually NEED any of the 65 converted monsters, or was
the bulk program catalog completeness? Evidence from live content (the
`mateuzkl-86/data` tree, the deploy source — spawns, raids, scripted
creates, summon tables, boss mechanics, Grizzly Adams tasks, prey list).
Nothing was deployed for this review; batch outputs stay here until Jared
makes a deploy decision.

## Verdict

Largely: live already works. Only **4 of the 65** are needed by live
content. The reverse gaps are small (3 real items), not a hidden hole.

Mechanism finding: unknown spawn names are **silently dropped** — a fresh
baseline boot shows Monsters 1810, Spawns Loaded, and zero warnings for
the missing names. That is why the missing beholders never announced
themselves in logs. Batch 1 proved the other direction: once the Beholder
type existed, 24 of its spawn placements immediately started attempting.

## DEPLOY (4)

- **Beholder** — 249 spawn entries in `world-spawn.xml` (e.g. the lair at
  32966, 31484, 5), plus 9 + 8 per run in the `UndeadHordeDarashia` raid
  (registered in `raids.xml:40`), plus a prey-list entry. The bulk
  report's "collision" is RETRACTED: `old_bonelord.lua` defines type
  "Old Beholder"; its `monster.name = "Beholder"` line is dead,
  overwritten on the next line. There is no Beholder type today.
  Caveat: Beholder Eye/Shield/Helmet do not exist in fork items, so its
  loot has known gaps — but the spawns themselves are real.
- **Elder Beholder** — 38 spawn entries (e.g. 32967, 31478, 3). Same loot
  caveats (Eye/Shield/Helmet, Elder Beholder Tentacle absent; Spellbook
  ambiguous 648 vs 3101, kept unguessed).
- **Bone Beast** (converted name "bone beast") — the Darashia raid runs
  "Bone Beast" x2 in two areaspawns (4 per raid). Caveat: "skull" loot
  is 10-way ambiguous and was kept, not guessed.
- **Mad Sheep** — the spellwand action (item 651, registered) breaks and,
  33% x 75%, runs `Game.createMonster("Mad Sheep", ...)` in
  `scripts/actions/others/spellwand.lua:20`. Clean conversion, no loot
  or corpse gaps.

## DON'T-DEPLOY (61)

- Duplicates, already served: Butterfly (Pink Butterfly; the fork's
  Butterfly serves 70 spawns), orc (raid orc; the fork's Orc serves 325
  spawns and 5 raids — raid references resolve to it case-insensitively),
  Poisonthrower and Mahatheb (the fork already has both files).
- Armenius: its only monster-creation reference is the crystalserver NPC
  script, which is dormant. The live NPC (`Armenius.xml` ->
  `scripts/Armenius.lua`) never creates the monster.
- Zero live references anywhere (no spawns, raids, scripted creates,
  summon tables, tasks, or prey entries): Amarie, Arthei, Arthom The
  Hunter, Condensed Sin, Death Reaper, Flamecaller Zazrak, Gamemaster,
  Ghost Of A Planegazer, Ghostly Apparition, Gloombringer, Grodrik,
  Harbinger of Darkness, Hatebreeder, House Spider, Human, illusion,
  Kitty, Lizard Gate Guardian, Lonely Deer, Lonely Polar Bear, Lonely
  Rotworm, Lonely Scorpion, Lonely Snake, Lonely Souleater, Mr Gulos,
  Museum Stone Golem, Nightslayer, Nutterfly, Old Cockroach, Oodok
  Witchmaster, Overcharged Energy Element, purple butterfly, Servant
  Golem, Shadow of Boreth, Shadow of Lersatio, Shadow of Marziel,
  slime2, Somewhat Beatable Dragon, Spawn of Despair, Spirit of Light,
  The Black Knight, The Old Orc, The Old Whopper, The Ruthless Herald,
  Thief, Tibia Bug, Tzumrah The Dazzler, Undead Jester, Weak Eclipse
  Knight, Weak Gloombringer, Weak Harbinger of Darkness, Weak Spawn of
  Despair, World Bug.
- Format-blocked, nothing to deploy: example, Immune Azerus, Regenerating
  Mass.
- No Grizzly Adams task references any of the 65, and no fork monster
  summons any of them.

## NEEDED-BUT-NOT-CONVERTED (3 real, 1 junk)

- **Minion of Gaz'haragoth** — the Gaz'Haragoth boss room is live
  (`boss_room.lua`, lever AID 8890), and his summon table fires it at
  35% every 2s, up to 7. A shelf source exists (orts2
  `minion_of_gaz'haragoth.xml`, lookType 590), but DAT membership for
  590 is unconfirmed — it sits above the proven-portable ceiling of
  355 — so that check is owed before any follow-up conversion.
- **Demon (Goblin)** — 43 spawn entries in the z=13 demon area (e.g.
  32809, 32338, 13), silently dropped today. No shelf source anywhere,
  so this one needs authoring or a source find, not conversion.
- **paralyzethrower** — 1 spawn entry (33197, 31761, 11) in the
  boss-arena area next to Magicthrower. Trap monster, no shelf source;
  closest path is authoring it from the poisonthrower template.
- **lava hole** x13 — not a monster need. No source anywhere, and the
  entries sit in the Annihilon arena; almost certainly map-editor junk.
  Spawn-file cleanup, not a gap.

Dormant, so not counted as gaps: Glooth Anemone2 (Lisa has no spawn or
lever), and Killer Rabbit Summon, Lizard Dragon Priest2, Mindmasher
summon, Slime Summon, and Chest Guard (spell files nothing casts — their
bosses' summon tables use the served base forms). The 23 DAT-blocked
monsters are confirmed in none of the 65 and none of these proposals.
