-- Treasure Hunt Mission 2: dworc cave dice room (8.50, run946).
-- Source: TibiaWiki Treasure Hunt Quest spoiler (retrieved run942,
-- re-verified run946): dig 17 sqm west of the carved tree west of
-- Chor into a dworc cave; use a voodoo doll on the pot (dark ritual)
-- so a 4-digit code appears on the doll; roll the 4 dice with their
-- levers (northernmost die = first digit) to match the code; pass
-- the teleporter and use The Remains of a Pirate for the top right
-- part of a map (9181).
-- Item evidence (this tree's items.xml): inscribed doll variants
-- already carry the two codes -- 9178 "You read the numbers 3613",
-- 9179 "You read the numbers 5261". The ritual therefore transforms
-- a plain doll into one inscribed variant and stores its code.
-- Plain doll accepted as 9177 (quest doll) or 3002 (the id Dworc
-- Voodoomaster actually loots in this tree,
-- data/monsters/humanoids/dworc_voodoomaster.lua) so the chain is
-- playable either way; loot-id adjudication is a held datum.
-- Dice state is per-player (DiceDigits packed d1d2d3d4, levers cycle
-- 1-6): the serving map has NO dice items anywhere (whole-map scan
-- run946, quest-hourly/treasure_dice_scan_run946.log: one stray
-- 5792 at 32713,31367,7, no dice room), so there are no world dice
-- to transform yet. Lever flips 2772<->2773 like other switch
-- handlers in this tree.
-- HELD (stamp window, with poem-chest uid 50175): map tiles for
-- pot / 4 levers / remains / teleporter are unverified -- the cave
-- has no dworc spawns east of Trapwood in world-spawn.xml and no
-- dice/pot/remains signature was found, so no position is invented.
-- Uids minted run946, map-free + script-free (uid scan run945 log,
-- free list 50176-50182): pot 50176, levers 50177-50180 north to
-- south, remains 50182. (50181 reserved for the teleporter stepin
-- once its destination tile is known.) Until stamped, this handler
-- is dormant; the remains gate below enforces ritual+dice order
-- even if reached without the teleporter.

local TreasureHunt = Storage.Quest.U8_6.TreasureHunt

local function digitsOf(player)
	local packed = player:getStorageValue(TreasureHunt.DiceDigits)
	if packed < 1111 or packed > 6666 then
		return {1, 1, 1, 1}
	end
	return {
		math.floor(packed / 1000) % 10,
		math.floor(packed / 100) % 10,
		math.floor(packed / 10) % 10,
		packed % 10,
	}
end

local function packDigits(d)
	return d[1] * 1000 + d[2] * 100 + d[3] * 10 + d[4]
end

-- Pot: ritual. Player must carry a plain voodoo doll.
local pot = Action()
function pot.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(TreasureHunt.Questline) < 3 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Nothing happens.")
		return true
	end
	if player:getStorageValue(TreasureHunt.DiceCode) > 0 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The ritual is already done. The numbers on your doll hold the code.")
		return true
	end
	local dollId = nil
	if player:getItemCount(9177) > 0 then
		dollId = 9177
	elseif player:getItemCount(3002) > 0 then
		dollId = 3002
	end
	if not dollId then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need a voodoo doll for the ritual.")
		return true
	end
	if not player:removeItem(dollId, 1) then
		return false
	end
	local inscribed, code
	if math.random(2) == 1 then
		inscribed, code = 9178, 3613
	else
		inscribed, code = 9179, 5261
	end
	if not player:addItem(inscribed, 1) then
		player:addItem(dollId, 1)
		return false
	end
	player:setStorageValue(TreasureHunt.DiceCode, code)
	player:setStorageValue(TreasureHunt.DiceDigits, 1111)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "A dark ritual reveals numbers on the back of the doll.")
	return true
end
pot:uid(50176)
pot:register()

-- Levers north to south: cycle that die 1-6.
local leverIndex = {[50177] = 1, [50178] = 2, [50179] = 3, [50180] = 4}
local lever = Action()
function lever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local index = leverIndex[item.uid]
	if not index then
		return false
	end
	if item.itemid == 2772 then
		item:transform(2773)
	elseif item.itemid == 2773 then
		item:transform(2772)
	end
	if player:getStorageValue(TreasureHunt.DiceCode) <= 0 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The dice do not move. The ritual comes first.")
		return true
	end
	local d = digitsOf(player)
	d[index] = d[index] % 6 + 1
	player:setStorageValue(TreasureHunt.DiceDigits, packDigits(d))
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format("The dice now show %d%d%d%d.", d[1], d[2], d[3], d[4]))
	return true
end
for uid in pairs(leverIndex) do
	lever:uid(uid)
end
lever:register()

-- Remains of a Pirate: grants top right map part once, code matched.
local remains = Action()
function remains.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(TreasureHunt.MapPartTopRight) == 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end
	local code = player:getStorageValue(TreasureHunt.DiceCode)
	if code <= 0 or packDigits(digitsOf(player)) ~= code then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "A sealed force keeps you from the remains. The dice must show the code from your doll.")
		return true
	end
	local partType = ItemType(9181)
	if player:getFreeCapacity() < partType:getWeight() then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end
	if not player:addItem(9181, 1) then
		return false
	end
	player:setStorageValue(TreasureHunt.MapPartTopRight, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found the top right part of a map.")
	return true
end
remains:uid(50182)
remains:register()
