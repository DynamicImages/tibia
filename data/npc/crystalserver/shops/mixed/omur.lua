local internalNpcName = "Omur"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 146,
	lookHead = 95,
	lookBody = 0,
	lookLegs = 6,
	lookFeet = 116,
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am called Omur." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} rare {fruits} and vegatables from our lands and distant places." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Don't become a slave of a watch." })
keywordHandler:addKeyword({ "caliph" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ah, {Caliph} {Kazzan}; thrice praised be his {name}. May his life be as long as the beard of the king of all djinns." })
keywordHandler:addKeyword({ "kazzan" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ah, {Caliph} {Kazzan}; thrice praised be his {name}. May his life be as long as the beard of the king of all djinns." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I think I have heard a traveller from the west mention that {name}." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Is that the {name} of a djinn?" })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We import some goods from there in exchange for ours." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The world is nothing but a vain seduction." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I know almost nothing about that town. It must be exotic and entertaining. A place of distractions from the true path." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sometimes the desertwind carries the crys and mourning of the tortured souls from Drefia far into the {desert}." })
keywordHandler:addKeyword({ "rumo" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sometimes the desertwind carries the crys and mourning of the tortured souls from Drefia far into the {desert}." })
keywordHandler:addKeyword({ "desert" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's not called the Devourer for nothing." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can {offer} you {fruits} and {vegetables}." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can {offer} you {fruits} and {vegetables}." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can {offer} you {fruits} and {vegetables}." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can {offer} you {fruits} and {vegetables}." })
keywordHandler:addKeyword({ "fruit" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I have oranges, bananas, grapes, and melons. What do you want?" })
keywordHandler:addKeyword({ "vegetable" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I have carrots, pumpkins and tomatoes. What do you want?" })

npcHandler:setMessage(MESSAGE_GREET, "Welcome at the humble booth of Omur, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "May your soul flourish like dunegrass after a rainfall.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "May your soul flourish like dunegrass after a rainfall.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "banana", clientId = 3587, buy = 3 },
	{ itemName = "carrot", clientId = 3595, buy = 4 },
	{ itemName = "grapes", clientId = 3592, buy = 5 },
	{ itemName = "melon", clientId = 3593, buy = 10 },
	{ itemName = "orange", clientId = 3586, buy = 7 },
	{ itemName = "pumpkin", clientId = 3594, buy = 10 },
	{ itemName = "sample of sand wasp honey", clientId = 8760, buy = 200 },
	{ itemName = "tomato", clientId = 3596, buy = 5 },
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
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can {offer} you {fruits} and {vegetables}." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can {offer} you {fruits} and {vegetables}." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sometimes the desertwind carries the crys and mourning of the tortured souls from Drefia far into the {desert}." })
keywordHandler:addKeyword({ "rumour" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sometimes the desertwind carries the crys and mourning of the tortured souls from Drefia far into the {desert}." })
npcType:register(npcConfig)
