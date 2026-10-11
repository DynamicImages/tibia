-- RevScript conversion (mechanical) of data/movements/scripts/Quests/pits_of_inferno/magic_wall_exit.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local poiMagicWallExit = MoveEvent()

-- The Pits of Inferno Quest: the magic-wall exit.
-- Registered on uniqueid 10202 (StepIn) -- from realots 7.7
-- "server/data/movements/scripts/The Pits of Inferno Quest/MagicWallExit.lua".
--
-- Stepping on the tile teleports the player out to (32791, 32331, 10).
--
-- MAP NOTE (2026-10-09): our world.otbm is a small custom map
-- (x 722-1285, y 791-1344) -- the POI area does not exist in it. Registered
-- and dormant; no coordinates were invented.

local EXIT = Position(32791, 32331, 10)

function poiMagicWallExit.onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end

	if item:getUniqueId() ~= 10202 then
		return true
	end

	creature:getPosition():sendMagicEffect(CONST_ME_POFF)
	creature:teleportTo(EXIT)
	EXIT:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

poiMagicWallExit:type("stepin")
poiMagicWallExit:uid(10202)
poiMagicWallExit:register()
