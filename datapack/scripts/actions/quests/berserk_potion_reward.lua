-- Berserk Potion Quest reward (8.00, Helheim dungeon near Svargrond)
-- Use-object: slain skeleton (4024), uid 50043, at (32490, 31192, 10).
-- Wiki calls it "Pile of Bones (Quest)"; the 8.6 map object at the quest
-- spot is the slain skeleton -- proven by its reward-exact map fill.
-- Map fill (verified 2026-11-03 from World.otbm, md5 7097c5aceeef5d9c93a1aacb38d9864e):
--   bag (2853) holding berserk potion (7439) x1, platinum coin (3035) x2,
--   shard (7290) x1, demonic essence (6499) x3.
-- Wiki reward (Berserk Potion Quest, 8.00): Berserk Potion, 2 Platinum
-- Coins, Shard, 3 Demonic Essence -- identical.
-- One-shot on Storage.Quest.U8_0.BerserkPotion (41181; see NOTES.md patch).
-- No quests.xml entry: plain uid chest quest (annihilator/POI pattern).

local STORAGE = Storage.Quest.U8_0.BerserkPotion

local function itemWeight(id, count)
	local itemType = ItemType(id)
	local weight = itemType:getWeight()
	if itemType:isStackable() then
		weight = weight * count
	end
	return weight
end

local berserkPotionReward = Action()
function berserkPotionReward.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(STORAGE) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local totalWeight = 0
	totalWeight = totalWeight + itemWeight(2853, 1)
	totalWeight = totalWeight + itemWeight(7439, 1)
	totalWeight = totalWeight + itemWeight(3035, 2)
	totalWeight = totalWeight + itemWeight(7290, 1)
	totalWeight = totalWeight + itemWeight(6499, 3)

	if player:getFreeCapacity() < totalWeight then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	local bag = player:addItem(2853, 1)
	if not bag then
		return false
	end
	bag:addItem(7439, 1)
	bag:addItem(3035, 2)
	bag:addItem(7290, 1)
	bag:addItem(6499, 3)

	player:setStorageValue(STORAGE, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a bag.")
	return true
end

berserkPotionReward:uid(50043)
berserkPotionReward:register()
