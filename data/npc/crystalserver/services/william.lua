local internalNpcName = "William"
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
	lookHead = 115,
	lookBody = 0,
	lookLegs = 67,
	lookFeet = 114,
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

-- leak-first pilot (william.npc): dialogue added verbatim from the leak.
-- Serving file had no dialogue; nothing was overwritten. Time line is a
-- drunk joke in the leak, deliberately NOT |TIME| (see spec).
keywordHandler:addKeyword({ "how", "are", "you" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Thanks I am <hicks> drunk <giggles>." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hey! Thats my drink, buy your own!" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I forgot <hicks> what a {job} I have." })
keywordHandler:addKeyword({ "karl" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A good guy with <hicks> good beer." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {Name}? Uh... Wait! 'Bring down the trash, William you...' William, my {name} is William!" })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Its precisely <hicks> after <hicks>." })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I need another drink, then I'll {help} you. Promise." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I whish I'd live in {Thais}, the city of alcohol." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I whish I'd live in {Thais}, the city of alcohol." })
keywordHandler:addKeyword({ "sewer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {sewers} are our last {refuge}." })
keywordHandler:addKeyword({ "refuge" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yes, {refuge} from <hicks> womanhood." })
keywordHandler:addKeyword({ "todd" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "In {Todd} we trust! {TODD}! {TODD}! {TODD}!" })

npcHandler:setMessage(MESSAGE_GREET, "Oh, hello! <hicks>")
npcHandler:setMessage(MESSAGE_FAREWELL, "Bye bye <hicks>.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "<hicks> Damn, I am starting to imagine things... again.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
