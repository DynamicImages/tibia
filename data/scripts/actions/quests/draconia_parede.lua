-- Draconia: lever (uid 1654) toggling the framework wall at
-- (32792, 31581, 7).
-- Original by Nottinghster.
--
-- Rewritten 2026-10-22 (orts2 assessment): the previous version used the
-- dead 0.x API (onUse(cid, ...), getThingfromPos, doRemoveItem, ...) and
-- errored on TFS 1.8. Ids translated from the pack's period server-id
-- space to this datapack's live client-id space by item name:
--   switch 1945/1946 -> 2772/2773, gate 1037 'framework wall' -> 1282.
-- (Stamp pass 3, 2026-10-22: the gate tile in our World.otbm holds item
-- 1282, the other 'framework wall' orientation twin -- 1281 never matches.)

local GATE_POS = Position(32792, 31581, 7)
local GATE_ITEM = 1282 -- framework wall
local LEVER_OFF = 2772
local LEVER_ON = 2773

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getUniqueId() ~= 1654 then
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

action:uid(1654)
action:register()
