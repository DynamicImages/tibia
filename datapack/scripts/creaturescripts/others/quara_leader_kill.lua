-- In Service of Yalahar Quest (8.4) - Quara leaders kills
-- Ported from angelion-86 (data/creaturescripts/scripts/quests/yalahar/quara_leader_kill.lua),
-- adapted to this fork's CreatureEvent revscript style. Bound via monster.events on
-- data/monsters/quests/in_service_of_yalahar/inky.lua and sharptooth.lua and on
-- data/monsters/bosses/splasher.lua; none of the three monster files previously
-- declared events.
--
-- Kill credits ONLY, onto the serving 419xx family
-- (Storage.Quest.U8_4.InServiceOfYalahar): the matching Quara storage plus
-- QuaraState -> 2. Angelion's storage numbers are never imported.
--
-- Deliberately NOT copied from angelion: its Questline = 41 / Mission07 = 4
-- sets. Serving Maritima already advanced Questline to 42 and Mission07 to 3
-- when she assigned the mission; overwriting them would regress her flow.
-- The post-kill Maritima branch (Questline 42 + all three killed) is for the
-- coordinator to verify, not assumed here.

local quaraLeaders = {
	["inky"] = Storage.Quest.U8_4.InServiceOfYalahar.QuaraInky,
	["sharptooth"] = Storage.Quest.U8_4.InServiceOfYalahar.QuaraSharptooth,
	["splasher"] = Storage.Quest.U8_4.InServiceOfYalahar.QuaraSplasher,
}

local function creditPlayer(player, creature, killStorage)
	if player:getStorageValue(killStorage) < 1 then
		player:setStorageValue(killStorage, 1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You slayed " .. creature:getName() .. ".")
		player:setStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.QuaraState, 2)
	end
end

local quaraDeath = CreatureEvent("QuaraLeaderKill")

function quaraDeath.onDeath(creature, corpse, killer, mostDamageKiller, lastHitUnjustified, mostDamageUnjustified)
	local killStorage = quaraLeaders[creature:getName():lower()]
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

quaraDeath:register()
