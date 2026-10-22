-- Devil Helmet Quest: reward chest (uid 2381).
--
-- Rewritten 2026-10-22 (orts2 assessment): the previous version used the
-- dead 0.x API (onUse(cid, ...), doPlayer*, getPlayerStorageValue) and
-- errored on TFS 1.8. Reward ids translated from the pack's period
-- server-id space to this datapack's live client-id space by item name:
--   2381 'halberd' -> 3269, 2462 'devil helmet' -> 3356.
-- (The chest uid 2381 is a map attribute, not an item id; it stays.)
-- Storage uses the uid==storage convention (no storages.lua entry),
-- as in the original.

local rewards = {
	{ id = 3269, count = 1 }, -- halberd
	{ id = 3356, count = 1 }, -- devil helmet
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getUniqueId() ~= 2381 then
		return false
	end

	if player:getStorageValue(2381) ~= -1 then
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
	player:setStorageValue(2381, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a devil helmet.")
	return true
end

action:uid(2381)
action:register()
