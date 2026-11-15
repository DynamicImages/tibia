local internalNpcName = "Ishebad"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 65,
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am Ishebad the chosen." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Time} does not matter to the {undead}." })
keywordHandler:addKeyword({ "temple" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {temple} will take care of your spiritual matters." })
keywordHandler:addKeyword({ "pharaoh" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our immortal ruler, may he be blessed, is the keeper of our enlightenment and our saviour." })
keywordHandler:addKeyword({ "ashmunrah" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The fallen {pharaoh} did not see it was {time} to step back and let his son rule. So he met the fate that he deserved." })
keywordHandler:addKeyword({ "scarab" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {scarabs} are keepers of secrets. Some secrets are not ment for your mortals. Ever keep that in mind." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This world just awaits the wisdom of our {pharaoh}. It needs that wisdom and will soon learn to appreciate it." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Other cities are of no importance. {Ankrahmun} will become the center of the known world anyways." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Other cities are of no importance. {Ankrahmun} will become the center of the known world anyways." })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Other cities are of no importance. {Ankrahmun} will become the center of the known world anyways." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Other cities are of no importance. {Ankrahmun} will become the center of the known world anyways." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Other cities are of no importance. {Ankrahmun} will become the center of the known world anyways." })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Other cities are of no importance. {Ankrahmun} will become the center of the known world anyways." })
keywordHandler:addKeyword({ "darama" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The rule of our beloved {pharaoh} will soon spread this continent and one day the whole known world." })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This village is so insignificant that our wise {pharaoh} has choosen to ignore it." })
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our city will become the capital of a worldwide empire." })
keywordHandler:addKeyword({ "arkhothep" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {pharaoh} wants not to be disturbed. I am his grand vizier and responsible for the daily affairs of the city and promotions of heroes." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {pharaoh} wants not to be disturbed. I am his grand vizier and responsible for the daily affairs of the city and promotions of heroes." })
keywordHandler:addKeyword({ "mortality" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "If you please our {pharaoh}, he will reward you and free you from your {mortality}." })
keywordHandler:addKeyword({ "ascension" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Consult a priest to learn how you could achieve {ascension}." })
keywordHandler:addKeyword({ "akh'rah uthun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Consult a priest to learn how you could achieve {ascension}." })
keywordHandler:addKeyword({ "akh" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Consult a priest to learn how you could achieve {ascension}." })
keywordHandler:addKeyword({ "rah" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Consult a priest to learn how you could achieve {ascension}." })
keywordHandler:addKeyword({ "uthun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Consult a priest to learn how you could achieve {ascension}." })
keywordHandler:addKeyword({ "undea" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Undeath} is only for the choosen." })
keywordHandler:addKeyword({ "mourn" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You mortals are all to be mourned for your miserable existance." })
keywordHandler:addKeyword({ "eremo" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It is said that he lives on a small island near {Edron}. Maybe the people there know more about him." })

-- Promotion
local promoteKeyword = keywordHandler:addKeyword({ "promot" }, StdModule.say, { npcHandler = npcHandler, text = "Do you want to be promoted in your vocation for 20000 gold?" })
promoteKeyword:addChildKeyword({ "yes" }, StdModule.promotePlayer, { npcHandler = npcHandler, level = 20, cost = 20000 })
promoteKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Ok, whatever.", reset = true })


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Some lunatic who was driven mad by the heat of the desert and dehydration." })
keywordHandler:addKeyword({ "undead" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Undeath} is only for the choosen." })
keywordHandler:addKeyword({ "undeath" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Undeath} is only for the choosen." })
npcHandler:setMessage(MESSAGE_GREET, "Be mourned, pilgrim in flesh. Are you looking for a promotion?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye, |PLAYERNAME|!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
