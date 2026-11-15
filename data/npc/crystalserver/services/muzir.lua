local internalNpcName = "Muzir"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 146,
	lookHead = 95,
	lookBody = 4,
	lookLegs = 11,
	lookFeet = 76,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Don't forget to deposit your {money} here in the Global {Bank} before you head out for adventure.", yell = false },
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

keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am honoured to be the grandwezir of the {caliph}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am Muzir." })
keywordHandler:addKeyword({ "caliph" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am caretaker for the fortune of our beloved and wise {caliph}." })
keywordHandler:addKeyword({ "kazzan" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am caretaker for the fortune of our beloved and wise {caliph}." })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I take it upon me to involve myself with worldly issues for the prosperity of our community. I hope the taint of {wealth} does not harm my soul too much." })
keywordHandler:addKeyword({ "wezir" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am responsible for the {wealth} of our beloved and wise {caliph}. I can also {change} and deposit {money} for you." })
keywordHandler:addKeyword({ "wealth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am responsible for the {wealth} of our beloved and wise {caliph}. I can also {change} and deposit {money} for you." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It is exactly |{TIME}|." })

-- Standard bank flavour keywords ported from the classic Muzir.lua StdModule set (his own pre-existing keywords above are kept).
keywordHandler:addKeyword({ "money" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We can {change} {money} for you. You can also access your {bank account}." })
keywordHandler:addKeyword({ "change" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are three different coin types in Tibia: 100 gold coins equal 1 platinum coin, 100 platinum coins equal 1 crystal coin. So if you'd like to {change} 100 gold into 1 platinum, simply say '{change gold}' and then '1 platinum'." })
keywordHandler:addKeyword({ "bank" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We can {change} {money} for you. You can also access your {bank account}." })
keywordHandler:addKeyword({ "advanced" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Your {bank} account will be used automatically when you want to {rent} a house or place an offer on an item on the {market}. Let me know if you want to know about how either one works." })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can check the {balance} of your {bank} account, {deposit} {money} or {withdraw} it. You can also {transfer} {money} to other characters, provided that they have a vocation." })
keywordHandler:addKeyword({ "functions" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can check the {balance} of your {bank} account, {deposit} {money} or {withdraw} it. You can also {transfer} {money} to other characters, provided that they have a vocation." })
keywordHandler:addKeyword({ "basic" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can check the {balance} of your {bank} account, {deposit} {money} or {withdraw} it. You can also {transfer} {money} to other characters, provided that they have a vocation." })

npcHandler:setMessage(MESSAGE_GREET, "Yes? What may I do for you, |PLAYERNAME|? {Bank} business, perhaps?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Have a nice day.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Have a nice day.")
npcHandler:setCallback(CALLBACK_GREET, NpcBankGreetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
