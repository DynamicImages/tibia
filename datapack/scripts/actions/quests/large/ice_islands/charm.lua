-- The Ice Islands Quest (8.0) - Frost charm on obelisks
-- Use frost charm (7289) on obelisks (1841) for Mission 12

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getId() ~= 1841 then
		return false
	end

	if player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline) ~= 39 then
		return true
	end

	local obelisks = {
		{ x = 32138, y = 31113, z = 14, storage = "Obelisk01" },
		{ x = 32119, y = 30992, z = 14, storage = "Obelisk02" },
		{ x = 32180, y = 31069, z = 14, storage = "Obelisk03" },
		{ x = 32210, y = 31027, z = 14, storage = "Obelisk04" },
	}

	for _, obelisk in ipairs(obelisks) do
		if toPosition.x == obelisk.x and toPosition.y == obelisk.y and toPosition.z == obelisk.z then
			if player:getStorageValue(Storage.Quest.U8_0.TheIceIslands[obelisk.storage]) < 5 then
				player:setStorageValue(Storage.Quest.U8_0.TheIceIslands[obelisk.storage], 5)
				local mission12 = math.max(0, player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.Mission12))
				player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.Mission12, mission12 + 1)
				toPosition:sendMagicEffect(CONST_ME_FIREWORK_BLUE)
				player:say("You mark an obelisk with the frost charm.", TALKTYPE_MONSTER_SAY)
			end
			break
		end
	end
	return true
end

action:id(7289)
action:register()
