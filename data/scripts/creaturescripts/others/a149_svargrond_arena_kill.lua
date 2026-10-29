-- A149 B5 (supporting) — Svargrond Arena kill event
-- No aid of its own. Required by b5_svargrond_arena.lua: when a player
-- kills an arena creature while Pit is 1-10 and Arena >= 1, the pit's
-- pillar is removed, a 25200 teleport is created at the pillar position,
-- Pit increments, and the player is told to head through the teleporter.
-- Without this event the arena can never advance past pit 1.
-- Source mechanism: research-inputs/orts2 data/lib/quests/svargrond_arena.lua
--   (kill logic; pillar/teleport ids 1354/5023 and the Victory line).
-- ATTACHMENT (coordinator to confirm at apply time): the kill event is
-- registered to each player at login via the SvargrondArenaLogin event
-- below, following the fork's droploot precedent
-- (data/scripts/creaturescripts/others/droploot.lua: DropLogin registers
-- DropLoot). If the coordinator prefers a different attachment point
-- (e.g. the existing login file), move the registerEvent call there and
-- drop the login event below.
-- Fork notes:
--   * Creature names are matched lowercased on both sides, so fork Title
--     Case display names match regardless of case.
--   * Pillar/teleport positions reuse the B5 pit geometry (same first-pit
--     anchors and offsets as b5_svargrond_arena.lua). The two files must
--     stay in sync if the geometry ever changes.
--   * The pillar effect after removal is POFF at the pillar position
--     (orts2's exact effect is not in the port notes — flagged).

local firstPitCenter = Position(32210, 31098, 7)
local firstPitPillarTp = Position(32204, 31098, 7)
local centerOffsets = { { 0, 0 }, { -14, 0 }, { -28, 0 }, { -42, 0 }, { -35, -14 }, { -21, -14 }, { -7, -14 }, { -14, -28 }, { -28, -28 }, { -21, -41 } }
local arenaCreatures = {}
local function addCreatures(names)
	for _, name in ipairs(names) do
		arenaCreatures[name:lower()] = true
	end
end
addCreatures({ "Frostfur", "Bloodpaw", "Bovinus", "Achad", "Colerian the Barbarian", "The Hairy One", "Axeitus Headbanger", "Rocky", "Cursed Gladiator", "Orcus the Cruel" })
addCreatures({ "Avalanche", "Kreebosh the Exile", "The Dark Dancer", "The Hag", "Slim", "Grimgor Guteater", "Drasilla", "Spirit of Earth", "Spirit of Water", "Spirit of Fire" })
addCreatures({ "Webster", "Darakan the Executioner", "Norgle Glacierbeard", "The Pit Lord", "Svoren the Mad", "The Masked Marauder", "Gnorre Chyllson", "Fallen Mooh'tah Master Ghar", "Deathbringer", "The Obliverator" })

local arenaKill = CreatureEvent("SvargrondArenaKill")
arenaKill:type("kill")
function arenaKill.onKill(creature, target)
	local player = creature:getPlayer()
	local monster = target and target:getMonster()
	if not player or not monster then
		return true
	end
	if not arenaCreatures[monster:getName():lower()] then
		return true
	end
	local pit = player:getStorageValue(Storage.SvargrondArena.Pit)
	local arena = player:getStorageValue(Storage.SvargrondArena.Arena)
	if pit < 1 or pit > 10 or arena < 1 then
		return true
	end
	local offset = centerOffsets[pit]
	local pillarTp = Position(firstPitPillarTp.x + offset[1], firstPitPillarTp.y + offset[2], firstPitPillarTp.z)
	local pillarTile = Tile(pillarTp)
	local pillar = pillarTile and pillarTile:getItemById(1354)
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
arenaKill:register()

local arenaLogin = CreatureEvent("SvargrondArenaLogin")
function arenaLogin.onLogin(player)
	player:registerEvent("SvargrondArenaKill")
	return true
end
arenaLogin:register()
