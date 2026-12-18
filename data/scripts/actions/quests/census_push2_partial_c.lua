-- Census push2 PARTIAL-C grounded legs (2026-12-15). Raw OTBM item scan
-- (uid/aid-blind parser missed these): positions exact in angelion,
-- otservme/questlog, otx2, s3kk witness maps + serving map.
-- Shattered plans: treasure map 6118 at tavern tiles below, uid/aid 0.
-- Shattered nest: tortoise's nest 5677 Nargor cluster, uid/aid 0.
-- Foolish vial: Bozo flask era 7478 -> serving 110 (description exact);
-- filled era 7477/7488/7489 -> serving 107/125/126 (description exact).
-- Top crate: era crate 9686 cellar tiles -> serving crate 2471 same tiles.
-- Vampire coffin: era aid64446 coffin (32779,31979-80,9) otservme/otx2/
-- questlog, s3kk uid64446; altars/summon exact otservme+otx2 thecount.lua.
local S = Storage.Quest.U7_8.TheShatteredIsles
local F = Storage.Quest.U8_1.WhatAFoolishQuest

-- Shattered Isles: study tavern plans (Ray's mission 3)
local plans = {
	["31978,32828,2"] = S.TavernMap1,
	["31982,32844,2"] = S.TavernMap2,
	["31992,32847,2"] = S.TavernMap3,
}
local planAction = Action()
function planAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local key = toPosition.x .. "," .. toPosition.y .. "," .. toPosition.z
	local storage = plans[key]
	if not storage then
		return false
	end
	if player:getStorageValue(S.RaysMission3) ~= 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You study the pirate plans.")
		return true
	end
	if player:getStorageValue(storage) ~= 1 then
		player:setStorageValue(storage, 1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You studied one of the pirate's plans in their tavern.")
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have already studied these plans.")
	end
	return true
end
planAction:id(6118)
planAction:register()

-- Shattered Isles: tortoise egg from Nargor nest (Duncan mission)
local nestAction = Action()
function nestAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	-- Nargor nest cluster only; other 5677 nests are decoration/other areas.
	if toPosition.z ~= 7 or toPosition.x < 31930 or toPosition.x > 31945
		or toPosition.y < 32830 or toPosition.y > 32845 then
		return false
	end
	if player:getStorageValue(S.TortoiseEggNargorDoor) ~= 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The nest is empty.")
		return true
	end
	if player:getStorageValue(S.TortoiseEggNargorTime) > os.time() then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The nest is empty.")
		return true
	end
	player:addItem(6125, 1) -- tortoise egg from Nargor
	player:setStorageValue(S.TortoiseEggNargorTime, os.time() + 24 * 60 * 60)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You found a tortoise egg from Nargor.")
	return true
end
nestAction:id(5677)
nestAction:register()

-- What a Foolish Quest: fill Bozo's special flask on a fresh corpse.
-- Corpse ids are serving monster corpse ids: slime 2127, stalker 18230,
-- quara constrictor 6065.
local vialFills = {
	[2127] = { questline = 3, filled = 107 }, -- slime smell, mission 2
	[18230] = { questline = 26, filled = 125 }, -- stalker blood, mission 9
	[6065] = { questline = 27, filled = 126 }, -- quara ink, mission 9
}
local vialAction = Action()
function vialAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target then
		return false
	end
	local fill = vialFills[target:getId()]
	if not fill or player:getStorageValue(F.Questline) ~= fill.questline then
		return false
	end
	item:transform(fill.filled)
	toPosition:sendMagicEffect(CONST_ME_MAGIC_GREEN)
	return true
end
vialAction:id(110)
vialAction:register()

-- Top of the City: food crate from Pugwah tavern cellar crates.
local crateTiles = {
	["32807,31250,8"] = true,
	["32807,31251,8"] = true,
	["32807,31252,8"] = true,
}
local crateAction = Action()
function crateAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local key = toPosition.x .. "," .. toPosition.y .. "," .. toPosition.z
	if not crateTiles[key] then
		return false
	end
	if player:getStorageValue(Storage.Quest.U8_4.TopOfTheCity.JimmyMission) ~= 2 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The crate is full of food.")
		return true
	end
	if player:getItemCount(8772) >= 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You already have a food crate.")
		return true
	end
	player:addItem(8772, 1) -- food crate
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You took a crate of food.")
	return true
end
crateAction:id(2471)
crateAction:register()

-- Vampire Hunter / Inquisition mission 3: The Count's coffin.
-- Garlic necklaces (serving 3083, era 2199) on the three stone slabs
-- weaken him; necklaces are consumed, as in era thecount.lua.
local altars = {
	Position(32777, 31982, 9),
	Position(32779, 31977, 9),
	Position(32781, 31982, 9),
}
local coffinAction = Action()
function coffinAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if toPosition.x ~= 32779 or toPosition.z ~= 9
		or (toPosition.y ~= 31979 and toPosition.y ~= 31980) then
		return false
	end
	local questline = player:getStorageValue(Storage.Quest.U8_2.TheInquisitionQuest.Questline)
	if questline ~= 8 and questline ~= 9 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The coffin is sealed.")
		return true
	end
	local necklaces = {}
	for _, pos in ipairs(altars) do
		local tile = Tile(pos)
		local necklace = tile and tile:getItemById(3083)
		if not necklace then
			local monster = Game.createMonster("The Count", Position(32780, 31980, 9))
			if monster then
				Position(32780, 31980, 9):sendMagicEffect(CONST_ME_TELEPORT)
			end
			return true
		end
		table.insert(necklaces, necklace)
	end
	for _, necklace in ipairs(necklaces) do
		necklace:remove()
	end
	local monster = Game.createMonster("The Weakened Count", Position(32780, 31980, 9))
	if monster then
		Position(32780, 31980, 9):sendMagicEffect(CONST_ME_TELEPORT)
	end
	return true
end
coffinAction:id(7875, 1989)
coffinAction:register()

-- Vampire Hunter: BloodSkull chest, Vengoth Castle basement.
-- Crystal chest.lua [6278]: item 1986 pos (32972,31461,10) reward
-- blood skull 8532 storage BloodSkull 41732; our map tile holds
-- chest 1987 at that exact pos (OTBM dump run 899). Wiki: chest in
-- Vengoth Castle basement, ability from rank 6 (100 tokens); door
-- gate is separate (Door 41731). Pos-bound like the coffin above.
local bloodSkullAction = Action()
function bloodSkullAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if toPosition.x ~= 32972 or toPosition.y ~= 31461 or toPosition.z ~= 10 then
		return false
	end
	if player:getStorageValue(Storage.Quest.U8_2.VampireHunterQuest.BloodSkull) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end
	local itemType = ItemType(8532)
	if player:getFreeCapacity() < itemType:getWeight() then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end
	if not player:addItem(8532, 1, false) then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHROOM)
		return true
	end
	player:setStorageValue(Storage.Quest.U8_2.VampireHunterQuest.BloodSkull, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a blood skull.")
	return true
end
bloodSkullAction:id(1987)
bloodSkullAction:register()
