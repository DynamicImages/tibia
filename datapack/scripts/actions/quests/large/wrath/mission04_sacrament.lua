-- Wrath of the Emperor Quest (8.6) - Mission 04: Sacrament of the Snake
-- Combine 3 sacrament items (11368/11369/11370) at the altar (uid 1053)

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getItemCount(11368) >= 1 and player:getItemCount(11369) >= 1 and player:getItemCount(11370) >= 1
	and player:getStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Questline) == 10 then
		player:removeItem(11368, 1)
		player:removeItem(11369, 1)
		player:removeItem(11370, 1)
		player:addItem(11371, 1)
		player:getPosition():sendMagicEffect(CONST_ME_HOLYAREA)
		player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Questline, 11)
		player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Mission04, 2)
	end
	item:transform(item:getId() == 2772 and 2773 or 2772)
	return true
end

action:uid(1053)
action:register()
