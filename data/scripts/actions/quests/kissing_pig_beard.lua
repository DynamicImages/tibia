-- Kissing a Pig: Dwarven Ghost beard drawer + burn (2026-12-15).
-- Datum: BR rev421885 room (32592,31929,5) bed/coal basin/chest/blue
-- carpet; serving scan: box2469 (32590,31930,5), coal basin2114
-- (32594,31930,5), blue carpet 5571-5576. Wiki: take fake dwarven
-- beard170 from drawer, light basin with fire bug (2114->2113 existing
-- firebug.lua), burn beard in lit basin, report 'beard' to ghost.
local K = Storage.Quest.U8_1.KissingAPig

local drawer = Action()
function drawer.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(K.BeardBurnt) == 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
	elseif player:getItemCount(170) >= 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You already have the fake dwarven beard.")
	else
		player:addItem(170, 1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a fake dwarven beard.")
	end
	return true
end
drawer:position({ x = 32590, y = 31930, z = 5 })
drawer:register()

local beard = Action()
function beard.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target and target.itemid == 2113
		and toPosition.x == 32594 and toPosition.y == 31930 and toPosition.z == 5 then
		item:remove(1)
		player:setStorageValue(K.BeardBurnt, 1)
		toPosition:sendMagicEffect(CONST_ME_FIREAREA)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The fake dwarven beard burns to ashes.")
		return true
	end
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need a lit coal basin to burn this.")
	return true
end
beard:id(170)
beard:register()
