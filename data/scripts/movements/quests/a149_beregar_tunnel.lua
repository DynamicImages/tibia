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
	local playerId = player:getId()
	player:teleportTo(Position(32616, 31514, 9))
	-- The ore-wagon line is NOT said synchronously: a say issued inside
	-- this MoveEvent callback never reaches the wire (sync-send-loss
	-- class, same shape as Captain Kurt's sail line, which is cancelled
	-- by the pending say queued around the teleport). The line goes out
	-- on its own tick via addEvent (500 ms, Kurt idiom): the callback
	-- re-fetches the player by id and bails if gone, then says exactly
	-- the original line. Teleport itself stays immediate and unchanged.
	addEvent(function(pid)
		local delayedPlayer = Player(pid)
		if not delayedPlayer then
			return
		end
		delayedPlayer:say("Use the ore wagon to pass this spot.", TALKTYPE_MONSTER_SAY)
	end, 500, playerId)
	return true
end
tunnel:type("stepin")
tunnel:aid(50116)
tunnel:register()
