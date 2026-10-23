-- The Thieves Guild Quest (8.2) - Dwarf disguise kit
-- Use kit (7865) to disguise as dwarf geomancer for 5 minutes

local condition = Condition(CONDITION_OUTFIT)
condition:setTicks(5 * 60 * 1000)
condition:setOutfit({ lookType = 66 })

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	player:addCondition(condition)
	item:remove(1)
	return true
end

action:id(7865)
action:register()
