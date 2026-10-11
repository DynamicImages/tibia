-- RevScript conversion (mechanical) of data/actions/scripts/quests/paradox_tower_switches.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local paradoxTowerSwitches = Action()

-- Paradox Tower Quest (Edron paradox tower) -- lever/switch mechanics
-- Registered on actionids 4109-4112 (from the 7.4 Full Global actions.xml).
-- Modern TFS 1.x OO port of the 7.4 scripts:
--   switch/main/paradox_tower_switches.lua (aid 4109, six switches)
--   switch/main/paradox_ghoul_box.lua     (aid 4110, ghoul-box switch)
--   switch/main/paradox_fruit_switch.lua  (aid 4111, fruit switch)
--   switch/main/paradox_chess_switch.lua   (aid 4112, chess switch)
--
-- Item IDs verified against this datapack's data/items/items.xml:
--   lever = 1945/1946, ladder = 1386, crate = 1739, skull = 2229,
--   melon = 2682, banana = 2676, cherry = 2679, red apple = 2674,
--   grapes = 2681, coconut = 2678, white knight = 2628, black knight = 2634.
--
-- All coordinates are verbatim from the 7.4 source scripts (real Edron map
-- positions on tower floors z3-z6).
--
-- MAP NOTE (2026-10-09): our world.otbm is a small custom map
-- (x 722-1285, y 791-1344) -- Edron and the paradox tower do not exist in it.
-- These actions are registered and dormant until the tower is mapped;
-- no coordinates were invented.

local LEVER_OFF = 1945
local LEVER_ON = 1946
local LADDER = 1386
local CRATE = 1739

-- aid 4109: the six switches must read ON,ON,OFF,OFF,ON,OFF to open the ladder
local sixSwitches = {
	{pos = Position(32476, 31900, 6), state = LEVER_ON},
	{pos = Position(32477, 31900, 6), state = LEVER_ON},
	{pos = Position(32478, 31900, 6), state = LEVER_OFF},
	{pos = Position(32479, 31900, 6), state = LEVER_OFF},
	{pos = Position(32480, 31900, 6), state = LEVER_ON},
	{pos = Position(32481, 31900, 6), state = LEVER_OFF},
}
local sixSwitchesLadder = Position(32479, 31903, 6)

local function sixSwitchesCorrect()
	for _, switch in ipairs(sixSwitches) do
		local tile = Tile(switch.pos)
		if not tile or not tile:getItemById(switch.state) then
			return false
		end
	end
	return true
end

local function tryCreateLadder(position)
	local tile = Tile(position)
	if tile and not tile:getItemById(LADDER) then
		Game.createItem(LADDER, 1, position)
	end
end

-- aid 4111: the six fruits must lie in order: melon, banana, cherry,
-- red apple, grapes, coconut (x 32476-32481, y 31900, z 4)
local fruits = {
	{pos = Position(32476, 31900, 4), id = 2682}, -- melon
	{pos = Position(32477, 31900, 4), id = 2676}, -- banana
	{pos = Position(32478, 31900, 4), id = 2679}, -- cherry
	{pos = Position(32479, 31900, 4), id = 2674}, -- red apple
	{pos = Position(32480, 31900, 4), id = 2681}, -- grapes
	{pos = Position(32481, 31900, 4), id = 2678}, -- coconut
}
local fruitLadder = Position(32476, 31904, 4)

-- aid 4112: white knight token and black knight token must stand on their tiles
local chessWhites = {pos = Position(32478, 31903, 3), id = 2628} -- white knight
local chessBlacks = {pos = Position(32479, 31903, 3), id = 2634} -- black knight
local chessLadder = Position(32479, 31904, 3)

local function toggleLever(item)
	if item:getId() == LEVER_OFF then
		item:transform(LEVER_ON)
	else
		item:transform(LEVER_OFF)
	end
end

local function onSixSwitches(player, item)
	if sixSwitchesCorrect() then
		toggleLever(item)
		tryCreateLadder(sixSwitchesLadder)
	else
		player:sendCancelMessage("The switch seems to be stuck.")
	end
	return true
end

local function onGhoulBoxSwitch(player, item)
	if item:getId() == LEVER_OFF then
		Game.createItem(CRATE, 1, Position(32479, 31901, 5))
		item:transform(LEVER_ON)
	else
		player:sendCancelMessage("The switch seems to be stuck.")
	end
	return true
end

local function onFruitSwitch(player, item)
	if item:getId() ~= LEVER_OFF then
		player:sendCancelMessage("The switch seems to be stuck.")
		return true
	end
	for _, fruit in ipairs(fruits) do
		local tile = Tile(fruit.pos)
		if not tile or not tile:getItemById(fruit.id) then
			player:sendCancelMessage("The switch seems to be stuck.")
			return true
		end
	end
	for _, fruit in ipairs(fruits) do
		Tile(fruit.pos):getItemById(fruit.id):remove()
	end
	tryCreateLadder(fruitLadder)
	item:transform(LEVER_ON)
	return true
end

local function onChessSwitch(player, item)
	if item:getId() ~= LEVER_OFF then
		player:sendCancelMessage("The switch seems to be stuck.")
		return true
	end
	local whiteTile = Tile(chessWhites.pos)
	local blackTile = Tile(chessBlacks.pos)
	local white = whiteTile and whiteTile:getItemById(chessWhites.id)
	local black = blackTile and blackTile:getItemById(chessBlacks.id)
	if not white or not black then
		player:sendCancelMessage("The switch seems to be stuck.")
		return true
	end
	white:remove()
	black:remove()
	tryCreateLadder(chessLadder)
	item:transform(LEVER_ON)
	return true
end

function paradoxTowerSwitches.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local actionId = item:getActionId()
	if actionId == 4109 then
		return onSixSwitches(player, item)
	elseif actionId == 4110 then
		return onGhoulBoxSwitch(player, item)
	elseif actionId == 4111 then
		return onFruitSwitch(player, item)
	elseif actionId == 4112 then
		return onChessSwitch(player, item)
	end
	return false
end

paradoxTowerSwitches:aid(4109, 4110, 4111, 4112)
paradoxTowerSwitches:register()
