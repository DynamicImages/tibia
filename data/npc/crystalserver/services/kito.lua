-- Wave 6 W6-D: Kito — transcript port from s2ward Farmine/Vengoth_Mountain_Caves/Kito.txt.
-- No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- Outfit from the legacy twin data/npc/Kito.xml (sourced, not invented): this port
-- REPLACES a mute legacy placeholder (no script attribute, no dialogue) — no dialogue
-- is lost, and the look is preserved instead of leaving the NPC invisible.
-- No shop/travel/storage wired — none sourced.
-- Random "(any word)" lines are wired through the default callback (they fire only when no
-- keyword matches, matching the transcript's any-word behaviour). The transcript's "1/10 times"
-- keyword trigger rate is NOT reproduced — it is flagged OPEN (mechanic unsourced, wired
-- deterministic instead). The "No, nono. No." no-trigger line is kept in the random pool.
local internalNpcName = "Kito"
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
	lookHead = 115,
	lookBody = 98,
	lookLegs = 97,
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
	"Bebe lisaka to me.",
	"Tesana ki?",
	"... ungh....",
	"Loka da tete.",
	"Makito tete laza nerebe.",
	"Ungh?",
	"Pun sa med lo kiroki.",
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Kito." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Hunt. Ungh ungh." })
keywordHandler:addKeyword({ "lazaran" }, StdModule.say, { npcHandler = npcHandler, text = "Ungh! Ungh!! {Lazaran}!" })
keywordHandler:addKeyword({ "ulala" }, StdModule.say, { npcHandler = npcHandler, text = "{Ulala} me ka meraza" })
keywordHandler:addKeyword({ "tatak" }, StdModule.say, { npcHandler = npcHandler, text = "Ki teka sora." })
keywordHandler:addKeyword({ "namasa" }, StdModule.say, { npcHandler = npcHandler, text = "Ooooh, {Namasa}! Ugha!" })
keywordHandler:addKeyword({ "makao" }, StdModule.say, { npcHandler = npcHandler, text = "Hmmmm grrr... {Makao} ne lak tat." })

npcHandler:setMessage(MESSAGE_GREET, "Ugha.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Gud hunt.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Gud hunt.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
