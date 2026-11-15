local internalNpcName = "Snake Eye"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 73,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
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

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "package for rashid") then
		if player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission02) >= 1 and player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission02) < 3 then
			npcHandler:say("So you're the delivery boy? Go ahead, but I warn you, it's quite heavy. You can take it from the box over there.", npc, creature)
			player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission02, 3)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "documents") then
		if player:getStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.Mission04) == 1 then
			player:setStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.Mission04, 2)
			npcHandler:say("Funny thing that everyone thinks we have forgers for fake documents here. But no, we don't. The best forger is old Ahmet in Ankrahmun.", npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
-- Classic dialogue ported from Snake Eye.lua (dialect-residual c1a):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "superstition" }, StdModule.say, { npcHandler = npcHandler, text = "Believe me! There are no {gods}." })
keywordHandler:addKeyword({ "wild warrior" }, StdModule.say, { npcHandler = npcHandler, text = "There are a lot of wild warriors around. They built this {camp}." })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, text = "I've never been there. I don't like the elves anyway." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "{Kazordoon} is alright. Except the dwarfs. I don't like them. But the mountains are a good place. Been there once." })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, text = "We don't need one." })
keywordHandler:addKeyword({ "building" }, StdModule.say, { npcHandler = npcHandler, text = "Go and ask {H.L}. about it." })
keywordHandler:addKeyword({ "stephan" }, StdModule.say, { npcHandler = npcHandler, text = "Never heard of him." })
keywordHandler:addKeyword({ "tavern" }, StdModule.say, { npcHandler = npcHandler, text = "It's a great {tavern}. No closing {time}. No problems with {kings} or other rulers. Best place in {Tibia}." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "I've never been there. Don't know anything about it." })
keywordHandler:addKeyword({ "hidden" }, StdModule.say, { npcHandler = npcHandler, text = "Go and find out yourself. You can tell me if you find something." })
keywordHandler:addKeyword({ "snake" }, StdModule.say, { npcHandler = npcHandler, text = "Well, I had a dispute with a {snake} once. And the {snake} won. Bit my left {eye} out. Therefore, {Snake} {Eye}." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "There's already too much order in {Tibia}. We don't need {kings} or whatever." })
keywordHandler:addKeyword({ "durin" }, StdModule.say, { npcHandler = npcHandler, text = "He's the worst. The so called {god} of the dwarfs. I don't believe it. It's all {crap}." })
keywordHandler:addKeyword({ "steve" }, StdModule.say, { npcHandler = npcHandler, text = "Never heard of him." })
keywordHandler:addKeyword({ "guido" }, StdModule.say, { npcHandler = npcHandler, text = "Never heard of him." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "In the beginning, it was a nice encampment. Now it's an overcrowded, polluted city. I hate it!" })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, text = "That's a place for wealthy toffs!" })
keywordHandler:addKeyword({ "south" }, StdModule.say, { npcHandler = npcHandler, text = "It's abandoned. But I bet that something is {hidden} there!" })
keywordHandler:addKeyword({ "drink" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you beer, wine, and water. Water is for free." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm {Snake} {Eye}." })
keywordHandler:addKeyword({ "boss" }, StdModule.say, { npcHandler = npcHandler, text = "Yeah. I'm the {boss}. So don't bother me." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "We don't need one." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Go and get a watch." })
keywordHandler:addKeyword({ "crap" }, StdModule.say, { npcHandler = npcHandler, text = "{Crap}. {Crap}! {CRAP}! It's all {CRAP}!" })
keywordHandler:addKeyword({ "camp" }, StdModule.say, { npcHandler = npcHandler, text = "Well, the real wild warriors don't live here. They {hide} in the {woods}." })
keywordHandler:addKeyword({ "hide" }, StdModule.say, { npcHandler = npcHandler, text = "Well. I know of a small {camp} to the {south}." })
keywordHandler:addKeyword({ "wood" }, StdModule.say, { npcHandler = npcHandler, text = "It's the best place to live. By the way, there's an old {wild warrior} {building} to the southwest. It might be interesting for you." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Well, I'm the {boss} of this {tavern}." })
keywordHandler:addKeyword({ "eye" }, StdModule.say, { npcHandler = npcHandler, text = "Well, I had a dispute with a {snake} once. And the {snake} won. Bit my left {eye} out. Therefore, {Snake} {Eye}." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, text = "The {Gods} of {Tibia}! What a {crap}! It's all {superstition}!" })
keywordHandler:addKeyword({ "cip" }, StdModule.say, { npcHandler = npcHandler, text = "{Cip} sux!" })
keywordHandler:addKeyword({ "h.l" }, StdModule.say, { npcHandler = npcHandler, text = "He is a {wild warrior}. Nobody knows his real {name}. We just call im {H.L}. You can find him in the small armory shop." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "Do you want to {eat} or {drink}?" })
keywordHandler:addKeyword({ "eat" }, StdModule.say, { npcHandler = npcHandler, text = "Ok, I have fish, meat, and bread. What do you want?" })
keywordHandler:addKeyword({ "key" }, StdModule.say, { npcHandler = npcHandler, text = "Hmmm. A {key}. You should ask {H.L}. about it." })

npcHandler:setMessage(MESSAGE_GREET, "Hi |PLAYERNAME|. Come in and have a {drink}.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Bye")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "brown bread", clientId = 3602, buy = 4 },
	{ itemName = "fish", clientId = 3578, buy = 5 },
	{ itemName = "meat", clientId = 3577, buy = 6 },
	{ itemName = "mug of beer", clientId = 2880, buy = 5, count = 3 },
	{ itemName = "mug of wine", clientId = 2880, buy = 6, count = 2 },
	{ itemName = "vial of beer", clientId = 2874, buy = 5, count = 1, subType = 3 },
	{ itemName = "vial of wine", clientId = 2874, buy = 6, count = 1, subType = 2 },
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
