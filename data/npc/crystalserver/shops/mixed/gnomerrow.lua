local internalNpcName = "Gnomerrow"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 493,
	lookHead = 131,
	lookBody = 131,
	lookLegs = 131,
	lookFeet = 132,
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

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Nice to see you. So what is it that you need? Are you interested in my {stuff}?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.")
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm called Gnomerrow. A {name} you should remember!" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the {gnome} that sells {bows}, {crossbows}, and {ammunition}. I thought it would be obvious." })
keywordHandler:addKeyword({ "stuff" }, StdModule.say, { npcHandler = npcHandler, text = "I {offer} {bows}, {crossbows} and {ammunition}. If you are interested then let us {trade}." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I {offer} {bows}, {crossbows} and {ammunition}. If you are interested then let us {trade}." })
keywordHandler:addKeyword({ "trade" }, StdModule.say, { npcHandler = npcHandler, text = "Of course, just browse through my wares." })
keywordHandler:addKeyword({ "ammunition" }, StdModule.say, { npcHandler = npcHandler, text = "I sell arrows for {bows} and bolts for {crossbows}. Ask me for a {trade} if you're interested to see my wares." })
keywordHandler:addKeyword({ "crossbows" }, StdModule.say, { npcHandler = npcHandler, text = "I don't buy used {crossbows}. If you want to buy one, just ask me for a {trade}." })
keywordHandler:addKeyword({ "bows" }, StdModule.say, { npcHandler = npcHandler, text = "I don't buy used {bows}. If you want to buy one, just ask me for a {trade}." })
keywordHandler:addKeyword({ "spears" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, I sell {spears}. Ask me for a {trade} if you're interested to see my wares." })
keywordHandler:addKeyword({ "gnome" }, StdModule.say, { npcHandler = npcHandler, text = "We {gnomes} are quite specialized and we hope by opening up towards outsiders we add some more diversity." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "{Dwarfs} have been our allies for quite a while now." })
keywordHandler:addKeyword({ "crystal" }, StdModule.say, { npcHandler = npcHandler, text = "Ah you are amazed by our {crystals}, aren't you? Well, you have only seen a tiny fraction of what they are able to do." })
keywordHandler:addKeyword({ "mushrooms" }, StdModule.say, { npcHandler = npcHandler, text = "It's a common misconception that {mushrooms} are the only source of gnomish food. We {gnomes} also grow several other plants and mosses for that purpose." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "From all what I hear it seems to be a pretty rough place." })
keywordHandler:addKeyword({ "surface" }, StdModule.say, { npcHandler = npcHandler, text = "For all I heard it has to be a place of incredible poverty! They say peole there are so poor, that they even are often out of doors!" })
keywordHandler:addKeyword({ "global warming" }, StdModule.say, { npcHandler = npcHandler, text = "{Those below} are heating up the earth. Probably to burn everything but themselves." })
keywordHandler:addKeyword({ "sky" }, StdModule.say, { npcHandler = npcHandler, text = "The {sky} is a somewhat frightening concept to us {gnomes}." })
keywordHandler:addKeyword({ "those below" }, StdModule.say, { npcHandler = npcHandler, text = "Those cowards have never shown their faces in all those years of war." })

npcConfig.shop = {
	{ itemName = "arrow", clientId = 3447, buy = 3 },
	{ itemName = "blue quiver", clientId = 35848, buy = 400 },
	{ itemName = "bolt", clientId = 3446, buy = 4 },
	{ itemName = "bow", clientId = 3350, buy = 400 },
	{ itemName = "crossbow", clientId = 3349, buy = 500 },
	{ itemName = "quiver", clientId = 35562, buy = 400 },
	{ itemName = "red quiver", clientId = 35849, buy = 400 },
	{ itemName = "spear", clientId = 3277, buy = 10 },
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

npcType:register(npcConfig)
