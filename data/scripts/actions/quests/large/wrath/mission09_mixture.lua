-- Wrath of the Emperor Quest (8.6) - Mission 09: Sleeping dragon mixture
-- Use mixture (11372) to get interdimensional potion storage

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(PlayerStorageKeys.WrathoftheEmperor.Mission09) == 1 then
		return true
	end

	player:setStorageValue(PlayerStorageKeys.WrathoftheEmperor.Mission09, 1)
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
	item:remove(1)
	return true
end

action:id(11372)
action:register()
