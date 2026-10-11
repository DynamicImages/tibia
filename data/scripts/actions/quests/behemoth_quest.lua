-- RevScript conversion (mechanical) of data/actions/scripts/quests/behemoth_quest.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local behemothQuest = Action()

-- Behemoth Quest (Edron behemoth area)
-- Registered on uniqueid: 25278 (the dedicated 7.4 "edron behemoth quest.lua" chest uid).
--
-- Rewards (given directly to the player, classic single-chest quest set),
-- verified against TibiaWiki (Behemoth Quest):
--   guardian halberd (2427) x1, golden armor (2466) x1,
--   demon shield (2520) x1, platinum amulet (2171) x1,
--   life ring (2168) x1, crystal ring (2124) x1,
--   small diamond (2145) x3, small sapphire (2146) x4
--
-- NOTE: an earlier port gave "giant sword (2393)" here because the 7.4 script
-- used id 2427 which was assumed to be giant sword. In 8.6 id 2427 IS the
-- guardian halberd (items.xml) and the wiki confirms the reward is the
-- Guardian Halberd. Fixed 2026-10-11 per quest_behavior.json.

local rewards = {
	{id = 2427, count = 1}, -- guardian halberd
	{id = 2466, count = 1}, -- golden armor
	{id = 2520, count = 1}, -- demon shield
	{id = 2171, count = 1}, -- platinum amulet
	{id = 2168, count = 1}, -- life ring
	{id = 2124, count = 1}, -- crystal ring
	{id = 2145, count = 3}, -- small diamond
	{id = 2146, count = 4}, -- small sapphire
}

function behemothQuest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local storage = PlayerStorageKeys.behemothQuest

	if player:getStorageValue(storage) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local totalWeight = 0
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

	for _, reward in ipairs(rewards) do
		if not player:addItem(reward.id, reward.count) then
			return false
		end
	end

	player:setStorageValue(storage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have completed behemoth quest!")
	return true
end

behemothQuest:uid(25278)
behemothQuest:register()
