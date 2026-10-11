-- RevScript conversion (mechanical) of data/actions/scripts/quests/banshee_queen_flame.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local bansheeQueenFlame = Action()

-- Banshee Quest: blue flame of return (aid 9900).
-- Players who already received the queen's kiss (7th seal) can use this
-- flame to return to the queen's antechamber; others are turned away.
-- Ported from 7.4 actions/scripts/banshe/9900.lua
local destination = Position(32245, 31861, 14)

function bansheeQueenFlame.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getActionId() ~= 9900 then
		return false
	end

	if player:getStorageValue(PlayerStorageKeys.bansheeQuestKiss) >= 1 then
		player:teleportTo(destination, false)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	else
		player:sendTextMessage(MESSAGE_STATUS_WARNING, "Talk to the queen of the banshee.")
	end
	return true
end

bansheeQueenFlame:aid(9900)
bansheeQueenFlame:register()
