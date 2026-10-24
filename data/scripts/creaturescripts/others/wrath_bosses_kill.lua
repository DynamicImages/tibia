-- Wrath of the Emperor Quest (8.6) - Mission 10 boss kills
-- Ported from angelion-86 (data/creaturescripts/scripts/quests/wrath/bosses_kill.lua),
-- adapted to this fork's CreatureEvent revscript style. Bound via monster.events on
-- fury_of_the_emperor, wrath_of_the_emperor, scorn_of_the_emperor and
-- spite_of_the_emperor.
--
-- COMPLEMENTARY, not contradictory, to serving mission10_sceptre.lua (decision
-- TIER2-WAVEB-DECISIONS-2026-10-24.md §2): the sceptre opens a seal (11427 -> 10797,
-- boss spawns, global 3189-3192 = 1); the kill re-seals it (10797 -> 11427, global
-- = 0) so the next player can summon that boss. Without the re-seal, the use branch
-- (which requires target id 11427) could never fire again. The killer is already
-- inside the room, so re-sealing strands nobody; the sceptre-on-11361 banish step
-- then advances BossStatus as serving code expects.
--
-- OTB-id caveat: 10797 / 11427 are NOT in our items.xml (the map itself carries
-- 11427 on the four seal tiles, UIDs 3193-3196). This handler works at OTB-id level
-- and invents no XML names. Globals are the bare numbers 3189-3192, identical in
-- ours (mission10's uid - 4) and angelion (Bosses.Fury/Wrath/Scorn/Spite) — no
-- Bosses table is added to GlobalStorageKeys. Transform ONLY if the tile currently
-- holds 10797: a 11427 tile is never touched, and the UID-stamped seal object
-- itself is never touched (the transform targets the door tile item, as angelion's).

local bosses = {
	["fury of the emperor"] = {
		position = Position(33048, 31085, 15),
		storage = 3189,
	},
	["wrath of the emperor"] = {
		position = Position(33094, 31087, 15),
		storage = 3190,
	},
	["scorn of the emperor"] = {
		position = Position(33095, 31110, 15),
		storage = 3191,
	},
	["spite of the emperor"] = {
		position = Position(33048, 31111, 15),
		storage = 3192,
	},
}

local bossesDeath = CreatureEvent("BossesKill")

function bossesDeath.onDeath(creature, corpse, killer, mostDamageKiller, lastHitUnjustified, mostDamageUnjustified)
	local bossConfig = bosses[creature:getName():lower()]
	if not bossConfig then
		return true
	end

	setGlobalStorageValue(bossConfig.storage, 0)
	local tile = Tile(bossConfig.position)
	if tile then
		local thing = tile:getItemById(10797)
		if thing then
			thing:transform(11427)
		end
	end
	return true
end

bossesDeath:register()
