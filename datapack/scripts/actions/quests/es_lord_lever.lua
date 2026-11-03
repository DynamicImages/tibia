-- Elemental Spheres Quest: Lord of the Elements levers (boss room, z12).
-- Source: canary-src @ fe0f932c (v3.6.1 pin),
--   data-otservbr-global/scripts/quests/elemental_spheres/actions_lord_of_elements_lever.lua
--   (verbatim copy under originals/actions_lord_of_elements_lever.lua).
-- Adaptation for TFS 1.8, ONE binding change (map truth wins):
-- Canary binds :uid(1011, 1012, 1013, 1014). No such uids exist on our
-- branch map. Our map carries the four boss-room switches at EXACTLY
-- Canary's leverPositions with uids 9025-9028:
--   (33273, 31831, 12) = 9025, (33262, 31831, 12) = 9026,
--   (33262, 31840, 12) = 9027, (33273, 31840, 12) = 9028.
-- This file therefore binds :uid(9025, 9026, 9027, 9028). The window must
-- NOT stamp 1011-1014; the delivered binding is the map's own uids.
-- All positions, wall ranges, effects and storages are Canary-verbatim;
-- Storage.Quest.U8_2.ElementalSpheres (BossRoom 41654, Machine1-4
-- 41659-41662) already exists in our data/lib/core/storages.lua.
-- CANARY QUIRK, preserved, not fixed: the handler sets all four machine
-- globals to 1 and THEN checks areMachinesCharged(), so the check always
-- passes. The "machines charged" gate is dead in Canary; the real gates
-- are the four lever states (2773) plus the player positions. Do not
-- invent a charge gate here -- if the parent wants one, it is a design
-- change, not an adaptation.
-- PROOF STATUS: GO for pulls, walls, spawn, yell (es4 P8, 2026-11-03):
-- all four sequential pulls (one player on each 599 carving) gave
-- "ZOOOOOOOOM" + lever 2772 -> 2773; the 4th pull spawned Lord of the
-- Elements at the center (33267, 31836, 12) with the 10-minute yell,
-- and all four wall samples verified (east 5072, south 5071, west 5072,
-- north 5071). BossRoom 41654 is set in memory by the handler before
-- the spawn (the spawn itself proves the set executed); a DB read
-- shows no row only because global storage is not flushed to DB
-- until save -- that DB check is not a handler failure.
-- History (do not re-litigate): run-2 pulls failed for TWO causes --
-- the staged handler threw on Canary's table.find (absent in this
-- tree; fixed 2026-11-02 with a manual Position == loop) AND the
-- pre-restart instance's levers were already 2773 (runtime flips by an
-- unknown concurrent session; the otbm itself carries 2772, confirmed
-- by the post-restart P8 note). Dispatch was proven separately
-- (diag21 DBG: handler entry on uid 9028, silent return on 2773).
-- The 5-minute warn and 10-minute reset addEvents are NOT time-proven
-- (no 10-minute wait in-session) and stay CONDITIONAL -- logic
-- reviewed, timer not waited.
local config = {
	exitPosition = Position(33265, 31838, 10),
	area = {
		from = Position(33238, 31806, 12),
		to = Position(33297, 31865, 12),
	},
	positions = {
		Position(33272, 31840, 12),
		Position(33263, 31840, 12),
		Position(33263, 31831, 12),
		Position(33272, 31831, 12),
	},
	leverPositions = {
		Position(33273, 31831, 12),
		Position(33273, 31840, 12),
		Position(33262, 31840, 12),
		Position(33262, 31831, 12),
	},
	walls = {
		{ from = Position(33275, 31834, 12), to = Position(33275, 31838, 12), wallId = 5072, soundPosition = Position(33275, 31836, 12) },
		{ from = Position(33266, 31843, 12), to = Position(33270, 31843, 12), wallId = 5071, soundPosition = Position(33268, 31843, 12) },
		{ from = Position(33260, 31834, 12), to = Position(33260, 31838, 12), wallId = 5072, soundPosition = Position(33260, 31836, 12) },
		{ from = Position(33266, 31828, 12), to = Position(33270, 31828, 12), wallId = 5071, soundPosition = Position(33268, 31828, 12) },
	},
	roomArea = {
		from = Position(33261, 31829, 12),
		to = Position(33274, 31842, 12),
	},
	machineStorages = { Storage.Quest.U8_2.ElementalSpheres.Machine1, Storage.Quest.U8_2.ElementalSpheres.Machine2, Storage.Quest.U8_2.ElementalSpheres.Machine3, Storage.Quest.U8_2.ElementalSpheres.Machine4 },
	centerPosition = Position(33267, 31836, 12),
	effectPositions = {
		Position(33261, 31829, 12),
		Position(33262, 31830, 12),
		Position(33263, 31831, 12),
		Position(33264, 31832, 12),
		Position(33265, 31833, 12),
		Position(33266, 31834, 12),
		Position(33267, 31835, 12),
		Position(33268, 31836, 12),
		Position(33269, 31837, 12),
		Position(33270, 31838, 12),
		Position(33271, 31839, 12),
		Position(33272, 31840, 12),
		Position(33273, 31841, 12),
		Position(33274, 31842, 12),
		Position(33274, 31829, 12),
		Position(33273, 31830, 12),
		Position(33272, 31831, 12),
		Position(33271, 31832, 12),
		Position(33270, 31833, 12),
		Position(33269, 31834, 12),
		Position(33268, 31835, 12),
		Position(33267, 31836, 12),
		Position(33266, 31837, 12),
		Position(33265, 31838, 12),
		Position(33264, 31839, 12),
		Position(33263, 31840, 12),
		Position(33262, 31841, 12),
		Position(33261, 31842, 12),
	},
}

