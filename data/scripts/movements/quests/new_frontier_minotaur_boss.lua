-- The New Frontier Quest: Mooh'Tah master survival test (Mission 06). STAGED ONLY.
-- Source: Canary movement_minotaur_boss.lua.
-- Storage: Storage.Quest.U8_54.TheNewFrontier (Questline 42701, Mission06 42717).
-- ENGINE ADAPTATIONS (flagged in NOTES.md):
-- 1. roomIsOccupied does NOT exist in our tree. Inlined faithfully from Canary's
--    data/libs/functions/functions.lua (Game.getSpectators wrapper, same semantics).
-- 2. Canary's `player.uid` replaced with `player:getId()` (the serving a149 script's
--    idiom; Player(id) lookup in completeTest is unchanged).
-- CONFLICT (see NOTES.md): this position (33146, 31413, 6) is EXACTLY the serving
-- a149 aid-12135 tile, whose handler gates on Questline == 18 -- a value no serving
-- script ever sets (Curos sets 17, then expects 18 AFTER the test). Deploying this
-- alongside a149 double-fires on the same step. Deploy requires REMOVING the a149
-- minotaur handler; this Canary-numbered handler is the missing link (17 -> timer
-- -> 18, Mission06 = 3) that makes Curos's == 18 report branch reachable.
local setting = {
	arenaPosition = Position(33154, 31415, 7),
	successPosition = Position(33145, 31419, 7),
}
local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

-- Inlined from Canary data/libs/functions/functions.lua (absent from our tree).
local function roomIsOccupied(centerPosition, onlyPlayers, rangeX, rangeY)
	local spectators = Game.getSpectators(centerPosition, false, onlyPlayers, rangeX, rangeX, rangeY, rangeY)
	if #spectators ~= 0 then
		return true
	end
	return false
end

local function completeTest(cid)
	local player = Player(cid)
	if not player then
		return false
	end
	if player:getStorageValue(TheNewFrontier.Questline) == 17 then
		player:teleportTo(setting.successPosition)
		player:setStorageValue(TheNewFrontier.Questline, 18)
		player:setStorageValue(TheNewFrontier.Mission06, 3) --Questlog, The New Frontier Quest "Mission 06: Days Of Doom"
		player:say("You have braved the tiral of the Mooh'tah master.", TALKTYPE_MONSTER_SAY)
	end
end

local minotaurBoss = MoveEvent()

function minotaurBoss.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return false
	end

	if roomIsOccupied(setting.arenaPosition, true, 6, 6) or player:getStorageValue(TheNewFrontier.Questline) ~= 17 then
		player:teleportTo(fromPosition)
		fromPosition:sendMagicEffect(CONST_ME_TELEPORT)
		return player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You don't have access to this area.")
	end

	addEvent(completeTest, 2 * 60 * 1000, player:getId())
	player:teleportTo(setting.arenaPosition)
	setting.arenaPosition:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

minotaurBoss:position(Position(33146, 31413, 6))
minotaurBoss:register()
