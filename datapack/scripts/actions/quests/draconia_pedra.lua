-- Draconia: lever (uid 1657) toggling the stone at (32790, 31594, 7).
-- Original by Nottinghster.
--
-- Rewritten 2026-10-22 (orts2 assessment): the previous version used the
-- dead 0.x API (onUse(cid, ...), getThingfromPos, doRemoveItem, ...) and
-- errored on TFS 1.8. Ids translated from the pack's period server-id
-- space to this datapack's live client-id space by item name:
--   switch 1945/1946 -> 2772/2773, gate 1285 'stone' -> 1772.

local GATE_POS = Position(32790, 31594, 7)
local GATE_ITEM = 1772 -- stone
local LEVER_OFF = 2772
local LEVER_ON = 2773

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getUniqueId() ~= 1657 then
		return false
	end

	local gateTile = Tile(GATE_POS)
	local gate = gateTile and gateTile:getItemById(GATE_ITEM)

	if item:getId() == LEVER_OFF and gate then
		gate:remove()
		item:transform(LEVER_ON)
	elseif item:getId() == LEVER_ON and not gate then
		Game.createItem(GATE_ITEM, 1, GATE_POS)
		item:transform(LEVER_OFF)
	else
		player:sendCancelMessage("Sorry, not possible.")
	end
	return true
end

action:uid(1657)
action:register()
