-- Ula -- s2ward transcript port (Isle_of_Destiny/Ula.txt), legacy KeywordHandler pattern (skeleton-preserving).
-- Clean flat port: single greet, single farewell, no tutorial state machine. The (vanish) line is a stage direction, never wired.
-- Not Ursula (services/ursula.lua), Ulala (quests/ulala.lua) or Yulas (shops/mixed/yulas.lua): distinct files, distinct names. See npc-leak-program/specs/s2ward/ula.md.
local internalNpcName = "Ula"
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
	{ text = "Sorcs rule!" },
	{ text = "Wizards wield a mean staff!" },
	{ text = "Fry your foes!" },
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Me? <giggles> I am {Ula}, {magic} assistant to the grand {sorcerer} {Estrella} and humble spectator at our festival." })
keywordHandler:addKeyword({ "ula" }, StdModule.say, { npcHandler = npcHandler, text = "Yes? <giggles>" })
keywordHandler:addKeyword({ "estrella" }, StdModule.say, { npcHandler = npcHandler, text = {
		"She's awesome. She is our {sorcerer} vocation trainer on the Island of Destiny. ...",
		"You should talk to her after the festival if you want to become a sorc, too.",
	} })
keywordHandler:addKeyword({ "sorcerer" }, StdModule.say, { npcHandler = npcHandler, text = {
		"That's us! Casting {magic} since - um, always, actually! We're the coolest cats in any town. ...",
		"I mean, cast fire and hurl death at your enemies? What's not to like about that? ...",
		"Anyway, go visit {Tylius} next door here if you wish to know more stuff - like, how to use a staff <giggles>. It's really cool.",
	} })
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, text = "Really handy to keep all kinds of jerks at a distance, let me tell you! And it's quite the thing to impress cute boys, too. <giggles>" })
keywordHandler:addKeyword({ "tylius" }, StdModule.say, { npcHandler = npcHandler, text = {
		"He's sooo cute. <blushes> ...",
		"I mean, he's an apprentice {sorcerer}, like me. He's in this tent right here. He's really good in staff and rod combat, you should totally check it out!",
	} })

npcHandler:setMessage(MESSAGE_GREET, "Hi there! You should really check out {Tylius}' staff and rod training!")

npcHandler:setMessage(MESSAGE_FAREWELL, "See you at the academy!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
