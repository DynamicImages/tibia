-- The New Frontier Quest: lizardmen prison trap (Mission 07 -> 08). STAGED ONLY.
-- Source: Canary movement_prision_trap.lua, verbatim logic.
-- Storage: Storage.Quest.U8_54.TheNewFrontier (Questline 42701, Mission07[1] 42718,
-- Mission08 42720).
-- CONFLICT (see NOTES.md): these three positions are EXACTLY the serving a149
-- aid-8007 tiles, whose handler gates on Questline == 22 -- a value no serving
-- script ever sets (Ongulf sets 21; the Canary trap is what advances 21 -> 22).
-- The a149 handler also never sets Mission08, so the serving jail exit
-- (Mission08 >= 1) is unreachable without this trap. Deploying this alongside
-- a149 double-fires on the same step. Deploy requires REMOVING the a149 trap
-- handler; this Canary-numbered handler (21 -> 22, Mission08 = 1) is the missing
-- link that makes the prison -> secret door -> Ztiss (23 -> 24) chain reachable.
local prision = Position(33170, 31253, 11)
local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

local lizardsTrap = MoveEvent()

function lizardsTrap.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return false
	end

	if player:getStorageValue(TheNewFrontier.Questline) == 21 and player:getStorageValue(TheNewFrontier.Mission07[1]) == 1 and player:getStorageValue(TheNewFrontier.Mission08) < 1 then
		player:setStorageValue(TheNewFrontier.Mission07[1], 2) -- Questlog, "Mission 07: Messengers Of Peace"
		player:setStorageValue(TheNewFrontier.Mission08, 1) -- Questlog, "Mission 08: An Offer You Can't Refuse"
		player:setStorageValue(TheNewFrontier.Questline, 22)
		player:say("So far for the negotiating peace. Now you have other problems to handle.", TALKTYPE_MONSTER_SAY)
	end
	player:getPosition():sendMagicEffect(CONST_ME_POFF)
	player:teleportTo(prision)
	player:getPosition():sendMagicEffect(CONST_ME_POFF)
	return true
end

lizardsTrap:position(Position(33169, 31253, 10), Position(33170, 31253, 10), Position(33171, 31253, 10))
lizardsTrap:register()
