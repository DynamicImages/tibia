-- Fire Axe Quest (Edron Dragon Lair) - CHEST
-- Registered on uniqueid: 15091 (the dedicated 7.4 "fire-axe_quest.lua" chest uid).
--
-- Rewards (inside a bag):
--   ring of healing (2214) x1, dragon necklace (2201, full charges),
--   small diamond (2145) x7
-- NOTE: The fire axe (2432) does NOT come from this chest. It comes from
-- USING the Pile of Bones (see fire_axe_bones.lua, uid 15092).
-- Confirmed against TibiaWiki (Fire Axe Quest: Edron Dragon Lair).
--
-- MAP NOTE (2026-10-09): our world.otbm is a small custom map
-- (x 722-1285, y 791-1344) -- Edron and the Dragon Lair do not exist in it,
-- and no chest with uid 15091 is placed anywhere. This script is registered
-- and dormant until a chest with uniqueid 15091 is added to the map; no
-- coordinates were invented.

local rewards = {
	{id = 2214, count = 1}, -- ring of healing
	{id = 2201, count = ItemType(2201):getCharges()}, -- dragon necklace, full charges
	{id = 2145, count = 7}, -- small diamonds
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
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
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a ring, a necklace and some diamonds.")
	return true
end

action:uid(15091)
action:register()
