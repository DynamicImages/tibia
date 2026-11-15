local internalNpcName = "Albert"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 130,
	lookHead = 78,
	lookBody = 0,
	lookLegs = 49,
	lookFeet = 95,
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

-- Healer restored from data/npc/scripts/Albert.lua (the shadowed
-- classic): the crystal file was an empty shell -- no greeting, no
-- keywords, no healing. Greet-heal and the "heal" keyword heal a player
-- below 40 health up to 40, exactly the classic's threshold and texts.
local function greetCallback(npc, creature)
	local player = Player(creature)
	if player:getHealth() < 40 then

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "I have only {news} about weather, taxes, and harvests. I heared nothing that might interest a traveller like you." })
		npcHandler:setMessage(MESSAGE_GREET, "You are looking really bad, Let me {heal} your wounds.")
		player:addHealth(40 - player:getHealth())
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
	else
		npcHandler:setMessage(MESSAGE_GREET, "Welcome in my humble hut, |PLAYERNAME|.")
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

keywordHandler:addKeyword({ "heal" }, StdModule.say, { npcHandler = npcHandler, text = "You are looking really bad. Let me {heal} your wounds." }, function(player)
	return player:getHealth() < 40
end, function(player)
	player:addHealth(40 - player:getHealth())
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
end)
keywordHandler:addKeyword({ "heal" }, StdModule.say, { npcHandler = npcHandler, text = "You aren't looking really bad. Sorry, I can't help you." })

keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am a healer." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {Name} is Albert Fibulanian." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "The sinful city of {Thais} is a monument of corruption and murder. I am glad I left for {Edron} and thank the {gods} every day for this isle." })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, text = "The sinful city of {Thais} is a monument of corruption and murder. I am glad I left for {Edron} and thank the {gods} every day for this isle." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, text = "The {gods} of good take care of us." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "The {king} does much to enhance the life of his people, but he could do more." })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, text = "The {king} does much to enhance the life of his people, but he could do more." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "{Tibia} is a world big enough for everyone. I wish people would realize that." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = "I dream of {times} which see no need for armies or warriors." })
keywordHandler:addKeyword({ "banor" }, StdModule.say, { npcHandler = npcHandler, text = "I dream of {times} which see no need for armies or warriors." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "The fallen one is a perfect example where evil leads us to." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "It's only another instrument of pain and destruction." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, text = "I have only {news} about weather, taxes, and harvests. I heared nothing that might interest a traveller like you." })
keywordHandler:addKeyword({ "daniel" }, StdModule.say, { npcHandler = npcHandler, text = "I healed his wounds, but nothing can {heal} his soul after the betrayal of some of his knightly brethren." })
keywordHandler:addKeyword({ "kaine" }, StdModule.say, { npcHandler = npcHandler, text = "Another victim of his own ambitions. I mourn for his soul." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Now, it is |{TIME}|." })

npcHandler:setMessage(MESSAGE_WALKAWAY, "If you are heavily wounded or poisoned, feel free to return for a healing.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
