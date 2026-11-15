local internalNpcName = "Scott"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 131,
	lookHead = 75,
	lookBody = 38,
	lookLegs = 77,
	lookFeet = 116,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Hey there, adventurer! Need a little rest in my inn? Have some {food}!" },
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
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm the keeper of the inn. You can buy {food} here." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is Scott." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Oh, I'm happy to live in this world full of thrilling things." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's the capital in the southwest of {Tibia}." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sometimes I travel to {Carlin} and visit the market." })
keywordHandler:addKeyword({ "queen" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She is a strong and wise leader. We owe protection from evil monsters to her." })
keywordHandler:addKeyword({ "senja" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's a peaceful island. Cold and lonesome but I like it." })
keywordHandler:addKeyword({ "mage" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It is said that there are some secrets to discover around the {mage}'s {castle}." })
keywordHandler:addKeyword({ "castle" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It is said that there are some secrets to discover around the {mage}'s {castle}." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can get bread, cheese, ham, or meat." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can get bread, cheese, ham, or meat." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can get bread, cheese, ham, or meat." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Are you looking for {food}? I have bread, cheese, ham, and meat." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It is exactly |{TIME}|." })

npcHandler:setMessage(MESSAGE_GREET, "Welcome to my little inn, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "I hope to see you again.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "I hope to see you again.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "bread", clientId = 3600, buy = 4 },
	{ itemName = "cheese", clientId = 3607, buy = 6 },
	{ itemName = "ham", clientId = 3582, buy = 8 },
	{ itemName = "meat", clientId = 3577, buy = 5 },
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


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can get bread, cheese, ham, or meat." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can get bread, cheese, ham, or meat." })
npcType:register(npcConfig)
