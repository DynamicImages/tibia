-- RevScript conversion (mechanical) of data/movements/scripts/Quests/pits_of_inferno/magic_wall_entrance.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local poiMagicWallEntrance = MoveEvent()

-- The Pits of Inferno Quest: the magic-wall entrance (Holy Tible check).
-- Registered on actionid 50001 (StepIn) -- from realots 7.7
-- "server/data/movements/scripts/The Pits of Inferno Quest/MagicWallEntrance.lua".
--
-- Players carrying the holy Tible (1970, from the POI treasure room chest
-- 10552) pass through to (32791, 32327, 10); everyone else is bounced back to
-- (32805, 32359, 10).
--
-- MAP NOTE (2026-10-09): our world.otbm is a small custom map
-- (x 722-1285, y 791-1344) -- the POI area does not exist in it. Registered
-- and dormant; no coordinates were invented.

local HOLY_TIBLE = 1970
local INSIDE = Position(32791, 32327, 10)
local OUTSIDE = Position(32805, 32359, 10)

function poiMagicWallEntrance.onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end

	if item:getActionId() ~= 50001 then
		return true
	end

	if creature:getItemCount(HOLY_TIBLE) >= 1 then
		creature:teleportTo(INSIDE)
	else
		creature:teleportTo(OUTSIDE)
	end
	creature:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

poiMagicWallEntrance:type("stepin")
poiMagicWallEntrance:aid(50001)
poiMagicWallEntrance:register()
