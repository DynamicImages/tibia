-- Elemental Spheres Quest: overlord death (BossStorage grant + lock reset).
-- Source: canary-src @ fe0f932c (v3.6.1 pin),
--   data-otservbr-global/scripts/quests/elemental_spheres/creaturescripts_overlord_kill.lua
--   (verbatim copy under originals/creaturescripts_overlord_kill.lua).
-- Adaptation for TFS 1.8: signature only. Canary declares
-- onDeath(creature); this tree's CreatureEvent style passes
-- (creature, corpse, killer, mostDamageKiller, ...). The body is
-- Canary-verbatim, including onDeathForDamagingPlayers, which EXISTS
-- in our data/lib (core/party.lua) with identical semantics: every
-- damaging player with BossStorage < 1 gets BossStorage = 1 plus the
-- "You slayed <boss>." say. The global boss lock (KnightBoss 41655,
-- SorcererBoss 41656, PaladinBoss 41657, DruidBoss 41658) resets to 0
-- so the overlord can be summoned again. The Lord of the Elements entry
-- is an intentional no-op (no storage, no lock): neutral matter comes
-- from skinning its ashes with an obsidian knife, a separate system
-- not served by either tree and not invented here.
-- WINDOW BINDING (required, not a script change): add
--   monster.events = { "ElementalOverlordDeath" }
-- to the four overlord monster files (energy_overlord, fire_overlord,
-- ice_overlord, earth_overlord) AND to lord_of_the_elements if the
-- no-op registration is wanted for completeness. PLACEMENT IS
-- BINDING: the events assignment MUST precede mType:register(monster)
-- in each file -- register copies the table at call time, so a
-- post-register assignment is silently ignored (proven 2026-11-03:
-- runs 7b/9/10 granted nothing with post-register placement; run11
-- granted on every kill after moving the lines pre-register).
-- Without the events lines this script never fires. The prover stages
-- those lines temporarily and restores them; the window must apply
-- them for real, pre-register.
-- PROOF STATUS: prover-proven by real kills (see PROOF.md) -- BossStorage
-- 41652 grant (verified -1 before, 1 after, per kill) and lock reset
-- to 0 (a re-summon works after a kill) for Earth, Energy, Fire, and
-- Ice overlords. Slay text was NEVER cleanly observed on any overlord
-- kill (client speech-tracking gap: the grant flip is the death proof,
-- not the slay line -- do not cite slay text as observed). The
-- lock-blocks-2nd-summon negative is proven (run7b: drag onto a live
-- boss's pedestal adds no 2nd boss). The Lord of the Elements no-op
-- entry is IN-GAME proven (run7b: Lord spawned by the lever, killed,
-- no slay text, BossStorage stayed -1 -- the no-op criteria);
-- killing it sets nothing by design).
local overlords = {
	["energy overlord"] = { storage = Storage.Quest.U8_2.ElementalSpheres.BossStorage, globalStorage = Storage.Quest.U8_2.ElementalSpheres.KnightBoss },
	["fire overlord"] = { storage = Storage.Quest.U8_2.ElementalSpheres.BossStorage, globalStorage = Storage.Quest.U8_2.ElementalSpheres.SorcererBoss },
	["ice overlord"] = { storage = Storage.Quest.U8_2.ElementalSpheres.BossStorage, globalStorage = Storage.Quest.U8_2.ElementalSpheres.PaladinBoss },
	["earth overlord"] = { storage = Storage.Quest.U8_2.ElementalSpheres.BossStorage, globalStorage = Storage.Quest.U8_2.ElementalSpheres.DruidBoss },
	["lord of the elements"] = {},
}

local elementalSpheresOver = CreatureEvent("ElementalOverlordDeath")
function elementalSpheresOver.onDeath(creature, corpse, killer, mostDamageKiller, lastHitUnjustified, mostDamageUnjustified)
	local bossName = creature:getName()
	local bossConfig = overlords[bossName:lower()]
	if not bossConfig then
		return true
	end

	if bossConfig.globalStorage then
		Game.setStorageValue(bossConfig.globalStorage, 0)
	end
	if not bossConfig.storage then
		return true
	end

	onDeathForDamagingPlayers(creature, function(creature, player)
		if player:getStorageValue(bossConfig.storage) < 1 then
			player:setStorageValue(bossConfig.storage, 1)
		end
		player:say("You slayed " .. bossName .. ".", TALKTYPE_MONSTER_SAY)
	end)

	return true
end

elementalSpheresOver:register()
