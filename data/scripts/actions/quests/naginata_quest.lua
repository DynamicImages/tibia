-- Naginata Quest: reward chest (uid 15082).
--
-- Rewritten 2026-10-22 (orts2 assessment): the previous version used the
-- dead 0.x API (onUse(cid, ...), doPlayer*, getPlayerStorageValue) and
-- errored on TFS 1.8. Reward id translated from the pack's period
-- server-id space to this datapack's live client-id space by item name:
--   2426 'naginata' -> 3314.
-- Storage uses the uid==storage convention (no storages.lua entry),
-- as in the original.

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getUniqueId() ~= 15082 then
		return false
	end

	if player:getStorageValue(15082) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "it's empty.")
		return true
	end

	if player:getFreeCapacity() <= 100 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need 100 cap or more to loot this!")
		return true
	end

	player:addItem(3314, 1) -- naginata
	player:setStorageValue(15082, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a Naginata.")
	return true
end

action:uid(15082)
action:register()
