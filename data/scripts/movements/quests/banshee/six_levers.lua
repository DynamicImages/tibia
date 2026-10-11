-- RevScript conversion (mechanical) of data/movements/scripts/Quests/banshee/six_levers.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local bansheeSixLevers = MoveEvent()

-- Banshee Quest: 6th seal (logic), six-lever puzzle.
-- Step tile (aid 987): the six levers must match the pattern
-- 1946, 1946, 1945 / 1946, 1946, 1945 (lever itemids).
-- Correct combination teleports the player onward and sets
-- bansheeQuestLogicSeal; wrong combination pushes the player back.
-- Ported from realots 7.7 movements/scripts/The Queen of the Banshees Quest/6 levers.lua
local levers = {
	{ id = 1946, pos = Position(32310, 31975, 13) },
	{ id = 1946, pos = Position(32312, 31975, 13) },
	{ id = 1945, pos = Position(32314, 31975, 13) },
	{ id = 1946, pos = Position(32310, 31976, 13) },
	{ id = 1946, pos = Position(32312, 31976, 13) },
	{ id = 1945, pos = Position(32314, 31976, 13) },
}
local destination = Position(32261, 31856, 15)

function bansheeSixLevers.onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end
	if item:getActionId() ~= 987 then
		return true
	end

	for _, lever in ipairs(levers) do
		if not Tile(lever.pos):getItemById(lever.id) then
			local backPos = Position(position.x, position.y - 2, position.z)
			creature:teleportTo(backPos, false)
			backPos:sendMagicEffect(CONST_ME_TELEPORT)
			return true
		end
	end

	creature:teleportTo(destination, false)
	creature:setStorageValue(PlayerStorageKeys.bansheeQuestLogicSeal, 1)
	creature:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

bansheeSixLevers:type("stepin")
bansheeSixLevers:aid(987)
bansheeSixLevers:register()
