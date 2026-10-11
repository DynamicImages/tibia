-- Black Knight Quest: advances the quest log when the Black Knight is slain.
-- Registered on the monster via <event name="BlackKnightQuestKill" /> in
-- data/monster/Outlaws/black_knight.xml (same pattern as GiantSpiderWyda).
-- Stage 1 (villa key found) and stage 3 (reward claimed) are set by
-- data/actions/scripts/quests/non_container_quests.lua.
local creatureevent = CreatureEvent("BlackKnightQuestKill")

function creatureevent.onDeath(creature, corpse, killer, mostDamageKiller, lastHitUnjustified, mostDamageUnjustified)
	local player = nil
	if killer and killer:isPlayer() then
		player = killer
	elseif mostDamageKiller and mostDamageKiller:isPlayer() then
		player = mostDamageKiller
	end

	if player then
		local questStorage = PlayerStorageKeys.blackKnightQuest
		if player:getStorageValue(questStorage) == 1 then
			player:setStorageValue(questStorage, 2)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have slain the Black Knight! Claim your reward from the treasure chests in his villa.")
		end
	end
	return true
end

creatureevent:register()
