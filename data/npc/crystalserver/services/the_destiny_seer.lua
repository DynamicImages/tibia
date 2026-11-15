-- The Destiny Seer -- s2ward transcript port (Isle_of_Destiny/The_Destiny_Seer.txt), legacy KeywordHandler pattern (skeleton-preserving). AUDIT ONLY: no duplicate Seer file created; this existing skeleton is the serving file.
-- The question flow is wired as legacy child keywords (question -> distance -> bow/spear | magic -> heal | death), matching the transcript branch structure; flat 'magic'/'distance'/'bow'/'spear'/'heal'/'death' turns do not exist in the transcript and are not wired flat.
-- NO farewell turn exists in the transcript (engine default farewell applies; OPEN). The (any) 'Come nearer, child' line is a placeholder, never wired; the (vanish) line is a stage direction, never wired. The 'close combat' answer to 'question' has NO transcript turn: OPEN. See npc-leak-program/specs/s2ward/the_destiny_seer.md.
local internalNpcName = "The Destiny Seer"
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
	{ text = "Feeling lost, child? Ask me, and I will guide you." },
	{ text = "Let me help you find your destiny." },
	{ text = "I can help you find your vocation." },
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am {the Destiny Seer}, child. I can tell you your future." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I help all who are lost. All who cannot decide. All who do not know what to choose. Just ask me your {question}." })
keywordHandler:addKeyword({ "the destiny seer" }, StdModule.say, { npcHandler = npcHandler, text = "Once, I was... someone different. Then I was given this form, to guide you on your way." })
keywordHandler:addKeyword({ "trainer" }, StdModule.say, { npcHandler = npcHandler, text = "The vocation {trainers} live close by. Follow the path to the north and you will reach the square where their houses stand around a lively fountain." })
keywordHandler:addKeyword({ "knight" }, StdModule.say, { npcHandler = npcHandler, text = "Chivalrous and strong is a {knight}, straightforward and with their hands they fight." })
keywordHandler:addKeyword({ "paladin" }, StdModule.say, { npcHandler = npcHandler, text = "With {bow} and {spear} all foes he will fight, with his holy {magic} the undead he will blight." })
keywordHandler:addKeyword({ "sorcerer" }, StdModule.say, { npcHandler = npcHandler, text = "The master of arcane energy, casting {death} and fire at his foes, the secret of magical runes he knows." })
keywordHandler:addKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, text = "Nature and ice are at his {magic} command, to {heal} his friends, to defend his land." })
local questionKeyword = keywordHandler:addKeyword({ "question" }, StdModule.say, { npcHandler = npcHandler, text = "Tell me: Do you like to keep your {distance}, or do you like close combat?" })
local distanceKeyword = questionKeyword:addChildKeyword({ "distance" }, StdModule.say, { npcHandler = npcHandler, text = "Tell me: Do you prefer to fight with {bow} and {spear}, or do you want to cast {magic}?" })
distanceKeyword:addChildKeyword({ "bow" }, StdModule.say, { npcHandler = npcHandler, text = "Your destiny is this: Go seek the {Paladin} Narai on this island to join the ranks of the {paladins}, noble hunters and rangers of the wild." })
distanceKeyword:addChildKeyword({ "spear" }, StdModule.say, { npcHandler = npcHandler, text = "Your destiny is this: Go seek the {Paladin} Narai on this island to join the ranks of the {paladins}, noble hunters and rangers of the wild." })
local magicKeyword = distanceKeyword:addChildKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, text = "Tell me: Do you prefer to {heal} and defend with the power of nature, or cast fire and {death}?" })
magicKeyword:addChildKeyword({ "heal" }, StdModule.say, { npcHandler = npcHandler, text = "Your destiny is this: Go seek the {druid} Yandur on this island to be taught the ways of the sage healers and powerful masters of natural {magic}." })
magicKeyword:addChildKeyword({ "death" }, StdModule.say, { npcHandler = npcHandler, text = "Your destiny is this: Go seek the {sorcerer} Estrella on this island to become a {sorcerer}, a mighty wielder of deathly energies and arcane fire." })

npcHandler:setMessage(MESSAGE_GREET, "Hello, child. Ask, and I will answer with a {question}.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
