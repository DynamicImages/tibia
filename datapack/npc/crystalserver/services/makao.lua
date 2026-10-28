-- Wave 6 W6-D: Makao — transcript port from s2ward Farmine/Vengoth_Mountain_Caves/Makao.txt.
-- No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- Outfit from the legacy twin data/npc/Makao.xml (sourced, not invented): this port
-- REPLACES a mute legacy placeholder (no script attribute, no dialogue) — no dialogue
-- is lost, and the look is preserved instead of leaving the NPC invisible.
-- No shop/travel/storage wired — none sourced.
-- Thin but not greet-only: the transcript holds a greet plus four distinct random any-word
-- lines, wired through the default callback (fires only when no keyword matches).
-- No farewell/bye turn exists in the transcript, so no MESSAGE_FAREWELL is set here.
local internalNpcName = "Makao"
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
	lookHead = 114,
	lookBody = 132,
	lookLegs = 78,
	lookFeet = 116,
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

local randomLines = {
	"Ti ta, ta toka, toka ti!",
	"Toka, toka, tata...",
	"Loka da tete.",
	"A te saka!! Ungh, ungh!!",
}

local function creatureSayCallback(npc, creature, type, message)
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	-- Greet/farewell words reach this callback when keyword processing returns
	-- falsy (FocusModule.onGreet returns nil); the greet/farewell itself is already
	-- handled, so stay silent here instead of answering "hi" with a random line.
	local msg = message:lower():match("^%s*(.-)%s*$")
	if msg == "hi" or msg == "hello" or msg == "bye" or msg == "farewell" then
		return false
	end
	npcHandler:say(randomLines[math.random(#randomLines)], npc, creature)
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "Toka.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
