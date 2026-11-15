-- Wave 6 W6-D: Petaloid — transcript port from s2ward Oramond/Podzilla_Maw/Petaloid.txt.
-- No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- No outfit() — transcript-silent, use-time decision. No shop/travel/storage wired — none sourced
-- (the 20-blue-leaves task is dialogue only here; no items invented).
-- The "blue leaves" yes/no chain is wired as nested child keywords, matching the transcript's
-- sequence: blue leaves -> yes -> "Leaves with you?" -> yes -> "Petaloid need 20" / no -> the
-- processors quest text; blue leaves -> no -> "Minding own business."
local internalNpcName = "Petaloid"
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "<Petaloid.>" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "<Guardian, guide, advisor.>" })
keywordHandler:addKeyword({ "guide" }, StdModule.say, { npcHandler = npcHandler, text = "<Help stranger find bottom and keep home safe!>" })
keywordHandler:addKeyword({ "home" }, StdModule.say, { npcHandler = npcHandler, text = "<This biosphere! Around us, everything. Protect!>" })
keywordHandler:addKeyword({ "advisor" }, StdModule.say, { npcHandler = npcHandler, text = "<This place, {home} for all. Forced change! Many <invaders> in short time. Petaloid and {Two Lips} need {help} protecting {home}!>" })
keywordHandler:addKeyword({ "advice" }, StdModule.say, { npcHandler = npcHandler, text = "<This place, {home} for all. Forced change! Many <invaders> in short time. Petaloid and {Two Lips} need {help} protecting {home}!>" })
keywordHandler:addKeyword({ "two lips" }, StdModule.say, { npcHandler = npcHandler, text = "<Friend.>" })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, text = "<Three ways to help Petaloid and Two Lips. Tend corrupted blossom, heal damaged heart, find twisted cocoons. Report Two Lips.>" })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "<Three ways to help Petaloid and Two Lips. Tend corrupted blossom, heal damaged heart, find twisted cocoons. Report Two Lips.>" })
keywordHandler:addKeyword({ "blossom" }, StdModule.say, { npcHandler = npcHandler, text = "<Crimson. Death. Flower. Blooming and looming still! Rooting evil! Find and cut roots! Using tools for help!>" })
keywordHandler:addKeyword({ "tools" }, StdModule.say, { npcHandler = npcHandler, text = "<Using tools to build and clean home. Amber tools. Cutting roots with sickle. Tending plant with potent dew.>" })
keywordHandler:addKeyword({ "heart" }, StdModule.say, { npcHandler = npcHandler, text = "<Plant hearts need tending! Tending hearts since youth. Invaders tantalise heart - invaders gain resin! Heart will burn unless stopped - using tools for help!>" })
keywordHandler:addKeyword({ "resin" }, StdModule.say, { npcHandler = npcHandler, text = "<Fragile resin, powerful resin, one with biosphere. Flow of life, life of home, our home - all in danger!>" })
keywordHandler:addKeyword({ "cocoons" }, StdModule.say, { npcHandler = npcHandler, text = "<Blossom blooms, last breath before death - spores! Manifest dangerous cocoons. Kill fast, or create indestructible monsters... stop corruption!>" })
keywordHandler:addKeyword({ "danger" }, StdModule.say, { npcHandler = npcHandler, text = "<Tried advance! Went haywire! Have to defeat invaders soon!>" })
keywordHandler:addKeyword({ "invaders" }, StdModule.say, { npcHandler = npcHandler, text = "<Attack! Biosphere great danger! Ask Two Lips!>" })

local blueLeavesNode = keywordHandler:addKeyword({ "blue leaves" }, StdModule.say, { npcHandler = npcHandler, text = "<Blue leaves, bottom of the sea. Exquisity! Interest?>" })
blueLeavesNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = "<Minding own business.>", reset = true })
local blueLeavesYes = blueLeavesNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "<Leaves with you? Made room for reward?>" })
blueLeavesYes:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "<Petaloid need 20. Will reward. Grateful!>", reset = true })
blueLeavesYes:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = "<Sea creatures surrounding! Processing blue leaves. Once bottom reached, growth spots manifold. Extinguish processors! Gather processed leaves - deliver 20. Petaloid grateful!>", reset = true })

npcHandler:setMessage(MESSAGE_GREET, "<Greeting, requiring help! Take advice? Have blue leaves? Ask!>")
npcHandler:setMessage(MESSAGE_FAREWELL, "<waves>")
npcHandler:setMessage(MESSAGE_WALKAWAY, "<waves>")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
