local internalNpcName = "Drog"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 160,
	lookHead = 114,
	lookBody = 39,
	lookLegs = 119,
	lookFeet = 113,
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

-- Audit (Worker C, Phase 3): Drog turns from s2ward Yalahar/Beregar/Bolfona_And_Drog.txt.
keywordHandler:addKeyword({ "beer" }, StdModule.say, { npcHandler = npcHandler, text = "I heard that he's been missing for a week now. For sure that half-blind mole fell into the lava!" })
keywordHandler:addKeyword({ "chocolate cake" }, StdModule.say, { npcHandler = npcHandler, text = "I heard that he's been missing for a week now. For sure that half-blind mole fell into the lava!" })
keywordHandler:addKeyword({ "beregar" }, StdModule.say, { npcHandler = npcHandler, text = "These 20 {beers} each evening kill ME. Muahahahaha!" })
keywordHandler:addKeyword({ "rehal" }, StdModule.say, { npcHandler = npcHandler, text = "These 20 {beers} each evening kill ME. Muahahahaha!" })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "Bol......I'd love to lay down under a cask of {beer} and you open it. You think that's possible?" })
keywordHandler:addKeyword({ "shop" }, StdModule.say, { npcHandler = npcHandler, text = "Bol......I'd love to lay down under a cask of {beer} and you open it. You think that's possible?" })
keywordHandler:addKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, text = "One question Bol: Why don't you have an urinal in your tavern?" })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "One question Bol: Why don't you have an urinal in your tavern?" })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "Muahahahaha!!!" })
keywordHandler:addKeyword({ "emperor" }, StdModule.say, { npcHandler = npcHandler, text = "Muahahahaha!!!" })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "NO WAY! You're kiddin' me?!?!" })
keywordHandler:addKeyword({ "meat" }, StdModule.say, { npcHandler = npcHandler, text = "NO WAY! You're kiddin' me?!?!" })
keywordHandler:addKeyword({ "grombur" }, StdModule.say, { npcHandler = npcHandler, text = "Calm down Bol!" })
keywordHandler:addKeyword({ "ham" }, StdModule.say, { npcHandler = npcHandler, text = "Hey Bol, that last {beer} you gave me yesterday must have been bad. It took me 2 hours to get to my place!" })
keywordHandler:addKeyword({ "paladin" }, StdModule.say, { npcHandler = npcHandler, text = "Hey Bol, that last {beer} you gave me yesterday must have been bad. It took me 2 hours to get to my place!" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "<giggles>" })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "Naa, it was in the northern {mine}. I'm on duty in the western {mine} this month." })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "Naa, it was in the northern {mine}. I'm on duty in the western {mine} this month." })
keywordHandler:addKeyword({ "knight" }, StdModule.say, { npcHandler = npcHandler, text = "Wanna play dice Bol?" })
keywordHandler:addKeyword({ "sorcerer" }, StdModule.say, { npcHandler = npcHandler, text = "Wanna play dice Bol?" })
keywordHandler:addKeyword({ "male" }, StdModule.say, { npcHandler = npcHandler, text = "Ohoh, I gotta go now. Just remembered that I have a rotworm in my oven." })
keywordHandler:addKeyword({ "female" }, StdModule.say, { npcHandler = npcHandler, text = "Ohoh, I gotta go now. Just remembered that I have a rotworm in my oven." })
keywordHandler:addKeyword({ "mine" }, StdModule.say, { npcHandler = npcHandler, text = "About time, Bol honey!" })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "About time, Bol honey!" })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "<Gulp gulp>....Ahhhh." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "<Gulp>... Hellooo<burp>oo!")

-- npcType registering the npcConfig table
npcType:register(npcConfig)
