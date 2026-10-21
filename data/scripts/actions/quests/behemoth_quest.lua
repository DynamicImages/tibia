-- Behemoth Quest (Edron behemoth area)
-- Registered on uniqueids 1296-1299: the FOUR real reward chests at the
-- northern end of the final room (33294/33295/33297/33298, 31658, 13),
-- as the real 8.6 map ships them (verified by OTBM scan 2026-10-21).
-- An earlier port targeted the 7.4 single-chest uid 25278; retargeted
-- 2026-10-21 (P3) to the real map's chests. The script is storage-gated
-- (one full set per player): whichever chest is opened first grants the
-- set, the rest report "It is empty."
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
	{id = 3315, count = 1}, -- guardian halberd
	{id = 3360, count = 1}, -- golden armor
	{id = 3420, count = 1}, -- demon shield
	{id = 3055, count = 1}, -- platinum amulet
	{id = 3052, count = 1}, -- life ring
	{id = 3007, count = 1}, -- crystal ring
	{id = 3028, count = 3}, -- small diamond
	{id = 3029, count = 4}, -- small sapphire
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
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

action:uid(1296, 1297, 1298, 1299)
action:register()