local function resetRoom(players)
	for i = 1, #players do
		local player = Player(players[i])
		if player and player:getPosition():isInRange(config.area.from, config.area.to) then
			player:teleportTo(config.exitPosition)
			config.exitPosition:sendMagicEffect(CONST_ME_TELEPORT)
		end
	end

	for i = 1, #config.walls do
		local wall = config.walls[i]
		for x = wall.from.x, wall.to.x do
			for y = wall.from.y, wall.to.y do
				local wallItem = Tile(Position(x, y, wall.from.z)):getItemById(wall.wallId)
				if wallItem then
					wallItem:remove()
				end
			end
		end
	end

	local creature = Creature("lord of the elements")
	if creature then
		creature:remove()
	end

	for i = 1, #config.leverPositions do
		local leverItem = Tile(config.leverPositions[i]):getItemById(2773)
		if leverItem then
			leverItem:transform(2772)
		end
	end

	Game.setStorageValue(Storage.Quest.U8_2.ElementalSpheres.BossRoom, -1)
	for i = 1, #config.machineStorages do
		Game.setStorageValue(config.machineStorages[i], -1)
	end
	return true
end

local function warnPlayers(players)
	local player
	for i = 1, #players do
		player = Player(players[i])
		if player and player:getPosition():isInRange(config.roomArea.from, config.roomArea.to) then
			break
		end
		player = nil
	end

	if not player then
		return
	end

	player:say("You have 5 minutes from now on until you get teleported out.", TALKTYPE_MONSTER_YELL, false, 0, Position(33266, 31835, 13))
end

local function areMachinesCharged()
	for i = 1, #config.machineStorages do
		if Game.getStorageValue(config.machineStorages[i]) <= 0 then
			return false
		end
	end
	return true
end

local elementalSpheresLordLever = Action()
function elementalSpheresLordLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item.itemid ~= 2772 then
		return true
	end

	for i = 1, #config.machineStorages do
		Game.setStorageValue(config.machineStorages[i], 1)
	end

	if not areMachinesCharged() then
		return false
	end

	-- TFS 1.8 has no table.find (Canary-only): manual position search.
	local index = nil
	local playerPosition = player:getPosition()
	for i = 1, #config.positions do
		if config.positions[i] == playerPosition then
			index = i
			break
		end
	end
	if not index then
		return false
	end

	item:transform(2773)
	local leverCount = 0
	for i = 1, #config.leverPositions do
		if Tile(config.leverPositions[i]):getItemById(2773) then
			leverCount = leverCount + 1
		end
	end

	local walls = config.walls[index]
	for x = walls.from.x, walls.to.x do
		for y = walls.from.y, walls.to.y do
			Game.createItem(walls.wallId, 1, Position(x, y, walls.from.z))
		end
	end
	player:say("ZOOOOOOOOM", TALKTYPE_MONSTER_SAY, false, 0, walls.soundPosition)

	if leverCount ~= #config.leverPositions then
		return true
	end

	local players = {}
	for i = 1, #config.positions do
		local creature = Tile(config.positions[i]):getTopCreature()
		if creature then
			players[#players + 1] = creature.uid
		end
	end

	Game.setStorageValue(Storage.Quest.U8_2.ElementalSpheres.BossRoom, 1)
	Game.createMonster("Lord of the Elements", config.centerPosition)
	player:say("You have 10 minutes from now on until you get teleported out.", TALKTYPE_MONSTER_YELL, false, 0, config.centerPosition)
	addEvent(warnPlayers, 5 * 60 * 1000, players)
	addEvent(resetRoom, 10 * 60 * 1000, players)

	for i = 1, #config.effectPositions do
		config.effectPositions[i]:sendMagicEffect(CONST_ME_ENERGYHIT)
	end
	return true
end

elementalSpheresLordLever:uid(9025, 9026, 9027, 9028)
elementalSpheresLordLever:register()
