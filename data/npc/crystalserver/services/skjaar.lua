local internalNpcName = "Skjaar"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 9,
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

	if MsgContains(message, "key") then
		npcHandler:say("I will give the key to the {crypt} only to the closest followers of my {master}. Would you like me to test you?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("Before we start I must ask you for a small donation of 1000 gold coins. Are you willing to pay 1000 gold coins for the test?", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 2 then
		if player:removeMoneyBank(1000) then
			npcHandler:say("All right then. Here comes the first question. What was the {name} of Dago's favourite pet?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		else
			npcHandler:say("You don't have enough money", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "redips") and npcHandler:getTopic(playerId) == 3 then
		npcHandler:say("Perhaps you knew him after all. Tell me - how many fingers did he have when he died?", npc, creature)
		npcHandler:setTopic(playerId, 4)
	elseif MsgContains(message, "7") and npcHandler:getTopic(playerId) == 4 then
		npcHandler:say("Also true. But can you also tell me the colour of the deamons in which {master} specialized?", npc, creature)
		npcHandler:setTopic(playerId, 5)
	elseif MsgContains(message, "black") and npcHandler:getTopic(playerId) == 5 then
		npcHandler:say("It seems you are worthy after all. Do you want the key to the {crypt}?", npc, creature)
		npcHandler:setTopic(playerId, 6)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 6 then
		npcHandler:say("Here you are", npc, creature)
		local key = player:addItem(2970, 1)
		if key then
			key:setActionId(3142)
		end
	elseif table.contains({ "idiot", "asshole", "fuck" }, message) then
		-- Ported from the legacy script: insult punishment.
		npcHandler:say("Take this for your words!", npc, creature)
		npc:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
		player:addHealth(1 - player:getHealth())
		npcHandler:removeInteraction(npc, creature)
		npcHandler:resetNpc(creature)
	end
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "Another creature who believes thinks physical strength is more important than wisdom! Why are you disturbing me?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell, |PLAYERNAME|!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Run away, unworthy |PLAYERNAME|!")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Once I was the {master} of all mages, but now I only protect this {crypt}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am Skjaar the Mage, {master} of all spells." })
keywordHandler:addKeyword({ "door" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This {door} seals a {crypt}." })
keywordHandler:addKeyword({ "crypt" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Here lies my {master}. Only his closest followers may enter." })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm not here to {help} anybody. I only protect my {master}'s {crypt}." })
keywordHandler:addKeyword({ "mountain" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hundreds of years my {master}'s {castle} stood on the top of this {mountain}. Now there is a {volcano}." })
keywordHandler:addKeyword({ "volcano" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can still feel the magical energy in the {volcano}." })
keywordHandler:addKeyword({ "castle" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {castle} was destroyed when my {master} tried to summon a nameless creature. All that is left is this {volcano}." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "To those who have lived for a thousand years {time} holds no more terror." })
keywordHandler:addKeyword({ "master" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "If you are one of his followers, you need not ask about him, for you will know. And if you aren't, you are not worthy anyway!" })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
