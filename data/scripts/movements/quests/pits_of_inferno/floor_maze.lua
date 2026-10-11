-- RevScript conversion (mechanical) of data/movements/scripts/Quests/pits_of_inferno/floor_maze.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local poiFloorMazeIn = MoveEvent()
local poiFloorMazeOut = MoveEvent()

-- The Pits of Inferno Quest: the floor maze tiles.
-- Registered on actionids 51923-51931 (StepIn), 51923 (StepOut),
-- 51942 and 51945 (StepIn) -- the 7.4 Full Global "piso1..piso10, pisoerrado"
-- movements, consolidated into one script.
--
-- Most tiles teleport the player to a fixed destination; 51923 (piso1) also
-- creates a ladder (1386) at (32854,32321,11) while someone stands on it and
-- removes it when they step off.
--
-- MAP NOTE (2026-10-09): our world.otbm is a small custom map
-- (x 722-1285, y 791-1344) -- the POI area does not exist in it. Registered
-- and dormant; no coordinates were invented.

local mazeDestinations = {
	[51924] = Position(32827, 32314, 9),
	[51925] = Position(32840, 32324, 9),
	[51926] = Position(32855, 32295, 9),
	[51927] = Position(32840, 32317, 9),
	[51928] = Position(32854, 32323, 9),
	[51929] = Position(32858, 32297, 9),
	[51930] = Position(32857, 32289, 9),
	[51931] = Position(32853, 32319, 9),  -- wrong floor
	[51942] = Position(32726, 32512, 15),
	[51945] = Position(32726, 32499, 14),
}

local LADDER_ID = 1386
local LADDER_POS = Position(32854, 32321, 11)

function poiFloorMazeIn.onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end

	local actionId = item:getActionId()
	if actionId == 51923 then
		Game.createItem(LADDER_ID, 1, LADDER_POS)
		item:transform(item:getId() - 1)
		return true
	end

	local destination = mazeDestinations[actionId]
	if destination then
		creature:teleportTo(destination)
	end
	return true
end

function poiFloorMazeOut.onStepOut(creature, item, position, fromPosition)
	if not creature:isPlayer() then
		return true
	end

	if item:getActionId() == 51923 then
		local tile = Tile(LADDER_POS)
		if tile then
			local ladder = tile:getItemById(LADDER_ID)
			if ladder then
				ladder:remove()
			end
		end
		item:transform(item:getId() + 1)
	end
	return true
end

poiFloorMazeIn:type("stepin")
poiFloorMazeIn:aid(51923, 51924, 51925, 51926, 51927, 51928, 51929, 51930, 51931, 51942, 51945)
poiFloorMazeIn:register()

poiFloorMazeOut:type("stepout")
poiFloorMazeOut:aid(51923)
poiFloorMazeOut:register()
