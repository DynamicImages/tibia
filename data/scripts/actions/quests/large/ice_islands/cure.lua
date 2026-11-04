-- The Ice Islands Quest (8.0) - Hot water from geyser
-- Use empty bucket (7286) on geyser (7106)

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getId() ~= 7106 then
		return false
	end

	if player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline) >= 21 then
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
		player:say("You take some hot water from the geyser.", TALKTYPE_MONSTER_SAY)
		item:transform(7246)
	end
	return true
end

action:id(7286)
action:register()
