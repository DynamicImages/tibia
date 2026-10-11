-- RevScript conversion (mechanical) of data/movements/scripts/Quests/banshee/third_seal_levers.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local bansheeThirdSealLevers = MoveEvent()

-- Banshee Quest: 3rd seal (demonrage), five-lever puzzle.
-- Step tile (aid 691): all five levers must be pulled (itemid 1946).
-- Correct combination teleports the player onward and sets
-- bansheeQuestDemonrageSeal; wrong combination pushes the player back.
-- Ported from realots 7.7 movements/scripts/The Queen of the Banshees Quest/third_seal_levers.lua
local levers = {
	{ id = 1946, pos = Position(32220, 31842, 15) },
	{ id = 1946, pos = Position(32220, 31843, 15) },
	{ id = 1946, pos = Position(32220, 31844, 15) },
	{ id = 1946, pos = Position(32220, 31845, 15) },
	{ id = 1946, pos = Position(32220, 31846, 15) },
}
local destination = Position(32272, 31849, 15)

function bansheeThirdSealLevers.onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end
	if item:getActionId() ~= 691 then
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
	creature:setStorageValue(PlayerStorageKeys.bansheeQuestDemonrageSeal, 1)
	creature:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

bansheeThirdSealLevers:type("stepin")
bansheeThirdSealLevers:aid(691)
bansheeThirdSealLevers:register()
