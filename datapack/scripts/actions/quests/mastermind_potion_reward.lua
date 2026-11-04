-- Mastermind Potion Quest reward (8.00, Formorgar Mines)
-- Two independent one-shot boxes, one storage key each (demon-helmet
-- pattern: claiming one does not empty the other):
--   uid 1313: chest (2472) at (32084, 31062, 10) -- bag holding mastermind
--     potion (7440) x1, gold coin (3031) x100 + x23 (= 123), green perch
--     (7159) x1, rainbow trout (7158) x2.
--   uid 50054: box (2473) at (32216, 31168, 11) -- bag holding mastermind
--     potion (7440) x1, gold coin (3031) x78.
-- Map fills verified 2026-11-03 from World.otbm (md5 7097c5aceeef5d9c93a1aacb38d9864e).
-- Wiki reward total: 2 Mastermind Potions, 78 gp and 123 gp (two boxes),
-- 1 Green Perch, 2 Rainbow Trout -- identical across the two boxes.
-- The wiki's "near the wall" / "near the fire" labels are NOT assigned
-- here: the map gives no wall/fire marker for either box, so the boxes
-- are identified by uid only.
-- Storages (see NOTES.md patch): Storage.Quest.U8_0.MastermindPotion.Chest
-- (41184) for uid 1313, Storage.Quest.U8_0.MastermindPotion.Box (41185)
-- for uid 50054. No quests.xml entry: plain uid chest quest.

local rewards = {
	[1313] = {
		storage = Storage.Quest.U8_0.MastermindPotion.Chest,
		contents = { { 7440, 1 }, { 3031, 100 }, { 3031, 23 }, { 7159, 1 }, { 7158, 2 } },
	},
	[50054] = {
		storage = Storage.Quest.U8_0.MastermindPotion.Box,
		contents = { { 7440, 1 }, { 3031, 78 } },
	},
}

local function itemWeight(id, count)
	local itemType = ItemType(id)
	local weight = itemType:getWeight()
	if itemType:isStackable() then
		weight = weight * count
	end
	return weight
end

local mastermindPotionReward = Action()
function mastermindPotionReward.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local reward = rewards[item:getUniqueId()]
	if not reward then
		return false
	end

	if player:getStorageValue(reward.storage) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local totalWeight = itemWeight(2853, 1)
	for _, content in ipairs(reward.contents) do
		totalWeight = totalWeight + itemWeight(content[1], content[2])
	end

	if player:getFreeCapacity() < totalWeight then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	local bag = player:addItem(2853, 1)
	if not bag then
		return false
	end
	for _, content in ipairs(reward.contents) do
		bag:addItem(content[1], content[2])
	end

	player:setStorageValue(reward.storage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a bag.")
	return true
end

mastermindPotionReward:uid(1313, 50054)
mastermindPotionReward:register()
