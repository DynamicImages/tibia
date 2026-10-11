-- RevScript conversion (mechanical) of data/actions/scripts/quests/demon_helmet_lever.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local demonHelmetLever = Action()

-- Demon Helmet Quest lever (Edron demon cave)
-- Ported from realots 7.7 data/actions/scripts/tibia/lever_demonhelmet.lua
-- ("lever - demon helmet", aid 25014 in the 7.x sources).
--
-- 8.6 map coordinates verified via OTBM scan of data/world/World.otbm:
--   lever (item 1945, uid 2005) at (33330, 31574, 15)
--   gate  (item 1355)          at (33314, 31575, 15), guarding the chest room
-- The 7.x teleport step has no counterpart in the 8.6 map, so the lever is a
-- pure gate toggle: pull once to remove the gate, pull again to restore it
-- (anything on the gate tile is relocated aside first, like the 7.x doRelocate).
local gatePosition = Position(33314, 31575, 15)
local GATE_ID = 1355

function demonHelmetLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local gateTile = Tile(gatePosition)
	if not gateTile then
		return false
	end

	if item:getId() == 1945 then
		local gate = gateTile:getItemById(GATE_ID)
		if gate then
			gate:remove()
		end
		item:transform(1946)
	elseif item:getId() == 1946 then
		if not gateTile:getItemById(GATE_ID) then
			gateTile:relocateTo(Position(gatePosition.x + 1, gatePosition.y, gatePosition.z))
			Game.createItem(GATE_ID, 1, gatePosition)
		end
		item:transform(1945)
	end
	return true
end

demonHelmetLever:uid(2005)
demonHelmetLever:register()
