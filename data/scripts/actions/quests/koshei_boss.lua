-- Koshei the Deathless Quest: amulet return (Canary action_boss.lua, adapted).
-- STAGED ONLY (prover tree). Replaces branch p1p2_koshei.lua's boss block
-- (which binds :id(8266) gate-of-expertise on :target 8272 stone wall --
-- no such use exists in game; see NOTES.md). Do NOT deploy alongside it.
--
-- Canary: use item 7532 on target 7538, gated on
-- Storage.SweetyCyclops.AmuletStatus == 2, sets
-- Storage.Quest.U8_1.KosheiTheDeathless.RewardDoor = 1.
--
-- Adaptations (all flagged, none silent):
-- 1. Gate key: Storage.SweatyCyclops.AmuletStatus (600296, the branch
--    serving family) instead of Canary's SweetyCyclops 50521. Canary's
--    own serving NPC (a_sweaty_cyclops.lua, crystal) sets NEITHER key:
--    it uses kv "koshei-amulet-done". The branch crystal NPC is the
--    same (kv only); only the SHADOWED legacy npc/scripts version sets
--    600296. So no serving code sets this gate today -- the window
--    owes an upstream decision (crystal NPC sets 600296 = 2, or the
--    gate moves to kv) before this handler can fire in production.
--    Prover proof stages the key directly with /setstorage.
-- 2. Target verified, not assumed: monster corpse = 7538 in branch,
--    monorepo AND Canary monster files. The standing 7537 candidate
--    does NOT confirm: 7537 is the decay PREDECESSOR of 7538
--    (7535 -> 7537 -> 7538 -> 7539 in items.xml); no monster or script
--    uses 7537 as a corpse or target. Target stays 7538.
-- 3. Say text verbatim from Canary, including its "...ahh..." pauses.
-- Reward-door consumer: branch data/startup/tables/door_quest.lua has
-- NO Koshei entry today. The window must add the entry in
-- koshei_door_quest_entry.txt (QuestDoorAction [41351] at
-- (33269, 32446, 12)); 5131/5132 are already in QuestDoorTable, and
-- the startup loader stamps aid 41351 onto the door at boot. Without
-- that entry, RewardDoor = 1 unlocks nothing.

local boss = Action()

function boss.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target.itemid ~= 7538 then
		return false
	end

	if player:getStorageValue(Storage.SweatyCyclops.AmuletStatus) == 2 and player:getStorageValue(Storage.Quest.U8_1.KosheiTheDeathless.RewardDoor) ~= 1 then
		player:removeItem(7532, 1)
		player:setStorageValue(Storage.Quest.U8_1.KosheiTheDeathless.RewardDoor, 1)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_RED)
		player:say("At last.. I have it back, my precious amulet. I am glad you didn't use it! I allow you to ...ahh... enter door ...ahh", TALKTYPE_MONSTER_SAY, false, player, toPosition)
	end

	return true
end

boss:id(7532)
boss:register()
