local internalNpcName = "Ebenizer"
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
	lookHead = 59,
	lookBody = 95,
	lookLegs = 87,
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name}? Ebenizer!" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am running this {Bank}" })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hail to the {king}!" })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hail to the {king}!" })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Soldiers have not that much {money} that I would care about." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A true threat to wealth and trade." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This weapon, if real, might be worth a lot." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We are in constant contact with the city of {Thais}." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are countless ways of profit in this world." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's underdeveloped and economically insignificant." })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The riches of our isle are its mineral resources." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I only care about financial {news}." })
keywordHandler:addKeyword({ "rumo" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I only care about financial {news}." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It is |{TIME}|, precisely." })

-- Standard bank flavour keywords ported from the classic Ebenizer.lua StdModule set (his own pre-existing keywords above are kept).
keywordHandler:addKeyword({ "money" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We can {change} {money} for you. You can also access your {bank account}." })
keywordHandler:addKeyword({ "change" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are three different coin types in {Tibia}: 100 gold coins equal 1 platinum coin, 100 platinum coins equal 1 crystal coin. So if you'd like to {change} 100 gold into 1 platinum, simply say '{change gold}' and then '1 platinum'." })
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
