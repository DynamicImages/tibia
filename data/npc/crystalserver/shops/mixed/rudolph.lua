local internalNpcName = "Rudolph"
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
	lookHead = 41,
	lookBody = 29,
	lookLegs = 78,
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


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, I have wonderful {clothes} and {shoes}." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, I have wonderful {clothes} and {shoes}." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, I have wonderful {clothes} and {shoes}." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, we tailors learn much, but don't talk about it. It's the tailors' code of honor, you know." })
keywordHandler:addKeyword({ "rumors" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, we tailors learn much, but don't talk about it. It's the tailors' code of honor, you know." })
npcHandler:setMessage(MESSAGE_GREET, "Oh, a customer. Hello |PLAYERNAME|. If you'd like to see my wonderful self-tailored {clothes}, ask me for a {trade}.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Oh, {good} bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Oh, {good} bye.")
npcHandler:setMessage(MESSAGE_SENDTRADE, "Of course, just browse through my wares.")

-- Classic dialogue ported from Rudolph.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm Rudolph, you know." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, I am a tailor, can't you see?" })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, the {king}. What a well dressed man he is." })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, the {king}. What a well dressed man he is." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, such handsome guys and such ugly uniforms." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, dear." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, that thing must be dangerous. One could hurt himself quite badly with it I guess." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, what a lovely city it was once." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, there is not much sense for fashion in this world." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, these women ... oh, go away." })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, what a lovely city it is." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, we tailors learn much, but don't talk about it. It's the tailors' code of honor, you know." })
keywordHandler:addKeyword({ "rumo" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, we tailors learn much, but don't talk about it. It's the tailors' code of honor, you know." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, I have wonderful {clothes} and {shoes}." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, I have wonderful {clothes} and {shoes}." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, I have wonderful {clothes} and {shoes}." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, I have wonderful {clothes} and {shoes}." })
keywordHandler:addKeyword({ "clothes" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, I have wonderful jackets, capes, tunics, leather legs, and scarfs." })
keywordHandler:addKeyword({ "shoes" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, I have wonderful leather boots and sandals." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, now it's |{TIME}|." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "belted cape", clientId = 8044, buy = 1300, sell = 500 },
	{ itemName = "cape", clientId = 3565, buy = 9 },
	{ itemName = "green tunic", clientId = 3563, buy = 25 },
	{ itemName = "jacket", clientId = 3561, buy = 12 },
	{ itemName = "leather boots", clientId = 3552, buy = 2 },
	{ itemName = "leather legs", clientId = 3559, buy = 10 },
	{ itemName = "rangers cloak", clientId = 3571, buy = 550 },
	{ itemName = "sandals", clientId = 3551, buy = 2 },
	{ itemName = "scarf", clientId = 3572, buy = 15 },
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
