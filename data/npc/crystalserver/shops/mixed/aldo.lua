local internalNpcName = "Aldo"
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
	lookHead = 40,
	lookBody = 37,
	lookLegs = 116,
	lookFeet = 95,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.shop = {
	{ itemName = "brass helmet", clientId = 3354, buy = 120, sell = 30 },
	{ itemName = "brass legs", clientId = 3372, buy = 195, sell = 49 },
	{ itemName = "chain helmet", clientId = 3352, buy = 52, sell = 17 },
	{ itemName = "chain legs", clientId = 3558, buy = 80, sell = 25 },
	{ itemName = "iron helmet", clientId = 3353, buy = 390, sell = 150 },
	{ itemName = "leather boots", clientId = 3552, buy = 10, sell = 2 },
	{ itemName = "leather helmet", clientId = 3355, buy = 12, sell = 4 },
	{ itemName = "leather legs", clientId = 3559, buy = 10, sell = 9 },
	{ itemName = "legion helmet", clientId = 3374, sell = 22 },
	{ itemName = "plate legs", clientId = 3557, sell = 115 },
	{ itemName = "sandals", clientId = 3551, buy = 2 },
	{ itemName = "small axe", clientId = 3462, sell = 5 },
	{ itemName = "soldier helmet", clientId = 3375, buy = 110, sell = 16 },
	{ itemName = "steel helmet", clientId = 3351, buy = 580, sell = 293 },
	{ itemName = "studded helmet", clientId = 3376, buy = 63, sell = 20 },
	{ itemName = "studded legs", clientId = 3362, buy = 50, sell = 15 },
	{ itemName = "viking helmet", clientId = 3367, buy = 265, sell = 66 },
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

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if table.contains({ "soft boots", "repair", "soft", "boots" }, message) then
		npcHandler:say("Do you want to repair your worn soft boots for 10000 gold coins?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:setTopic(playerId, 0)
		if player:getItemCount(6530) == 0 then
			npcHandler:say("Sorry, you don't have the item.", npc, creature)
			return true
		end

		if not player:removeMoneyBank(10000) then
			npcHandler:say("Sorry, you don't have enough gold.", npc, creature)
			return true
		end

		player:removeItem(6530, 1)
		player:addItem(6529, 1)
		npcHandler:say("Here you are.", npc, creature)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:setTopic(playerId, 0)
		npcHandler:say("Ok then.", npc, creature)
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
-- Classic dialogue ported from Aldo.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm Aldo. No one calls me 'lucky Aldo' though, guess why!" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am a salesman, I {sell} {headgear} ... uhm ... oh well, and {shoes}." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Is it {time} for lunch already? Hey, stop making fun of me!" })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "One day I will {sell} the {king} a pair of {shoes} made by me and will get out of that stinky hole I live in and my family will never find me. HE, HE!" })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, text = "One day I will {sell} the {king} a pair of {shoes} made by me and will get out of that stinky hole I live in and my family will never find me. HE, HE!" })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = "So many feet ... so many ... a nightmare!" })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "Can't be worse than my {wife}." })
keywordHandler:addKeyword({ "wife" }, StdModule.say, { npcHandler = npcHandler, text = "Leave me alone with her while I am working at least. My only pleasure around here!" })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "I have other stuff to worry about, like paying my {bills}." })
keywordHandler:addKeyword({ "bill" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, I have to pay o lot of {bills}, and some georges, and a john, and several steves." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "I will never in my life make it there." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "I doubt I will ever see much of it. It's like i am cursed to haunt this site here for the rest of my life." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "A city ruled by women!? Could anything be worse?" })
keywordHandler:addKeyword({ "amazon" }, StdModule.say, { npcHandler = npcHandler, text = "I heard that chicks wear some revealing pieces of armor!" })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, text = "Hey, I am a man. Look for some women to share gossip." })
keywordHandler:addKeyword({ "rumor" }, StdModule.say, { npcHandler = npcHandler, text = "Hey, I am a man. Look for some women to share gossip." })
keywordHandler:addKeyword({ "rumour" }, StdModule.say, { npcHandler = npcHandler, text = "Hey, I am a man. Look for some women to share gossip." })
keywordHandler:addKeyword({ "hugo" }, StdModule.say, { npcHandler = npcHandler, text = "My boss, an evil slaver of {good} people like me." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I am damned to {sell} {headgear}, {trousers}, and {shoes} for the rest of my life." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, text = "I am damned to {sell} {headgear}, {trousers}, and {shoes} for the rest of my life." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I am damned to {sell} {headgear}, {trousers}, and {shoes} for the rest of my life." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I am damned to {sell} {headgear}, {trousers}, and {shoes} for the rest of my life." })
keywordHandler:addKeyword({ "headgear" }, StdModule.say, { npcHandler = npcHandler, text = "We have leather helmets and studded helmets." })
keywordHandler:addKeyword({ "shoes" }, StdModule.say, { npcHandler = npcHandler, text = "<sigh> We {sell} leather boots and sandals." })
keywordHandler:addKeyword({ "trouser" }, StdModule.say, { npcHandler = npcHandler, text = "We {offer} leather legs and studded legs." })

npcHandler:setMessage(MESSAGE_WALKAWAY, "Yeah, get lost.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Just great, another ... 'customer'. Hello, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "That's music in my ears.")


npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Grmbl." },
}

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I am damned to {sell} {headgear}, {trousers}, and {shoes} for the rest of my life." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I am damned to {sell} {headgear}, {trousers}, and {shoes} for the rest of my life." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "I am damned to {sell} {headgear}, {trousers}, and {shoes} for the rest of my life." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "Hey, I am a man. Look for some women to share gossip." })
npcType:register(npcConfig)
