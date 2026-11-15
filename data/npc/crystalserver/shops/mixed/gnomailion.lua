local internalNpcName = "Gnomailion"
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
	lookHead = 94,
	lookBody = 88,
	lookLegs = 88,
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

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Hello and welcome to the gnomish post station, |PLAYERNAME|. If you're {here} for a {trade} just ask me. I can also explain the mail system.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Bye, bye, |PLAYERNAME|.")
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "This is the gnomish post station. If you have questions about the mail system or the depots, just ask me." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Gnomailion." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I sell parcels and letters. Ask me for a {trade} if you're interested. I can also explain how the mail system works." })
keywordHandler:addKeyword({ "here" }, StdModule.say, { npcHandler = npcHandler, text = "Well, you can always ask me for help if you need information." })
keywordHandler:addKeyword({ "crystal" }, StdModule.say, { npcHandler = npcHandler, text = "Ah you are amazed by our {crystals}, aren't you? Well, you have only seen a tiny fraction of what they are able to do." })
keywordHandler:addKeyword({ "mushroom" }, StdModule.say, { npcHandler = npcHandler, text = "In the last century {mushrooms} have become more and more important for producing raw materials and tools and less important for sustenance." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "{Dwarfs} have been our allies for quite a while now." })
keywordHandler:addKeyword({ "gnomes" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"We {gnomes} are masters of growing and working {crystals} and we also mastered the raising of a variety of {mushrooms} for different purposes.",
		"I admit they can be a bit irritating sometimes. Then again, aren't we all now and then? The {gnomes} have fought an isolated war for centuries all on their own. I can't blame them for having some problems with outsiders.",
	},
})
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "We have established a teleport outpost somewhere near the city, although not many {gnomes} use it at the moment to visit this strange city." })
keywordHandler:addKeyword({ "sky" }, StdModule.say, { npcHandler = npcHandler, text = "The {sky} is a somewhat frightening concept to us {gnomes}." })
keywordHandler:addKeyword({ "those below" }, StdModule.say, { npcHandler = npcHandler, text = "The more we learn about them, the more it becomes clear how little we know." })

npcConfig.shop = {
	{ itemName = "label", clientId = 3507, buy = 1 },
	{ itemName = "letter", clientId = 3505, buy = 8 },
	{ itemName = "parcel", clientId = 3503, buy = 15 },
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
