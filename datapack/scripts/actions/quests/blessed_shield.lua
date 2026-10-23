-- Blessed Shield Quest: reward chest (uid 15064).
--
-- Rewritten 2026-10-22 (orts2 assessment): the previous version used the
-- dead 0.x API (onUse(cid, ...), doPlayer*, getPlayerStorageValue) and
-- errored on TFS 1.8. Reward ids translated from the pack's period
-- server-id space to this datapack's live client-id space by item name:
--   2523 'blessed shield' -> 3423, 2273 'ultimate healing rune' -> 3160,
--   2268 'sudden death rune' -> 3155.
-- Storage uses the uid==storage convention (no storages.lua entry),
-- as in the original.

local rewards = {
	{ id = 3423, count = 1 },  -- blessed shield
	{ id = 3160, count = 50 }, -- ultimate healing rune
	{ id = 3155, count = 10 }, -- sudden death rune
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getUniqueId() ~= 15064 then
		return false
	end

	if player:getStorageValue(15064) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "it's empty.")
		return true
	end

	if player:getFreeCapacity() <= 100 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need 100 cap or more to loot this!")
		return true
	end

	for _, reward in ipairs(rewards) do
		player:addItem(reward.id, reward.count)
	end
	player:setStorageValue(15064, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a blessed shield.")
	return true
end

action:uid(15064)
action:register()
