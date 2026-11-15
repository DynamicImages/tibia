-- Wave 6 W6-D: Gnomish Operative (Moss) — transcript port from s2ward Marapur/Gnomprona/Gnomish_Operative_(Moss).txt.
-- No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- Distinct operative, NOT merged with the Firefoot operative or the other served operatives:
-- parenthetical type name follows the Gnomish Operative (Catching) precedent, display name stays
-- "Gnomish Operative". No outfit() — transcript-silent, use-time decision.
-- No shop/travel/storage wired — none sourced (the flame-sample/extractor task is dialogue only
-- here; no items or storages invented). VERBATIM QUIRK: the job line says "gnomisch" in the
-- transcript — wired as written. OPEN: the transcript "time" turn is a snapshot
-- ("It's 5:22 am.") — not wired as a static time; a real clock answer is a later call.
local internalNpcName = "Gnomish Operative"
local npcType = Game.createNpcType("Gnomish Operative (Moss)")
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Let's keep our relation on a professional level." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm a gnomisch archeologist and I am overseeing this part of our {operation}." })
keywordHandler:addKeyword({ "operation" }, StdModule.say, { npcHandler = npcHandler, text = "While we did our excavation here we have run into some minor {issues}." })
keywordHandler:addKeyword({ "issues" }, StdModule.say, { npcHandler = npcHandler, text = {"Oh, well, there are the raging beasts that pass through the cave for some odd reason, you really wouldn't want to get run over by one or step into their -uhm- leftovers ...", "And then there are the sulphur holes, their stench can make even a grown gnome be rebuffed. ...", "The stalagmites are just a minor inconvenience in comparison. ...", "However before all that commotion started in the cave we located an obviously artificial flame in the far north. ...", "It isn't harmful. As far as we can tell the energy it provides seems quite useful. ...", "So I need you to retrieve three samples of the flame energy and donate them to the extractor apparatus here. ...", "Yet any disturbance you might get hit with, will discharge the flames energy and you'll have to recharge yourself. ...", "Of course I'd do it personally but ... the apparatus here requires my attendance and you are more expen... I mean you can extend your legs wider."} })

npcHandler:setMessage(MESSAGE_GREET, "Ah, there you are. I hope we can continue the {operation}.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
