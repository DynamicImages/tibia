-- The Hidden City of Beregar: deeper-mine wagon (aid 50128, cart
-- 7131 at (32578, 31488, 9)). RoyalRescue 1 -> (32566, 31505, 9),
-- 2 -> (32611, 31513, 9), anything else -> permission message.
-- NOTE: aid 50128 is NOT uid 50128 (the chest-32754 key chest) —
-- this Action binds the aid only and never touches the chest.
local BER = Storage.Quest.U8_4.TheHiddenCityOfBeregar

local deeperMineWagon = Action()
function deeperMineWagon.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local destinations = {
		[1] = Position(32566, 31505, 9),
		[2] = Position(32611, 31513, 9),
	}
	local destination = destinations[player:getStorageValue(BER.RoyalRescue)]
	if not destination then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You don't have permission to use this yet.")
		return true
	end
	player:teleportTo(destination, true)
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
deeperMineWagon:aid(50128)
deeperMineWagon:register()
