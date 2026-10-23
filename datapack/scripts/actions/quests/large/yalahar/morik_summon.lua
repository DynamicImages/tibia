-- In Service of Yalahar Quest (8.4) - Summon Morik the Gladiator
-- UID 1015: summons Morik for the arena mission

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getUniqueId() == 1015 then
		if player:getStorageValue(PlayerStorageKeys.InServiceofYalahar.Questline) == 31
		and player:getStorageValue(PlayerStorageKeys.InServiceofYalahar.MorikSummon) < 1 then
			local monster = Game.createMonster("Morik the Gladiator", fromPosition, false, true)
			if monster then
				monster:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
			end
			player:setStorageValue(PlayerStorageKeys.InServiceofYalahar.MorikSummon, 1)
		end
	end
	return true
end

action:uid(1015)
action:register()
