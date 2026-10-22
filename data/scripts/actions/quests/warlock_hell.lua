-- Warlock Hell Quest: reward chest (uid 25001).
--
-- Rewritten 2026-10-22 (orts2 assessment): the previous version used the
-- dead 0.x API (onUse(cid, ...), doPlayer*, getPlayerStorageValue) and
-- errored on TFS 1.8. Reward ids translated from the pack's period
-- server-id space to this datapack's live client-id space by item name:
--   2195 'boots of haste' -> 3079, 2488 'crown legs' -> 3382.
-- Storage uses the uid==storage convention (no storages.lua entry),
-- as in the original.

local rewards = {
	{ id = 3079, count = 1 }, -- boots of haste
	{ id = 3382, count = 1 }, -- crown legs
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getUniqueId() ~= 25001 then
		return false
	end

	if player:getStorageValue(25001) ~= -1 then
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
	player:setStorageValue(25001, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a pair of boots of haste and a pair of crown legs.")
	return true
end

action:uid(25001)
action:register()
