-- Treasure Hunt Mission 4 seal/reward handlers (8.50, run948).
-- Source: TibiaWiki Treasure Hunt Quest, Mission 4: Captain
-- Waverider sails from Treasure Island to Treasure Hunt Island
-- (captain_waverider_island.lua). First seal (snake): use a
-- container of rum on the empty coal basin by the snake head
-- shrine, then reach the bridge teleporter by the pirate statues
-- within 25 seconds. Fourth seal: Polly/Skip cookie dialogue
-- (polly.lua/skip.lua) reveals the captain's age 47 for the
-- Skeleton Guard (skeleton_guard.lua). Rewards in ornamented
-- chests under rubble: 3 gold ingots (9058, south) and a
-- bejeweled ship's telescope (9616, northeast), once each.
-- Second seal (clean ship deck blade/spike traps) and third seal
-- (sleeping dead pirates / Ghostly Apparition) are map-mechanism
-- legs: trap, forcefield, bridge-teleporter and island tiles are
-- unverified on the serving map, and Polly/Skip/Skeleton Guard
-- have no spawns. No position invented; stamps, spawns and the
-- Waverider landing tile land in a prover-up window.
-- Uids 50186-50188 are map-free/script-free (run945 uid scan
-- free list; 50175-50185 taken by Missions 1-3).

local TreasureHunt = Storage.Quest.U8_6.TreasureHunt

local rumBasin = Action()
function rumBasin.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(TreasureHunt.Questline) < 6 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Nothing happens.")
		return true
	end

	-- Flask of rum: item 5552, fluid subtype 13 (karith.lua).
	if not player:removeItem(5552, 1, 13) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need a container with rum.")
		return true
	end

	player:setStorageValue(TreasureHunt.SnakeSealReadyAt, os.time() + 25)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The snake head shrine accepts your rum. Hurry to the bridge!")
	return true
end

rumBasin:uid(50186)
rumBasin:register()

local function grantReward(player, storageKey, itemId, count, foundMessage)
	if player:getStorageValue(TreasureHunt.GuardPassed) ~= 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	if player:getStorageValue(storageKey) == 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local rewardType = ItemType(itemId)
	if player:getFreeCapacity() < rewardType:getWeight() * count then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	if not player:addItem(itemId, count) then
		return false
	end

	player:setStorageValue(storageKey, 1)
	if player:getStorageValue(TreasureHunt.RewardIngots) == 1
		and player:getStorageValue(TreasureHunt.RewardTelescope) == 1 then
		player:setStorageValue(TreasureHunt.Questline, 7)
	end
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, foundMessage)
	return true
end

local ingotRubble = Action()
function ingotRubble.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	return grantReward(player, TreasureHunt.RewardIngots, 9058, 3, "You have found three gold ingots.")
end

ingotRubble:uid(50187)
ingotRubble:register()

local telescopeRubble = Action()
function telescopeRubble.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	return grantReward(player, TreasureHunt.RewardTelescope, 9616, 1, "You have found a bejeweled ship's telescope.")
end

telescopeRubble:uid(50188)
telescopeRubble:register()
