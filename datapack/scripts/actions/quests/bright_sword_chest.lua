-- Bright Sword Quest: reward chest (uid 15042).
--
-- NEW script, authored for the Wave C build (no reward script exists in
-- ours: the bright_sword_oven/barrel/ring machine scripts exist, but no
-- chest script binds any uid for the final chamber). Pattern mirrors
-- data/scripts/actions/quests/vampire_shield.lua exactly: uid-gated
-- Action, uid==storage convention (no storages.lua entry), free-capacity
-- check, rewards to the player, "it's empty." on repeat.
--
-- UID 15042: no binding in data/scripts or data/lib (verified 2026-10-25);
-- it sits next to the Vampire Shield chest's 15041 in the same chest-quest
-- family. It is NOT the key number: the Golden Key 3304 door uses AID
-- 3304 (key aid == door aid, per doors.lua keyDoor); this chest's uid
-- is a separate namespace and must not be confused with it.
--
-- Rewards (by NAME in our items.xml, cid space, as the vampire script's
-- header demands): bright sword 3295 x1, red gem 3039 x1 — the wiki
-- spoiler's final-chamber chest contents ("Chest (Quest) with Bright
-- Sword + Red Gem in a bag"). The bag is not reproduced: the vampire
-- script delivers rewards directly to the player, and this script follows
-- it (no container juggling, no cap math beyond the shared threshold).
-- The chest item itself (2472) is stamped by the final-chamber build ops.

local rewards = {
	{ id = 3295, count = 1 }, -- bright sword
	{ id = 3039, count = 1 }, -- red gem
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getUniqueId() ~= 15042 then
		return false
	end

	if player:getStorageValue(15042) ~= -1 then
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
	player:setStorageValue(15042, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a bright sword and a red gem.")
	return true
end

action:uid(15042)
action:register()
