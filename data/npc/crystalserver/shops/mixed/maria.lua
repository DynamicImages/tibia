local internalNpcName = "Maria"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 136,
	lookHead = 77,
	lookBody = 41,
	lookLegs = 62,
	lookFeet = 116,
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

-- Classic dialogue ported from Maria.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am running this {upper part} of the Hard Rock {Tavern}." })
keywordHandler:addKeyword({ "tavern" }, StdModule.say, { npcHandler = npcHandler, text = "I am running this {upper part} of the Hard Rock {Tavern}." })
keywordHandler:addKeyword({ "strange fellow" }, StdModule.say, { npcHandler = npcHandler, text = "I don't know him. He seems very nervous and hes always fumbling around with this suspicious hat." })
keywordHandler:addKeyword({ "david" }, StdModule.say, { npcHandler = npcHandler, text = "I am sorry but I don't know him personaly. I heared he entertained people here long before I moved to Venore." })
keywordHandler:addKeyword({ "brassacres" }, StdModule.say, { npcHandler = npcHandler, text = "I am sorry but I don't know him personaly. I heared he entertained people here long before I moved to Venore." })
keywordHandler:addKeyword({ "upper part" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, that's here. Below is the Pit {Tavern} for those fighters that use the {pits}." })
keywordHandler:addKeyword({ "pits" }, StdModule.say, { npcHandler = npcHandler, text = "Well, they do a lot of fighting down there." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am {Maria}." })
keywordHandler:addKeyword({ "maria" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, I am {Maria}, {Maria} Corona." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Don't be that hasty." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "In Venore, everyone is a {king} ... until he runs out of luck or money." })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, text = "In Venore, everyone is a {king} ... until he runs out of luck or money." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = "Good fighters need good entertainment. That's what they get here." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "I think he's more a Thaian problem." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "I'd rather have a stainless steel cooking pan than such a knife." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "It's a shame that this lousy city is the heart of the kingdom." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "In the long run it's money that rules everything in {Tibia}." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "As far as the merchants say it's economically unimportant." })
keywordHandler:addKeyword({ "amazon" }, StdModule.say, { npcHandler = npcHandler, text = "I can only hope those wild women don't scare away more customers than come here in order to fight against them." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, text = "Bah, only the usual {swampelves} stories." })
keywordHandler:addKeyword({ "rumo" }, StdModule.say, { npcHandler = npcHandler, text = "Bah, only the usual {swampelves} stories." })
keywordHandler:addKeyword({ "swampelves" }, StdModule.say, { npcHandler = npcHandler, text = "Well there's a hidden city called Shadowthorn of those warlike elves in the swamps. They are not amused of civilisation at their doorsteps and have been plotting against Venore for years." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "{Food} and {drinks} as much as you can pay for." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "{Food} and {drinks} as much as you can pay for." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "{Food} and {drinks} as much as you can pay for." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "We offer cookies, bread, cheese, ham, and meat, as well as eggs and tomatoes." })
keywordHandler:addKeyword({ "drink" }, StdModule.say, { npcHandler = npcHandler, text = "Do you want beer, wine, lemonade, or water?" })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "The Hard Rock {Tavern} greets you, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|. Tell your friends about us and visit us again.")

npcConfig.shop = {
	{ itemName = "bread", clientId = 3600, buy = 4 },
	{ itemName = "cheese", clientId = 3607, buy = 6 },
	{ itemName = "cookie", clientId = 3598, buy = 5 },
	{ itemName = "egg", clientId = 3606, buy = 2 },
	{ itemName = "ham", clientId = 3582, buy = 8 },
	{ itemName = "meat", clientId = 3577, buy = 5 },
	{ itemName = "mug of beer", clientId = 2880, buy = 2, count = 3 },
	{ itemName = "mug of lemonade", clientId = 2880, buy = 2, count = 12 },
	{ itemName = "mug of water", clientId = 2880, buy = 1, count = 1 },
	{ itemName = "mug of wine", clientId = 2880, buy = 3, count = 2 },
	{ itemName = "tomato", clientId = 3596, buy = 5 },
	{ itemName = "valentine's cake", clientId = 6392, buy = 100 },
}
-- On buy npc shop message
npcType.onBuyItem = function(npc, player, itemId, subType, amount, ignore, inBackpacks, totalCost)
	npc:sellItem(player, itemId, amount, subType, 0, ignore, inBackpacks)
end
-- On sell npc shop message
npcType.onSellItem = function(npc, player, itemId, subtype, amount, ignore, name, totalCost)
	player:sendTextMessage(MESSAGE_INFO_DESCR, string.format("Sold %ix %s for %i gold.", amount, name, totalCost))
end
-- On check npc shop message (look item)
npcType.onCheckItem = function(npc, player, clientId, subType) end


npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Hello, hello! Put your feet up and relax in the Hard Rock {Tavern}." },
}

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "{Food} and {drinks} as much as you can pay for." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "{Food} and {drinks} as much as you can pay for." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "Bah, only the usual {swampelves} stories." })
keywordHandler:addKeyword({ "rumors" }, StdModule.say, { npcHandler = npcHandler, text = "Bah, only the usual {swampelves} stories." })
npcType:register(npcConfig)
