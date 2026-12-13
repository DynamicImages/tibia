-- DORMANT 2026-12-13 (quest_lint fixes): registration commented out, file kept.
-- No map item carries this binding; re-register only with a grounded map stamp.
-- The Pits of Inferno Quest: the four vocation levers (one per vocation).
-- Registered on actionids 51901, 51902, 51903, 51904 (the 7.4 Full Global
-- "voc1..voc4" scripts, consolidated into one).
--
-- Pulling the lever removes the closed/locked door at its gate position and
-- creates an open door (1211); pulling it back restores the closed door
-- (1209).
--
-- VOCATION CHECK (2026-10-11): real Tibia requires the correct vocation for
-- each lever (Hall of Five Ways). Mapping follows the 7.4 aid order:
--   51901 -> sorcerer (1, 5)
--   51902 -> druid (2, 6)
--   51903 -> paladin (3, 7)
--   51904 -> knight (4, 8)
--
-- GROUND TRUTH (2026-10-11): aids 51901-51904 are a 7.4 community convention;
-- they do not exist on the real 8.6 map. Do NOT stamp them on the map. When
-- the real vocation gates are identified, re-register this script on those uids.

local vocationGates = {
	[51901] = {pos = Position(32831, 32333, 11), vocations = {1, 5}}, -- sorcerer
	[51902] = {pos = Position(32833, 32333, 11), vocations = {2, 6}}, -- druid
	[51903] = {pos = Position(32837, 32333, 11), vocations = {3, 7}}, -- paladin
	[51904] = {pos = Position(32835, 32333, 11), vocations = {4, 8}}, -- knight
}

local CLOSED_DOOR = 1209
local OPEN_DOOR = 1211

local function hasVocation(player, allowed)
	local voc = player:getVocation():getId()
	for _, v in ipairs(allowed) do
		if voc == v then
			return true
		end
	end
	return false
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local gate = vocationGates[item:getActionId()]
	if not gate then
		return false
	end

	if not hasVocation(player, gate.vocations) then
		player:sendCancelMessage("Only the worthy vocation may use this lever.")
		return true
	end

	local gatePos = gate.pos
	local tile = Tile(gatePos)
	if not tile then
		player:sendCancelMessage(RETURNVALUE_NOTPOSSIBLE)
		return true
	end

	if item:getId() == 1945 then
		local door = tile:getItemById(CLOSED_DOOR)
		if door then
			door:remove()
		end
		Game.createItem(OPEN_DOOR, 1, gatePos)
		item:transform(1946)
	elseif item:getId() == 1946 then
		Game.createItem(CLOSED_DOOR, 1, gatePos)
		item:transform(1945)
	else
		player:sendCancelMessage(RETURNVALUE_NOTPOSSIBLE)
	end
	return true
end

--action:aid(51901, 51902, 51903, 51904)
--action:register()
