local internalNpcName = "Clyde"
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
	lookHead = 116,
	lookBody = 59,
	lookLegs = 47,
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

-- Classic dialogue ported from Clyde.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am your host. I run this tavern." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am Clyde, your host." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Don't worry about the {time}. Take a seat, have a {drink}. {Time} runs differently in Port Hope." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "I wish the {king} would be a bit more concerned about this colony. I am convinced with a few more resources, we could improve Port Hope a lot." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "It's not always easy to deal with those Venoran tradesmen. I must admit they don't show any interest in my area of business. Just between you and me, my friend, sometimes they give me shivers." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "Sadly, {Thais} is far away and you will notice that in many places. You'll find out about this yourself, so lets talk about something else please." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "I know only little about {Carlin} and here nobody cares about it for sure." })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, text = "As I started business here, I was hoping for a second {Edron}. I have not abandoned my hope though. Afer all, this place is called Port Hope, isn't it?" })
keywordHandler:addKeyword({ "jungle" }, StdModule.say, { npcHandler = npcHandler, text = "This forest is not an ordinary forest. It's more like a force of nature, like a river or even a storm." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "I have seen only little of this world. Probably it should be you telling me about the world, and not the other way around." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "If you want to learn something about {Kazordoon} you should talk to our local {dwarves}." })
keywordHandler:addKeyword({ "fwarves" }, StdModule.say, { npcHandler = npcHandler, text = "There was a handful of {dwarves} that came here when the colony was founded. They were looking for treasures and gold as far as I know. After some argument a bunch of them left, they headed into the {jungle} and were never seen again." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "There was a handful of {dwarves} that came here when the colony was founded. They were looking for treasures and gold as far as I know. After some argument a bunch of them left, they headed into the {jungle} and were never seen again." })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, text = "Sadly it is next to nothing that I know about the {elves} and their city." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, text = "Sadly it is next to nothing that I know about the {elves} and their city." })
keywordHandler:addKeyword({ "elf" }, StdModule.say, { npcHandler = npcHandler, text = "Sadly it is next to nothing that I know about the {elves} and their city." })
keywordHandler:addKeyword({ "darama" }, StdModule.say, { npcHandler = npcHandler, text = "It's a continent full of extremes. The {jungle} in the humid east, the desert in the dry west." })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, text = "I was there quite often, using the flying carpet. It's quite different from the other towns I have seen, but surely worth a trip." })
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, text = "If I were you I'd stay as far away from this town as I could. It is ruled by an undead abomination and its inhabitants worship death." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "This incarnation of evil seems to concentrate his efforts on {Thais} and its surroundings, but who knows what comes next into the mind of this madman?" })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "The rumours I overheard did not mention this continent as one of its hiding places." })
keywordHandler:addKeyword({ "ape" }, StdModule.say, { npcHandler = npcHandler, text = "They seem to live in the depth of the {jungle} in ruins that show the markings of the {lizard} folk. I wonder if they now try to conquer our city too." })
keywordHandler:addKeyword({ "lizard" }, StdModule.say, { npcHandler = npcHandler, text = "The {lizards} are hostile to us. They probably see no big difference between us and the {ape} people." })
keywordHandler:addKeyword({ "dworc" }, StdModule.say, { npcHandler = npcHandler, text = "The {dworcs} live in the south in an underground network consisting of caves. They use poisoned weapons and love to build all kind of traps. You don't want to know the fate of those that have been trapped, believe me." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham, or meat as well as several {drinks}." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham, or meat as well as several {drinks}." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham, or meat as well as several {drinks}." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham, or meat as well as several {drinks}." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "Are you looking for {food}? I have bread, cheese, ham, and meat." })
keywordHandler:addKeyword({ "drink" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you beer, wine, lemonade, and water." })

npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Greetings, dear customer. Have a {drink} and some {food}.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, do visit us again.")

npcConfig.shop = {
	{ itemName = "bread", clientId = 3600, buy = 3 },
	{ itemName = "cheese", clientId = 3607, buy = 5 },
	{ itemName = "cookie", clientId = 3598, buy = 2 },
	{ itemName = "egg", clientId = 3606, buy = 2 },
	{ itemName = "ham", clientId = 3582, buy = 8 },
	{ itemName = "meat", clientId = 3577, buy = 5 },
	{ itemName = "mug of beer", clientId = 2880, buy = 2, count = 3 },
	{ itemName = "mug of lemonade", clientId = 2880, buy = 2, count = 12 },
	{ itemName = "mug of water", clientId = 2880, buy = 2, count = 1 },
	{ itemName = "mug of wine", clientId = 2880, buy = 3, count = 2 },
	{ itemName = "tomato", clientId = 3596, buy = 3 },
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
	{ text = "Sit down, have a {drink} and relax!" },
}

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "apes" }, StdModule.say, { npcHandler = npcHandler, text = "They seem to live in the depth of the {jungle} in ruins that show the markings of the {lizard} folk. I wonder if they now try to conquer our city too." })
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham, or meat as well as several {drinks}." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham, or meat as well as several {drinks}." })
keywordHandler:addKeyword({ "dwarfs" }, StdModule.say, { npcHandler = npcHandler, text = "There was a handful of {dwarves} that came here when the colony was founded. They were looking for treasures and gold as far as I know. After some argument a bunch of them left, they headed into the {jungle} and were never seen again." })
keywordHandler:addKeyword({ "dwarves" }, StdModule.say, { npcHandler = npcHandler, text = "There was a handful of {dwarves} that came here when the colony was founded. They were looking for treasures and gold as far as I know. After some argument a bunch of them left, they headed into the {jungle} and were never seen again." })
keywordHandler:addKeyword({ "dworcs" }, StdModule.say, { npcHandler = npcHandler, text = "The {dworcs} live in the south in an underground network consisting of caves. They use poisoned weapons and love to build all kind of traps. You don't want to know the fate of those that have been trapped, believe me." })
keywordHandler:addKeyword({ "elfs" }, StdModule.say, { npcHandler = npcHandler, text = "Sadly it is next to nothing that I know about the {elves} and their city." })
npcType:register(npcConfig)
