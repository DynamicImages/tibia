-- Ancient Tombs: Peninsula tomb sandstone maze (aid 12101).
-- Stepin on any of the 162 sandstone-floor tiles (424/425) in the two
-- clusters (z11, z14) bounces the player back to fromPosition with a
-- teleport effect. No storage gate: the maze itself is the barrier.
-- Tile list is the 2026-10-26 full map scan for aid 12101, not the
-- capped scanner count.
local sandstone = MoveEvent()
function sandstone.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	player:teleportTo(fromPosition, true)
	fromPosition:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
sandstone:type("stepin")
sandstone:aid(12101)
sandstone:register()
