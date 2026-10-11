-- The Inquisition Quest: the 9 reward-room chests (Mission 7 finale).
-- Chests at y=32245, z=9 in World.otbm (uids 1300-1308, verified by OTBM scan):
--   (32314,32245,9)=1304  (32316,32245,9)=1308  (32318,32245,9)=1301
--   (32320,32245,9)=1307  (32322,32245,9)=1305  (32324,32245,9)=1306
--   (32326,32245,9)=1303  (32328,32245,9)=1302  (32330,32245,9)=1300
--
-- Ported from canary data-otservbr-global/scripts/quests/the_inquisition_quest/
-- actions_rewards.lua. Reward item IDs remapped to this datapack's items.xml
-- (classic IDs 8062/8090/8053/8060/8023/8096/8100/8102/8026 do not exist here;
-- all 9 named items verified present).
--
-- One reward per player ever. Claiming sets questline=25 (quest done, unlocks
-- the Inquisition blessing from Henricus) and grants the "Master of the Nexus"
-- achievement.

local rewards = {
	[1300] = 8890, -- robe of the underworld
	[1301] = 8918, -- spellbook of dark mysteries
	[1302] = 8881, -- fireborn giant armor
	[1303] = 8888, -- master archer's armor
	[1304] = 8851, -- royal crossbow
	[1305] = 8924, -- hellforged axe
	[1306] = 8928, -- obsidian truncheon
	[1307] = 8930, -- emerald sword
	[1308] = 8854, -- warsinger bow
}

local inquisitionRewards = Action()

function inquisitionRewards.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local rewardId = rewards[item:getUniqueId()]
	if not rewardId then
		return false
	end

	if player:getStorageValue(PlayerStorageKeys.inquisitionReward) == 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The chest is empty.")
		return true
	end

	if player:getStorageValue(PlayerStorageKeys.inquisitionRewardDoor) ~= 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The chest is sealed by a holy ward. You have not earned the right to choose yet.")
		return true
	end

	local rewardType = ItemType(rewardId)
	if player:getFreeCapacity() < rewardType:getWeight() then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	player:setStorageValue(PlayerStorageKeys.inquisitionReward, 1)
	player:setStorageValue(PlayerStorageKeys.inquisitionQuestline, 25)
	player:setStorageValue(PlayerStorageKeys.inquisitionMission07, 5) -- Quest log: "Mission 7: The Shadow Nexus"
	player:addItem(rewardId, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found " .. rewardType:getName() .. ".")
	player:addAchievement("Master of the Nexus")
	-- The final addon is normally granted by Henricus ("outfit" at questline 23);
	-- ensure no one misses it if they rushed the reward room.
	player:addOutfitAddon(288, 1)
	player:addOutfitAddon(288, 2)
	player:addOutfitAddon(289, 1)
	player:addOutfitAddon(289, 2)
	return true
end

for uid in pairs(rewards) do
	inquisitionRewards:uid(uid)
end
inquisitionRewards:register()
