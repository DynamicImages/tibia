local internalNpcName = "Fayla"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 140,
	lookHead = 78,
	lookBody = 117,
	lookLegs = 113,
	lookFeet = 2,
	lookAddons = 1,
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
npcHandler:setMessage(MESSAGE_GREET, "Welcome, dear! Can I help you? Are you looking for an {instrument}?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.")
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am Madame {Fayla} Thibault. Call me {Fay}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "During office hours, I {sell} {instruments}. In the evenings and by appointment, I {teach} how to sing and to play an {instrument}." })
keywordHandler:addKeyword({ "trade" }, StdModule.say, { npcHandler = npcHandler, text = "Of course, just take a look at my {instruments}." })
keywordHandler:addKeyword({ "fay" }, StdModule.say, { npcHandler = npcHandler, text = "<smiles> Yes, dear? Do you want to {buy} something?" })
keywordHandler:addKeyword({ "fayla" }, StdModule.say, { npcHandler = npcHandler, text = "<smiles> Yes, dear? Do you want to {buy} something?" })
keywordHandler:addKeyword({ "singer" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Ah, so you heard of me? Well, a lot of time has passed since then, my dear. Glorious days, but it doesn't do to repine, does it? Of course it doesn't. <smiles> ...",
		"Now, how about a nice little {instrument} for your home? Just ask me for a {trade} and I'll set you right up.",
	},
})
keywordHandler:addKeyword({ "teach" }, StdModule.say, { npcHandler = npcHandler, text = "At the moment, I am fully booked, my dear. However, why not come to one of my soirées when you have the time? I'll let you know when the next one will be." })
keywordHandler:addKeyword({ "lesson" }, StdModule.say, { npcHandler = npcHandler, text = "Not everyone here can afford his or her own {instrument}, and I enjoy {music}. So I made it my duty to {teach} all who strive to sing and play. After all, {music} is there to be shared." })
keywordHandler:addKeyword({ "opera" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Ah, so you heard of me? Well, a lot of time has passed since then, my dear. Glorious days, but it doesn't do to repine, does it? Of course it doesn't. <smiles> ...",
		"Now, how about a nice little {instrument} for your home? Just ask me for a {trade} and I'll set you right up.",
	},
})
keywordHandler:addKeyword({ "wooden" }, StdModule.say, { npcHandler = npcHandler, text = "That was a gift from a very mighty and noble friend. Ah, I could never part with it!" })
keywordHandler:addKeyword({ "flute" }, StdModule.say, { npcHandler = npcHandler, text = "That was a gift from a very mighty and noble friend. Ah, I could never part with it!" })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} only the finest {instruments}, if you are interested in a {trade}." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} only the finest {instruments}, if you are interested in a {trade}." })
keywordHandler:addKeyword({ "instrument" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} only the finest {instruments}, if you are interested in a {trade}." })
keywordHandler:addKeyword({ "music" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} only the finest {instruments}, if you are interested in a {trade}." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, text = "This is an ...interesting {city}, as I am sure you have already noticed. I believe you know {glooth}?" })
keywordHandler:addKeyword({ "rathleton" }, StdModule.say, { npcHandler = npcHandler, text = "This is an ...interesting {city}, as I am sure you have already noticed. I believe you know {glooth}?" })
keywordHandler:addKeyword({ "glooth" }, StdModule.say, { npcHandler = npcHandler, text = "A strange substance that pervades every aspect of {city} life. Scientists study it, engineers construct with it... in short, it is used for many purposes." })
keywordHandler:addKeyword({ "airtight cloth" }, StdModule.say, { npcHandler = npcHandler, text = "The princible sounds good... but is it sound? <smiles> Ah, have I confused you? Sorry, my dear." })
keywordHandler:addKeyword({ "christine" }, StdModule.say, { npcHandler = npcHandler, text = "My litle proégée. She's got a lovely voice. You should visit one of our little soirées, you know. <smiles at you>" })

npcConfig.shop = {
	{ itemName = "drum", clientId = 14253, buy = 140 },
	{ itemName = "harp kit", clientId = 2963, buy = 50 },
	{ itemName = "lute", clientId = 2950, buy = 195 },
	{ itemName = "lyre", clientId = 2949, buy = 120 },
	{ itemName = "piano kit", clientId = 2959, buy = 200 },
	{ itemName = "simple fanfare", clientId = 2954, buy = 150 },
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
