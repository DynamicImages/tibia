local internalNpcName = "Dove"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 136,
	lookHead = 59,
	lookBody = 86,
	lookLegs = 106,
	lookFeet = 115,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "If you need help with letters or parcels, just ask me. I can explain everything." },
	{ text = "Hey, send a letter to your friend now and then. Keep in touch, you know." },
	{ text = "Welcome to the post office!" },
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

	if MsgContains(message, "measurements") then
		if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) >= 1 and player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsDove) ~= 1 then
			npcHandler:say("Oh no! I knew that day would come! I am slightly above the allowed weight and if you can't supply me with some grapes to slim down I will get fired. Do you happen to have some grapes with you? ", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("...", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "grapes") then
		-- Leak/legacy: "grapes" on its own re-asks and arms the same topic.
		if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) >= 1 and player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsDove) ~= 1 then
			npcHandler:say("Do you happen to have some grapes with you?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:removeItem(3592, 1) then
				npcHandler:say("Oh thank you! Thank you so much! So listen ... <whispers her measurements> ", npc, creature)
				player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07, player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) + 1)
				player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsDove, 1)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("Oh, you don't have it.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	end
	return true
end

-- Legacy dialogue (ported from Jiddo 7.7 Dove)
keywordHandler:addKeyword({ "kevin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Mr. {Postner} is one of the most honorable men I know." })
keywordHandler:addKeyword({ "postner" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Mr. {Postner} is one of the most honorable men I know." })
keywordHandler:addKeyword({ "postmasters guild" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "As long as everyone lives up to our standarts our guild will be fine." })
keywordHandler:addKeyword({ "join" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We are always looking able recruits. Just speak to Mr.{Postner} in our {headquarter}." })
keywordHandler:addKeyword({ "headquarter" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Its easy to be found. Its on the road from {Thais} to Kazordoon and Ab'dendriel." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am responsible for this post office. If you have questions about the {mail} system or the {depots}, just ask me." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is {Dove}." })
keywordHandler:addKeyword({ "dove" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yes, like the bird. <giggles>" })
keywordHandler:addKeyword({ "depot" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {depots} are very easy to use. Just step in front of them and you will find your items in them. They are free for all Tibian citizens." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Even the {king} can be reached by the mailsystem." })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Even the {king} can be reached by the mailsystem." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The soldiers get a lot of letters and parcels from {Thais} each week." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Try to contact him by {mail}." })
keywordHandler:addKeyword({ "general" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Try to contact him by {mail}." })
keywordHandler:addKeyword({ "sam" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ham? No thanks, I ate fish already." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "If i find it in an undeliverable parcel, I will contact you." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, there are rumours about the {swampelves} and the {amazons}, as usual." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "All cities are covered by our {mail} system." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "All cities are covered by our {mail} system." })
keywordHandler:addKeyword({ "swampelves" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They live somewhere in the swamp and usually stay out of our city. Only now and then some of them dare to interfere with us." })
keywordHandler:addKeyword({ "amazon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "These women are renegades from {Carlin}, and one of their hidden villages or hideouts might be in the swamp." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Now it's |{TIME}|." })

-- Generic postman dialogue (leak gen-post.ndb), shared by every post office NPC.
local mailNode = keywordHandler:addKeyword({ "mail" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our {mail} system is unique! And everyone can use it. Do you want to know more about it?" })
mailNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The Tibia {Mail} System enables you to send and receive letters and parcels. You can buy them here if you want." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm selling letters and parcels." })

npcHandler:setMessage(MESSAGE_GREET, "Be greeted, noble |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Come back soon, noble |PLAYERNAME|.")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "label", clientId = 3507, buy = 1 },
	{ itemName = "letter", clientId = 3505, buy = 8 },
	{ itemName = "parcel", clientId = 3503, buy = 15 },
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
