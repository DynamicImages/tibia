-- The New Frontier Quest: Tirecz kill (arena finale, Mission 09). STAGED ONLY.
-- Source: Canary creaturescripts_tirecz_kill.lua.
-- Storage: Storage.Quest.U8_54.TheNewFrontier (Questline 42701, Mission09[1] 42721).
-- ADAPTATION FIX (deliberate, flagged in NOTES.md): Canary's clearArena calls
-- `sendMagicEffect(COsNST_ME_TELEPORT)` -- a nil global (typo) that would error the
-- moment clearArena's loop body runs. Corrected to CONST_ME_TELEPORT.
-- ERA: the "Champion of Chazorai" achievement grant is KEPT -- achievements were
-- introduced in update 8.60 and this achievement is listed among 8.60's new
-- achievements, so it is era-valid for our 8.6 target (it is not 8.54-original).
-- WIRING (see NOTES.md): our engine does NOT read Canary's `monster.events` table;
-- deploy must add `mType:registerEvent("TireczDeath")` to the serving tirecz.lua
-- monster file, or this handler never fires.
local exitPosition = { Position(33062, 31029, 7), Position(33049, 31017, 2) }
local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

local function clearArena()
	local spectators, spectator = Game.getSpectators(Position(33063, 31034, 3), false, false, 10, 10, 10, 10)
	for i = 1, #spectators do
		spectator = spectators[i]
		if spectator:isPlayer() then
			spectator:teleportTo(exitPosition[2])
			exitPosition[2]:sendMagicEffect(CONST_ME_TELEPORT)
		else
			spectator:remove()
		end
	end
end

local tireczKill = CreatureEvent("TireczDeath")

function tireczKill.onDeath(creature)
	local spectators, spectator = Game.getSpectators(Position({ x = 33063, y = 31034, z = 3 }), false, true, 10, 10, 10, 10)
	for i = 1, #spectators do
		spectator = spectators[i]
		spectator:teleportTo(exitPosition[1])
		exitPosition[1]:sendMagicEffect(CONST_ME_TELEPORT)
		spectator:say("You have won! As new champion take the ancient armor as reward before you leave.", TALKTYPE_MONSTER_SAY)
		spectator:addAchievement("Champion of Chazorai")
		if spectator:getStorageValue(TheNewFrontier.Questline) == 25 then
			spectator:setStorageValue(TheNewFrontier.Mission09[1], 2) -- Questlog: 'Mission 09: Mortal Combat'
			spectator:setStorageValue(TheNewFrontier.Questline, 26)
		end
	end

	Game.setStorageValue(TheNewFrontier.Mission09[1], -1)
	clearArena()
	return true
end

tireczKill:register()
