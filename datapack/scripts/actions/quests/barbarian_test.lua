-- Barbarian Test Quest (Svargrond): the three tests, on the SERVING keys.
--
-- KEY-RECONCILIATION 2026-11-03: the old file tracked three private
-- flags PlayerStorageKeys.barbarianTestBooze/Bear/Mammoth (600520/600519/
-- 600521) that NOTHING outside the file ever read, while serving Sven
-- (data/npc/crystalserver/quests/sven.lua) advances ONLY on
-- Storage.Quest.U8_0.BarbarianTest.Questline (41174): 1 -> 2 (honeycomb
-- handoff, MeadTotalSips = 0), 3 -> 4 (bear-hug handoff, horn given),
-- 5 -> 6 (mammoth handoff), 7 -> 8 (completion). The advances 2 -> 3,
-- 4 -> 5, 6 -> 7 had NO writer anywhere in the tree, so Sven's chain
-- stalled at Questline = 2. Renaming the private flags would NOT have
-- fixed that: the old file's mechanics themselves contradict the
-- serving dialogue (single honeycomb-in-bucket drink = "pass", bear
-- hugged while merely "fed", mammoth pushed by item ids 5666-5668/6074
-- which items.xml names "dead mammoth"/"mysterious voodoo skull").
--
-- This file implements the missing writers with the mechanism of the
-- reference implementation (orts2 data/scripts/quests/missions/
-- barbarian_test.lua), repointed to the serving U8_0 family and adapted
-- to this fork's revscript API (getId/getUniqueId, getCondition form
-- already used by the old file):
--   Test 1 (mead sips, bucket uid 3110): at Questline == 2, each sip
--     rolls success (4/5) or pass-out (resets MeadSuccessSips); the
--     10th consecutive success sets Questline = 3, Mission01 = 3.
--     Past 20 total sips the allowance is spent: Questline back to 1,
--     Mission01 = 1 ("ask Sven for another round").
--   Test 2 (bear hugging): fill the empty horn (7140) at the mead
--     bucket (uid 3110); pour the full horn (7141) on the lying bear
--     (7174) -> bear becomes sleeping bear (7175); use the sleeping
--     bear at Questline == 4 -> Questline = 5, Mission02 = 2,
--     achievement "Bearhugger", bear back to 7174. Using the lying bear
--     directly only angers it (orts2 behaviour, kept).
--   Test 3 (mammoth pushing): use the standing mammoth (7176) at
--     Questline == 6 while drunk -> Questline = 7, Mission03 = 2,
--     mammoth becomes sleeping mammoth (7177) and decays.
-- The old private flags (600519-600521) are retired by this file: after
-- it lands, no file in the tree reads or writes them (verified by grep;
-- only their storages.lua definitions remain, which define nothing
-- live). Sven's own branches then carry the chain: "barbarian mead" at
-- 3 -> 4, "hug" at 5 -> 6, "mammoth" at 7 -> 8 (Mission03 = 3).

local function sendSleepEffect(position)
	position:sendMagicEffect(CONST_ME_SLEEP)
end

