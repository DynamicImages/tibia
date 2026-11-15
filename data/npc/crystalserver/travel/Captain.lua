local internalNpcName = "Captain"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 4

npcConfig.outfit = {
    lookType = 151,
    lookHead = 78,
    lookBody = 115,
    lookLegs = 85,
    lookFeet = 114,
    lookAddons = 2,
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

local function addTravelKeyword(keyword, cost, destination, premium)
    local text = "Do you seek a passage to " .. keyword:titleCase() .. " for |TRAVELCOST|?"
    local travelKeyword = keywordHandler:addKeyword({keyword}, StdModule.say, {npcHandler = npcHandler, text = text, cost = cost})
    travelKeyword:addChildKeyword({"yes"}, StdModule.travel, {npcHandler = npcHandler, premium = premium, cost = cost, destination = destination})
    travelKeyword:addChildKeyword({"no"}, StdModule.say, {npcHandler = npcHandler, text = "We would like to serve you some time.", reset = true})
end

-- All four authored destinations of this generic template type
-- (Classiccity, Timberport, Sandstone, Ice) sit on a foreign custom map
-- that does not exist in this world; the offers were removed 2026-10-23
-- (fares charged, rides silently failed). See readiness/VOID-DESTINATIONS.md.
-- No bare "Captain" spawn exists; the type is kept for its dialogue.
keywordHandler:addKeyword({"captain"}, StdModule.say, {npcHandler = npcHandler, text = "I am the {captain} of this sailing-ship."})

npcHandler:setMessage(MESSAGE_GREET, "Welcome on board, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell, |PLAYERNAME|.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)