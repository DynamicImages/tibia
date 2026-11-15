-- Salbra -- s2ward transcript port (Isle_of_Destiny/Salbra.txt), legacy KeywordHandler pattern (skeleton-preserving).
-- NO transcript greet wired: all four hi variants are state/chapter-bound (talk-to-others-first; chapter re-greets; first-meeting intro ending 'Are you ready?'). The engine default greet applies until a state-aware tutorial implementation lands (OPEN).
-- Only flat lore (name, job) is wired. The entire ready/ok/no/proceed/again tutorial script has multiple conflicting texts per keyword and is a state machine: NOT flat-wired (OPEN). See npc-leak-program/specs/s2ward/salbra.md.
local internalNpcName = "Salbra"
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
	{ text = "How to heal your party? I can teach you!" },
	{ text = "The fine arts of magic - rune and spellcraft!" },
	{ text = "It's a kind of magic!" },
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Salbra de Ungua." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am a runes and spells teacher. I used to be a druidic docent at the magic academy in Edron, but I decided to retire and help here at the festival." })

npcHandler:setMessage(MESSAGE_FAREWELL, "Goodbye.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Hi there! Why don't you talk to the others first? (idle)")

-- npcType registering the npcConfig table
npcType:register(npcConfig)
