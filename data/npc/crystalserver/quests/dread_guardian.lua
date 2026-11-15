-- Wave 6 W6-D: Dread Guardian — transcript port from s2ward Various/Dread_Guardian.txt.
-- Devovorga boss-gate NPC: the transcript is full NPC dialogue (greet, incarnation offers),
-- so it ports as an NPC file. No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- No outfit() — transcript-silent, use-time decision. No shop/travel/storage wired — none sourced.
-- The tentacle-piece exchanges are DIALOGUE ONLY here: no items are taken or given, no boss
-- gate is opened — the yes/no children below only speak the transcript's answers.
-- OPEN (flat branches, flagged not merged): the "tentacle piece / essence" already-given turn
-- ("You have already given me tentacle pieces...") AND its change-incarnation chain
-- ("Are you sure? I can't return the tentacle pieces..." / "Then go forth and do some slaying."
-- / "Then who do you want to fight? ...") — first versions are wired below.
local internalNpcName = "Dread Guardian"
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Your body is not made for pronouncing it." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am a {guardian}." })
keywordHandler:addKeyword({ "guardian" }, StdModule.say, { npcHandler = npcHandler, text = "I fight the {essence} of {Devovorga} and guard the portal to the upper world." })
keywordHandler:addKeyword({ "realm" }, StdModule.say, { npcHandler = npcHandler, text = "This is the {realm} of {Devovorga}." })
keywordHandler:addKeyword({ "devovorga" }, StdModule.say, { npcHandler = npcHandler, text = "She slumbers, and she dreams... at least what is left of her {essence}." })
keywordHandler:addKeyword({ "essence" }, StdModule.say, { npcHandler = npcHandler, text = "The {essence} of {Devovorga} is trapped in this {realm}. Are you here to help me fight them?" })

local tentacleNode = keywordHandler:addKeyword({ "tentacle piece" }, StdModule.say, { npcHandler = npcHandler, text = "Each of the incarnations of {Devovorga} requires a different number of tentacle pieces. Do you have tentacle pieces and wish to fight?" })
tentacleNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = "Then leave fast.", reset = true })
tentacleNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "There are five incarnations of {Devovorga}'s {essence}: {Anmothra}, {Teneshpar}, {Irahsae}, {Phrodomo} and {Chikhaton}. If you're ready to fight one of them, you can give me tentacle pieces and I'll prepare your body to pass the gate that leads to them.", reset = true })

local fightText = {"You may now enter the gate to the south as soon as the room is free. You have then 10 minutes to fight (boss). ...", "If your powers fail you, you can flee from the fight - but you'll have to give me tentacle pieces again to gain another chance. Good luck. ...", "Don't expect a reward from me - ensuring the safety of your world should be reward enough."}
local declineText = "If you don't want to aid in protecting your world, that's your choice."

local anmothraNode = keywordHandler:addKeyword({ "anmothra" }, StdModule.say, { npcHandler = npcHandler, text = "The soul of {Devovorga}. Would you like to give me 2 tentacle pieces and fight this incarnation?" })
anmothraNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = fightText, reset = true })
anmothraNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = declineText, reset = true })
local irahsaeNode = keywordHandler:addKeyword({ "irahsae" }, StdModule.say, { npcHandler = npcHandler, text = "The fury of {Devovorga}. Would you like to give me 5 tentacle pieces and fight this incarnation?" })
irahsaeNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = fightText, reset = true })
irahsaeNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = declineText, reset = true })
local teneshparNode = keywordHandler:addKeyword({ "teneshpar" }, StdModule.say, { npcHandler = npcHandler, text = "The dark knowledge of {Devovorga}. Would you like to give me 8 tentacle pieces and fight this incarnation?" })
teneshparNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = fightText, reset = true })
teneshparNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = declineText, reset = true })
local chikhatonNode = keywordHandler:addKeyword({ "chikhaton" }, StdModule.say, { npcHandler = npcHandler, text = "The power of {Devovorga}. Would you like to give me 12 tentacle pieces and fight this incarnation?" })
chikhatonNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = fightText, reset = true })
chikhatonNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = declineText, reset = true })
local phrodomoNode = keywordHandler:addKeyword({ "phrodomo" }, StdModule.say, { npcHandler = npcHandler, text = "The hatred of {Devovorga}. Would you like to give me 16 tentacle pieces and fight this incarnation?" })
phrodomoNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = fightText, reset = true })
phrodomoNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = declineText, reset = true })

npcHandler:setMessage(MESSAGE_GREET, "Hello, mortal. What are you doing in this {realm}?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Leave fast.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Leave fast.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
