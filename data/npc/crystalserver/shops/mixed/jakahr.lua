local internalNpcName = "Jakahr"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 133,
	lookHead = 95,
	lookBody = 36,
	lookLegs = 33,
	lookFeet = 59,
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

keywordHandler:addKeyword({ "kevin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Even in our lands the {name} of the guildmaster is held in great respect." })
keywordHandler:addKeyword({ "postner" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Even in our lands the {name} of the guildmaster is held in great respect." })
keywordHandler:addKeyword({ "postmasters" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The guild plays a vital role in the economy of the known world." })
keywordHandler:addKeyword({ "join" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Please travel to our {headquarters} if you wish to {join} our guild." })
keywordHandler:addKeyword({ "headquarters" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can find them to the south of the dwarven {city} of Kazordoon." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am a member of the {Postmasters Guild}. If you have questions about the Royal Tibia Mail System or the {depots}, ask me." })
keywordHandler:addKeyword({ "office" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am always here in my {office}. You are welcome to visit me anytime." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is Jakahr." })
keywordHandler:addKeyword({ "depot" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {depots} are easy to use. Just open a locker to find your items there." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A weapon of legend. We rarely hear stories about it around here, however." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It does not befit a member of my position to spread rumours and stories, pilgrim." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Thais} is the capital of a kingdom on a far-off continent." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Carlin} is a {city} far, far away from here. They say it is run by women and druids." })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "As far as I can tell he was some philosopher." })
keywordHandler:addKeyword({ "darama" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "On this continent, the only place of real importance is our {city}." })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A minor settlement to the north." })
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This {city} is a safe haven that protects its citizens from the dangers of the desert." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This {city} is a safe haven that protects its citizens from the dangers of the desert." })
keywordHandler:addKeyword({ "pharaoh" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {pharaoh} keeps this {city} safe. He is both our political and our spiritual leader." })
keywordHandler:addKeyword({ "arkhothep" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {pharaoh} keeps this {city} safe. He is both our political and our spiritual leader." })
keywordHandler:addKeyword({ "ascension" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sorry, but you should discuss religous issues like these in the {temple}. I am not a priest, and there is little I can tell you about it." })
keywordHandler:addKeyword({ "akh'rah uthun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sorry, but you should discuss religous issues like these in the {temple}. I am not a priest, and there is little I can tell you about it." })
keywordHandler:addKeyword({ "akh" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sorry, but you should discuss religous issues like these in the {temple}. I am not a priest, and there is little I can tell you about it." })
keywordHandler:addKeyword({ "rah" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sorry, but you should discuss religous issues like these in the {temple}. I am not a priest, and there is little I can tell you about it." })
keywordHandler:addKeyword({ "uthun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sorry, but you should discuss religous issues like these in the {temple}. I am not a priest, and there is little I can tell you about it." })
keywordHandler:addKeyword({ "arena" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Fights are frequently staged in the {arena} to entertain the people." })
keywordHandler:addKeyword({ "palace" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can't miss the {palace}. It is probably the biggest pyramid in the whole world." })
keywordHandler:addKeyword({ "temple" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {temple} is to the east of the {city}." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {time} is |{TIME}|, pilgrim." })


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It does not befit a member of my position to spread rumours and stories, pilgrim." })
keywordHandler:addKeyword({ "postmasters guild" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The guild plays a vital role in the economy of the known world." })
npcHandler:setMessage(MESSAGE_GREET, "Hello, mourned pilgrim. How may I help you |PLAYERNAME|?")
npcHandler:setMessage(MESSAGE_FAREWELL, "It was an honour to serve you, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "It was an honour to serve you.")
npcHandler:setMessage(MESSAGE_SENDTRADE, "Here. Don't forget that you need to buy a label too if you want to send a parcel. Always write the {name} of the {receiver} in the first line.")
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
