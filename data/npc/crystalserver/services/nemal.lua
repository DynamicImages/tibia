local internalNpcName = "Nemal"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 129,
	lookHead = 38,
	lookBody = 116,
	lookLegs = 63,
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

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "potion") and MsgContains(message, "regain") and MsgContains(message, "vision") then
		npcHandler:say("I heard of a potion of regained vision ... but I can't remember how to make it! Maybe you can {help} me. Do you know something about it?", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif npcHandler:getTopic(playerId) == 2 then
		if MsgContains(message, "yes") then
			npcHandler:say("So, did you bring the ingredients with you, stranger?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		else
			npcHandler:say("Oh. Maybe someone else could do it, then.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif npcHandler:getTopic(playerId) == 3 then
		if MsgContains(message, "yes") then
			-- Legacy ingredient ids in this datapack's client-id space:
			-- roll 3601, flour 3603, red rose 3658, lump of dough 3604, cherry 3590.
			if player:getItemCount(3601) >= 1 and player:getItemCount(3603) >= 1 and player:getItemCount(3658) >= 1 and player:getItemCount(3604) >= 1 and player:getItemCount(3590) >= 1 then
				player:removeItem(3601, 1)
				player:removeItem(3603, 1)
				player:removeItem(3658, 1)
				player:removeItem(3604, 1)
				player:removeItem(3590, 1)
				npcHandler:say("You seem to have them with you. Can you tell me, how many minutes I have to cook them?", npc, creature)
			else
				npcHandler:say("It doesn't seem to me as if you have the correct ingredients with you, stranger!", npc, creature)
			end
			npcHandler:setTopic(playerId, 4)
		else
			npcHandler:say("Maybe you can find them!", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif npcHandler:getTopic(playerId) == 4 then
		if MsgContains(message, "31") then
			npcHandler:say("Ah. It seems to work. But what are the words I have to speak?", npc, creature)
			npcHandler:setTopic(playerId, 5)
		else
			npcHandler:say("Oh no, I don't think this is right.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif npcHandler:getTopic(playerId) == 5 then
		if MsgContains(message, "nalus murtu") then
			npcHandler:say("Thank you! NALUS MURTUUU! ... I can see again! To show you, how grateful I am, I'll give you a key. Be wise when using it. I can't tell you, where it matches, but ... take good care, it is useless without mental powers!", npc, creature)
			local key = player:addItem(2969, 1)
			if key then
				key:setActionId(2012)
			end
		else
			npcHandler:say("Oh no, I don't think these are the right words.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is Nemal." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I have no {job}. I'm a wanderer." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yes, I used to live there a while ago. Nice town." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Aaaahh, {Carlin}, yes. I know this town. Strange graveyard there, isn't it?" })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{King}...{king}...yes, there is one. I still can remember the {time} when we had an other {king}. What was his {name} again?" })
keywordHandler:addKeyword({ "weapon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I always have {weapons} with me. You never know what's behind the next corner." })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hmm.. {help}? How can I {help} you?" })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I had a watch. It was nice, but I can't see the hands anymore." })
keywordHandler:addKeyword({ "sword" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I have a {sword}. It's very sharp. But I don't give it away, you never know." })
keywordHandler:addKeyword({ "desert" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Desert}? Where is one?" })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I heard the {name}, but I don't trust rumours." })
keywordHandler:addKeyword({ "fight" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Better know how to {fight}!" })
keywordHandler:addKeyword({ "guild" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hmmm.. I wouldn't ever join a {guild}, but i know of the existance of some." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't believe in {gods}, but a lot of people do. I never saw a {god}, why should I trust in someone I never met?" })
keywordHandler:addKeyword({ "way" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are many {ways}. I don't know all of them." })
keywordHandler:addKeyword({ "door" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Closed {doors} need keys. What a pity keys are not lying around like rubbish!" })
keywordHandler:addKeyword({ "library" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can't read or write. What use would I have of a {library}?" })
keywordHandler:addKeyword({ "secret" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Secrets} should remain {secret}. No need of making them public." })
keywordHandler:addKeyword({ "treasure" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can find some {treasures} here - some are bigger, some are smaller, some are of true value, some are of materialistic value" })
keywordHandler:addKeyword({ "book" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can't read. I've never learned it." })
keywordHandler:addKeyword({ "gharonk" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My father knew this language." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't sell things. If you really need something, better walk straight to one of the towns or ask another adventurer." })
keywordHandler:addKeyword({ "blind" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yes, I seem to be {blind}. But I am not sure - maybe the dungeons are too dark!" })

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setMessage(MESSAGE_GREET, "Hello. How are you? Maybe you can {help} me: Do my shoes have the same colour?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Where are you? Are you gone?")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
