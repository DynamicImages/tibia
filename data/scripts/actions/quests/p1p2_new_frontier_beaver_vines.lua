-- The New Frontier Quest: beaver-trap bait + vine levers + retreat.
-- Source mechanism (paraphrased): orts2 missions/the_new_frontier.lua.
-- Serving storage family: Storage.Quest.U8_54.TheNewFrontier; beaver flags are NESTED Mission02.Beaver1/2/3 (42705-42707) -- COORDINATOR FIX: flat FRONTIER.BeaverN is nil, and Mission02 is a table, not a counter; counter increments dropped (completion = all three flags == 1 -> Questline 6).
local FRONTIER = Storage.Quest.U8_54.TheNewFrontier

local beaverBait = Action()
function beaverBait.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(FRONTIER.Questline) ~= 5 then
		return true
	end
	local aid = target:getActionId()
	if aid == 8002 and player:getStorageValue(FRONTIER.Mission02.Beaver1) < 1 then
		Game.createMonster("thieving squirrel", toPosition)
		toPosition:sendMagicEffect(CONST_ME_TELEPORT)
		player:setStorageValue(FRONTIER.Mission02.Beaver1, 1)
		Game.createMonster("thieving squirrel", toPosition)
		item:remove()
	elseif aid == 8003 and player:getStorageValue(FRONTIER.Mission02.Beaver2) < 1 then
		for _ = 1, 5 do
			Game.createMonster("wolf", toPosition)
			toPosition:sendMagicEffect(CONST_ME_TELEPORT)
		end
		Game.createMonster("war wolf", toPosition)
		toPosition:sendMagicEffect(CONST_ME_TELEPORT)
		player:setStorageValue(FRONTIER.Mission02.Beaver2, 1)
	elseif aid == 8004 and player:getStorageValue(FRONTIER.Mission02.Beaver3) < 1 then
		for _ = 1, 3 do
			Game.createMonster("enraged squirrel", toPosition)
		end
		player:setStorageValue(FRONTIER.Mission02.Beaver3, 1)
	end
	if player:getStorageValue(FRONTIER.Mission02.Beaver1) == 1
			and player:getStorageValue(FRONTIER.Mission02.Beaver2) == 1
			and player:getStorageValue(FRONTIER.Mission02.Beaver3) == 1 then
		player:setStorageValue(FRONTIER.Questline, 6)
	end
	return true
end
beaverBait:id(11100)
beaverBait:register()

-- Vine levers + retreat: PACK-EVIDENCE destinations, map check owed.
local vineLevers = Action()
function vineLevers.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local uid = item:getUniqueId()
	if uid == 3153 then
		player:teleportTo(Position(33022, 31536, 6))
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	elseif uid == 3154 then
		player:teleportTo(Position(33020, 31536, 4))
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	elseif uid == 3156 then
		player:teleportTo(Position(33170, 31247, 11))
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	end
	return true
end
vineLevers:uid(3153, 3154, 3156)
vineLevers:register()
