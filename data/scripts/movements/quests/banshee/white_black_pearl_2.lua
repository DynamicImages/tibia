-- RevScript conversion (mechanical) of data/movements/scripts/Quests/banshee/white_black_pearl_2.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local bansheeWhiteBlackPearl2 = MoveEvent()

-- Banshee Quest: 2nd seal (plagueseal), second pearl tile.
-- Step tile (aid 1336): same mechanism as white_black_pearl_1.lua, alternate
-- destination; sets bansheeQuestPlagueSeal.
-- Ported from realots 7.7 movements/scripts/The Queen of the Banshees Quest/white_black_pearl 2.lua
local whitePearlPos = Position(32173, 31871, 15)
local blackPearlPos = Position(32180, 31871, 15)
local destination = Position(32177, 31863, 15)
local WHITE_PEARL = 2143
local BLACK_PEARL = 2144

function bansheeWhiteBlackPearl2.onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end
	if item:getActionId() ~= 1336 then
		return true
	end

	local whitePearl = Tile(whitePearlPos):getItemById(WHITE_PEARL)
	local blackPearl = Tile(blackPearlPos):getItemById(BLACK_PEARL)
	if whitePearl and blackPearl then
		whitePearl:remove()
		blackPearl:remove()
		whitePearlPos:sendMagicEffect(CONST_ME_POFF)
		blackPearlPos:sendMagicEffect(CONST_ME_POFF)
		creature:teleportTo(destination, false)
		creature:setStorageValue(PlayerStorageKeys.bansheeQuestPlagueSeal, 1)
		creature:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	else
		local backPos = Position(position.x, position.y + 2, position.z)
		creature:teleportTo(backPos, false)
		backPos:sendMagicEffect(CONST_ME_TELEPORT)
	end
	return true
end

bansheeWhiteBlackPearl2:type("stepin")
bansheeWhiteBlackPearl2:aid(1336)
bansheeWhiteBlackPearl2:register()
