-- Conflict-settled quests (2026-12-12, quest-grounding/CONFLICT-SETTLED.md).
-- Map contents measured exact (serving ids) for Darashia/Dragon Tower/
-- Voodoo/Elephant/Dark Armor; generic aid-2000 handler grants contents
-- but sets storage=uid only. These uid handlers clone the same map
-- contents and also set the datum PlayerStorageKeys storage. Prior
-- claimants (uid storage set) cannot re-claim.
-- Dark Armor: datum tile A (33182,31869,12) uid6662 absent serving map;
-- serving tile B (33178,31870,12) uid50126 holds dark armor 3383.
-- Rebind: B claim sets datum storage 6662. No invented stamp.
-- Voodoo: no named storage exists; uid storage is the datum record.
local chests = {
	[52374] = 42146, -- Darashia Dragon, life ring 3052
	[50072] = 40123, -- Dragon Tower backpack 1
	[50073] = 40124, -- Dragon Tower backpack 2
	[50058] = 50058, -- Voodoo doll 3209 (king variant)
	[50059] = 50059, -- magic lightwand 3046
	[2280] = 40601, -- Elephant Tusk, 2x tusk 3044
	[50126] = 6662, -- Dark Armor rebind, 3383
}

local chestAction = Action()
function chestAction.onUse(player, chest, fromPosition, target, toPosition, isHotkey)
	local uid = chest:getUniqueId()
	local datum = chests[uid]
	if not datum then
		return false
	end
	if player:getStorageValue(datum) ~= -1
			or player:getStorageValue(uid) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end
	local items = chest:getItems()
	if #items == 0 then
		return false
	end
	local totalWeight = 0
	for _, item in pairs(items) do
		totalWeight = totalWeight + item:getWeight()
	end
	if player:getFreeCapacity() < totalWeight then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end
	for _, item in pairs(items) do
		player:addItemEx(item:clone(), true)
	end
	player:setStorageValue(uid, 1)
	player:setStorageValue(datum, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
		string.format("You have found %s.", chest:getContentDescription()))
	return true
end
chestAction:uid(52374, 50072, 50073, 50058, 50059, 2280, 50126)
chestAction:register()

-- Tomes of Knowledge: 10 chest tomes (angelion uid set, tiles serving-
-- present aid2000, contents era11134 -> serving 10217). Handler-given
-- tome at set level; storage = uid. Curos/Zalamon NPC tomes separate.
local tomeUids = { 9199, 9203, 9204, 9205, 9206, 9207, 9208, 9209, 9210, 9901 }
local tomeAction = Action()
function tomeAction.onUse(player, chest, fromPosition, target, toPosition, isHotkey)
	local uid = chest:getUniqueId()
	if player:getStorageValue(uid) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end
	if not player:addItem(10217, 1) then
		return false
	end
	player:setStorageValue(uid, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a tome of knowledge.")
	return true
end
tomeAction:uid(table.unpack(tomeUids))
tomeAction:register()

-- Paradox Tower era reward: choose 2 of 4 (100 platinum / wand of
-- cosmic energy / 32 talons / phoenix egg). Chests uid1275-1278
-- serving-present aid2000; generic handler allowed all 4. Handler-given
-- era set, per-reward PlayerStorageKeys U7_24 Reward* 10108-10111,
-- shared count max 2. Egg = phoenix egg 3215 (push2 2026-12-15:
-- wiki/BR reward phoenix egg; zimbadev chest egg 3215 in
-- a149_paradox_questroom.lua header; item list 3215 phoenix egg /
-- 3606 plain egg; 3606 is food.lua egg). Was 3606 plain egg.
local paradox = {
	[1275] = { item = 3215, count = 1, storage = 10108 }, -- phoenix egg
	[1276] = { item = 3035, count = 100, storage = 10109 }, -- platinum
	[1277] = { item = 3034, count = 32, storage = 10110 }, -- talons
	[1278] = { item = 3073, count = 1, storage = 10111 }, -- wand
}
local paradoxAction = Action()
function paradoxAction.onUse(player, chest, fromPosition, target, toPosition, isHotkey)
	local uid = chest:getUniqueId()
	local reward = paradox[uid]
	if not reward then
		return false
	end
	local claimed = 0
	for _, r in pairs(paradox) do
		if player:getStorageValue(r.storage) ~= -1 then
			claimed = claimed + 1
		end
	end
	if player:getStorageValue(reward.storage) ~= -1
			or player:getStorageValue(uid) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end
	if claimed >= 2 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end
	local itemType = ItemType(reward.item)
	if player:getFreeCapacity() < itemType:getWeight() * reward.count then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end
	if not player:addItem(reward.item, reward.count) then
		return false
	end
	player:setStorageValue(uid, 1)
	player:setStorageValue(reward.storage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
		"You have found " .. itemType:getName() .. ".")
	return true
end
paradoxAction:uid(1275, 1276, 1277, 1278)
paradoxAction:register()
