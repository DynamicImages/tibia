-- In Service of Yalahar Quest (8.4) - Matrix activation
-- Use matrix crystal (8828/8829) on matrix (842/843) to activate

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local targetId = target:getId()
	if (targetId == 842 or targetId == 843) and target:getActionId() == 100 then
		local itemId = item:getId()
		if (itemId == 8828 or itemId == 8829) and player:getStorageValue(PlayerStorageKeys.InServiceofYalahar.MatrixState) < 1 then
			player:setStorageValue(PlayerStorageKeys.InServiceofYalahar.MatrixState, 1)
			item:remove(1)
			toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
			player:say("The machine was activated.", TALKTYPE_MONSTER_SAY)
			player:setStorageValue(PlayerStorageKeys.InServiceofYalahar.Questline, 46)
			player:setStorageValue(PlayerStorageKeys.InServiceofYalahar.Mission08, 3)
		end
	end
	return true
end

action:id(8828, 8829)
action:register()
