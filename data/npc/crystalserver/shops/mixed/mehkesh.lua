local internalNpcName = "Mehkesh"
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
	lookHead = 19,
	lookBody = 92,
	lookLegs = 113,
	lookFeet = 20,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Potions brewed by the leading alchemists of the land!" },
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


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, text = "This city will remain as an eternal testament of our immortal {pharaoh}'s power." })
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I'm selling life and mana fluids." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I'm selling life and mana fluids." })
keywordHandler:addKeyword({ "dwarfes" }, StdModule.say, { npcHandler = npcHandler, text = "The {dwarves} should know better then to praise the mortal essence of the elements." })
keywordHandler:addKeyword({ "elfes" }, StdModule.say, { npcHandler = npcHandler, text = "{Elves} are foolish and their obsession with life damns them to eternal death." })
keywordHandler:addKeyword({ "false gods" }, StdModule.say, { npcHandler = npcHandler, text = "The {false gods} use our mortal flesh to enslave us." })
keywordHandler:addKeyword({ "flask" }, StdModule.say, { npcHandler = npcHandler, text = "I'm selling life and mana fluids." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "I'm selling life and mana fluids." })
keywordHandler:addKeyword({ "undead" }, StdModule.say, { npcHandler = npcHandler, text = "{Undeath} is the victory over the weaknesses of mortal flesh." })
keywordHandler:addKeyword({ "undeath" }, StdModule.say, { npcHandler = npcHandler, text = "{Undeath} is the victory over the weaknesses of mortal flesh." })
keywordHandler:addKeyword({ "vial" }, StdModule.say, { npcHandler = npcHandler, text = "I'm selling life and mana fluids." })
npcHandler:setMessage(MESSAGE_GREET, "Be mourned, |PLAYERNAME|, pilgrim in flesh. If you are looking for potions, seek no further.")
npcHandler:setMessage(MESSAGE_FAREWELL, "May enlightenment be your path, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "May enlightenment be your path, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_SENDTRADE, "Sure.")
-- Classic dialogue ported from Mehkesh.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am a trader. I sell potions brewed by the foremost alchemists of the land." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am the mourned Mehkesh." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "{Time} is but one of the hardships our mortal flesh has to endure." })
keywordHandler:addKeyword({ "temple" }, StdModule.say, { npcHandler = npcHandler, text = "The {temple} spreads the word of our wise {pharaoh}." })
keywordHandler:addKeyword({ "pharaoh" }, StdModule.say, { npcHandler = npcHandler, text = "The {pharaoh} alone has achieved godhood. But in his infinite mercy he chose to stay with his people to {offer} them guidance." })
keywordHandler:addKeyword({ "arkhothep" }, StdModule.say, { npcHandler = npcHandler, text = "The {pharaoh} alone has achieved godhood. But in his infinite mercy he chose to stay with his people to {offer} them guidance." })
keywordHandler:addKeyword({ "ashmunrah" }, StdModule.say, { npcHandler = npcHandler, text = "Even though his merciful son offered him {undeath} I doubt the old {pharaoh} will ever find his way to {ascension}." })
keywordHandler:addKeyword({ "scarab" }, StdModule.say, { npcHandler = npcHandler, text = "The {scarabs} are more then just enormous insects. They are keepers of ancient secrets." })
keywordHandler:addKeyword({ "chosen" }, StdModule.say, { npcHandler = npcHandler, text = "If we serve the {pharaoh} during our life {time} he might allow us to serve him in {undeath}. Only then can truly start our search for {ascension}." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "One day our world will be freed from the {false gods} and accept the guidance of our {pharaoh}." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "Those citys are only pawns of the {false gods} and their misguided priests." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "Those citys are only pawns of the {false gods} and their misguided priests." })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, text = "Those citys are only pawns of the {false gods} and their misguided priests." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "Those citys are only pawns of the {false gods} and their misguided priests." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "The {dwarves} should know better then to praise the mortal essence of the elements." })
keywordHandler:addKeyword({ "dwarves" }, StdModule.say, { npcHandler = npcHandler, text = "The {dwarves} should know better then to praise the mortal essence of the elements." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "The {dwarves} should know better then to praise the mortal essence of the elements." })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, text = "{Elves} are foolish and their obsession with life damns them to eternal death." })
keywordHandler:addKeyword({ "elf" }, StdModule.say, { npcHandler = npcHandler, text = "{Elves} are foolish and their obsession with life damns them to eternal death." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, text = "{Elves} are foolish and their obsession with life damns them to eternal death." })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, text = "The prophet caught a glimpse of {ascension}, but he did not understand it." })
keywordHandler:addKeyword({ "darama" }, StdModule.say, { npcHandler = npcHandler, text = "These are the lands of old secrets where the mortals will be shown the true revelations." })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, text = "A city of misguided fools." })
keywordHandler:addKeyword({ "mortality" }, StdModule.say, { npcHandler = npcHandler, text = "Only if we leave our {mortality} behind can we achieve salvation and {ascension}." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, text = "The {false gods} use our mortal flesh to enslave us." })
keywordHandler:addKeyword({ "ascension" }, StdModule.say, { npcHandler = npcHandler, text = "{Ascension} is a difficult process. As long as we are mortal we are too distracted to even think about it." })
keywordHandler:addKeyword({ "Akh'rah Uthun" }, StdModule.say, { npcHandler = npcHandler, text = "The {Akh}'{rah} {Uthun} is the union of that which once was separate." })
keywordHandler:addKeyword({ "Akh" }, StdModule.say, { npcHandler = npcHandler, text = "Our {Akh} is our mortal flesh until it is replaced with something better - with an {undead} body." })
keywordHandler:addKeyword({ "undea" }, StdModule.say, { npcHandler = npcHandler, text = "{Undeath} is the victory over the weaknesses of mortal flesh." })
keywordHandler:addKeyword({ "Rah" }, StdModule.say, { npcHandler = npcHandler, text = "The {Rah} is our essence. The divine part in all of us." })
keywordHandler:addKeyword({ "uthun" }, StdModule.say, { npcHandler = npcHandler, text = "The {Uthun} is the knowledge we gather in the course of {time}." })
keywordHandler:addKeyword({ "mourn" }, StdModule.say, { npcHandler = npcHandler, text = "We are so pathetic in our {mortality}." })
keywordHandler:addKeyword({ "arena" }, StdModule.say, { npcHandler = npcHandler, text = "The {arena} is a challenge for every skilled fighter." })
keywordHandler:addKeyword({ "palace" }, StdModule.say, { npcHandler = npcHandler, text = "You can find the {palace} to the east of this market hall." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I'm selling life and mana fluids." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, text = "I'm selling life and mana fluids." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I'm selling life and mana fluids." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "empty potion flask", clientId = 283, sell = 5 },
	{ itemName = "empty potion flask", clientId = 284, sell = 5 },
	{ itemName = "empty potion flask", clientId = 285, sell = 5 },
	{ itemName = "great health potion", clientId = 239, buy = 225 },
	{ itemid = 238, clientId = 238, buy = 158 },
	{ itemName = "great spirit potion", clientId = 7642, buy = 254 },
	{ itemName = "health potion", clientId = 266, buy = 50 },
	{ itemName = "jug of embalming fluid", clientId = 8761, buy = 200 },
	{ itemName = "mana potion", clientId = 268, buy = 56 },
	{ itemName = "strong health potion", clientId = 236, buy = 115 },
	{ itemName = "strong mana potion", clientId = 237, buy = 108 },
	{ itemName = "supreme health potion", clientId = 23375, buy = 650 },
	{ itemName = "ultimate health potion", clientId = 7643, buy = 379 },
	{ itemName = "ultimate mana potion", clientId = 23373, buy = 488 },
	{ itemName = "ultimate spirit potion", clientId = 23374, buy = 488 },
	{ itemName = "vial", clientId = 2874, sell = 5 },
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
