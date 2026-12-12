-- Choose-one quest reward groups (real-map chests, aid-registered).
--
-- Identification (quest-grounding/ORPHAN-ID.md, 2026-12-12): orts2 +
-- klonera actions.xml register these aids -> quests/system.lua
-- specialQuests (aid -> shared storage, contents read from map,
-- choose-one); angelion-86 map carries identical uid/aid/position for
-- all chests; serving map contents match the known quest rewards.
-- Packs are candidates — wiring rests on that multi-source agreement.
--
--   aid 2016  Dreamers' Challenge  uids 4011-4014 (32749-32755,32341,14)
--             each: bag {brown bread, vial, certificate}
--   aid 10544 Pits of Inferno weapon uids 4019-4021 (32804-32808,32229,11)
--             arcane staff / the avenger / arbalest (map contents;
--             supersedes poireward.lua's dormant epee/crystal-arrow
--             table, which was bound to nonexistent uids 10544-10546)
--   aid 12374 Wrath of the Emperor main reward uids 4022-4024
--             (33076-33080,31170,8) serving boxes EMPTY (conversion
--             loss); angelion contents royal scale robe / royal draken
--             mail / elite draken helmet (angelion ids 12643/12642/
--             12645 = serving ids 11687/11686/11689 by items.xml name).
--             Handler-given until a map-contents stamp can deploy
--             with its matching cache (W50).
--   aid 12513 Thieves Guild reward uids 4025-4027 (32309,32209-32213,8)
--             modified crossbow / assassin dagger / spellbook of warding
-- Annihilator (aid 2215, uids 4015-4018) stays in annihilator_reward.lua
-- for its completion markers, rebound from uid to aid there.
--
-- Storage: serving namespace differs from orts2 (9050/10544/12374/
-- 12513 there); POI reuses the existing weapon-choice key, the other
-- three are newly allocated 600601-600603 in storages.lua.

local groups = {
	[2016] = { storage = PlayerStorageKeys.dreamersChallengeReward },
	[10544] = {
		storage = PlayerStorageKeys.pitsOfInfernoRewardWeaponChoice,
		complete = PlayerStorageKeys.pitsOfInfernoComplete,
	},
	[12374] = {
		storage = PlayerStorageKeys.wrathMainReward,
		handlerGiven = {
			[4022] = 11687, -- royal scale robe
			[4023] = 11686, -- royal draken mail
			[4024] = 11689, -- elite draken helmet
		},
	},
	[12513] = { storage = PlayerStorageKeys.thievesGuildReward },
}

local action = Action()
function action.onUse(player, chest, fromPosition, target, toPosition, isHotkey)
	local group = groups[chest:getActionId()]
	if not group then
		return false
	end

	if player:getStorageValue(group.storage) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	if group.handlerGiven then
		local itemId = group.handlerGiven[chest:getUniqueId()]
		if not itemId then
			return false
		end
		local itemType = ItemType(itemId)
		if itemType:getId() == 0 then
			return false
		end
		if player:getFreeCapacity() < itemType:getWeight() then
			player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
			return true
		end
		-- No map-drop (run 755 annihilator flaw): addItem defaults
		-- canDropOnMap=true; a full player would lose the claim to
		-- the ground. Deliver first, mark after.
		if not player:addItem(itemId, 1, false) then
			player:sendCancelMessage(RETURNVALUE_NOTENOUGHROOM)
			return true
		end
		player:setStorageValue(group.storage, 1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
			"You have found a " .. itemType:getName() .. ".")
		return true
	end

	local items = chest:getItems()
	if #items == 0 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local totalWeight = 0
	for _, item in pairs(items) do
		totalWeight = totalWeight + item:getWeight()
	end
	if player:getFreeCapacity() < totalWeight then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	-- Deliver first, mark after (run 755 annihilator pattern):
	-- addItemEx(clone, true) drops on the map when the player has
	-- no container/free hand while storage was already set,
	-- permanently losing the claim. No-drop add + return check;
	-- on failure roll back partial gives, mark nothing.
	local given = {}
	for _, item in pairs(items) do
		if player:addItemEx(item:clone()) ~= RETURNVALUE_NOERROR then
			for _, itemId in pairs(given) do
				player:removeItem(itemId, 1)
			end
			player:sendCancelMessage(RETURNVALUE_NOTENOUGHROOM)
			return true
		end
		given[#given + 1] = item:getId()
	end

	player:setStorageValue(group.storage, 1)
	if group.complete then
		player:setStorageValue(group.complete, 1)
	end
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
		string.format("You have found %s.", chest:getContentDescription()))
	return true
end

action:aid(2016, 10544, 12374, 12513)
action:register()
