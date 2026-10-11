-- RevScript conversion (mechanical) of data/movements/scripts/Quests/banshee/white_black_flame.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local bansheeWhiteBlackFlame = MoveEvent()

-- Banshee Quest: white/black flame shortcut (aid 692).
-- Plain teleport used inside the seal chambers; no storage is set here.
-- Ported from realots 7.7 movements/scripts/The Queen of the Banshees Quest/white_black_flame.lua
local destination = Position(32273, 31856, 15)

function bansheeWhiteBlackFlame.onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end
	if item:getActionId() ~= 692 then
		return true
	end

	creature:teleportTo(destination, false)
	creature:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

bansheeWhiteBlackFlame:type("stepin")
bansheeWhiteBlackFlame:aid(692)
bansheeWhiteBlackFlame:register()
