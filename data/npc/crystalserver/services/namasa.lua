-- Wave 6 W6-D: Namasa — transcript port from s2ward Farmine/Vengoth_Mountain_Caves/Namasa.txt.
-- No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- Outfit from the legacy twin data/npc/Namasa.xml (sourced, not invented): this port
-- REPLACES a mute legacy placeholder (no script attribute, no dialogue) — no dialogue
-- is lost, and the look is preserved instead of leaving the NPC invisible.
-- No shop/travel/storage wired — none sourced.
-- VERBATIM QUIRK: the transcript's "name" answer is "Kito." (not "Namasa") — wired as written,
-- not corrected. Random "(any word)" lines via the default callback; the transcript's
-- "1/10 times" keyword trigger rate is NOT reproduced (flagged OPEN, wired deterministic).
local internalNpcName = "Namasa"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 147,
	lookHead = 78,
	lookBody = 61,
	lookLegs = 78,
	lookFeet = 114,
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
	"Bebe lisaka to me.",
	"Tesana ki?",
	"Loka da tete.",
	"Makito tete laza nerebe.",
	"Ungh?",
	"Pun sa med lo kiroki.",
	"Ai, ehehe!",
	"Ai mene lano ta. Ugha.",
	"No, nono. No.",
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "{Kito}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Ata naha? Djop?" })
keywordHandler:addKeyword({ "lazaran" }, StdModule.say, { npcHandler = npcHandler, text = "{Lazaran} maka te ola!" })
keywordHandler:addKeyword({ "ulala" }, StdModule.say, { npcHandler = npcHandler, text = "Eh, {Ulala} sola si." })
keywordHandler:addKeyword({ "tatak" }, StdModule.say, { npcHandler = npcHandler, text = "Ma lu anta." })
keywordHandler:addKeyword({ "kito" }, StdModule.say, { npcHandler = npcHandler, text = "Eh, {Kito}... husu..." })
keywordHandler:addKeyword({ "makao" }, StdModule.say, { npcHandler = npcHandler, text = "Si kema te." })

npcHandler:setMessage(MESSAGE_GREET, "Kara me, um?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Eh, bai! Ehehe! Ugha!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Eh, bai! Ehehe! Ugha!")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
