local internalNpcName = "Rodney"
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
	lookBody = 100,
	lookLegs = 116,
	lookFeet = 76,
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

-- Classic dialogue ported from Rodney.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Rodney." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} some local {fruits}." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "{King} {Tibianus}! May the gods bless him!" })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, text = "{King} {Tibianus}! May the gods bless him!" })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = "I am glad that the Thaian garrison is here to protect us." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "Sounds like the {name} of a foreign soup to me." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "What is that? Is it tasty?" })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "The Thaian protectorate serves our beloved Venore well." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "I have seen only little of it." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "We have little contact with far {Carlin}, but I heared some renegade {Amazons} are terrorizing the area." })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, text = "Our climate is quite rough, so we can only grow wheat here, but no {fruits}." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, text = "{Rumour} goes that some {amazons}, who where banished from {Carlin}, took refuge near the swamps." })
keywordHandler:addKeyword({ "rumo" }, StdModule.say, { npcHandler = npcHandler, text = "{Rumour} goes that some {amazons}, who where banished from {Carlin}, took refuge near the swamps." })
keywordHandler:addKeyword({ "amazon" }, StdModule.say, { npcHandler = npcHandler, text = "{Rumour} goes that some {amazons}, who where banished from {Carlin}, took refuge near the swamps." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} some of the local {fruits}." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} some of the local {fruits}." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} some of the local {fruits}." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} some of the local {fruits}." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} some of the local {fruits}." })
keywordHandler:addKeyword({ "fruit" }, StdModule.say, { npcHandler = npcHandler, text = "I have apples, cherries, grapes, and pears. What would you like?" })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "It is |{TIME}| right now." })

npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye, |PLAYERNAME|.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Greetings, Simula. If you're looking for {fruits}, you've come to the right place.")

npcConfig.shop = {
	{ itemName = "cherry", clientId = 3590, buy = 1 },
	{ itemName = "grapes", clientId = 3592, buy = 3 },
	{ itemName = "pear", clientId = 3584, buy = 4 },
	{ itemName = "plum", clientId = 8011, buy = 3 },
	{ itemName = "raspberry", clientId = 8012, buy = 1 },
	{ itemName = "red apple", clientId = 3585, buy = 3 },
	{ itemName = "sample of venorean spice", clientId = 8759, buy = 200 },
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
	{ text = "Apples, cherries, grapes and pears! All fresh, all tasty!" },
}

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} some of the local {fruits}." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} some of the local {fruits}." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "{Rumour} goes that some {amazons}, who where banished from {Carlin}, took refuge near the swamps." })
keywordHandler:addKeyword({ "rumor" }, StdModule.say, { npcHandler = npcHandler, text = "{Rumour} goes that some {amazons}, who where banished from {Carlin}, took refuge near the swamps." })
keywordHandler:addKeyword({ "rumour" }, StdModule.say, { npcHandler = npcHandler, text = "{Rumour} goes that some {amazons}, who where banished from {Carlin}, took refuge near the swamps." })
npcType:register(npcConfig)
