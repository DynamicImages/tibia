local internalNpcName = "Imbul"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 128,
	lookHead = 95,
	lookBody = 2,
	lookLegs = 63,
	lookFeet = 115,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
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

-- Travel
local function addTravelKeyword(keyword, text, cost, destination)
	local travelKeyword = keywordHandler:addKeyword({ keyword }, StdModule.say, { npcHandler = npcHandler, text = "Do you seek a {passage} to the " .. text .. " for |TRAVELCOST|?", cost = cost })
	travelKeyword:addChildKeyword({ "yes" }, StdModule.travel, { npcHandler = npcHandler, premium = false, cost = cost, destination = destination })
	travelKeyword:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = "Maybe another {time}.", reset = true })
end

addTravelKeyword("east", "east end", 7, Position(32679, 32777, 7))
addTravelKeyword("centre", "centre", 7, Position(32628, 32771, 7))

-- Basic
keywordHandler:addKeyword({ "passage" }, StdModule.say, { npcHandler = npcHandler, text = "I can bring you either to the {east} end of Port Hope or to the {centre} of the town, where would you like to {go}?" })

-- Classic dialogue ported from Imbul.lua (dialect-shadow sweep):
-- the crystal file answered only "passage"; wording is the classic's own.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm a ferryman. If you want me to transport you to the other end of the city, feel free to ask me for a {passage}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Imbul." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Sorry, I don't own a watch." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "It must be fun to be a {king}." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "Here are many people from {Venore}. I used to live there but I lost my {job} and took the chance to come here." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "It's where the {king} lives. The roads there must be made of gold or marble at least." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "It's a city, I know that." })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, text = "{Edron} is some isle where the richest knights and sorcerers live. There they are not annoyed of the constant begging of poor people." })
keywordHandler:addKeyword({ "jungle" }, StdModule.say, { npcHandler = npcHandler, text = "We already lost many settlers to the {jungle}. No one knows who is next." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "That is our world, yes." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "I think those {dwarves} came from {Kazordoon}." })
keywordHandler:addKeyword({ "dwarves" }, StdModule.say, { npcHandler = npcHandler, text = "The {dwarves} that live here are searching for gold." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "The {dwarves} that live here are searching for gold." })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, text = "What is that?" })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, text = "The elven queen is the most beautiful woman in {Tibia}." })
keywordHandler:addKeyword({ "elf" }, StdModule.say, { npcHandler = npcHandler, text = "The elven queen is the most beautiful woman in {Tibia}." })
keywordHandler:addKeyword({ "darama" }, StdModule.say, { npcHandler = npcHandler, text = "Many came here to make their fortune. But it might take a while to become rich." })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, text = "That's somewhere behind that mountain." })
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, text = "I heard it's a ghost town or something like that." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "Why have some magicians to become evil?" })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "I never heard about that." })
keywordHandler:addKeyword({ "apes" }, StdModule.say, { npcHandler = npcHandler, text = "They stole my paddle once." })
keywordHandler:addKeyword({ "lizard" }, StdModule.say, { npcHandler = npcHandler, text = "If you follow the river far enough upcountry, you might see a lizardman. But be careful, they'll attack you as soon as they catch sight of you." })
keywordHandler:addKeyword({ "dworc" }, StdModule.say, { npcHandler = npcHandler, text = "They are all murderers and cannibals." })
keywordHandler:addKeyword({ "trip" }, StdModule.say, { npcHandler = npcHandler, text = "I can bring you either to the {east} end of Port Hope or to the {centre} of the town, where would you like to {go}?" })
keywordHandler:addKeyword({ "route" }, StdModule.say, { npcHandler = npcHandler, text = "I can bring you either to the {east} end of Port Hope or to the {centre} of the town, where would you like to {go}?" })
keywordHandler:addKeyword({ "destination" }, StdModule.say, { npcHandler = npcHandler, text = "I can bring you either to the {east} end of Port Hope or to the {centre} of the town, where would you like to {go}?" })
keywordHandler:addKeyword({ "sail" }, StdModule.say, { npcHandler = npcHandler, text = "I can bring you either to the {east} end of Port Hope or to the {centre} of the town, where would you like to {go}?" })
keywordHandler:addKeyword({ "go" }, StdModule.say, { npcHandler = npcHandler, text = "I can bring you either to the {east} end of Port Hope or to the {centre} of the town, where would you like to {go}?" })

npcHandler:setMessage(MESSAGE_FAREWELL, "Bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Bye.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Hi, |PLAYERNAME|. If you want me to transport you to the other end of the city, feel free to ask me for a {passage}.")

-- npcType registering the npcConfig table

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "dwarfs" }, StdModule.say, { npcHandler = npcHandler, text = "The {dwarves} that live here are searching for gold." })
keywordHandler:addKeyword({ "dworcs" }, StdModule.say, { npcHandler = npcHandler, text = "They are all murderers and cannibals." })
keywordHandler:addKeyword({ "elfs" }, StdModule.say, { npcHandler = npcHandler, text = "The elven queen is the most beautiful woman in {Tibia}." })
npcType:register(npcConfig)
