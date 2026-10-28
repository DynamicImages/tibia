-- Wave 6 W6-D: Two Lips — transcript port from s2ward Oramond/Podzilla_Maw/Two_Lips.txt.
-- No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- No outfit() — transcript-silent, use-time decision. No shop/travel/storage wired — none sourced.
-- OPEN: the second "worth" turn ("You go! Prove worth!") is a flat-branch repeat — the first
-- "worth" text is wired below and the repeat is flagged, not merged.
local internalNpcName = "Two Lips"
local npcType = Game.createNpcType(internalNpcName)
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "<Two Lips>" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "<Priest, preserver, leader.>" })
keywordHandler:addKeyword({ "stranger" }, StdModule.say, { npcHandler = npcHandler, text = "<You outsider. But you may help.>" })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, text = "<My people desperate. Invaders came. Invaders destroy!>" })
keywordHandler:addKeyword({ "preserver" }, StdModule.say, { npcHandler = npcHandler, text = "<My people desperate. Invaders came. Invaders destroy!>" })
keywordHandler:addKeyword({ "invaders" }, StdModule.say, { npcHandler = npcHandler, text = "<You go down! Destroy leader of invaders!>" })
keywordHandler:addKeyword({ "leader" }, StdModule.say, { npcHandler = npcHandler, text = "<Before you go, prove worth!>" })
keywordHandler:addKeyword({ "worth" }, StdModule.say, { npcHandler = npcHandler, text = "<You Go! You destroy Crimson Death Blossom!>" })

npcHandler:setMessage(MESSAGE_GREET, "<greets stranger>")
npcHandler:setMessage(MESSAGE_FAREWELL, "<Bye.>")
npcHandler:setMessage(MESSAGE_WALKAWAY, "<Bye.>")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
