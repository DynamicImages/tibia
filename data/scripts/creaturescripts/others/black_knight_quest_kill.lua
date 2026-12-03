-- Black Knight Quest (8.6) - kill credit.
-- The quest stages live on PlayerStorageKeys.blackKnightQuest (600523):
-- stage 1 = villa key found (dead trees 55000/55001, set by
-- data/scripts/actions/quests/non_container_quests.lua), stage 2 = the
-- Black Knight slain (this script), stage 3 = reward claimed (chests
-- 55002/55003, same action file). No kill script existed anywhere in
-- this tree, Canary, or angelion — the stage-2 comment in
-- non_container_quests.lua named a "BlackKnightQuestKill" creaturescript
-- that was never written, so the quest log could never advance past 1.
--
-- Gated on stage == 1: a player who never picked up the villa key gets
-- no credit, and a player already at 3 is never regressed. Killer and
-- most-damage killer are both credited (quara_leader_kill.lua pattern).
-- Bound via monster.events on data/monsters/bosses/black_knight.lua.

local blackKnightDeath = CreatureEvent("BlackKnightQuestKill")

function blackKnightDeath.onDeath(creature, corpse, killer, mostDamageKiller, lastHitUnjustified, mostDamageUnjustified)
	local questStorage = PlayerStorageKeys.blackKnightQuest
	local function creditPlayer(player)
		if player:getStorageValue(questStorage) == 1 then
			player:setStorageValue(questStorage, 2)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have slain the Black Knight.")
		end
	end

	if killer and killer:isPlayer() then
		creditPlayer(killer)
	end
	if mostDamageKiller and mostDamageKiller:isPlayer() and mostDamageKiller ~= killer then
		creditPlayer(mostDamageKiller)
	end
	return true
end

blackKnightDeath:register()
