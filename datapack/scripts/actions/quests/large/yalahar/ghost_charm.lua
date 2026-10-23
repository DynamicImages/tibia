-- In Service of Yalahar Quest (8.4) - Ghost charm charging
-- Use enchanted ghost charm (8826) on ghost charms to charge them
-- Final charge (8859) advances quest to Mission 06

local config = {
	[8823] = 8824,
	[8824] = 8825,
	[8825] = 8859,
	[8859] = 8827,
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local transformId = config[target:getId()]
	if not transformId then
		return true
	end

	for i = 1, 2 do
		Game.createMonster("Tormented Ghost", fromPosition, false, true)
	end

	local charmItem = Tile(Position(32776, 31062, 7)):getItemById(target:getId())
	if charmItem then
		charmItem:transform(transformId)
	end

	toPosition:sendMagicEffect(CONST_ME_ENERGYHIT)
	item:remove(1)
	player:say("The ghost charm is charging.", TALKTYPE_MONSTER_SAY)

	if target:getId() == 8859 then
		player:setStorageValue(PlayerStorageKeys.InServiceofYalahar.Questline, 37)
		player:setStorageValue(PlayerStorageKeys.InServiceofYalahar.Mission06, 3)
		player:removeItem(8822, 1)
	end
	return true
end

action:id(8826)
action:register()
