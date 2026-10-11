-- RevScript conversion (mechanical) of data/movements/scripts/Quests/paradox_tower_entrance.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local paradoxTowerEntrance = MoveEvent()

-- Paradox Tower Quest (Edron paradox tower) -- tower access mechanics
-- Registered on StepIn actionids 50003, 50006, 50014.
-- Modern TFS 1.x OO port of the realots 7.7 scripts by Nottinghster:
--   movements/scripts/Paradox Tower Quest/paradox_entrance.lua (aid 50014)
--   movements/scripts/Paradox Tower Quest/paradox_lvl1.lua     (aid 50003)
--   movements/scripts/Paradox Tower Quest/paradox_deadtree.lua (aid 50006)
--
-- Item IDs verified against this datapack's data/items/items.xml:
--   skull = 2229, poison gas = 1490 (7.x "poison field", kept verbatim),
--   jungle grass = 2782 (7.x "bush"), stone = 1293 (7.x id 1304, remapped by
--   name -- 1304 does not exist in this 8.6 items.xml), stairs = 1385.
--
-- All coordinates are verbatim from the reference scripts (real Edron map
-- positions).
--
-- MAP NOTE (2026-10-09): our world.otbm is a small custom map
-- (x 722-1285, y 791-1344) -- Edron and the paradox tower do not exist in it.
-- These movevents are registered and dormant until the tower is mapped;
-- no coordinates were invented.

local SKULL = 2229
local POISON_FIELD = 1490
local BUSH = 2782
local STONE = 1293
local STAIRS = 1385

-- aid 50014: entrance -- four skulls on the tiles open the way in
local skullPositions = {
	Position(32563, 31957, 1),
	Position(32565, 31957, 1),
	Position(32567, 31957, 1),
	Position(32569, 31957, 1),
}
local towerEntrance = Position(32481, 31926, 7)

local function onEntrance(player)
	for _, pos in ipairs(skullPositions) do
		local tile = Tile(pos)
		if not tile or not tile:getItemById(SKULL) then
			return true
		end
	end
	for _, pos in ipairs(skullPositions) do
		Tile(pos):getItemById(SKULL):remove()
		Game.createItem(POISON_FIELD, 1, pos)
		pos:sendMagicEffect(CONST_ME_MAGIC_RED)
	end
	player:teleportTo(towerEntrance)
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

-- aid 50003: level 1 -- the stone by the bush turns into stairs for 45 seconds
local bushPosition = Position(32478, 31906, 7)
local stonePosition = Position(32478, 31902, 7)

local function onLevelOne(player)
	local bushTile = Tile(bushPosition)
	local stoneTile = Tile(stonePosition)
	local stone = stoneTile and stoneTile:getItemById(STONE)
	if bushTile and bushTile:getItemById(BUSH) and stone then
		stone:transform(STAIRS)
		addEvent(function(pos)
			local tile = Tile(pos)
			local stairs = tile and tile:getItemById(STAIRS)
			if stairs then
				stairs:transform(STONE)
			end
		end, 45000, stonePosition)
	else
		player:sendCancelMessage(RETURNVALUE_NOTPOSSIBLE)
	end
	return true
end

-- aid 50006: dead tree trap -- 200 damage
local trapPosition = Position(32497, 31888, 7)

local function onDeadTree(player)
	player:addHealth(-200)
	trapPosition:sendMagicEffect(CONST_ME_HITBYFIRE)
	-- NOTE: the 7.x reference also showed red animated text "200" via
	-- doSendAnimatedText; this engine's Lua API does not expose animated text,
	-- so only the damage and the effect are ported.
	return true
end

function paradoxTowerEntrance.onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end

	local actionId = item:getActionId()
	if actionId == 50014 then
		return onEntrance(creature)
	elseif actionId == 50003 then
		return onLevelOne(creature)
	elseif actionId == 50006 then
		return onDeadTree(creature)
	end
	return true
end

paradoxTowerEntrance:type("stepin")
paradoxTowerEntrance:aid(50003, 50006, 50014)
paradoxTowerEntrance:register()
