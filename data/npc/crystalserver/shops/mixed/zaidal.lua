local internalNpcName = "Zaidal"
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
	lookHead = 76,
	lookBody = 44,
	lookLegs = 77,
	lookFeet = 95,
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

-- Classic dialogue ported from Zaidal.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am selling {furniture}, especially bamboo made {furniture}. I also buy elephant tusks to create my famous tusk tables and ivory chairs." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am known as Zaidal." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Sorry, I have no idea." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "Perhaps one day even the {king} will use our {furniture}." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "Well, {Venore} is the centre of commerce." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "One day I might visit {Thais}." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "{Carlin} is very far to the north. I have never been there." })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, text = "An isle with interesting forests. With the right organisation the {furniture} and shipbuilding business could prosper enormously." })
keywordHandler:addKeyword({ "jungle" }, StdModule.say, { npcHandler = npcHandler, text = "You call it a {jungle}, I call it {furniture} in the making." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} tables, chairs and drawers, all handmade with the material that the {jungle} has to {offer}." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} tables, chairs and drawers, all handmade with the material that the {jungle} has to {offer}." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} tables, chairs and drawers, all handmade with the material that the {jungle} has to {offer}." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} tables, chairs and drawers, all handmade with the material that the {jungle} has to {offer}." })
keywordHandler:addKeyword({ "furniture" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} tables, chairs and drawers, all handmade with the material that the {jungle} has to {offer}." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} tables, chairs and drawers, all handmade with the material that the {jungle} has to {offer}." })
keywordHandler:addKeyword({ "special" }, StdModule.say, { npcHandler = npcHandler, text = "My {offers} are permanently extraordinarily cheap." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "The world is a big treasure chest for those who know to turn resources into profit." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "The {dwarves} of {Kazordoon} are experts in mining resources like gems and ore." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "The {dwarves} of {Kazordoon} are experts in mining resources like gems and ore." })
keywordHandler:addKeyword({ "dwarves" }, StdModule.say, { npcHandler = npcHandler, text = "The {dwarves} of {Kazordoon} are experts in mining resources like gems and ore." })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, text = "Those {elves} are a bit complicated when it comes to trees and environmental matters. They must learn that you have to crush an egg to bake a cake." })
keywordHandler:addKeyword({ "darama" }, StdModule.say, { npcHandler = npcHandler, text = "The {jungle} is rich in resources and who knows what profit lies hidden in the desert? Of course not for a carpenter, but there are other resources." })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, text = "People there seem to know little about the world of economy. Perhaps someone might teach them a lesson one day." })
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, text = "I was there only once, but I left it with the certainty that I never want to return there ever again." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "If we could guide his attention in useful directions, he wouldn't be the problem he poses nowadays." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "Even if it would exist, which I doubt, it would be only an extremely expensive weapon and nothing more." })
keywordHandler:addKeyword({ "ape" }, StdModule.say, { npcHandler = npcHandler, text = "They live in the depth of the {jungle}, and their only visits here are annoying raids to steal and plunder." })
keywordHandler:addKeyword({ "lizard" }, StdModule.say, { npcHandler = npcHandler, text = "I did not see much of the lizzards yet." })
keywordHandler:addKeyword({ "dworc" }, StdModule.say, { npcHandler = npcHandler, text = "If we could get rid of them, a whole new area which is rich in bamboo would be ours." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME| and welcome to my {furniture} store.")
npcHandler:setMessage(MESSAGE_FAREWELL, "{Good} bye |PLAYERNAME|.")

npcConfig.shop = {
	{ itemName = "bamboo drawer kit", clientId = 2465, buy = 20 },
	{ itemName = "bamboo table kit", clientId = 2350, buy = 25 },
	{ itemName = "ivory chair kit", clientId = 2422, buy = 25 },
	{ itemName = "stone table kit", clientId = 2347, buy = 30 },
	{ itemName = "trunk chair kit", clientId = 2426, buy = 20 },
	{ itemName = "trunk table kit", clientId = 2352, buy = 20 },
	{ itemName = "tusk", clientId = 3044, sell = 100 },
	{ itemName = "tusk chair kit", clientId = 2418, buy = 25 },
	{ itemName = "tusk table kit", clientId = 2348, buy = 25 },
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
	{ text = "Handmade {furniture} only available in the {jungle}. Don't miss it!" },
}

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "apes" }, StdModule.say, { npcHandler = npcHandler, text = "They live in the depth of the {jungle}, and their only visits here are annoying raids to steal and plunder." })
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} tables, chairs and drawers, all handmade with the material that the {jungle} has to {offer}." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} tables, chairs and drawers, all handmade with the material that the {jungle} has to {offer}." })
keywordHandler:addKeyword({ "dwarfes" }, StdModule.say, { npcHandler = npcHandler, text = "The {dwarves} of {Kazordoon} are experts in mining resources like gems and ore." })
keywordHandler:addKeyword({ "dwarvs" }, StdModule.say, { npcHandler = npcHandler, text = "The {dwarves} of {Kazordoon} are experts in mining resources like gems and ore." })
keywordHandler:addKeyword({ "dworcs" }, StdModule.say, { npcHandler = npcHandler, text = "If we could get rid of them, a whole new area which is rich in bamboo would be ours." })
keywordHandler:addKeyword({ "elfs" }, StdModule.say, { npcHandler = npcHandler, text = "Those {elves} are a bit complicated when it comes to trees and environmental matters. They must learn that you have to crush an egg to bake a cake." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, text = "Those {elves} are a bit complicated when it comes to trees and environmental matters. They must learn that you have to crush an egg to bake a cake." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} tables, chairs and drawers, all handmade with the material that the {jungle} has to {offer}." })
npcType:register(npcConfig)
