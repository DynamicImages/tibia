-- Secret Boots of Haste: reward chest (uid 25024).
--
-- Rewritten 2026-10-22 (orts2 assessment): the previous version used the
-- dead 0.x API (onUse(cid, ...), doPlayer*, getPlayerStorageValue) and
-- errored on TFS 1.8. Reward id translated from the pack's period
-- server-id space to this datapack's live client-id space by item name:
--   2195 'boots of haste' -> 3079.
-- Storage uses the uid==storage convention (no storages.lua entry),
-- as in the original.
-- NOTE: the companion lever chain (secret_boh.lua / secret_boh_switch.lua)
-- still uses pre-8.6 map coordinates and was NOT ported; this chest is
-- correct wherever the map places it, but the classic switch puzzle that
-- guards it in other packs is not wired in this one.

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getUniqueId() ~= 25024 then
		return false
	end

	if player:getStorageValue(25024) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "it's empty.")
		return true
	end

	if player:getFreeCapacity() <= 100 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need 100 cap or more to loot this!")
		return true
	end

	player:addItem(3079, 1) -- boots of haste
	player:setStorageValue(25024, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a pair of boots of haste.")
	return true
end

action:uid(25024)
action:register()
