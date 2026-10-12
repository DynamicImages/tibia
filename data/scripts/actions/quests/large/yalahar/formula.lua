-- In Service of Yalahar Quest (8.4) - Burn alchemist formula
-- Use formula (8818) on fire sources to destroy it (bad side choice)

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local fireIds = { 2535, 2536, 2537, 2538, 2539, 2540, 2541, 2542, 8997 }
	local isFire = false
	for _, id in ipairs(fireIds) do
		if target:getId() == id then
			isFire = true
			break
		end
	end
	if not isFire then
		return false
	end
	player:setStorageValue(PlayerStorageKeys.InServiceofYalahar.GoodSide, 0)
	item:remove(1)
	toPosition:sendMagicEffect(CONST_ME_MAGIC_GREEN)
	player:say("You burned the alchemist formula.", TALKTYPE_MONSTER_SAY)
	return true
end

action:id(8818)
action:register()
