local internalNpcName = "Brasith"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 159,
	lookHead = 41,
	lookBody = 94,
	lookLegs = 97,
	lookFeet = 76,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "You may buy all the things we grow or gather at this place." })
keywordHandler:addKeyword({ "crunor" }, StdModule.say, { npcHandler = npcHandler, text = "We abandoned the gods a long {time} ago. A short {time} after they abandoned us." })
keywordHandler:addKeyword({ "teshial" }, StdModule.say, { npcHandler = npcHandler, text = "They are lost, and if they still exist they are alone in the cold and the darkness." })
keywordHandler:addKeyword({ "kuridai" }, StdModule.say, { npcHandler = npcHandler, text = "The {Kuridai} left the true path and can't see their error. Their way of living may have been suitable in the past, but if they don't come back to us, their path will lead into darkness." })
keywordHandler:addKeyword({ "deraisim" }, StdModule.say, { npcHandler = npcHandler, text = "We have still much to learn but we are on the correct path at least." })
keywordHandler:addKeyword({ "cenath" }, StdModule.say, { npcHandler = npcHandler, text = "The {Cenath} forgot as many as they learned. I doubt they find the wisdom they are looking for without the things they neglected in their pursuit of knowledge." })
keywordHandler:addKeyword({ "troll" }, StdModule.say, { npcHandler = npcHandler, text = "I don't claim to understand this creatures but sometimes they are more close to the roots than we are." })
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, text = "They are so many, so planless, so divided. They choose a path I do not want for my own race." })
keywordHandler:addKeyword({ "plants" }, StdModule.say, { npcHandler = npcHandler, text = "Life takes many forms. {Plants} are a very basic form of life. Its simplicity makes them close to the core of nature." })
keywordHandler:addKeyword({ "tree" }, StdModule.say, { npcHandler = npcHandler, text = "Life takes many forms. {Plants} are a very basic form of life. Its simplicity makes them close to the core of nature." })


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} corncobs, cherries, grapes, melons, pumpkins, bananas, strawberries, and carrots." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} corncobs, cherries, grapes, melons, pumpkins, bananas, strawberries, and carrots." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} corncobs, cherries, grapes, melons, pumpkins, bananas, strawberries, and carrots." })
npcHandler:setMessage(MESSAGE_GREET, "Ashari, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Asha Thrazi.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Asha Thrazi.")
-- Classic dialogue ported from Brasith.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am Brasith Seedsinger." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Sorry, I can't help you." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "The {humans} of {Carlin} at least try to live in harmony with nature." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "I heared only terrible storys about that city." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "Their traders seem suspiciously freindly. I don't trust them." })
keywordHandler:addKeyword({ "roderick" }, StdModule.say, { npcHandler = npcHandler, text = "His house is an impurity in our city in unity with nature." })
keywordHandler:addKeyword({ "olrik" }, StdModule.say, { npcHandler = npcHandler, text = "This poor {humans} seems to think he might become one of us by spendig {time} with us." })
keywordHandler:addKeyword({ "elf" }, StdModule.say, { npcHandler = npcHandler, text = "Our race lacks unity, which is a very sad thing. And the differences we have will grow and grow until eventually there is no race left." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, text = "Our race lacks unity, which is a very sad thing. And the differences we have will grow and grow until eventually there is no race left." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "They work the earth and claim knowledge about it, but they know only about minerals, not about the life it stands for." })
keywordHandler:addKeyword({ "abdaisim" }, StdModule.say, { npcHandler = npcHandler, text = "The {Abdaisim} are true to the ways of our race, maybe even more close than we. But by abandoning the other {elves} they harm themselves more than they know." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "He thinks that he is incredibly powerful, but his is only the mindless power of destruction." })
keywordHandler:addKeyword({ "plant" }, StdModule.say, { npcHandler = npcHandler, text = "Life takes many forms. {Plants} are a very basic form of life. Its simplicity makes them close to the core of nature." })
keywordHandler:addKeyword({ "forest" }, StdModule.say, { npcHandler = npcHandler, text = "The beauty of a {forest} is something easy to be missed by the unobservant." })
keywordHandler:addKeyword({ "field" }, StdModule.say, { npcHandler = npcHandler, text = "With the growth of a community comes the need to 'use' nature rather then to 'flow' with nature. This is sad but necessary." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} corncobs, cherries, grapes, melons, pumpkins, bananas, strawberries, and carrots." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} corncobs, cherries, grapes, melons, pumpkins, bananas, strawberries, and carrots." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} corncobs, cherries, grapes, melons, pumpkins, bananas, strawberries, and carrots." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} corncobs, cherries, grapes, melons, pumpkins, bananas, strawberries, and carrots." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} corncobs, cherries, grapes, melons, pumpkins, bananas, strawberries, and carrots." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "banana", clientId = 3587, buy = 2 },
	{ itemName = "bottle of bug milk", clientId = 8758, buy = 200 },
	{ itemName = "bottle of milk", clientId = 2875, buy = 15, count = 9 },
	{ itemName = "broccoli", clientId = 11461, buy = 3 },
	{ itemName = "bulb of garlic", clientId = 8197, buy = 4 },
	{ itemName = "carrot", clientId = 3595, buy = 3 },
	{ itemName = "cauliflower", clientId = 11462, buy = 4 },
	{ itemName = "cherry", clientId = 3590, buy = 1 },
	{ itemName = "corncob", clientId = 3597, buy = 3 },
	{ itemName = "grapes", clientId = 3592, buy = 3 },
	{ itemName = "juice squeezer", clientId = 5865, buy = 100 },
	{ itemName = "melon", clientId = 3593, buy = 8 },
	{ itemName = "potato", clientId = 8010, buy = 4 },
	{ itemName = "pumpkin", clientId = 3594, buy = 10 },
	{ itemName = "strawberry", clientId = 3591, buy = 1 },
	{ itemName = "vial of milk", clientId = 2874, buy = 15, count = 1, subType = 9 },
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
