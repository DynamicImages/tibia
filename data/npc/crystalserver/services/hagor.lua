local internalNpcName = "Hagor"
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
	lookHead = 57,
	lookBody = 116,
	lookLegs = 63,
	lookFeet = 1156,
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

	if MsgContains(message, "morrin") then
		npcHandler:say("Ah, I remember that man. We made a deal, guess about what.", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif npcHandler:getTopic(playerId) == 1 and MsgContains(message, "key") then
		npcHandler:say("Right! We can make the same deal if you give a fresh delicious {roll}. Do you have any?", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif npcHandler:getTopic(playerId) == 2 then
		if MsgContains(message, "yes") then
			if player:removeItem(3601, 1) then
				npcHandler:say("Oh, fine! Here you are.", npc, creature)
				local key = player:addItem(2969, 1)
				if key then
					key:setActionId(2010)
				end
			else
				npcHandler:say("Hey, you do not have one!", npc, creature)
			end
		else
			npcHandler:say("Maybe next {time}.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is Hagor, the old hunter." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I travel through the lands of {Tibia} and now Jakundaf {Desert} since years." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {gods} made this world full of fascinating {secrets} and I will search them till my end." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Thais}... It's a big city in Middle-{Tibia}. Lots of people live there." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Is this the city to the north? I heard rumours about it." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Tibianus is our {king}. To be honest, I didn't hear much of him till now." })
keywordHandler:addKeyword({ "weapon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Weapons}? Do you have some? You better know how to use them!" })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'd really like to {help} you. Could you specify your request?" })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Time} has no meaning to me." })
keywordHandler:addKeyword({ "sword" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Do you mean any {sword} in particular? Or just any {sword}?" })
keywordHandler:addKeyword({ "desert" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yes, it's big, isn't it?" })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I heared rumours that there is a {sword} called so. I don't know if it exists." })
keywordHandler:addKeyword({ "fight" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Fighting is an art. Know it and you will be strong, ignore it and you will die soon!" })
keywordHandler:addKeyword({ "guild" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are many different {guilds} in {Tibia}. They come and go, come and go..." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are a lot of {gods} we believe in. Maybe you should check out different {books} to find out something about them." })
keywordHandler:addKeyword({ "way" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Which {way} are you looking for in particular?" })
keywordHandler:addKeyword({ "door" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Which {door} are you talking about? If it is locked, maybe you should try to find a key for it!" })
keywordHandler:addKeyword({ "secret" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are many {secrets}. But I fear, I can't tell you much about them. They are also {secret} to me..." })
keywordHandler:addKeyword({ "treasure" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Someone told me - I can't remember who it was - that there was a {treasure} hidden nearby." })
keywordHandler:addKeyword({ "book" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yes, I really can recommend reading {books}. It might {help} you find what you are looking for!" })
keywordHandler:addKeyword({ "gharonk" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Gharonk} is a very old language, only spoken by a few people. It's not a very complex language, but that does not mean that it is easy to understand!" })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Go ahead. I don't sell or buy anything!" })
keywordHandler:addKeyword({ "exit" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yes, there is an {exit} for these dungeons. Just find the teleporter." })
keywordHandler:addKeyword({ "library" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There is a {library} in here, right. I assume you are talking about this {library}. It's locked, as far as I know. But somewhere there has to be a key... maybe the librarian knows more?" })
keywordHandler:addKeyword({ "roll" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Oh, yes, I love them!" })

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setMessage(MESSAGE_GREET, "Greetings, adventurer |PLAYERNAME|. What leads you to me?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
