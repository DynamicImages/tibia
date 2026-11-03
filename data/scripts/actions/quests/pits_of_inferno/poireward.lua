-- The Pits of Inferno Quest (Plains of Havoc): treasure room reward chests.
-- Registered on uniqueids 10544-10552 (the dedicated chest uids from the
-- reference implementations).
--
-- Ported from realots 7.7
-- "server/data/actions/scripts/tibia/The Pits of Inferno Quest/poireward.lua".
-- The 7.4 Full Global variant (8182-8187 chests giving avenger/arbalest/100cc)
-- is an older, non-canonical reward table and was NOT ported.
--
-- Reward table (item ids verified against this datapack's items.xml):
--   10544: arcane staff (2453)                       \
--   10545: epee (2438)                                > shared storage: pick ONE
--   10546: crystal arrow (2352)                      /
--   10547: pair of soft boots (2640)
--   10548: backpack (1988) with 10x UH (2273), 10x SD (2268),
--          30x explosion (2313), 50x HMM (2311) runes
--   10549: panda teddy (5080)
--   10550: frozen starlight (2361)
--   10551: ornamented ankh (2354)
--   10552: the holy Tible (4844, with the Banor prayer text)
--
-- Deviation from the 7.7 reference: 7.7's script dropped admin/god checks and
-- the "choose one of three" chests share storage 10544 (all three check and
-- set the same key, so taking one locks the other two). That shared-pick
-- behaviour is kept faithful here. The 8.6 soft-boots id is 2640 ("a pair of
-- soft boots"); 7.7's 2358 is "boots of waterwalking" in this items.xml.
--
-- MAP NOTE (2026-10-11): world.otbm is the real 8.6 map since 2026-10-09. Plains of Havoc and the POI do not exist in it,
-- and no chests with uids 10544-10552 are placed anywhere. This script is
-- registered and dormant until the chests are added to the map; no
-- coordinates were invented.

local REWARD = {
	[10544] = {storage = PlayerStorageKeys.pitsOfInfernoRewardWeaponChoice, itemId = 3341, count = 1,  message = "You have chosen an arcane staff."},
	[10545] = {storage = PlayerStorageKeys.pitsOfInfernoRewardWeaponChoice, itemId = 3326, count = 1,  message = "You have chosen an epee."},
	[10546] = {storage = PlayerStorageKeys.pitsOfInfernoRewardWeaponChoice, itemId = 3239, count = 1, message = "You have chosen a crystal arrow."},
	[10547] = {storage = PlayerStorageKeys.pitsOfInfernoRewardSoftBoots,    itemId = 3549, count = 1,  message = "You have found a pair of soft boots."},
	[10549] = {storage = PlayerStorageKeys.pitsOfInfernoRewardPandaTeddy,   itemId = 5080, count = 1,  message = "You have found a panda bear."},
	[10550] = {storage = PlayerStorageKeys.pitsOfInfernoRewardFrozenStarlight, itemId = 3249, count = 1, message = "You have found a frozen starlight."},
	[10551] = {storage = PlayerStorageKeys.pitsOfInfernoRewardOrnamentedAnkh, itemId = 3241, count = 1, message = "You have found an ornamented ankh."},
	[10552] = {storage = PlayerStorageKeys.pitsOfInfernoRewardHolyTible,   itemId = 4844, count = 1,  message = "You have found the Holy Tible."},
}

local HOLY_TIBLE_TEXT = "Banor I praise your name.\nBe with me in the battle.\nBe my shield, let me be your sword.\nI will honour the godly spark in my soul. May it flourish and grow."

local BACKPACK_RUNES = {
	{2273, 10}, -- ultimate healing rune
	{2268, 10}, -- sudden death rune
	{2313, 30}, -- explosion rune
	{2311, 50}, -- heavy magic missile rune
}

local function canTakeReward(player, storage)
	return player:getStorageValue(storage) == -1
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local uid = item:getUniqueId()

	if uid == 10548 then
		-- Backpack of runes chest.
		if not canTakeReward(player, PlayerStorageKeys.pitsOfInfernoRewardBackpack) then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The chest is empty.")
			return true
		end
		local backpack = player:addItem(2854, 1)
		if not backpack then
			return false
		end
		for _, rune in ipairs(BACKPACK_RUNES) do
			local runeItem = Game.createItem(rune[1], rune[2])
			if runeItem then
				backpack:addItemEx(runeItem)
			end
		end
		player:setStorageValue(PlayerStorageKeys.pitsOfInfernoRewardBackpack, 1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a backpack.")
		return true
	end

	local reward = REWARD[uid]
	if not reward then
		return false
	end

	if not canTakeReward(player, reward.storage) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The chest is empty.")
		return true
	end

	local itemType = ItemType(reward.itemId)
	local weight = itemType:getWeight()
	if itemType:isStackable() then
		weight = weight * reward.count
	end
	if player:getFreeCapacity() < weight then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	local given
	if uid == 10552 then
		given = player:addItem(reward.itemId, reward.count)
		if given then
			given:setText(HOLY_TIBLE_TEXT)
		end
	else
		given = player:addItem(reward.itemId, reward.count)
	end
	if not given then
		return false
	end

	player:setStorageValue(reward.storage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, reward.message)

	if reward.storage == PlayerStorageKeys.pitsOfInfernoRewardWeaponChoice then
		-- Claiming the main weapon reward completes the quest.
		player:setStorageValue(PlayerStorageKeys.pitsOfInfernoComplete, 1)
	end
	return true
end

action:uid(10544, 10545, 10546, 10547, 10548, 10549, 10550, 10551, 10552)
action:register()