-- LUA49 FIX 2026-11-03 (this staged copy only; original batch file untouched):
-- plain use passes a truthy dummy TABLE {uid=0,itemid=0,actionid=0,type=0}
-- (mateuzkl-86 src/luascript.cpp Lua::pushThing, null branch), NOT nil,
-- so `target and target:getId()` crashes before any branch. Real targets
-- are userdata with methods (pushItem/pushUserdata branches). Guard on
-- type() == "userdata" — the fork's own idiom (data/scripts/actions/
-- others/crusher.lua:8, bed_modification_kits.lua:21, lib/
-- register_actions.lua:38). Use-with behaviour unchanged: real targets
-- still yield their id/uid exactly as before.
local barbarianTestHorn = Action()
function barbarianTestHorn.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local itemId = item:getId()
	local targetId = type(target) == "userdata" and target:getId() or 0
	local targetUid = type(target) == "userdata" and target:getUniqueId() or 0

	if targetUid == 3110 and itemId == 7140 then
		player:say("You fill your horn with ale.", TALKTYPE_MONSTER_SAY)
		item:transform(7141)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	elseif targetId == 7174 and itemId == 7141 then
		player:say("The bear is now unconcious.", TALKTYPE_MONSTER_SAY)
		item:transform(7140)
		target:transform(7175)
		toPosition:sendMagicEffect(CONST_ME_STUN)
	elseif itemId == 7175 then
		if player:getStorageValue(Storage.Quest.U8_0.BarbarianTest.Questline) == 4 then
			player:say("You hug the unconcious bear.", TALKTYPE_MONSTER_SAY)
			player:setStorageValue(Storage.Quest.U8_0.BarbarianTest.Questline, 5)
			player:setStorageValue(Storage.Quest.U8_0.BarbarianTest.Mission02, 2)
			player:addAchievement("Bearhugger")
			item:transform(7174)
			toPosition:sendMagicEffect(CONST_ME_SLEEP)
		else
			player:say("You don't feel like hugging an unconcious bear.", TALKTYPE_MONSTER_SAY)
		end
	elseif itemId == 7174 then
		player:say("Grr.", TALKTYPE_MONSTER_SAY)
		player:say("The bear is not amused by the disturbance.", TALKTYPE_MONSTER_SAY)
		doAreaCombatHealth(player, COMBAT_PHYSICALDAMAGE, player:getPosition(), 0, -10, -30, CONST_ME_POFF)
	elseif itemId == 7176 then
		if player:getStorageValue(Storage.Quest.U8_0.BarbarianTest.Questline) == 6 then
			-- DRUNK-ID FIX 2026-11-03: one-arg form (orts2 :34). The old
			-- two-arg CONDITIONID_DEFAULT check could never match:
			-- fluids.lua's Condition(CONDITION_DRUNK) defaults to
			-- CONDITIONID_COMBAT (luacondition.cpp:17).
			if player:getCondition(CONDITION_DRUNK) then
				player:say("You hustle the mammoth. What a fun. *hicks*.", TALKTYPE_MONSTER_SAY)
				player:setStorageValue(Storage.Quest.U8_0.BarbarianTest.Questline, 7)
				player:setStorageValue(Storage.Quest.U8_0.BarbarianTest.Mission03, 2)
				item:transform(7177)
				item:decay()
				addEvent(sendSleepEffect, 60 * 1000, toPosition)
				toPosition:sendMagicEffect(CONST_ME_SLEEP)
			else
				player:say("You are not drunk enought to hustle a mammoth.", TALKTYPE_MONSTER_SAY)
			end
		end
	end
	return true
end

barbarianTestHorn:id(7140, 7141, 7174, 7175, 7176)
barbarianTestHorn:register()

local barbarianTestMead = Action()
function barbarianTestMead.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local questline = Storage.Quest.U8_0.BarbarianTest.Questline
	local totalKey = Storage.Quest.U8_0.BarbarianTest.MeadTotalSips
	local successKey = Storage.Quest.U8_0.BarbarianTest.MeadSuccessSips
	if player:getStorageValue(questline) == 2 and player:getStorageValue(totalKey) <= 20 then
		if math.random(5) > 1 then
			player:say("The world seems to spin but you manage to stay on your feet.", TALKTYPE_MONSTER_SAY)
			player:setStorageValue(successKey, player:getStorageValue(successKey) + 1)
			if player:getStorageValue(successKey) == 9 then -- 9 here: success starts at -1, so this is the 10th sip
				player:say("10 sips in a row. Yeah!", TALKTYPE_MONSTER_SAY)
				player:setStorageValue(questline, 3)
				player:setStorageValue(Storage.Quest.U8_0.BarbarianTest.Mission01, 3)
				return true
			end
		else
			player:say("The mead was too strong. You passed out for a moment.", TALKTYPE_MONSTER_SAY)
			player:setStorageValue(successKey, 0)
		end
		player:setStorageValue(totalKey, player:getStorageValue(totalKey) + 1)
	elseif player:getStorageValue(totalKey) > 20 then
		player:say("Ask Sven for another round.", TALKTYPE_MONSTER_SAY)
		player:setStorageValue(questline, 1)
		player:setStorageValue(Storage.Quest.U8_0.BarbarianTest.Mission01, 1)
	elseif player:getStorageValue(questline) >= 3 then
		player:say("You already passed the test, no need to torture yourself anymore.", TALKTYPE_MONSTER_SAY)
	end
	return true
end

barbarianTestMead:uid(3110)
barbarianTestMead:register()
