-- Vampire Shield Quest: reward chest (uid 15041).
--
-- Rewritten 2026-10-22 (orts2 assessment): the previous version used the
-- dead 0.x API (onUse(cid, ...), doPlayer*, getPlayerStorageValue) and
-- errored on TFS 1.8. Reward ids translated from the pack's period
-- server-id space to this datapack's live client-id space by item name:
--   2534 'vampire shield' -> 3434, 2414 'dragon lance' -> 3302,
--   2144 'black pearl' -> 3027.
-- Storage uses the uid==storage convention (no storages.lua entry),
-- as in the original.

local rewards = {
	{ id = 3434, count = 1 }, -- vampire shield
	{ id = 3302, count = 1 }, -- dragon lance
	{ id = 3027, count = 3 }, -- black pearl
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getUniqueId() ~= 15041 then
		return false
	end

	if player:getStorageValue(15041) ~= -1 then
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
	player:setStorageValue(15041, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found some great stuffs.")
	return true
end

action:uid(15041)
action:register()
