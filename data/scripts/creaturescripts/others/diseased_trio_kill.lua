-- In Service of Yalahar Quest (8.4) - Diseased trio kills
-- Ported from angelion-86 (data/creaturescripts/scripts/quests/yalahar/diseased_trio_kill.lua),
-- adapted to this fork's CreatureEvent revscript style. Bound via monster.events on
-- data/monsters/bosses/diseased_bill.lua, diseased_dan.lua and diseased_fred.lua;
-- none of the three monster files previously declared events.
--
-- Kill credits ONLY, onto the serving 419xx family
-- (Storage.Quest.U8_4.InServiceOfYalahar). The 6001xx InServiceofYalahar table
-- used by mechanism.lua's quarter-gate thresholds is a different progression and
-- is never written here. Angelion's storage numbers are never imported.
--
-- Deliberately NOT copied from angelion: its "AlchemistFormula = 0" set once all
-- three are dead contradicts serving Yalahari's mission-3 completion branch,
-- which requires AlchemistFormula == 1.
--
-- NOT closed by this file (Wave B gaps, flagged separately): no serving code sets
-- Questline 21 or AlchemistFormula to anything, so Yalahari's mission-3 branch
-- stays unreachable; and no "research papers" retrieval action exists in ours.

local diseasedTrio = {
	["diseased bill"] = Storage.Quest.U8_4.InServiceOfYalahar.DiseasedBill,
	["diseased dan"] = Storage.Quest.U8_4.InServiceOfYalahar.DiseasedDan,
	["diseased fred"] = Storage.Quest.U8_4.InServiceOfYalahar.DiseasedFred,
}

local function creditPlayer(player, creature, killStorage)
	if player:getStorageValue(killStorage) < 1 then
		player:setStorageValue(killStorage, 1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You slayed " .. creature:getName() .. ".")
	end
end

local trioDeath = CreatureEvent("DiseasedTrioKill")

function trioDeath.onDeath(creature, corpse, killer, mostDamageKiller, lastHitUnjustified, mostDamageUnjustified)
	local killStorage = diseasedTrio[creature:getName():lower()]
	if not killStorage then
		return true
	end

	if killer and killer:isPlayer() then
		creditPlayer(killer, creature, killStorage)
	end
	if mostDamageKiller and mostDamageKiller:isPlayer() and mostDamageKiller ~= killer then
		creditPlayer(mostDamageKiller, creature, killStorage)
	end
	return true
end

trioDeath:register()
