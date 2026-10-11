-- RevScript conversion (mechanical) of data/actions/scripts/quests/paradox_tower_reward.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local paradoxTowerReward = Action()

-- Paradox Tower Quest (Edron paradox tower) -- reward room chests
-- Registered on uniqueids 15044-15047 (one chest per reward).
--
-- Authentic quest: after passing the Riddler's test you are teleported to the
-- reward room, which holds four chests -- phoenix egg, 100 platinum coins,
-- 32 talons, wand of cosmic energy. You may take only ONE of the four rewards.
--
-- Sources:
--   7.4 Full Global, actions/scripts/quest/paradox-quest.lua (uid 15044):
--     gave 100 platinum coins (2152) + wand of cosmic energy (2189) + 32 talons
--     (2151) from a single chest. The phoenix egg is the 8.x fourth reward.
--   realots 7.7, movements/scripts/Paradox Tower Quest/paradox_questroom.lua:
--     reward-room tiles (aids 50009-50012) with per-reward storages
--     STORAGE_PARADOX1-4 = 20061-20064 (kept as the chest storage IDs here).
--   realots 7.7, docs/IDs and Storages.md: paradox tower key = item 2089 aid 3899.
--
-- Reward IDs verified against this datapack's data/items/items.xml:
--   phoenix egg = 11400, platinum coin = 2152, talon = 2151,
--   wand of cosmic energy = 2189.
--
-- MAP NOTE (2026-10-09): our world.otbm is a small custom map
-- (x 722-1285, y 791-1344) -- Edron and the paradox tower do not exist in it,
-- and no chest with uniqueids 15044-15047 is placed anywhere. This script is
-- registered and dormant until the four reward chests are added to the map;
-- no coordinates were invented.

local chests = {
	[15044] = {storage = PlayerStorageKeys.paradoxTowerRewardEgg, reward = {id = 11400, count = 1}, name = "phoenix egg"},
	[15045] = {storage = PlayerStorageKeys.paradoxTowerRewardGold, reward = {id = 2152, count = 100}, name = "100 platinum coins"},
	[15046] = {storage = PlayerStorageKeys.paradoxTowerRewardTalons, reward = {id = 2151, count = 32}, name = "32 talons"},
	[15047] = {storage = PlayerStorageKeys.paradoxTowerRewardWand, reward = {id = 2189, count = 1}, name = "wand of cosmic energy"},
}

function paradoxTowerReward.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local chest = chests[item:getUniqueId()]
	if not chest then
		return false
	end

	-- Only one of the four rewards may be taken.
	for _, other in pairs(chests) do
		if player:getStorageValue(other.storage) == 1 then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
			return true
		end
	end

	local itemType = ItemType(chest.reward.id)
	local weight = itemType:getWeight()
	if itemType:isStackable() then
		weight = weight * chest.reward.count
	end

	if player:getFreeCapacity() < weight then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	if not player:addItem(chest.reward.id, chest.reward.count) then
		return false
	end

	player:setStorageValue(chest.storage, 1)
	player:setStorageValue(PlayerStorageKeys.paradoxTowerReward, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found " .. (chest.reward.count > 1 and "" or "a ") .. chest.name .. ".")
	return true
end

paradoxTowerReward:uid(15044, 15045, 15046, 15047)
paradoxTowerReward:register()
