-- Children of the Revolution Quest: teleport pair + stairs + Zalamon door.
-- Teleport datum 2026-12-14: era otservme/s3kk childrenrev.lua (aid3931/3932,
-- storage39721=1): enter (33261,31078,8), leave (33356,31125,7), no-access
-- bounce (33356,31126,7). Serving tiles uid3167 (33356,31124,7) /
-- uid3168 (33261,31076,8) = angelion/orts2 positions. Access storage =
-- CHILDREN.teleportAccess (42612), set by Zalamon. Prior Questline>=11
-- predicate was inverted vs every witness; removed.
local CHILDREN = Storage.Quest.U8_54.ChildrenOfTheRevolution

local enter = MoveEvent()
function enter.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(CHILDREN.teleportAccess) == 1 then
		player:teleportTo(Position(33261, 31078, 8))
	else
		player:teleportTo(Position(33356, 31126, 7))
	end
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
enter:type("stepin")
enter:uid(3167)
enter:register()

local leave = MoveEvent()
function leave.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	player:teleportTo(Position(33356, 31125, 7))
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
leave:type("stepin")
leave:uid(3168)
leave:register()

local stairs = MoveEvent()
function stairs.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(CHILDREN.Mission05) == 1 then
		player:setStorageValue(CHILDREN.Mission05, 2)
	end
	return true
end
stairs:type("stepin")
stairs:uid(3169)
stairs:register()

-- Zalamon door uid3170: tile ABSENT serving map (era pos 33348,31412,8
-- item10790 aid100 no uid; orts2 uid3170). Bind inert until map stamp
-- (class C packet); gate = New Frontier M08>=2 + Wrath M11<2 (canary/orts2).
local zalamonDoor = MoveEvent()
function zalamonDoor.onStepIn(creature, item, position, fromPosition)
	return true
end
zalamonDoor:type("stepin")
zalamonDoor:uid(3170)
zalamonDoor:register()
