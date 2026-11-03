-- Tower Defence Quest: Goblin Leader kill advances the questline (8.10 era).
-- ADAPTED from Canary data-otservbr-global/scripts/quests/tower_defence_quest/creaturescripts_goblin_leader_kill.lua
-- (pin fe0f932c, read-only source; original kept in ../originals/).
-- Engine adaptation (TFS 1.8, this tree): signature only. Canary
-- declares onDeath(creature); this tree's CreatureEvent style passes
-- (creature, corpse, killer, mostDamageKiller, ...). The body is
-- Canary-verbatim, including onDeathForDamagingPlayers, which EXISTS
-- in this tree's data/lib/core/party.lua with identical semantics.
-- Storage: Canary Storage.Quest.U8_1.TowerDefenceQuest.Questline maps by
-- NAME onto this tree's Storage.Quest.U8_1.TowerDefenceQuest.Questline
-- (= 41494, already in data/lib/core/storages.lua). No new key.
-- PROVENANCE: adapted from Canary (modern datapack), NOT real-8.6-verified.
-- MAP STATUS: no map item is involved (kill-driven); the monster
-- "Goblin Leader" exists in this tree
-- (data/monsters/humanoids/goblin_leader.lua).
-- WINDOW BINDING (required, not a script change): add
--   monster.events = { "GoblinLeaderDeath" }
-- to data/monsters/humanoids/goblin_leader.lua, BEFORE the
-- mType:register(monster) call (register copies the table at call
-- time; a post-register assignment is silently ignored -- proven on
-- the Elemental Spheres overlords 2026-11-03). Without the events line
-- this script never fires. The prover stages that line temporarily
-- and restores it; the window must apply it for real, pre-register.
-- DEPLOY PATH: data/scripts/creaturescripts/others/tower_defence_goblin_leader_kill.lua
-- PLUS the monster.events binding above.
local towerDefenceGoblinLeaderKill = CreatureEvent("GoblinLeaderDeath")

function towerDefenceGoblinLeaderKill.onDeath(creature, corpse, killer, mostDamageKiller, lastHitUnjustified, mostDamageUnjustified)
	onDeathForDamagingPlayers(creature, function(creature, player)
		if player:getStorageValue(Storage.Quest.U8_1.TowerDefenceQuest.Questline) == 2 then
			player:setStorageValue(Storage.Quest.U8_1.TowerDefenceQuest.Questline, 3)
		end
	end)

	return true
end

towerDefenceGoblinLeaderKill:register()
