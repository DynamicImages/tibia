-- In Service of Yalahar Quest (8.4) - Charm on bonelord eye
-- Use ghost charm base (8822) on bonelord eye (596) to start charging

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getActionId() == 100 and target:getId() == 596 then
		if player:getStorageValue(PlayerStorageKeys.InServiceofYalahar.Questline) == 36 then
			player:removeItem(8822, 1)
			Game.createItem(8823, 1, toPosition)
			toPosition:sendMagicEffect(CONST_ME_CARNIPHILA)
			for i = 1, 2 do
				local monster = Game.createMonster("Tormented Ghost", player:getPosition(), false, true)
				if monster then
					monster:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
				end
			end
		end
	end
	return true
end

action:id(8822)
action:register()
