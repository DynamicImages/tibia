-- Demon Oak Quest (8.2) - Full mission implementation
-- Player uses Hallowed Axe (919) on Demon Oak tree parts (914-917)
-- Each of the 4 parts needs 10 axe blows; waves spawn at blows 5 and 10
-- After all 40 blows + 1 finish use, tree is defeated; talk to Oldrak,
-- then use gravestone for reward. (Header said 11/44: storage-unit
-- miscount, code always 10/part -- blows packet 2026-12-13.)
-- Summons push2 2026-12-15: wiki+BR (tibiawiki.com.br stableid=114013,
-- 2013 verified) table below; was post-8.6 Spectre/Plaguesmith/Hellhound
-- shuffled across parts.
-- Adapted from otservbr-global reference to TFS 1.x API
-- DEMON-OAK-AXE-FIX 2026-11-03: ids translated back to this fork's item
-- space. The staged batch carried angelion-86's numbering (axe 8293,
-- parts 8288-8291), which in this fork are iron wall / iron floor and
-- iron wall; Oldrak gives 919 and the real map's tree is 914-917
-- (prover/branch World.otbm: 914 at (32716,32349,7), 915 at
-- (32714,32351,7), 916 at (32718,32351,7), 917 at (32716,32352,7)).
-- 919 is useable in this fork's items.otb (flags 0x70), so no OTB edit
-- is needed; 8293 is NOT useable (flags 0x22003) and is never held.

local demonOakPosition = Position(32716, 32351, 7)
local kickPosition = Position(32716, 32340, 7)

local demonOakIds = { 914, 915, 916, 917 } -- bird, left, right, face

local sounds = {
	"MY ROOTS ARE SHARP AS A SCYTHE! FEEL IT?!?",
	"CURSE YOU!",
	"RISE, MINIONS, RISE FROM THE DEAD!!!!",
	"AHHHH! YOUR BLOOD MAKES ME STRONG!",
	"GET THE BONES, HELLHOUND! GET THEM!!",
	"GET THERE WHERE I CAN REACH YOU!!!",
	"ETERNAL PAIN AWAITS YOU! NICE REWARD, HUH?!?!",
	"YOU ARE GOING TO PAY FOR EACH HIT WITH DECADES OF TORTURE!!",
	"ARGG! TORTURE IT!! KILL IT SLOWLY MY MINION!!",
}

local bonebeastChance = 90 -- 10% chance per hit (roll >= 90)
local bonebeastCount = 4
local waves = 10 -- blows 1-10 per part; storage ends 11/part

local summonPositions = {
	{x = 32714, y = 32348, z = 7},
	{x = 32712, y = 32349, z = 7},
	{x = 32711, y = 32351, z = 7},
	{x = 32713, y = 32354, z = 7},
	{x = 32716, y = 32354, z = 7},
	{x = 32719, y = 32354, z = 7},
	{x = 32721, y = 32351, z = 7},
	{x = 32719, y = 32348, z = 7},
}

-- Wave summons per tree part at blow 5 and blow 10
-- 914 bird, 915 left spiked ball, 916 right spiked ball, 917 face
local summons = {
	[914] = {
		[5] = { "Lich", "Lich", "Lich" },
		[10] = { "Dark Torturer", "Blightwalker" },
	},
	[915] = {
		[5] = { "Braindeath", "Braindeath", "Braindeath", "Bonebeast" },
		[10] = { "Betrayed Wraith", "Betrayed Wraith" },
	},
	[916] = {
		[5] = { "Banshee", "Banshee", "Banshee" },
		[10] = { "Grim Reaper" },
	},
	[917] = {
		[5] = { "Giant Spider", "Giant Spider", "Lich" },
		[10] = { "Undead Dragon", "Hand of Cursed Fate" },
	},
}

local storages = {
	[914] = Storage.Quest.U8_2.TheDemonOak.AxeBlowsBird,
	[915] = Storage.Quest.U8_2.TheDemonOak.AxeBlowsLeft,
	[916] = Storage.Quest.U8_2.TheDemonOak.AxeBlowsRight,
	[917] = Storage.Quest.U8_2.TheDemonOak.AxeBlowsFace,
}

local function getRandomSummonPosition()
	return Position(summonPositions[math.random(#summonPositions)])
end

local function isDemonOakPart(itemId)
	for _, id in ipairs(demonOakIds) do
		if itemId == id then
			return true
		end
	end
	return false
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	-- Only works when used on a demon oak tree part
	if not target or not isDemonOakPart(target:getId()) then
		return false
	end

	-- Must have started the quest with Oldrak
	if player:getStorageValue(Storage.Quest.U8_2.TheDemonOak.Progress) < 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need to talk to Oldrak about the demon oak first.")
		return true
	end

	-- Total progress across all 4 parts
	local totalProgress = 0
	for _, storageKey in pairs(storages) do
		totalProgress = totalProgress + math.max(0, player:getStorageValue(storageKey))
	end

	-- Check for live quest monsters in the area
	local spectators = Game.getSpectators(demonOakPosition, false, false, 9, 9, 6, 6)
	local hasMonsters = false
	for i = 1, #spectators do
		if spectators[i]:isMonster() and not spectators[i]:getMaster() then
			hasMonsters = true
			break
		end
	end

	local isDefeated = totalProgress == (#demonOakIds * (waves + 1))
	if isDefeated and hasMonsters then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need to kill all monsters first.")
		return true
	end

	if isDefeated then
		player:teleportTo(kickPosition)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Tell Oldrak about your great victory against the demon oak.")
		player:setStorageValue(Storage.Quest.U8_2.TheDemonOak.Done, 1)
		player:setStorageValue(Storage.Quest.U8_2.TheDemonOak.Progress, 3)
		return true
	end

	local cStorage = storages[target:getId()]
	local progress = math.max(player:getStorageValue(cStorage), 1)
	if progress >= waves + 1 then
		toPosition:sendMagicEffect(CONST_ME_POFF)
		return true
	end

	local isLastCut = totalProgress == (#demonOakIds * (waves + 1) - 1)
	local partSummons = summons[target:getId()]
	if partSummons and partSummons[progress] then
		if isLastCut then
			-- Final blow: a single demon appears
			Game.createMonster("Demon", getRandomSummonPosition(), false, true)
		else
			for i = 1, #partSummons[progress] do
				Game.createMonster(partSummons[progress][i], getRandomSummonPosition(), false, true)
			end
		end
	elseif math.random(100) >= bonebeastChance then
		-- Small chance of bonebeasts on regular hits
		for i = 1, bonebeastCount do
			Game.createMonster("Bonebeast", getRandomSummonPosition(), false, true)
		end
	end

	player:say(isLastCut and "HOW IS THAT POSSIBLE?!? MY MASTER WILL CRUSH YOU!! AHRRGGG!" or sounds[math.random(#sounds)], TALKTYPE_MONSTER_YELL, false, player, demonOakPosition)
	toPosition:sendMagicEffect(CONST_ME_DRAWBLOOD)
	player:setStorageValue(cStorage, progress + 1)
	player:say("-krrrrak-", TALKTYPE_MONSTER_YELL, false, player, toPosition)
	doTargetCombatHealth(0, player, COMBAT_EARTHDAMAGE, -170, -210, CONST_ME_BIGPLANTS)
	return true
end

action:id(919)
action:register()
