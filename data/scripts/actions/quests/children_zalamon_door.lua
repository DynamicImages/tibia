-- Children of the Revolution: Zalamon door (33348,31412,8).
-- Datum 2026-12-15: era otservme/questlog/s3kk map item10790 aid100 at
-- this pos (1 fam: otservme=questlog, s3kk 2nd); orts2 uid3170 item10791
-- same pos. Serving tile exists: item9868 closed door, no uid/aid (prior
-- "tile absent" stale) -- position bind, no map stamp needed.
-- Gate: New Frontier Mission08 complete (EN wiki requirement + canary/
-- orts2 uid3170 handler) and Wrath Mission11 not complete (canary/orts2;
-- Zalamon inaccessible after Wrath, Chartan takes over).
local NF = Storage.Quest.U8_54.TheNewFrontier
local WRATH = Storage.Quest.U8_6.WrathOfTheEmperor

local zalamonDoor = Action()
function zalamonDoor.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item.itemid == 9869 then -- open -> close (push-out handled by generic door rules elsewhere; simple close)
		item:transform(9868)
		return true
	end
	if player:getStorageValue(NF.Mission08) >= 2
		and player:getStorageValue(WRATH.Mission11) < 2 then
		item:transform(9869)
		player:teleportTo(toPosition, true, CONST_ME_NONE)
		return true
	end
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
		"The door seems to be sealed against unwanted intruders.")
	return true
end
zalamonDoor:position({ x = 33348, y = 31412, z = 8 })
zalamonDoor:register()
