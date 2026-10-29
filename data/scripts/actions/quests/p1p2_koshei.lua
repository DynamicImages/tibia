-- Koshei the Deathless Quest: amulet return + statue switch (orts2, paraphrased).
local KOSHEI = Storage.Quest.U8_1.KosheiTheDeathless
local AMULET_STATUS = Storage.SweatyCyclops.AmuletStatus -- COORDINATOR FIX: serving Sweaty Cyclops sets this (600296, 1->2); raw 50521 is a dead key no serving code sets

local boss = Action()
function boss.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getId() ~= 8272 then
		return false
	end
	if player:getStorageValue(AMULET_STATUS) == 2
			and player:getStorageValue(KOSHEI.RewardDoor) ~= 1 then
		player:removeItem(8266, 1)
		player:setStorageValue(KOSHEI.RewardDoor, 1)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_RED)
	end
	return true
end
boss:id(8266)
boss:register()

-- Statue-order switch (uid 3070). HANDCRAFT: timed revert (addEvent) is
-- generator-refused, so this block is hand-written in canonical style.
local STATUES = {
	{ position = Position(33281, 32442, 8), itemId = 3698 },
	{ position = Position(33286, 32444, 8), itemId = 3698 },
	{ position = Position(33276, 32444, 8), itemId = 3697 },
	{ position = Position(33278, 32450, 8), itemId = 3697 },
	{ position = Position(33284, 32450, 8), itemId = 3697 },
}
local COFFIN_POS = Position(33273, 32458, 8)

local function revertCoffin()
	local tile = Tile(COFFIN_POS)
	local coffin = tile and tile:getItemById(7525)
	if coffin then
		coffin:transform(7520)
	end
end

local statueSwitch = Action()
function statueSwitch.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	for _, statue in ipairs(STATUES) do
		local tile = Tile(statue.position)
		if not tile or not tile:getItemById(statue.itemId) then
			return true
		end
	end
	local coffinTile = Tile(COFFIN_POS)
	if coffinTile and coffinTile:getItemById(7525) then
		return true
	end
	local coffin = coffinTile and coffinTile:getItemById(7520)
	if coffin then
		coffin:transform(7525)
		addEvent(revertCoffin, 2 * 60 * 1000)
	end
	return true
end
statueSwitch:uid(3070)
statueSwitch:register()
