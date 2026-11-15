local internalNpcName = "A Ghostly Woman"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 140,
	lookHead = 9,
	lookBody = 85,
	lookLegs = 10,
	lookFeet = 85,
	lookAddons = 1,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Alone ... so alone. So cold." },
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

keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Once I was a member of the {order} of the {nightmare knights}. Now I am but a shadow who walks these cold halls." })
keywordHandler:addKeyword({ "boots" }, StdModule.say, { npcHandler = npcHandler, text = "The north has a puzzle to complete." })

-- Audit (Worker C, Phase 3): lore from s2ward Venore/A_Ghostly_Woman_(Dream_Realm).txt;
-- job + boots untouched (boots disagreement flagged).
keywordHandler:addKeyword({ "alive" }, StdModule.say, { npcHandler = npcHandler, text = "Once I was {alive} too. I was a member of the {order} of the {nightmare knights}. Now I am but a shadow who walks these cold halls." })
keywordHandler:addKeyword({ "nightmare knights" }, StdModule.say, { npcHandler = npcHandler, text = "We lost ... perhaps everything is lost. Perhaps there never will be any new {knights} of our {order}." })
keywordHandler:addKeyword({ "knights" }, StdModule.say, { npcHandler = npcHandler, text = "Only those who passed the {tests} of the dream challenge would be able to become {nightmare knights}." })
keywordHandler:addKeyword({ "order" }, StdModule.say, { npcHandler = npcHandler, text = "Only those who passed the {tests} of the dream challenge would be able to become {nightmare knights}." })
keywordHandler:addKeyword({ "tests" }, StdModule.say, { npcHandler = npcHandler, text = "These halls are only a decoy to distract the inattentive. The {true way} is hidden well." })
keywordHandler:addKeyword({ "true way" }, StdModule.say, { npcHandler = npcHandler, text = "There is a secret .. but no ... I can hardly remember ... and I can't tell you anyway ... But ... perhaps ... It is so cold here ... If you gave me some ordinary {boots} that might give me some warmth I would give you a hint." })

npcHandler:setMessage(MESSAGE_GREET, "I feel you. I hear your thoughts. You are ... {alive}.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Alone ... so alone. So cold.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Alone ... so alone. So cold.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
