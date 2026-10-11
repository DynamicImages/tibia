-- RevScript conversion (mechanical) of data/movements/scripts/Quests/pits_of_inferno/grave_entrance.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local poiGraveEntrance = MoveEvent()

-- The Pits of Inferno Quest: the grave entrance (blood tile).
-- Registered on uniqueid 10200 (AddItem, tileitem 1) -- from realots 7.7
-- "server/data/movements/scripts/The Pits of Inferno Quest/GraveEntrance.lua".
--
-- Pouring blood (item 2025, fluid type 2) onto the tile teleports the player
-- standing on one of the two tiles south of it into the Pits of Inferno
-- (32791, 32334, 10). The blood is consumed.
--
-- MAP NOTE (2026-10-09): our world.otbm is a small custom map
-- (x 722-1285, y 791-1344) -- Plains of Havoc and the POI do not exist in it.
-- Registered and dormant; no coordinates were invented.

local DESTINATION = Position(32791, 32334, 10)
local BLOOD_SPLASH = 2025
local BLOOD_FLUID_TYPE = 2

function poiGraveEntrance.onAddItem(moveItem, tileItem, position)
	if tileItem:getUniqueId() ~= 10200 then
		return true
	end

	if moveItem:getId() ~= BLOOD_SPLASH or moveItem:getFluidType() ~= BLOOD_FLUID_TYPE then
		return true
	end

	local player = nil
	for dx = 0, 1 do
		local tile = Tile(Position(position.x + dx, position.y + 1, position.z))
		if tile then
			local top = tile:getTopCreature()
			if top and top:isPlayer() then
				player = top
				break
			end
		end
	end

	if player then
		moveItem:remove()
		position:sendMagicEffect(CONST_ME_MAGIC_BLUE)
		player:teleportTo(DESTINATION)
		DESTINATION:sendMagicEffect(CONST_ME_TELEPORT)
	end
	return true
end

poiGraveEntrance:type("additem")
poiGraveEntrance:uid(10200)
poiGraveEntrance:tileItem(true)
poiGraveEntrance:register()
