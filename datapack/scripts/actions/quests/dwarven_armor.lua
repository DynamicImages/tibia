-- Dwarven Armor Quest: reward chest (uid 2503).
--
-- Rewritten 2026-10-22 (orts2 assessment): the previous version used the
-- dead 0.x API (onUse(cid, ...), doPlayer*, getPlayerStorageValue) and
-- errored on TFS 1.8. Reward id translated from the pack's period
-- server-id space to this datapack's live client-id space by item name:
--   2503 'dwarven armor' -> 3397.
-- Storage uses the uid==storage convention (no storages.lua entry),
-- as in the original.

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getUniqueId() ~= 2503 then
		return false
	end

	if player:getStorageValue(2503) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "it's empty.")
		return true
	end

	if player:getFreeCapacity() < 13000 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need 130 oz of free capacity to loot this!")
		return true
	end

	-- canDropOnMap = false: with the default (true) a low-capacity player
	-- would have the armor dropped at their feet while storage + "found"
	-- still fired, so the bare return check alone would be a no-op for
	-- exactly the low-cap case. With false, a failed add returns nil.
	local armor = player:addItem(3397, 1, false) -- dwarven armor
	if not armor then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have no room for the dwarven armor.")
		return true
	end
	player:setStorageValue(2503, 1)
	-- Complete the quest log: Sam's Old Backpack (quests.xml) runs
	-- 40602 1 (Sam) -> 2 (Kroox) -> 3 (loot). Set only on successful
	-- loot, never on repeat-empty / low-cap / failed-add paths.
	player:setStorageValue(40602, 3)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a dwarven armor.")
	return true
end

action:uid(2503)
action:register()
