-- A149 B5 (supporting) — Svargrond Arena boss death event (onDeath)
-- Rewritten run 155 (probe v9): the original onKill + login registration
-- could never advance the pit when the killer was not the arena player —
-- onKill reads the KILLER's Pit/Arena storages, and a god (or a summon,
-- or another player) landing the last hit has Pit=-1, so the handler
-- returned early. Probe v9 proved it: Frostfur died to the god's exori
-- frigo (killed=True) and the pillar stayed, no 25200 teleport, Pit 1.
-- Canary's design (the spec's fallback): onDeath on the MonsterType.
-- The death event knows the BOSS (name -> arena/pit), finds the PLAYER
-- in that pit (spectators around the pit center whose Pit/Arena match),
-- and advances THAT player — whoever landed the killing blow. Bound via
-- monster.events on all 30 arena boss types (azerus_kill.lua precedent:
-- CreatureEvent with onDeath, no explicit type() call, monster.events
-- in the monster file).
-- Source mechanism: research-inputs/orts2 data/lib/quests/svargrond_arena.lua
--   (kill logic; pillar/teleport ids 1841/5023 and the Victory line).
--   Pillar id VERIFIED run 155: the map holds item 1841 ("stone") at all
--   10 pillarTp positions; 1354 never appears in the arena.
-- The old onKill is GONE (not kept alongside): keeping both would
-- double-fire on a real player kill (pillar removed twice, two 5023s,
-- Pit+2). One mechanism only.

local firstPitCenter = Position(32210, 31098, 7)
local firstPitPillarTp = Position(32204, 31098, 7)
local centerOffsets = { { 0, 0 }, { -14, 0 }, { -28, 0 }, { -42, 0 }, { -35, -14 }, { -21, -14 }, { -7, -14 }, { -14, -28 }, { -28, -28 }, { -21, -41 } }
-- Boss name (lowercased) -> { arena, pit }. Names are unique per
-- (arena, pit); the lists match the movement file's ARENA table exactly.
local bossPit = {}
local function addBosses(arena, names)
	for pit, name in ipairs(names) do
		bossPit[name:lower()] = { arena = arena, pit = pit }
	end
end
addBosses(1, { "Frostfur", "Bloodpaw", "Bovinus", "Achad", "Colerian the Barbarian", "The Hairy One", "Axeitus Headbanger", "Rocky", "Cursed Gladiator", "Orcus the Cruel" })
addBosses(2, { "Avalanche", "Kreebosh the Exile", "The Dark Dancer", "The Hag", "Slim", "Grimgor Guteater", "Drasilla", "Spirit of Earth", "Spirit of Water", "Spirit of Fire" })
addBosses(3, { "Webster", "Darakan the Executioner", "Norgle Glacierbeard", "The Pit Lord", "Svoren the Mad", "The Masked Marauder", "Gnorre Chyllson", "Fallen Mooh'tah Master Ghar", "Deathbringer", "The Obliverator" })

local function pitCenter(pit)
	local offset = centerOffsets[pit]
	return Position(firstPitCenter.x + offset[1], firstPitCenter.y + offset[2], firstPitCenter.z)
end

local function pitPillarTp(pit)
	local offset = centerOffsets[pit]
	return Position(firstPitPillarTp.x + offset[1], firstPitPillarTp.y + offset[2], firstPitPillarTp.z)
end

local arenaDeath = CreatureEvent("SvargrondArenaDeath")
function arenaDeath.onDeath(creature, corpse, killer, mostDamageKiller, lastHitUnjustified, mostDamageUnjustified)
	local where = bossPit[creature:getName():lower()]
	if not where then
		return true
	end
	local pit, arena = where.pit, where.arena
	-- The player in this pit (Pit/Arena match the boss's). The enter
	-- handler's occupant check guarantees at most one player per pit.
	local center = pitCenter(pit)
	local spectators = Game.getSpectators(center, false, false, 5, 5, 5, 5)
	local player = nil
	for _, spectator in ipairs(spectators) do
		local candidate = spectator:getPlayer()
		if candidate and candidate:getStorageValue(Storage.SvargrondArena.Pit) == pit
			and candidate:getStorageValue(Storage.SvargrondArena.Arena) == arena then
			player = candidate
			break
		end
	end
	if not player then
		return true
	end
	local pillarTp = pitPillarTp(pit)
	local pillarTile = Tile(pillarTp)
	local pillar = pillarTile and pillarTile:getItemById(1841)
	if pillar then
		pillar:remove()
	end
	local teleport = Game.createItem(5023, 1, pillarTp)
	if teleport then
		teleport:setActionId(25200)
	end
	pillarTp:sendMagicEffect(CONST_ME_POFF)
	player:setStorageValue(Storage.SvargrondArena.Pit, pit + 1)
	player:say("Victory! Head through the new teleporter into the next room.", TALKTYPE_MONSTER_SAY)
	return true
end
arenaDeath:register()
