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
-- which requires AlchemistFormula == 1 (yalahari.lua: Questline == 21 and
-- AlchemistFormula == 1, dialogue "So you have killed the plague carriers").
--
-- AUTHORED setter (Wave B, decision TIER2-WAVEB-DECISIONS-2026-10-24.md §6): when
-- a kill credit makes all three of 41966/41967/41968 equal 1 for a player AND
-- that player's AlchemistFormula (41969) is not already 1, set AlchemistFormula
-- = 1. This is the DELIBERATE INVERSE of angelion's = 0: the serving gate is
-- the newer, serving-side truth, and the trio-completion moment is the only
-- dialogue-anchored candidate for the writer (no serving or angelion code ever
-- sets it to 1). Questline 21 IS set in serving code (Palimuth, Questline == 20
-- branch, sets 21 + DoorToBog + Mission03 = 5) and the papers step IS implemented
-- at the NPC side (Yalahari takes item 8818 "alchemists' formulas", sold by Black
-- Bert for 8000; no papers chest is invented). The 6001xx vs 419xx table question
-- stays an OPEN FLAG per the decision: mechanism.lua reads 600493, which nothing
-- writes — this file does NOT add mirroring writes and does NOT touch the 6001xx
-- table. No live migration concern: trio credits were never live before this
-- file (Wave A committed but undeployed), so no player can already hold all
-- three credits with Formula unset.

local diseasedTrio = {
	["diseased bill"] = Storage.Quest.U8_4.InServiceOfYalahar.DiseasedBill,
	["diseased dan"] = Storage.Quest.U8_4.InServiceOfYalahar.DiseasedDan,
	["diseased fred"] = Storage.Quest.U8_4.InServiceOfYalahar.DiseasedFred,
}

local function creditPlayer(player, creature, killStorage)
	if player:getStorageValue(killStorage) < 1 then
		player:setStorageValue(killStorage, 1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You slayed " .. creature:getName() .. ".")
		if player:getStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.DiseasedBill) == 1
			and player:getStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.DiseasedDan) == 1
			and player:getStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.DiseasedFred) == 1
			and player:getStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.AlchemistFormula) ~= 1 then
			player:setStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.AlchemistFormula, 1)
		end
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
