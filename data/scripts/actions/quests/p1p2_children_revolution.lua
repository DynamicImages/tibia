-- Children of the Revolution Quest: unserved action steps (orts2, paraphrased).
-- Serving storage family: Storage.ChildrenoftheRevolution.* (flat, 600xxx).
-- Spy stepins (8009-8011) and lever puzzle (8013) are SERVED elsewhere
-- and are NOT re-registered here.
local CHILDREN = Storage.ChildrenoftheRevolution

local function advance(player, questline, missionKey, missionValue)
	player:setStorageValue(CHILDREN.Questline, questline)
	if missionKey then
		player:setStorageValue(CHILDREN[missionKey], missionValue)
	end
end

local chest = Action()
function chest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(CHILDREN.Questline) == 9 then
		advance(player, 10, nil, nil)
	end
	return true
end
chest:uid(3164)
chest:register()

local poisonWater = Action()
function poisonWater.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(CHILDREN.Questline) == 10 then
		advance(player, 11, "Mission03", 2)
	end
	return true
end
poisonWater:id(10760)
poisonWater:register()

local temple = Action()
function temple.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(CHILDREN.Questline) == 4 then
		advance(player, 5, "Mission01", 2)
	end
	return true
end
temple:uid(3163)
temple:register()

local symbols = Action()
function symbols.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(CHILDREN.StrangeSymbols) < 1
			and player:getStorageValue(CHILDREN.Mission03) >= 2 then
		player:setStorageValue(CHILDREN.Mission04, 2)
		player:setStorageValue(CHILDREN.StrangeSymbols, 1)
	end
	return true
end
symbols:uid(3166)
symbols:register()

local greaseOil = Action()
function greaseOil.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(CHILDREN.Questline) == 13 then
		advance(player, 14, "Mission04", 4)
	end
	return true
end
greaseOil:id(11106)
greaseOil:register()
