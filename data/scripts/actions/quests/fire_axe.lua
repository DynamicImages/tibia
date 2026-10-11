-- RevScript conversion (mechanical) of data/actions/scripts/quests/fire_axe.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local fireAxe = Action()

-- Fire Axe Quest (Edron Dragon Lair)
-- Registered on uniqueid: 15091 (the dedicated 7.4 "fire-axe_quest.lua" chest uid).
--
-- Rewards (inside a bag, classic quest set):
--   fire axe (2432) x1, ring of healing (2214) x1,
--   dragon necklace (2201, full charges), small diamond (2145) x7
-- Reward set confirmed against TibiaWiki (Fire Axe Quest: Edron Dragon Lair,
-- min level 60 / rec 70+, premium) and the 7.4 "Old Quest file" variant
-- (uid 8031), which had the same contents in a bag.
--
-- MAP NOTE (2026-10-09): our world.otbm is a small custom map
-- (x 722-1285, y 791-1344) -- Edron and the Dragon Lair do not exist in it,
-- and no chest with uid 15091 is placed anywhere. This script is registered
-- and dormant until a chest with uniqueid 15091 is added to the map; no
-- coordinates were invented.

local rewards = {
	{id = 2432, count = 1}, -- fire axe
	{id = 2214, count = 1}, -- ring of healing
	{id = 2201, count = ItemType(2201):getCharges()}, -- dragon necklace, full charges
	{id = 2145, count = 7}, -- small diamonds
}

function fireAxe.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local storage = PlayerStorageKeys.fireAxeQuest

	if player:getStorageValue(storage) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local totalWeight = ItemType(1987):getWeight() -- bag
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

	local bag = player:addItem(1987, 1)
	if not bag then
		return false
	end

	for _, reward in ipairs(rewards) do
		bag:addItem(reward.id, reward.count)
	end

	player:setStorageValue(storage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a fire axe.")
	return true
end

fireAxe:uid(15091)
fireAxe:register()
