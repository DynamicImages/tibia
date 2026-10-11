-- RevScript conversion (mechanical) of data/movements/scripts/Quests/banshee/blood_tile.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local bansheeBloodTile = MoveEvent()

-- Banshee Quest: 4th seal (sacrifice).
-- Step tile (aid 1337): requires a pool of blood (2025) on the altar tile.
-- The blood is consumed, the player is teleported onward and
-- bansheeQuestSacrificeSeal is set; otherwise the player is pushed back.
-- Ported from realots 7.7 movements/scripts/The Queen of the Banshees Quest/blood_tile.lua
local splashPos = Position(32243, 31892, 14)
local destination = Position(32261, 31849, 15)
local BLOOD_SPLASH = 2025

function bansheeBloodTile.onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end
	if item:getActionId() ~= 1337 then
		return true
	end

	local splash = Tile(splashPos):getItemById(BLOOD_SPLASH)
	if splash then
		splash:remove()
		splashPos:sendMagicEffect(CONST_ME_MAGIC_RED)
		creature:teleportTo(destination, false)
		creature:setStorageValue(PlayerStorageKeys.bansheeQuestSacrificeSeal, 1)
		creature:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	else
		local backPos = Position(position.x - 2, position.y, position.z)
		creature:teleportTo(backPos, false)
		backPos:sendMagicEffect(CONST_ME_TELEPORT)
	end
	return true
end

bansheeBloodTile:type("stepin")
bansheeBloodTile:aid(1337)
bansheeBloodTile:register()
