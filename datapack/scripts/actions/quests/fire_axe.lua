-- Fire Axe Quest (Edron Dragon Lair) - CHEST
-- Registered on uniqueid: 15091 (the dedicated 7.4 "fire-axe_quest.lua" chest uid).
--
-- Rewards (inside a bag):
--   ring of healing (2214) x1, dragon necklace (2201, full charges),
--   small diamond (2145) x7
-- NOTE: The fire axe (3320) does NOT come from this chest. It comes from
-- USING the Pile of Bones (see fire_axe_bones.lua, uid 15092).
-- Confirmed against TibiaWiki (Fire Axe Quest: Edron Dragon Lair).
--
-- MAP NOTE (2026-10-21): the chest (uid 15091) is stamped by the P3 pass
-- into the Edron Dragon Lair of the real 8.6 map. An earlier note claiming
-- the lair did not exist predates the real-map import (2026-10-20).

local rewards = {
	{id = 3098, count = 1}, -- ring of healing
	{id = 3085, count = ItemType(3085):getCharges()}, -- dragon necklace, full charges
	{id = 3028, count = 7}, -- small diamonds
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local storage = PlayerStorageKeys.fireAxeQuest

	if player:getStorageValue(storage) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local totalWeight = ItemType(2853):getWeight() -- bag
	for _, reward in ipairs(rewards) do
		local itemType = ItemType(reward.id)
		local weight = itemType:getWeight()
		if itemType:isStackable() then
			weight = weight * reward.count
		end
		totalWeight = totalWeight + weight
	end

	if player:getFreeCapacity() < totalWeight then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	-- NOTE (2026-10-29, Item 3 fix): bag MUST be 2853, not 235. Item 235 is
	-- a non-container "bag" (no containerSize; isContainer() false), so the
	-- returned userdata carries the Item metatable and both bag:addItem and
	-- bag:addItemEx are nil (proven by the run3 runtime error at line 53).
	-- 2853 is the real quest bag (containerSize 8; the weight math above
	-- already uses it, and the pack chest grants the same bag) — with it,
	-- the userdata carries the Container metatable and addItemEx works.
	local bag = player:addItem(2853, 1)
	if not bag then
		return false
	end

	for _, reward in ipairs(rewards) do
		local rewardItem = Game.createItem(reward.id, reward.count)
		if rewardItem then
			bag:addItemEx(rewardItem)
		end
	end

	player:setStorageValue(storage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a ring, a necklace and some diamonds.")
	return true
end

action:uid(15091)
action:register()
