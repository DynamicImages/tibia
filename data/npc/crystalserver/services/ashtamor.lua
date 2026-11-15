local internalNpcName = "Ashtamor"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 130,
	lookHead = 19,
	lookBody = 114,
	lookLegs = 76,
	lookFeet = 114,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "The passage to the afterlife is filled with obstacles, but I can help you with my wares." },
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
-- Crematory keeper restored from data/npc/scripts/Ashtamor.lua +
-- Ashtamor.xml (the shadowed classic): the crystal file was a shell
-- with a voice line but no shop and no keywords, so his wares were
-- unbuyable. Item ids are this datapack's (vase 2876, amphora 2893 --
-- the same ids/prices the crystal furniture shops use).

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "death" }, StdModule.say, { npcHandler = npcHandler, text = "What else does it mean than the loss of your weak physical shell? And isn't the true power in the universe rather mental than physical?" })
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I am offering vases and amphoras, the perfect vessel for dusty remains of whatever sort." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I am offering vases and amphoras, the perfect vessel for dusty remains of whatever sort." })
keywordHandler:addKeyword({ "thank you" }, StdModule.say, { npcHandler = npcHandler, text = "'{Thank you}' ... Words I rarely here these days. Tell me when I might be of service again, |PLAYERNAME|." })
keywordHandler:addKeyword({ "thanks" }, StdModule.say, { npcHandler = npcHandler, text = "'{Thank you}' ... Words I rarely here these days. Tell me when I might be of service again, |PLAYERNAME|." })
npcHandler:setMessage(MESSAGE_GREET, "Welcome, |PLAYERNAME|, wanderer between the worlds.")
npcHandler:setMessage(MESSAGE_FAREWELL, "See you again, |PLAYERNAME| ... sooner or later, more or less alive.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "See you again ... sooner or later, more or less alive.")
npcHandler:setMessage(MESSAGE_SENDTRADE, "Yes, it's a wise idea not to leave the choice of your future vessel to chance. Have a look.")

keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I consider myself as a guide, a guardian over the {souls} who transcend the border to another world." })
keywordHandler:addKeyword({ "crematory" }, StdModule.say, { npcHandler = npcHandler, text = "Such an ugly word for this wonderful place. It is a door, a portal to a better world than this one is." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "What is a {name} worth in your eyes? And more important: Does the choice of your {name} decide your further fate? Perhaps we will never know." })
keywordHandler:addKeyword({ "fire" }, StdModule.say, { npcHandler = npcHandler, text = "The purging force of the {fire} ... after having been purified, the freed {souls} will depart with the smoke." })
keywordHandler:addKeyword({ "soul" }, StdModule.say, { npcHandler = npcHandler, text = "The essence of life. Source of your very self. While the {body} is in space and {time}, the {soul} exists in {time} only." })
keywordHandler:addKeyword({ "body" }, StdModule.say, { npcHandler = npcHandler, text = "Is the mind an emination of {body}, or the {body} an invention by the mind?" })
keywordHandler:addKeyword({ "dea" }, StdModule.say, { npcHandler = npcHandler, text = "What else does it mean than the loss of your weak physical shell? And isn't the true power in the universe rather mental than physical?" })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "You come to this world naked, and leave it this way, so there's no need to hold back your money, especially not in a place like {Venore}." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "{Kings}, queens ... I've seen them come and go. Everything fades, even the glory and wealth of the richest." })
keywordHandler:addKeyword({ "monster" }, StdModule.say, { npcHandler = npcHandler, text = "Oh yes, {monsters} can grant you a passage to the afterlife also, but it's not a comfortable trip. <chuckles>" })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I am offering vases and amphoras, the perfect vessel for dusty remains of whatever sort." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I am offering vases and amphoras, the perfect vessel for dusty remains of whatever sort." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I am offering vases and amphoras, the perfect vessel for dusty remains of whatever sort." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I am offering vases and amphoras, the perfect vessel for dusty remains of whatever sort." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "It's |{TIME}| now, but the true question is: How much {time} is left?" })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "vase", clientId = 2876, buy = 3 },
	{ itemName = "amphora", clientId = 2893, buy = 4 },
}

npcType.onBuyItem = function(npc, player, itemId, subType, amount, ignore, inBackpacks, totalCost)
	npc:sellItem(player, itemId, amount, subType, 0, ignore, inBackpacks)
end

npcType.onSellItem = function(npc, player, itemId, subtype, amount, ignore, name, totalCost)
	player:sendTextMessage(MESSAGE_INFO_DESCR, string.format("Sold %ix %s for %i gold.", amount, name, totalCost))
end

npcType.onCheckItem = function(npc, player, clientId, subType) end

-- npcType registering the npcConfig table
npcType:register(npcConfig)
