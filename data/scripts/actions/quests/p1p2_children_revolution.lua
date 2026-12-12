-- Children of the Revolution Quest: unserved action steps (orts2, paraphrased).
-- Serving storage family: Storage.Quest.U8_54.ChildrenOfTheRevolution.* (42601-42615, unified 2026-12-12).
-- Chest/poison/grease retired here: ch_children_chest_poison_grease.lua owns uid3164 + items 10183/10189.
-- Spy stepins (8009-8011) and lever puzzle (8013) are SERVED elsewhere
-- and are NOT re-registered here.
local CHILDREN = Storage.Quest.U8_54.ChildrenOfTheRevolution

local function advance(player, questline, missionKey, missionValue)
	player:setStorageValue(CHILDREN.Questline, questline)
	if missionKey then
		player:setStorageValue(CHILDREN[missionKey], missionValue)
	end
end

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

