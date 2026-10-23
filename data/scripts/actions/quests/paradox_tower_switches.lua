-- Paradox Tower - switch puzzles (actionids 4109-4112)
--
-- Rewritten 2026-10-23 (tier-1 ports). The previous version of this file
-- was written for the old custom map and carried raw 7.4 item ids
-- (lever 1945/1946, ladder 1386, crate 1739, chess 2628/2634) that mean
-- unrelated items in this fork's item space, so every switch answered
-- "The switch seems to be stuck." This rewrite ports the shelf design -
-- extracted-7.4's paradox switch set (aids 4109-4112), cross-checked
-- against realots-7.7's identical puzzle logic - onto the CURRENT
-- World.otbm, verified tile by tile against a fresh map dump:
--   4109: six switches in a row at (32476-32481, 31900, 6)
--   4110: ghoul-box switch at (32481, 31904, 5)
--   4111: fruit switch at (32479, 31905, 4)
--   4112: chess switch at (32478, 31904, 3)
-- Item ids in this fork's space (translated by name): switch 2772 (off)
-- / 2773 (on), ladder 1948 (the tower's own ladder item), crate 2471,
-- fruits melon 3593 / banana 3587 / cherry 3590 / red apple 3585 /
-- grapes 3592 / coconut 3589, chess pieces white knight 3537 /
-- black knight 3543. The chess pieces stand at (32481, 31903, 3) and
-- (32481, 31905, 3) on the current map (both shelf scripts name older
-- tiles). The fruit row at (32476-32481, 31900, 4) is EMPTY on the
-- current map - the check below is the shelf's, so the fruits must be
-- placed on the row (pre-placed in the shelf maps) for it to pass.
-- The quest-room reward chests are NOT handled here: they are generic
-- AID-2000 chests (uids 1275-1278) served by quests.lua.

local SWITCH_OFF = 2772
local SWITCH_ON = 2773
local LADDER = 1948
local CRATE = 2471

local function flipSwitch(item)
	item:transform(item:getId() == SWITCH_OFF and SWITCH_ON or SWITCH_OFF)
end

local function tileHasItem(position, itemId)
	local tile = Tile(position)
	return tile and tile:getItemById(itemId) ~= nil
end

local function ensureLadder(position)
	if not tileHasItem(position, LADDER) then
		Game.createItem(LADDER, 1, position)
	end
end

local function removeLadder(position)
	local tile = Tile(position)
	local ladder = tile and tile:getItemById(LADDER)
	if ladder then
		ladder:remove()
	end
end

-- 4109: six switches - pattern ON, ON, OFF, OFF, ON, OFF raises the ladder
local sixSwitches = {
	Position(32476, 31900, 6),
	Position(32477, 31900, 6),
	Position(32478, 31900, 6),
	Position(32479, 31900, 6),
	Position(32480, 31900, 6),
	Position(32481, 31900, 6),
}
local sixPattern = { true, true, false, false, true, false }
local sixLadderPosition = Position(32479, 31903, 6)

local sixAction = Action()
function sixAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	flipSwitch(item)

	local solved = true
	for i = 1, #sixSwitches do
		local tile = Tile(sixSwitches[i])
		local switch = tile and (tile:getItemById(SWITCH_ON) or tile:getItemById(SWITCH_OFF))
		if not switch or (switch:getId() == SWITCH_ON) ~= sixPattern[i] then
			solved = false
			break
		end
	end

	if solved then
		ensureLadder(sixLadderPosition)
	else
		removeLadder(sixLadderPosition)
	end
	return true
end

sixAction:aid(4109)
sixAction:register()

-- 4110: ghoul-box switch - flipping it on conjures the crate
local cratePosition = Position(32479, 31901, 5)

local ghoulAction = Action()
function ghoulAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getId() == SWITCH_OFF then
		flipSwitch(item)
		if not tileHasItem(cratePosition, CRATE) then
			Game.createItem(CRATE, 1, cratePosition)
		end
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The switch seems to be stuck.")
	end
	return true
end

ghoulAction:aid(4110)
ghoulAction:register()

-- 4111: fruit switch - the six fruits in order raise the ladder
local fruitRow = {
	{ position = Position(32476, 31900, 4), itemId = 3593 }, -- melon
	{ position = Position(32477, 31900, 4), itemId = 3587 }, -- banana
	{ position = Position(32478, 31900, 4), itemId = 3590 }, -- cherry
	{ position = Position(32479, 31900, 4), itemId = 3585 }, -- red apple
	{ position = Position(32480, 31900, 4), itemId = 3592 }, -- grapes
	{ position = Position(32481, 31900, 4), itemId = 3589 }, -- coconut
}
local fruitLadderPosition = Position(32476, 31904, 4)

local fruitAction = Action()
function fruitAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	flipSwitch(item)

	for i = 1, #fruitRow do
		if not tileHasItem(fruitRow[i].position, fruitRow[i].itemId) then
			return true
		end
	end

	ensureLadder(fruitLadderPosition)
	fruitLadderPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	return true
end

fruitAction:aid(4111)
fruitAction:register()

-- 4112: chess switch - both knights on their tiles raise the ladder
local chessPieces = {
	{ position = Position(32481, 31903, 3), itemId = 3537 }, -- white knight
	{ position = Position(32481, 31905, 3), itemId = 3543 }, -- black knight
}
local chessLadderPosition = Position(32479, 31904, 3)

local chessAction = Action()
function chessAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	flipSwitch(item)

	for i = 1, #chessPieces do
		if not tileHasItem(chessPieces[i].position, chessPieces[i].itemId) then
			return true
		end
	end

	ensureLadder(chessLadderPosition)
	return true
end

chessAction:aid(4112)
chessAction:register()
