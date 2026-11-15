local internalNpcName = "Gnomincia"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 507,
	lookHead = 79,
	lookBody = 94,
	lookLegs = 94,
	lookFeet = 52,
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
npcHandler:setMessage(MESSAGE_GREET, "A gnomish day to you my friend! What can I {do} for you?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye and take care my friend. Don't forget the world is a dangerous and crazy place.")
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm Gnomincia." })
keywordHandler:addKeyword({ "do" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"I am the right hand of {Gnomeral} so to speak and have an eye on things here. I also {sell} teleport {crystals} just in case you might be running low on stock. ...",
		"Of course that leaves a {gnome} with little {spare time}.",
	},
})
keywordHandler:addKeyword({ "job" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"I am the right hand of {Gnomeral} so to speak and have an eye on things here. I also {sell} teleport {crystals} just in case you might be running low on stock. ...",
		"Of course that leaves a {gnome} with little {spare time}.",
	},
})
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "Have a look." })
keywordHandler:addKeyword({ "spare time" }, StdModule.say, { npcHandler = npcHandler, text = "In my {spare time} I like {mushroom} gardening and playing resonating {crystal} hero with my friends." })
keywordHandler:addKeyword({ "gnomeral" }, StdModule.say, { npcHandler = npcHandler, text = "He is the one who assigns missions to our {Bigfoot} members. You will find him roughly in the north west of the base. I'll mark him on your map." })
keywordHandler:addKeyword({ "bigfoot" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Ah, well that's a funny story ... somehow. When we planned to invite foreigners to join our ranks we did all what was gnomish possible to ensure their success. ...",
		"So we gathered supplies and equipment in advance. You might understand our surprise when we learned that our volunteers had ... well quite unexpected proportions and a completely ungnomish size!!! ...",
		"We could reuse the uniforms, though the new ones looked quite like patchwork in the end. Probably since they were patchwork! ...",
		"We could {do} absolutely nothing about the gnomish army boots that we had supplied though. You know, gnomish army boots are quite famous, well among us {gnomes} at least. ...",
		"However we could not reuse them in any way or resupply so many of them in time. So we dropped the idea entirely. ...",
		"But the word spread and soon our new recruits were known as the {bigfoot}. I know, I know, technically it should probably be bigfeet, but as an old gnomish saying goes: 'Take this, grammar!'",
	},
})
keywordHandler:addKeyword({ "gnome" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"{Gnomes} were secretive for the most part of their existence. Hidden deep beneath the surface we survived the countless wars and catastrophes that ravaged the world. We fought our own valiant battles though. ...",
		"More than once gnomish society has been driven to the brink of extinction. {Gnomes} have fought countless battles against the beasts of the depths of the earth and races like the bone lords. ...",
		"Secrecy, unity and ingenuity have always been the best allies of us {gnomes}!",
	},
})
keywordHandler:addKeyword({ "crystal" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"{Crystals} and their inherent magic are the source of gnomish power. By mastering the mysteries of the {crystal} the gnomish society has been able to defend itself. ...",
		"We utilize {crystals}, their light breaking capabilities and their resonances for a variety of purposes. ...",
		"The gnomish transport system for instance is based upon {crystals} that are brought to the exactly same resonance and then charged with light to supply the energy needed for the transport.",
	},
})
keywordHandler:addKeyword({ "mushroom" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"It would take days for a {gnome} to make you even a bit accustomed to the wonderful world of fungi and {mushrooms}. There are thousands of species with hundreds of abilities and traits. ...",
		"Many of them need quite different habitats and treatment. The gnomish civilisation depends heavily on {mushrooms} as raw materials as well as sustenance.",
	},
})

npcConfig.shop = {
	{ itemName = "teleport crystal", clientId = 16167, buy = 150 },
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
