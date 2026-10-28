-- Wave 6 W6-D: A Wandering Soul — transcript port from s2ward Farmine/Vengoth/A_Wandering_Soul.txt.
-- No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- Outfit from the legacy twin data/npc/A Wandering Soul.xml (sourced, not invented):
-- the legacy file serves under crystal when no crystal file exists (W6-A Addoner proof),
-- so this port REPLACES a mute default-script placeholder — no dialogue is lost, and the
-- look is preserved instead of leaving the NPC invisible (lookType=0).
-- No shop/travel/storage wired — none sourced.
-- OPEN (state-gated, no storage keys in transcript — never invented): the "hi (during blood brothers)"
-- greet and the "hi (recharge blood crystal)" greet differ from the initial greet wired below;
-- the "(any)" turn ("No... I don't think I can help you... leave me alone in my mourning...") is
-- not wired as a fallback — the farewell carries the same mourning line.
local internalNpcName = "A Wandering Soul"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 130,
	lookHead = 0,
	lookBody = 11,
	lookLegs = 10,
	lookFeet = 28,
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

keywordHandler:addKeyword({ "blood crystal" }, StdModule.say, { npcHandler = npcHandler, text = "What the...? I don't know anything about that... still... the pain felt a little less intense for a second... relieving... but will never be gone." })

npcHandler:setMessage(MESSAGE_GREET, "Is that you...? No... it's not... she never woke up again... the pain... cursed... to wander... Leave me alone in my mourning...")
npcHandler:setMessage(MESSAGE_FAREWELL, "Leave me alone in my mourning...")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Leave me alone in my mourning...")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
