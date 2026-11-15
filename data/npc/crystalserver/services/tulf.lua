local internalNpcName = "Tulf"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 71,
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


-- Ported from the legacy (Jiddo 7.7) script: legacy-only dialogue keywords
keywordHandler:addKeyword({ "bodyguard" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We keep up law and order here, though the boys would rather need some practice like taking care for the {trouble} in the {mines}." })
keywordHandler:addKeyword({ "dungeon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I despise the habit to challenge the prisoners of Dwarcatra or provoke the boys in the {mines}." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "If you go to a {dwarfs}' city, do as the {dwarfs} do." })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sorry, I am on duty!" })
keywordHandler:addKeyword({ "horned fox" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's a renegade minotaur who has a hidden {lair} somewhere near our {mines}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am the captain of the emperor's personal {bodyguards}." })
keywordHandler:addKeyword({ "lair" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {lair} of the {Horned Fox} is surely well guarded and even better hidden." })
keywordHandler:addKeyword({ "mines" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {mines} aren't meant for foreigners. The miners there have enough {troubles}." })
keywordHandler:addKeyword({ "monster" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I doubt anyone can make it through our lines of defense." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is Tulf Beardweaver, son of Earth, from the Dragoneaters." })
keywordHandler:addKeyword({ "shop" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am the captain of the emperor's personal {bodyguards}." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's |{TIME}| right now." })
keywordHandler:addKeyword({ "trouble" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {mines} are raided again and again by the bandits of the {Horned Fox}." })
npcHandler:setMessage(MESSAGE_WALKAWAY, "Yeah, bye.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Hiho! <mumbles>")
npcHandler:setMessage(MESSAGE_FAREWELL, "Yeah, bye |PLAYERNAME|.")

-- npcType registering the npcConfig table

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "dwarfs" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "If you go to a {dwarfs}' city, do as the {dwarfs} do." })
npcType:register(npcConfig)
