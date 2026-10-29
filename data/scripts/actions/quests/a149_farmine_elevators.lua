-- A149 B6 — Farmine elevator levers
-- Aids: 9118, 9119, 9120, 9121 (one Action per aid)
-- Source mechanism: research-inputs/orts2 data/scripts/actions/locations/farmine/elevator_lever.lua
--   (mechanism paraphrased; orts2's post-transform itemid check relies on
--   snapshot semantics, which the fork does NOT have — see below).
-- Fork semantics fix (critical): the fork engine returns the NEW id after
-- item:transform, so the pre-transform id is captured BEFORE transforming.
-- A pull teleports ONLY when the pre-id was OFF (2772); an ON -> OFF pull
-- just flips the lever. Orts2's `item.itemid ~= 1945` check after
-- transforming works only because orts2 snapshots the id.
-- Mechanism: flip the lever, then take the top creature on the tile 1
-- WEST of the lever position; it must be a player, and it is teleported
-- (with TELEPORT effects at both ends) to the aid's destination.
-- Destinations (orts2 config, aid-bound so the triage sketch's 9120/9121
-- switch-position swap does not matter — each lever's destination is 1
-- west of its PAIRED lever):
--   9118 -> (32991, 31539, 4); 9119 -> (32991, 31539, 1);
--   9120 -> (33061, 31527, 14); 9121 -> (32993, 31547, 4).
-- 9120 z-override (New Frontier keys, serving Curos family):
--   Mission05[1] (42710) == 7 -> dest z = 10; elif Mission03 (42708) == 3
--   -> dest z = 12.
-- Destination status on the 2026-10-26 live map: ALL FOUR elevator
-- destinations read as empty tile nodes (LANDING OPEN). The teleports
-- are ported faithfully; the mapper must floor the shafts.

local elevatorDestinations = {
	[9118] = Position(32991, 31539, 4),
	[9119] = Position(32991, 31539, 1),
	[9120] = Position(33061, 31527, 14),
	[9121] = Position(32993, 31547, 4),
}
local newFrontier = Storage.Quest.U8_54.TheNewFrontier

local function elevatorLever(aid)
	local lever = Action()
	function lever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
		local preId = item:getId()
		item:transform(preId == 2772 and 2773 or 2772)
		if preId ~= 2772 then
			return true
		end
		-- The rider stands 1 WEST of the lever position.
		local riderTile = Tile(Position(toPosition.x - 1, toPosition.y, toPosition.z))
		local rider = riderTile and riderTile:getTopCreature()
		local riderPlayer = rider and rider:getPlayer()
		if not riderPlayer then
			return true
		end
		local destination = elevatorDestinations[aid]
		if aid == 9120 then
			-- The z-override reads the RIDER's New Frontier progress.
			if riderPlayer:getStorageValue(newFrontier.Mission05[1]) == 7 then
				destination = Position(destination.x, destination.y, 10)
			elseif riderPlayer:getStorageValue(newFrontier.Mission03) == 3 then
				destination = Position(destination.x, destination.y, 12)
			end
		end
		local riderPosition = riderPlayer:getPosition()
		riderPosition:sendMagicEffect(CONST_ME_TELEPORT)
		riderPlayer:teleportTo(destination)
		destination:sendMagicEffect(CONST_ME_TELEPORT)
		return true
	end
	lever:aid(aid)
	lever:register()
end

elevatorLever(9118)
elevatorLever(9119)
elevatorLever(9120)
elevatorLever(9121)
