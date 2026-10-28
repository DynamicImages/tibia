-- The Hidden City of Beregar: tunnel stepin (aid 50116, rail 7122
-- at (32619, 31514, 9)). Teleports to (32616, 31514, 9) and says the
-- ore-wagon line.
-- NOTE: aid 50116 is NOT uid 50116 (the wagon-maze levers, a
-- different handler) — this MoveEvent binds the aid only and never
-- touches the levers.
local tunnel = MoveEvent()
function tunnel.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	player:teleportTo(Position(32616, 31514, 9))
	player:say("Use the ore wagon to pass this spot.", TALKTYPE_MONSTER_SAY)
	return true
end
tunnel:type("stepin")
tunnel:aid(50116)
tunnel:register()
