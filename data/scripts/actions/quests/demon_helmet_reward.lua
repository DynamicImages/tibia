-- Demon Helmet Quest reward chests (Edron demon cave reward room)
-- Three independent rewards, one per chest, one-time each:
--   uid 4020 -> demon shield (2520), storage PlayerStorageKeys.demonHelmetQuestShield (2212)
--   uid 4021 -> demon helmet (2493), storage PlayerStorageKeys.demonHelmetQuestHelmet (2213)
--   uid 4022 -> steel boots  (2645), storage PlayerStorageKeys.demonHelmetQuestBoots  (2214)
--
-- Wiki: https://tibia.fandom.com/wiki/Demon_Helmet_Quest
-- Rewards are demon helmet, demon shield, steel boots (each claimable once).
-- Place three chests with these uniqueids in the reward room behind the
-- gate at (33314, 31575, 15) (see demon_helmet_lever.lua, uid 2005).

local rewards = {
	[4020] = { id = 3420, storage = PlayerStorageKeys.demonHelmetQuestShield }, -- demon shield
	[4021] = { id = 3387, storage = PlayerStorageKeys.demonHelmetQuestHelmet }, -- demon helmet
	[4022] = { id = 3554, storage = PlayerStorageKeys.demonHelmetQuestBoots },  -- steel boots
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local reward = rewards[item:getUniqueId()]
	if not reward then
		return false
	end

	if player:getStorageValue(reward.storage) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local itemType = ItemType(reward.id)
	if itemType:getId() == 0 then
		return false
	end

	if player:getFreeCapacity() < itemType:getWeight() then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	player:addItem(reward.id, 1)
	player:setStorageValue(reward.storage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a " .. itemType:getName() .. ".")
	return true
end

-- DORMANT 2026-12-12 (quest-grounding/ORPHAN-ID.md): uids 4020/4021 are
-- POI weapon chests and 4022 is a Wrath reward box on the real map;
-- this binding gave wrong rewards live. Real Demon Helmet chest
-- uids/positions still ungrounded — re-register only on grounded ids.
-- action:uid(4020, 4021, 4022)
-- action:register()
