-- Demon Oak Quest (8.2) - Full mission implementation
-- Player uses Hallowed Axe (8293) on Demon Oak tree parts (8288-8291)
-- Each of the 4 parts needs 11 axe blows; waves spawn at blows 5 and 10
-- After all 44 blows, tree is defeated; talk to Oldrak, then use gravestone for reward
-- Adapted from otservbr-global reference to TFS 1.x API

local demonOakPosition = Position(32716, 32351, 7)
local kickPosition = Position(32716, 32340, 7)

local demonOakIds = { 8288, 8289, 8290, 8291 } -- bird, left, right, face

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
local waves = 10 -- blows 1-10 per part, blow 11 finishes that part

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
local summons = {
	[8288] = {
		[5] = { "Spectre", "Blightwalker", "Braindeath", "Demon" },
		[10] = { "Betrayed Wraith", "Betrayed Wraith" },
	},
	[8289] = {
		[5] = { "Plaguesmith", "Plaguesmith", "Blightwalker" },
		[10] = { "Dark Torturer", "Blightwalker" },
	},
	[8290] = {
		[5] = { "Banshee", "Plaguesmith", "Hellhound" },
		[10] = { "Grim Reaper" },
	},
	[8291] = {
		[5] = { "Plaguesmith", "Hellhound", "Hellhound" },
		[10] = { "Undead Dragon", "Hand of Cursed Fate" },
	},
}

local storages = {
	[8288] = PlayerStorageKeys.DemonOak.AxeBlowsBird,
	[8289] = PlayerStorageKeys.DemonOak.AxeBlowsLeft,
	[8290] = PlayerStorageKeys.DemonOak.AxeBlowsRight,
	[8291] = PlayerStorageKeys.DemonOak.AxeBlowsFace,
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
	if player:getStorageValue(PlayerStorageKeys.DemonOak.Progress) < 1 then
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
		player:setStorageValue(PlayerStorageKeys.DemonOak.Done, 1)
		player:setStorageValue(PlayerStorageKeys.DemonOak.Progress, 3)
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

action:id(8293)
action:register()
