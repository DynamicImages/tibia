-- Neill -- s2ward transcript port (Isle_of_Destiny/Neill.txt), legacy KeywordHandler pattern (skeleton-preserving).
-- Greet wired is the generic repeatable hi (#3); hi #1 (first-meeting festival intro) and #2 (post-close-combat-training) are state-gated: OPEN, not wired.
-- The scripted tour ((yes)/(any) chain, 'skip' + 'yes') and the 'sword' item grant are NOT wired: the tour is a state machine, not flat dialogue, and no items come from transcripts (OPEN). 'I'm a the gatekeeper' is verbatim from the transcript. See npc-leak-program/specs/s2ward/neill.md.
local internalNpcName = "Neill"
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
	{ text = "Rookies! Initiates! Friends! Lend me your ears!" },
	{ text = "Enter our tents and choose your destiny!" },
	{ text = "Come, one and all! Come and enjoy our grand festival!" },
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Neill McNeill of the clan of the McNeills." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm a the gatekeeper and {knight} combat trainer here at the Festival of Initiates." })
keywordHandler:addKeyword({ "knight" }, StdModule.say, { npcHandler = npcHandler, text = "The noblest {vocation} of them all. No-one can best us with sword or shield!" })
keywordHandler:addKeyword({ "vocation" }, StdModule.say, { npcHandler = npcHandler, text = {
		"It is what you choose to be in Tibia - it is your 'profession', and your destiny. Be it {knight} or sorcerer, druid or paladin: a {vocation} is a way of living and a style of fighting. ...",
		"Choose your {vocation} well, for it will be a choice never to be revoked.",
	} })
keywordHandler:addKeyword({ "tell" }, StdModule.say, { npcHandler = npcHandler, text = {
		"Right. So. As you will have to choose your {vocation} soon, this festival will help you decide by showing you each {vocation}'s unique style and techniques. ...",
		"In each tent, a combat trainer will show you his {vocation}'s special fighting technique. So you can find out which {vocation} suits you best! ...",
		"Don't worry, it's all for fun, just to show you the principle, and won't hurt. In this tent, it's melee combat, how we {knights} fight: up close and personal. Grab a shield if you need one from the box by the entrance. Have at it!",
	} })

npcHandler:setMessage(MESSAGE_GREET, "Hello there! Having fun, I see. Just proceed to the other combat training tents or to a {vocation} trainer if you're certain about your destiny.")

npcHandler:setMessage(MESSAGE_FAREWELL, "May your sword always be sharp.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
