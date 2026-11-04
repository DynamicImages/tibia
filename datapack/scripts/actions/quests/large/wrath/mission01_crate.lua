-- Wrath of the Emperor Quest (8.6) - Mission 01: Crate disguise
-- Use crate (11328) to disguise as a crate

local condition = Condition(CONDITION_OUTFIT)
condition:setOutfit({ lookTypeEx = 11328 })
condition:setTicks(-1)

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Questline) == 2 then
		player:say("You remove its top and pull the crate over yourself. Inside it is stifling and you can barely see a thing when looking outward.", TALKTYPE_MONSTER_SAY)
		player:addCondition(condition)
		player:getPosition():sendMagicEffect(CONST_ME_POFF)
	end
	return true
end

action:id(11328)
action:register()
