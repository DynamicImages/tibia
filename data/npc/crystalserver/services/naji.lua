local internalNpcName = "Naji"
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
	lookBody = 113,
	lookLegs = 95,
	lookFeet = 113,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "It's a wise idea to store your {money} in your {bank} account.", yell = false },
	{ text = "Don't forget to deposit your {money} here in the Tibian {Bank} before you head out for adventure.", yell = false },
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

	-- Parse bank
	npc:parseBank(message, npc, creature, npcHandler)
	-- Parse guild bank
	npc:parseGuildBank(message, npc, creature, playerId, npcHandler)
	-- Normal messages
	npc:parseBankMessages(message, npc, creature, npcHandler)
	return true
end

-- Bank flavour keywords ported from the classic Naji.lua (StdModule set); bank operations themselves are handled by parseBank/parseBankMessages above.
keywordHandler:addKeyword({ "money" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We can {change} {money} for you. You can also access your {bank account}." })
keywordHandler:addKeyword({ "change" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are three different coin types in Tibia: 100 gold coins equal 1 platinum coin, 100 platinum coins equal 1 crystal coin. So if you'd like to {change} 100 gold into 1 platinum, simply say '{change gold}' and then '1 platinum'." })
keywordHandler:addKeyword({ "bank" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We can {change} {money} for you. You can also access your {bank account}." })
keywordHandler:addKeyword({ "advanced" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Your {bank} account will be used automatically when you want to {rent} a house or place an offer on an item on the {market}. Let me know if you want to know about how either one works." })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can check the {balance} of your {bank} account, {deposit} {money} or {withdraw} it. You can also {transfer} {money} to other characters, provided that they have a vocation." })
keywordHandler:addKeyword({ "functions" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can check the {balance} of your {bank} account, {deposit} {money} or {withdraw} it. You can also {transfer} {money} to other characters, provided that they have a vocation." })
keywordHandler:addKeyword({ "basic" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can check the {balance} of your {bank} account, {deposit} {money} or {withdraw} it. You can also {transfer} {money} to other characters, provided that they have a vocation." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I work in this {bank}. I can {change} {money} for you and {help} you with your {bank} account." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is Naji. My mother gave me that {name} because she knew a Paladin with that {name}. I'm a spare timer hunter by myself, you know! I want to join the {Paw and Fur - hunting elite}!" })
keywordHandler:addKeyword({ "paw and fur" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {Paw and Fur} - Hunting Elite is a newly founded hunting society in Port Hope. It is said that they send you on hunting mission. Sounds great if you ask me." })

npcHandler:setMessage(MESSAGE_GREET, "Welcome to the Tibian {bank}, |PLAYERNAME| What can I do for you?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.")
npcHandler:setCallback(CALLBACK_GREET, NpcBankGreetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
