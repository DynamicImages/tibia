-- The Explorer Society Quest: item-use steps (orts2 mechanism, paraphrased).
-- One storage key throughout: Storage.Quest.U7_6.ExplorerSociety.QuestLine
-- (family confirmation owed -- see README).
local EXPLORER = Storage.Quest.U7_6.ExplorerSociety -- COORDINATOR FIX: serving family is U7_6 (QuestLine 40629), NOT flat 600073; serving Angus/Wyrdin read U7_6

local botanist = Action()
function botanist.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local targetId = target:getId()
	local line = player:getStorageValue(EXPLORER.QuestLine)
	if targetId == 4138 and line == 16 then
		player:setStorageValue(EXPLORER.QuestLine, 17)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
		item:transform(4870)
		target:remove()
	elseif targetId == 4149 and line == 19 then
		player:setStorageValue(EXPLORER.QuestLine, 20)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
		item:transform(4871)
		target:remove()
	elseif targetId == 4242 and line == 24 then
		player:setStorageValue(EXPLORER.QuestLine, 25)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
		item:transform(4872)
		target:remove()
	elseif targetId == 5659 and line == 24 then
		player:setStorageValue(EXPLORER.QuestLine, 25)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_RED)
		item:transform(5937)
	end
	return true
end
botanist:id(4869)
botanist:register()

local butterfly = Action()
local butterflyConfig = {
	[8] = { newValue = 9, transformId = 4866 },
	[11] = { newValue = 12, transformId = 4867 },
	[14] = { newValue = 15, transformId = 4868 },
}
function butterfly.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getId() ~= 4313 then
		return false
	end
	local row = butterflyConfig[player:getStorageValue(EXPLORER.QuestLine)]
	if not row then
		return true
	end
	player:setStorageValue(EXPLORER.QuestLine, row.newValue)
	toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	item:transform(row.transformId)
	target:remove()
	return true
end
butterfly:id(4865)
butterfly:register()

local dragon = Action()
function dragon.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(EXPLORER.QuestLine) == 57 then
		player:setStorageValue(EXPLORER.QuestLine, 58)
		Game.createItem(7314, 1, player:getPosition())
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	end
	return true
end
dragon:uid(3017)
dragon:register()

local icicle = Action()
function icicle.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getId() == 4995 and target:getUniqueId() == 3000
			and player:getStorageValue(EXPLORER.QuestLine) == 5 then
		player:setStorageValue(EXPLORER.QuestLine, 6)
		player:addItem(4848, 1)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	end
	return true
end
icicle:id(4856)
icicle:register()

local resonance = Action()
function resonance.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getUniqueId() == 3018
			and player:getStorageValue(EXPLORER.QuestLine) == 60 then
		player:setStorageValue(EXPLORER.QuestLine, 61)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	end
	return true
end
resonance:id(7281)
resonance:register()

local stone = Action()
function stone.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local uid = target:getUniqueId()
	local line = player:getStorageValue(EXPLORER.QuestLine)
	if uid == 3015 and line == 54 then
		player:setStorageValue(EXPLORER.QuestLine, 55)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	elseif uid == 3016 and line == 55 then
		player:setStorageValue(EXPLORER.QuestLine, 56)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	end
	return true
end
stone:id(7242)
stone:register()
