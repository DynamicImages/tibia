-- Treasure Hunt Mission 3 map-part handlers (8.50, run947).
-- Source: TibiaWiki Treasure Hunt Quest, Mission 3: Klaus sells
-- the top left part (9182) for 5000 gp (klaus.lua), his logbook
-- sits in a chest north of him, the lower left part (9184) is
-- found using the bottom part of a boat in the Waterfall Quest
-- area, and the lower right part (9183) under the wooden floor
-- at the northwest of Mac Noodles (south of the Dwarven Bridge,
-- crowbar on the western door). Klaus stitches all four parts
-- into the pirate treasure map (9205).
-- Tiles unverified on the serving map: run947 bounded scan
-- (quest-hourly/treasure_klaus_scan_run947.log) found no chest
-- north of the Klaus spawn (31981, 32826) within radius 25 --
-- the only chest in radius is (31970, 32849, 1). Boat and Mac
-- Noodles tiles likewise unlocated; no position invented.
-- Uids 50183-50185 are map-free/script-free (run945 uid scan
-- free list; 50175-50182 taken by Missions 1-2). Stamps land
-- with prover proof in a prover-up window.
-- Logbook item id/text unverified (no Klaus logbook item in
-- items.xml; damaged logbook 6124 belongs elsewhere), so the
-- chest records the read and grants no item yet.

local TreasureHunt = Storage.Quest.U8_6.TreasureHunt

local function grantPart(player, storageKey, itemId, foundMessage)
	if player:getStorageValue(TreasureHunt.Questline) < 4 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	if player:getStorageValue(storageKey) == 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local partType = ItemType(itemId)
	if player:getFreeCapacity() < partType:getWeight() then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	if not player:addItem(itemId, 1) then
		return false
	end

	player:setStorageValue(storageKey, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, foundMessage)
	return true
end

local logbookChest = Action()
function logbookChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(TreasureHunt.Questline) < 4 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	player:setStorageValue(TreasureHunt.Logbook, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found Klaus' logbook.")
	return true
end

logbookChest:uid(50183)
logbookChest:register()

local boatPart = Action()
function boatPart.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	return grantPart(player, TreasureHunt.MapPartLowerLeft, 9184, "You have found the lower left part of a map.")
end

boatPart:uid(50184)
boatPart:register()

local macNoodlesFloor = Action()
function macNoodlesFloor.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	return grantPart(player, TreasureHunt.MapPartLowerRight, 9183, "You have found the lower right part of a map.")
end

macNoodlesFloor:uid(50185)
macNoodlesFloor:register()
