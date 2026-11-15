-- Wave 6 W6-D: Gnomish Operative (Firefoot) — transcript port from s2ward Marapur/Gnomprona/Gnomish_Operative_(Firefoot).txt.
-- No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- Distinct operative, NOT merged with the Moss operative or the other served operatives:
-- parenthetical type name follows the Gnomish Operative (Catching) precedent, display name stays
-- "Gnomish Operative". No outfit() — transcript-silent, use-time decision.
-- No shop/travel/storage wired — none sourced. OPEN: the transcript "time" turn is a snapshot
-- ("It's 9:18 am right now.") — not wired as a static time; a real clock answer is a later call.
local internalNpcName = "Gnomish Operative"
local npcType = Game.createNpcType("Gnomish Operative (Firefoot)")
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm too unimportant to mention my {name}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm a gnomish archeologist and I am overseeing this part of our {operation}." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "The biggest {news} is waiting just around the corner so to say." })
keywordHandler:addKeyword({ "operation" }, StdModule.say, { npcHandler = npcHandler, text = "In this tunnel awaits one of the greatest discoveries in gnomish {archaeology}." })
keywordHandler:addKeyword({ "archaeology" }, StdModule.say, { npcHandler = npcHandler, text = {"Our devices hint at some artificial structure in the depths of this cave. ...", "And there is a source of strange energy emissions in that structure. ...", "Sadly fires are constantly blocking our way. There is a way through the fires as they are waxing and waning, but it is still dangerous. ...", "There is gnomish heat protection technology, yet it is expensive and restricted. ...", "Unless we can prove that it's worth the effort, we won't get the protection we need for a safe exploration. ...", "We need you to verify that there is indeed an ancient structure and some device in this cave. ...", "Don't worry, if you get caught in the heat you'll be retrieved to safety. Yet you will have to make it through that tunnel at some point."} })

npcHandler:setMessage(MESSAGE_GREET, "Hello! Good you are here to assist in our {operation}!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
