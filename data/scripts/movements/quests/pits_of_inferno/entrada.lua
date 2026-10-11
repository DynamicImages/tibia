-- RevScript conversion (mechanical) of data/movements/scripts/Quests/pits_of_inferno/entrada.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local poiEntrada = MoveEvent()

-- The Pits of Inferno Quest: the entrance tile.
-- Registered on uniqueid 4652 (the 7.4 Full Global "entrada" movement).
--
-- Stepping on the tile teleports the player down into the Pits of Inferno
-- (32791, 32334, 10), but only while blood (item 2025) is present on the tile
-- at (32791, 32333, 9). Sets the quest-log storage pitsOfInfernoQuest = 1.
--
-- MAP NOTE (2026-10-09): our world.otbm is a small custom map
-- (x 722-1285, y 791-1344) -- Plains of Havoc and the POI do not exist in it.
-- Registered and dormant; no coordinates were invented.

local BLOOD_CHECK_POS = Position(32791, 32333, 9)
local DESTINATION = Position(32791, 32334, 10)
local BLOOD_SPLASH = 2025

function poiEntrada.onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end

	if item:getUniqueId() ~= 4652 then
		return true
	end

	local tile = Tile(BLOOD_CHECK_POS)
	if tile and tile:getItemById(BLOOD_SPLASH) then
		creature:setStorageValue(PlayerStorageKeys.pitsOfInfernoQuest, 1)
		creature:teleportTo(DESTINATION)
	else
		creature:sendCancelMessage(RETURNVALUE_NOTPOSSIBLE)
	end
	return true
end

poiEntrada:type("stepin")
poiEntrada:uid(4652)
poiEntrada:register()
