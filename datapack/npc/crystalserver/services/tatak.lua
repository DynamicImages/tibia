-- Wave 6 W6-D: Tatak — transcript port from s2ward Farmine/Vengoth_Mountain_Caves/Tatak.txt.
-- No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- Outfit from the legacy twin data/npc/Tatak.xml (sourced, not invented): this port
-- REPLACES a mute legacy placeholder (no script attribute, no dialogue) — no dialogue
-- is lost, and the look is preserved instead of leaving the NPC invisible.
-- No shop/travel/storage wired — none sourced.
-- The transcript's "(any)" turn ("No, no. No. No speek!") is wired through the default
-- callback (fires only when no keyword matches).
local internalNpcName = "Tatak"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 143,
	lookHead = 77,
	lookBody = 101,
	lookLegs = 96,
	lookFeet = 97,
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

local function creatureSayCallback(npc, creature, type, message)
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	-- Greet/farewell words reach this callback when keyword processing returns
	-- falsy (FocusModule.onGreet returns nil); the greet/farewell itself is already
	-- handled, so stay silent here instead of answering "hi" with the any-word line.
	local msg = message:lower():match("^%s*(.-)%s*$")
	if msg == "hi" or msg == "hello" or msg == "bye" or msg == "farewell" then
		return false
	end
	npcHandler:say("No, no. No. No speek!", npc, creature)
	return true
end

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Tatak!" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Ai, eh." })

npcHandler:setMessage(MESSAGE_GREET, "Ungh.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Ugha.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Ugha.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
