-- Ape City: deepest catacombs levers (aid 12129, plus uid 12131 for
-- the second gate lever). Fork lever pair is switch 2772 (off) /
-- 2773 (on); the pack's 1945/1946 are mills on this fork.
-- Five levers on our map must all be pulled before the first gate
-- lever opens the wall; the second gate lever opens it regardless
-- of the five (pack's ignoreLevers gate). Map-grounded adaptation,
-- reported with this batch: the pack's lever list contains
-- (32843, 32649, 11), which is not an aid-12129 tile on our map,
-- while our sixth aid tile IS the first gate lever (32862, 32557, 11);
-- the five-lever list below is therefore our five non-gate aid tiles,
-- and the gate lever itself is not counted among them (counting it
-- would make the gate unreachable: a lever tile returns early on
-- its own pull and never reaches the gate check).
-- Wall translation: the pack's wall id 3474 is a stone wall in its
-- range table; the wall actually standing at (32864, 32556, 11) on
-- our map is stone wall 1563, so removal/recreation use 1563.
-- Pulls revert after 15 minutes; the first gate's wall reverts
-- after 15 minutes, the second gate's after 60 seconds.
local LEVER_OFF = 2772
local LEVER_ON = 2773
local WALL_ITEM = 1563
local WALL_POS = Position(32864, 32556, 11)
local LEVER_TIME = 15 * 60 * 1000
local LEVER_POSITIONS = {
	Position(32756, 32494, 11),
	Position(32799, 32556, 11),
	Position(32775, 32583, 11),
	Position(32808, 32613, 11),
	Position(32891, 32590, 11),
}
local GATE_LEVERS = {
	{ position = Position(32862, 32557, 11), duration = 15 * 60 * 1000, ignoreLevers = false },
	{ position = Position(32862, 32555, 11), duration = 60 * 1000, ignoreLevers = true },
}

local function revertLever(position)
	local tile = Tile(position)
	local lever = tile and tile:getItemById(LEVER_ON)
	if lever then
		lever:transform(LEVER_OFF)
	end
end

local function revertWalls(leverPosition)
	revertLever(leverPosition)
	Game.createItem(WALL_ITEM, 1, WALL_POS)
end

local catacombsLever = Action()
function catacombsLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getId() ~= LEVER_OFF then
		player:sendTextMessage(MESSAGE_INFO_DESCR, "It doesn't move.")
		return true
	end
	if table.contains(LEVER_POSITIONS, toPosition) then
		item:transform(LEVER_ON)
		addEvent(revertLever, LEVER_TIME, toPosition)
		return true
	end
	local gate
	for i = 1, #GATE_LEVERS do
		if toPosition == GATE_LEVERS[i].position then
			gate = GATE_LEVERS[i]
			break
		end
	end
	if not gate then
		return true
	end
	if not gate.ignoreLevers then
		for i = 1, #LEVER_POSITIONS do
			local tile = Tile(LEVER_POSITIONS[i])
			if not tile or not tile:getItemById(LEVER_ON) then
				return true
			end
		end
	end
	local wallTile = Tile(WALL_POS)
	local wall = wallTile and wallTile:getItemById(WALL_ITEM)
	if not wall then
		player:say("The lever won't budge", TALKTYPE_MONSTER_SAY, false, nil, toPosition)
		return true
	end
	wall:remove()
	WALL_POS:sendMagicEffect(CONST_ME_MAGIC_RED)
	item:transform(LEVER_ON)
	addEvent(revertWalls, gate.duration, toPosition)
	return true
end
catacombsLever:aid(12129)
catacombsLever:uid(12131)
catacombsLever:register()
