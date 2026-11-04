-- Wrath of the Emperor Quest (8.6) - Mission 10: A Message of Freedom
-- Use snake sceptre (11362) on boss seals and in boss rooms

local boss = {
	[3193] = "Fury of the Emperor",
	[3194] = "Wrath of the Emperor",
	[3195] = "Scorn of the Emperor",
	[3196] = "Spite of the Emperor",
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local targetUid = target:getUniqueId()
	if boss[targetUid] and target:getId() == 11427 then
		target:transform(10797)
		Game.createMonster(boss[targetUid], Position(toPosition.x + 4, toPosition.y, toPosition.z), false, true)
		setGlobalStorageValue(targetUid - 4, 1)
	elseif target:getId() == 11361 then
		local bossStatus = player:getStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.BossStatus)
		if toPosition.x > 33034 and toPosition.x < 33071 and toPosition.y > 31079 and toPosition.y < 31102 then
			if bossStatus == 1 then
				player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.BossStatus, 2)
				player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Mission10, 3)
				player:say("The sceptre is almost torn from your hand as you banish the presence of the emperor.", TALKTYPE_MONSTER_SAY)
			end
		elseif toPosition.x > 33080 and toPosition.x < 33111 and toPosition.y > 31079 and toPosition.y < 31100 then
			if bossStatus == 2 then
				player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.BossStatus, 3)
				player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Mission10, 4)
				player:say("The sceptre is almost torn from your hand as you banish the presence of the emperor.", TALKTYPE_MONSTER_SAY)
			end
		elseif toPosition.x > 33078 and toPosition.x < 33112 and toPosition.y > 31106 and toPosition.y < 31127 then
			if bossStatus == 3 then
				player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.BossStatus, 4)
				player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Mission10, 5)
				player:say("The sceptre is almost torn from your hand as you banish the presence of the emperor.", TALKTYPE_MONSTER_SAY)
			end
		elseif toPosition.x > 33035 and toPosition.x < 33069 and toPosition.y > 31107 and toPosition.y < 31127 then
			if bossStatus == 4 then
				player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.BossStatus, 5)
				player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Mission10, 6)
				player:say("The sceptre is almost torn from your hand as you banish the presence of the emperor.", TALKTYPE_MONSTER_SAY)
			end
		end
	elseif target:getId() == 11429 then
		if player:getStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Questline) == 31 then
			player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Questline, 32)
			player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Mission11, 2)
		end
		player:say("NOOOoooooooo...!", TALKTYPE_MONSTER_SAY, false, player, toPosition)
		player:say("This should have dealt the deathblow to the snake things' ambitions.", TALKTYPE_MONSTER_SAY)
	end
	return true
end

action:id(11362)
action:register()
