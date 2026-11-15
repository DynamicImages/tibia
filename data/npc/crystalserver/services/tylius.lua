-- Tylius -- s2ward transcript port (Isle_of_Destiny/Tylius.txt), legacy KeywordHandler pattern (skeleton-preserving).
-- Greet wired is the 'Hello again' repeat greet (hi #1); hi #2 (first-meeting intro ending 'Say yes.') is state-gated: OPEN, as are its flat 'yes'/'no' answers.
-- 'skip tutorial' carries child yes/no (legacy child-keyword idiom). 'ready' (staff grant) and the staff grant/cooldown turns are NOT wired: no items or timers from transcripts (OPEN). 'again' and the repeat-ask 'staff' turn are wired. See npc-leak-program/specs/s2ward/tylius.md.
local internalNpcName = "Tylius"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 140,
	lookHead = 60,
	lookBody = 24,
	lookLegs = 38,
	lookFeet = 0,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Shoot your enemy with energy spheres!" },
	{ text = "Weak chest? Why not dish out some magic!" },
	{ text = "{Staffs}, wands, rods - the true weapons of power!" },
	{ text = "Wield a {staff} - the magician's weapon!" },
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "<bows> My {name} is Tylius. Delighted to make your acquaintance." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am a {sorcerer} apprentice to the master {sorcerer} {Estrella}." })
keywordHandler:addKeyword({ "estrella" }, StdModule.say, { npcHandler = npcHandler, text = "She is the local vocation trainer for {sorcerers} and my esteemed master." })
keywordHandler:addKeyword({ "sorcerer" }, StdModule.say, { npcHandler = npcHandler, text = "We are the masters of energy, fire, and death magic. In this tent, I will teach you the basics of wielding a magic {staff}, our main weapon." })
keywordHandler:addKeyword({ "shanoya" }, StdModule.say, { npcHandler = npcHandler, text = "<chuckles> Don't cross her in a dark wood! Or was it dark mood? Anyway. Tough lady. Teaches distance fighting for non-magic people, next door." })
keywordHandler:addKeyword({ "ula" }, StdModule.say, { npcHandler = npcHandler, text = "<chuckles> Cute girl. Has some mean fireballs at the ready, too." })
keywordHandler:addKeyword({ "mana" }, StdModule.say, { npcHandler = npcHandler, text = "{Mana} is your magic energy. If you don't have any {mana}, you can't use any magic - no weapon, no spell. All magic {staffs}, wands and rods need {mana} to fire at monsters. So. Ready for a {staff}?" })
keywordHandler:addKeyword({ "again" }, StdModule.say, { npcHandler = npcHandler, text = {
		"Gladly. We magic wielders prefer to fight from a distance, as our defense and armor is a lot weaker than that of the knights. But we deal out more damage with a hit than they do. ...",
		"Stay at a little distance from a monster. Too far away: the {staff} won't hit the monster; come too close and the monster will hit YOU. ...",
		"Drag your {staff} to the weapon slot in your inventory to use it, right-click on a monster and choose 'attack'. ...",
		"Check your {mana} and always have some food with you. When you're done, visit {Shanoya} next door for more... mundane distance fighting. <chuckles> Enjoy!",
	} })
keywordHandler:addKeyword({ "staff" }, StdModule.say, { npcHandler = npcHandler, text = "Hello {again}! Do you want me to explain how distance fighting for mages works {again}, or did you lose your {staff}?" })
local skipKeyword = keywordHandler:addKeyword({ "skip tutorial" }, StdModule.say, { npcHandler = npcHandler, text = "So you already know your future vocation and are sure you want to skip the tutorial, yes?" })
skipKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "Alright then. Choose well!" })
skipKeyword:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = "No? <chuckles> OK, we'll proceed as planned, then." })

npcHandler:setMessage(MESSAGE_GREET, "Hello {again}! Do you want me to explain how distance fighting for mages works {again}, or did you lose your {staff}?")

npcHandler:setMessage(MESSAGE_FAREWELL, "<bows> Goodbye. May we meet {again}!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
