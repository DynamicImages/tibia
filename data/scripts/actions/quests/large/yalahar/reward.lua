-- In Service of Yalahar Quest (8.4) - Final reward chests
-- UIDs 3088/3089/3090: choose ONE of yalahari armor/mask/leg piece.
-- Footwraps chest uid30091/item50289 removed 2026-12-14: post-era
-- (Monk/15.00), absent era maps + serving OTB; see CONFLICT-SETTLED.

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local uid = item:getUniqueId()
	local rewards = {
		[3088] = { itemId = 8862, name = "yalahari armor" },
		[3089] = { itemId = 8864, name = "yalahari mask" },
		[3090] = { itemId = 8863, name = "yalahari leg piece" },
	}

	local reward = rewards[uid]
	if not reward then
		return false
	end

	if player:getStorageValue(PlayerStorageKeys.InServiceofYalahar.Questline) == 53 then
		player:setStorageValue(PlayerStorageKeys.InServiceofYalahar.Questline, 54)
		player:setStorageValue(PlayerStorageKeys.InServiceofYalahar.Mission10, 5)
		player:addItem(reward.itemId, 1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a " .. reward.name .. ".")
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The chest is empty.")
	end
	return true
end

action:uid(3088, 3089, 3090)
action:register()
