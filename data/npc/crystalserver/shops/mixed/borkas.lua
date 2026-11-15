local internalNpcName = "Borkas"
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
	lookHead = 77,
	lookBody = 43,
	lookLegs = 38,
	lookFeet = 76,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

-- Classic dialogue ported from Borkas.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "container" }, StdModule.say, { npcHandler = npcHandler, text = "I seel wooden drawer, dresser, locker, large trunk, box, chest, crate, barrel and trough." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm into sellin' {furniture}. My grandfather was in that business, then my father, and so am I." })
keywordHandler:addKeyword({ "shop" }, StdModule.say, { npcHandler = npcHandler, text = "I'm into sellin' {furniture}. My grandfather was in that business, then my father, and so am I." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm Borkas Flersson, but let's not waste precious tradin' {time} with smalltalk" })
keywordHandler:addKeyword({ "thank" }, StdModule.say, { npcHandler = npcHandler, text = "No prob." })
keywordHandler:addKeyword({ "allen" }, StdModule.say, { npcHandler = npcHandler, text = "Hes my boss but he likes to be one of us and {sells} some of his wares personally." })
keywordHandler:addKeyword({ "richardson" }, StdModule.say, { npcHandler = npcHandler, text = "Hes my boss but he likes to be one of us and {sells} some of his wares personally." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I'm selling {containers} here." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, text = "I'm selling {containers} here." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I'm selling {containers} here." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I'm selling {containers} here." })
keywordHandler:addKeyword({ "furniture" }, StdModule.say, { npcHandler = npcHandler, text = "I'm selling {containers} here." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, text = "I'm selling {containers} here." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "{Time} is |{TIME}| now." })

npcHandler:setMessage(MESSAGE_GREET, "Hey |PLAYERNAME|, what'cha want?")
npcHandler:setMessage(MESSAGE_FAREWELL, "{Thanks} and see ya. Yeah, get lost...")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Yeah, sod off...")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "armor rack kit", clientId = 6111, buy = 90 },
	{ itemName = "barrel kit", clientId = 2523, buy = 12 },
	{ itemName = "bookcase kit", clientId = 6370, buy = 70 },
	{ itemName = "box", clientId = 2469, buy = 10 },
	{ itemName = "chest", clientId = 2472, buy = 10 },
	{ itemName = "crate", clientId = 2471, buy = 10 },
	{ itemName = "drawer kit", clientId = 2433, buy = 18 },
	{ itemName = "dresser kit", clientId = 2441, buy = 25 },
	{ itemName = "locker kit", clientId = 2449, buy = 30 },
	{ itemName = "treasure chest", clientId = 2478, buy = 1000 },
	{ itemName = "trough kit", clientId = 2524, buy = 7 },
	{ itemName = "trunk kit", clientId = 2483, buy = 10 },
	{ itemName = "venorean cabinet kit", clientId = 18015, buy = 90 },
	{ itemName = "venorean drawer kit", clientId = 18019, buy = 40 },
	{ itemName = "venorean wardrobe kit", clientId = 18017, buy = 50 },
	{ itemName = "weapon rack kit", clientId = 6109, buy = 90 },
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
	{ text = "Get your {furniture} here. Or don't. Whatever." },
	{ text = "Welcome to the house of fashion, Iron Sparrow!" },
}

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I'm selling {containers} here." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I'm selling {containers} here." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "I'm selling {containers} here." })
keywordHandler:addKeyword({ "thank you" }, StdModule.say, { npcHandler = npcHandler, text = "No prob." })
keywordHandler:addKeyword({ "thanks" }, StdModule.say, { npcHandler = npcHandler, text = "No prob." })
npcType:register(npcConfig)
