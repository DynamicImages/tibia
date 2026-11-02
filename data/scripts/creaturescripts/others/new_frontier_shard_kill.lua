-- The New Frontier Quest: Shard of Corruption kill (Mission 04). STAGED ONLY.
-- Source: Canary creaturescripts_shard_of_corruption_kill.lua, verbatim logic.
-- Storage: Storage.Quest.U8_54.TheNewFrontier.Questline (42701 in our tree).
-- Engine: onDeathForDamagingPlayers exists in our data/lib/core/party.lua with the same
-- semantics (iterates the damage map's players).
-- WIRING (see NOTES.md): our engine does NOT read Canary's `monster.events` table;
-- deploy must add `mType:registerEvent("ShardOfCorruptionDeath")` to the serving
-- shard_of_corruption.lua monster file, or this handler never fires. No shard spawn
-- exists in World-spawn.xml (neither branch nor live) -- encounter placement is a
-- mapper/spawn decision, not part of this script port.
local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

local shardOfCorruptionKill = CreatureEvent("ShardOfCorruptionDeath")

function shardOfCorruptionKill.onDeath(creature)
	onDeathForDamagingPlayers(creature, function(creature, player)
		if player:getStorageValue(TheNewFrontier.Questline) == 11 then
			player:setStorageValue(TheNewFrontier.Questline, 12)
		end
	end)
	return true
end

shardOfCorruptionKill:register()
