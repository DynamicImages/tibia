local internalNpcName = "Norbert"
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
	lookHead = 6,
	lookBody = 79,
	lookLegs = 93,
	lookFeet = 13,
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am Norbert." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am a salesperson here, but one day I might become a tailor, or a supermodel perhaps!" })
keywordHandler:addKeyword({ "xelor" }, StdModule.say, { npcHandler = npcHandler, text = "{Xelor}, the dwarf of the chromancers guild, makes the most stylish watches in all the land." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "Even the {king} of {Thais}, blessed be his {name}, can't buy a better wardrobe then ours." })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, text = "Even the {king} of {Thais}, blessed be his {name}, can't buy a better wardrobe then ours." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = "I don't think they dress that well." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "Those evil mages dress so ugly." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "I fear such a weapon will ruin a silk shirt with one blow." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "Thaian wear is not that stylish anymore." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "Our tailors are influenced by styles of the whole known world." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "Women could do better then to wear armor. Women in leather scare my in particular." })
keywordHandler:addKeyword({ "hugo" }, StdModule.say, { npcHandler = npcHandler, text = "He's our boss, a great tailor and designer." })
keywordHandler:addKeyword({ "chief" }, StdModule.say, { npcHandler = npcHandler, text = "He's our boss, a great tailor and designer." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, text = "I heared the colour of the next season will be orange." })
keywordHandler:addKeyword({ "rumo" }, StdModule.say, { npcHandler = npcHandler, text = "I heared the colour of the next season will be orange." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} very stylish {clothes} indeed." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} very stylish {clothes} indeed." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} very stylish {clothes} indeed." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} very stylish {clothes} indeed." })
keywordHandler:addKeyword({ "clothes" }, StdModule.say, { npcHandler = npcHandler, text = "I have wonderful jackets, coats, lovely doublets, even warlike leather armor, and impressive studded armor." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Now it's |{TIME}|. Did you notice this is a {xelor} watch I am wearing?" })

npcHandler:setMessage(MESSAGE_FAREWELL, "Bye, bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Bye, bye.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Welcome, |PLAYERNAME|.")

npcConfig.shop = {
	{ itemName = "coat", clientId = 3562, buy = 8, sell = 1 },
	{ itemName = "doublet", clientId = 3379, buy = 16, sell = 3 },
	{ itemName = "jacket", clientId = 3561, buy = 12, sell = 1 },
	{ itemName = "leather armor", clientId = 3361, buy = 35, sell = 12 },
	{ itemName = "studded armor", clientId = 3378, buy = 90, sell = 25 },
	{ itemName = "wedding outfit box", clientId = 9586, buy = 5000 },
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
	{ text = "Wonderful and stylish {clothes}! Come and buy!" },
}

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} very stylish {clothes} indeed." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} very stylish {clothes} indeed." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} very stylish {clothes} indeed." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "I heared the colour of the next season will be orange." })
keywordHandler:addKeyword({ "rumor" }, StdModule.say, { npcHandler = npcHandler, text = "I heared the colour of the next season will be orange." })
keywordHandler:addKeyword({ "rumour" }, StdModule.say, { npcHandler = npcHandler, text = "I heared the colour of the next season will be orange." })
npcType:register(npcConfig)
