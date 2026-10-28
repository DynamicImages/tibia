-- The Hidden City of Beregar: bridge teleport (aid 50199, rail
-- 7122 at (32648, 31508, 10)). Stepin teleports to
-- (32637, 31509, 10) with a teleport effect. No gate.
local bridgeTeleport = MoveEvent()
function bridgeTeleport.onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() then
		return true
	end
	creature:teleportTo(Position(32637, 31509, 10))
	creature:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
bridgeTeleport:type("stepin")
bridgeTeleport:aid(50199)
bridgeTeleport:register()
