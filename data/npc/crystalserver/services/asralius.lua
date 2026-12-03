-- Asralius -- Rookie Guard Quest, Mission 1 (full-sequence port).
-- Spec: npc-leak-program/specs/asralius-spec.md (map verdict 2026-10-28).
-- Outfit 194/114-85-113-114 and voices kept verbatim from the voices-only file.
-- Dialogue chain (§3 of the spec) is gated on Mission01 == 1 throughout;
-- Asralius sets Mission01 only -- NEVER Questline, NEVER Vascalir's level-8
-- delete path. The chain does NOT gate the closing teleport on Mission01Chest:
-- the blue chest is HELD (no chest tile exists on the temple footprint), so
-- Mission01Chest (52361) is reserved only and nothing sets it yet.
-- Closing-yes teleport destination (32097, 32219, 7) is the VERIFIED town-6
-- temple position (sole item 410 black marble tile). KEPT UNCHANGED by
-- the 2026-10-28 Asralius position correction: Asralius's platform moved
-- to Jared's TRUE position (32100, 32192, 5), but the tile directly below
-- that platform at z7, (32100, 32192, 7), is a WALL (500 stone floor +
-- 1294 stone wall + 2908 lit wall lamp), NOT a temple interior, so it
-- must NOT be substituted as the closing destination. The platform sits
-- 27 tiles north of the temple centre -- see spec §2 for the flagged
-- geography question (OWED).
local internalNpcName = "Asralius"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 194,
	lookHead = 114,
	lookBody = 85,
	lookLegs = 113,
	lookFeet = 114,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Let me speak a few words to you." },
	{ text = "Death comes to the best of us, but this time you had no chance." },
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onMove = function(npc, creature, fromPosition, toPosition)
	npcHandler:onMove(npc, creature, fromPosition, toPosition)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

local function greetCallback(npc, creature)
	local player = Player(creature)
	if player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission01) == 1 then
		npcHandler:setMessage(MESSAGE_GREET, "|PLAYERNAME|! You finally woke up - I felt dark energy vibrating somewhere deep underground, but I couldn't save you in time. This place is safe. Are you alright?")
	else
		npcHandler:setMessage(MESSAGE_GREET, "|PLAYERNAME|, are you prepared to continue your journey?")
	end
	return true
end

local function isMission01(player)
	return player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission01) == 1
end

-- Restore rule (spec §6): if saved pre-loss experience exceeds current
-- experience, grant the difference, then consume the record (-1) so the
-- restore can never double-grant. If already consumed or no loss, grant
-- nothing; the restore line is still said (repeat-help edge is cosmetic).
local function restoreExperience(player)
	local saved = player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission01DeathExp)
	local current = player:getExperience()
	if saved > current then
		player:addExperience(saved - current, true)
	end
	player:setStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission01DeathExp, -1)
end

-- Closing-yes: teleport downstairs to the VERIFIED temple tile and mark the
-- sequence complete. Deliberately NOT gated on Mission01Chest (chest HELD).
local function teleportDownstairs(player)
	player:teleportTo(Position(32097, 32219, 7))
	player:setStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission01, 2)
end

-- Chain step 1: "Are you alright?" -> wound line.
keywordHandler:addKeyword({ "alright", "yes" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "You have been wounded in this battle and lost 10 percent of your experience and skills. Death in Tibia often means a grave loss. I'm sorry... but there might be a way I can {help} you.",
}, isMission01)

-- Chain step 2: help -> PERFORM THE RESTORE, then the restore line.
local helpNode = keywordHandler:addKeyword({ "help" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "I restored your experience. Since you are still young, it wasn't much you have lost, but next time, things could be a lot worse. Do you feel better?",
}, isMission01, restoreExperience)

-- Chain step 3a: better/yes -> chest question.
local betterYesNode = helpNode:addChildKeyword({ "better", "yes" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "In any case, be careful when exploring dungeons you don't know. Be prepared to run away fast if you meet a monster that is stronger than you. Dying does hurt! This time you didn't have a chance though. By the way... did you open the big blue chest yet?",
}, isMission01)

-- Chain step 3b: better/no (audit branch) -> chest hint; chain pauses here.
helpNode:addChildKeyword({ "no" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Hmm no, indeed you didn't. You should go and open it, I stored some stuff in there which you can use for now. Come back to me after you opened it.",
}, isMission01)

-- Chain step 4: open/yes -> backpack line + Kraknaknork line.
local openYesNode = betterYesNode:addChildKeyword({ "open", "yes" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Good. This should cover most of your losses. The backpack you found in the chest allows you to carry more items at the same time. ...",
		"You know... this must have been Kraknaknork's doing... he is a powerful orc shaman who has risen from the crowd of less 'gifted' orcs and started to terrorise Rookgaard. Have you seen him?",
	},
}, isMission01)

-- Chain step 5: seen/yes -> worry line.
local seenYesNode = openYesNode:addChildKeyword({ "seen", "yes" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "You have? I'm really worried about Rookgaard. We've never had orcs intruding our village, but Kraknaknork even seems capable of teleporting people to strange dimensions and summoning demons. I don't like this at all. What do you {think}? Speak freely.",
}, isMission01)

-- Chain step 6: think -> Vascalir / teleport question.
-- The spec's "think (any)" is implemented as the "think" keyword: the
-- KeywordHandler only fires on keyword matches, so there is no any-text
-- matcher to use here.
local thinkNode = seenYesNode:addChildKeyword({ "think" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "I see... maybe you have a point. You know, maybe you'd want to talk to Vascalir in the Rookgaard academy. He has recently arrived to aid us with the recent orc problems. Should I teleport you back downstairs?",
}, isMission01)

-- Chain step 7a: teleport yes -> closing line + teleport + Mission01 = 2.
thinkNode:addChildKeyword({ "yes" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Seek out Vascalir in the academy. I {think} if you can {help} him, he will be able to {help} you as well. And remember to be careful!",
}, isMission01, teleportDownstairs)

-- Chain step 7b: teleport no -> idle-wait line, stay in state 1.
thinkNode:addChildKeyword({ "no" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "This is not the time for idle waiting. Still, if you want to enjoy the view for a bit more, I won't force you to leave. Talk to me once you're ready.",
}, isMission01)

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
