local internalNpcName = "Karl"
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
	lookHead = 58,
	lookBody = 49,
	lookLegs = 70,
	lookFeet = 115,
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

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "barrel") then
		if player:getStorageValue(Storage.Quest.U8_1.SecretService.AVINMission03) == 2 then
			npcHandler:say("Do you bring me a barrel of beer??", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "whisper beer") then
		npcHandler:say("Do you want to {buy} a bottle of our finest whisper beer for 80 gold?", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:removeItem(404, 1) then
				player:setStorageValue(Storage.Quest.U8_1.SecretService.AVINMission03, 3)
				npcHandler:say("Three cheers for the noble |PLAYERNAME|.", npc, creature)
			else
				npcHandler:say("You don't have any barrel of beer!", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 2 then
			if player:removeMoneyBank(80) then
				npcHandler:say("Here. Don't take it into the city though.", npc, creature)
				player:addItem(6106, 1)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("You don't have enough money.", npc, creature)
			end
		end
	end
	return true
end


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you beer. For wine and realy {hard stuff} we have to wait for {Todd}." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you beer. For wine and realy {hard stuff} we have to wait for {Todd}." })
keywordHandler:addKeyword({ "hard stuff" }, StdModule.say, { npcHandler = npcHandler, text = "{Todd} took all the money we could gather to {buy} us the best {stuff} on the whole continent." })
keywordHandler:addKeyword({ "laws" }, StdModule.say, { npcHandler = npcHandler, text = "Those crazy women forbid us {alcohol} in the city! Imagine that!" })
keywordHandler:addKeyword({ "needs" }, StdModule.say, { npcHandler = npcHandler, text = "Those crazy women forbid us {alcohol} in the city! Imagine that!" })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "Some travelers from Edron told about a great treasure guarded by cruel demons in the dungeons there." })
keywordHandler:addKeyword({ "offers" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you beer. For wine and realy {hard stuff} we have to wait for {Todd}." })
keywordHandler:addKeyword({ "rumors" }, StdModule.say, { npcHandler = npcHandler, text = "Some travelers from Edron told about a great treasure guarded by cruel demons in the dungeons there." })
npcHandler:setMessage(MESSAGE_WALKAWAY, "Please come back, but don't tell others.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Please come back, but don't tell others.")
npcHandler:setMessage(MESSAGE_GREET, "Pshhhht! Not that loud ... but welcome.")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
-- Classic dialogue ported from Karl.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the responsible for our ... uhm ... {resistance}." })
keywordHandler:addKeyword({ "saloon" }, StdModule.say, { npcHandler = npcHandler, text = "I am the responsible for our ... uhm ... {resistance}." })
keywordHandler:addKeyword({ "resistance" }, StdModule.say, { npcHandler = npcHandler, text = "We fight the {opression} of the males and male {needs} by the women. This is our secret {headquarters}." })
keywordHandler:addKeyword({ "headquarters" }, StdModule.say, { npcHandler = npcHandler, text = "Well its more a hidden {tavern}, so to say." })
keywordHandler:addKeyword({ "tavern" }, StdModule.say, { npcHandler = npcHandler, text = "Our {offers} are limited but here a man can {buy} what a man {needs}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I won't tell you my {name}." })
keywordHandler:addKeyword({ "karl" }, StdModule.say, { npcHandler = npcHandler, text = "Who told you that???" })
keywordHandler:addKeyword({ "queen" }, StdModule.say, { npcHandler = npcHandler, text = "Well, shes not that bad ... but some of her {laws} are." })
keywordHandler:addKeyword({ "eloise" }, StdModule.say, { npcHandler = npcHandler, text = "Well, shes not that bad ... but some of her {laws} are." })
keywordHandler:addKeyword({ "law" }, StdModule.say, { npcHandler = npcHandler, text = "Those crazy women forbid us {alcohol} in the city! Imagine that!" })
keywordHandler:addKeyword({ "need" }, StdModule.say, { npcHandler = npcHandler, text = "Those crazy women forbid us {alcohol} in the city! Imagine that!" })
keywordHandler:addKeyword({ "opression" }, StdModule.say, { npcHandler = npcHandler, text = "Those crazy women forbid us {alcohol} in the city! Imagine that!" })
keywordHandler:addKeyword({ "alcohol" }, StdModule.say, { npcHandler = npcHandler, text = "Those crazy women forbid us {alcohol} in the city! Imagine that!" })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = "They are the tools of {opression}. Hunting down every {alcohol} {smuggler} they can get." })
keywordHandler:addKeyword({ "smuggler" }, StdModule.say, { npcHandler = npcHandler, text = "We collected money and hired one of the best {smuggler} in the whole land. His {name} is {Todd}." })
keywordHandler:addKeyword({ "todd" }, StdModule.say, { npcHandler = npcHandler, text = "A true fighter for malehood. He will bring us all the {hard stuff} from Thais and even contact the {king} there to support us." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "I'm sure if the {king} learns about our tragedy, he will support us with {alcohol}." })
keywordHandler:addKeyword({ "stuff" }, StdModule.say, { npcHandler = npcHandler, text = "{Todd} took all the money we could gather to {buy} us the best {stuff} on the whole continent." })
keywordHandler:addKeyword({ "hugo" }, StdModule.say, { npcHandler = npcHandler, text = "I think {Todd} mentioned a {Hugo} once." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, text = "Some travelers from Edron told about a great treasure guarded by cruel demons in the dungeons there." })
keywordHandler:addKeyword({ "rumo" }, StdModule.say, { npcHandler = npcHandler, text = "Some travelers from Edron told about a great treasure guarded by cruel demons in the dungeons there." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you beer. For wine and realy {hard stuff} we have to wait for {Todd}." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you beer. For wine and realy {hard stuff} we have to wait for {Todd}." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you beer. For wine and realy {hard stuff} we have to wait for {Todd}." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you beer. For wine and realy {hard stuff} we have to wait for {Todd}." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "mug of beer", clientId = 2880, buy = 20, count = 3 },
	{ itemName = "vial of beer", clientId = 2874, buy = 20, count = 1, subType = 3 },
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
