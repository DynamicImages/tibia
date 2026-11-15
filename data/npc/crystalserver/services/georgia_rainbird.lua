-- Wave 6 W6-D: Georgia Rainbird — transcript port from s2ward Rathleton/Glooth_Factory/Georgia_Rainbird.txt.
-- No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- No outfit() — transcript-silent, use-time decision. No shop/travel/storage wired — none sourced
-- (the glooth-converter components and device hand-over are dialogue only here; no items invented).
-- The transcript's opening lines (before any Player turn) are idle voice lines, wired as voices only.
-- OPEN: (1) the transcript "time" turn is a snapshot ("It's exactly 7:29 am.") — not wired as a
-- static time; (2) the repeat "risks / glooth" progress check ("Are things going well?" with its
-- own yes/no answers) is a flat branch — the first risks offer and its yes/no children are wired
-- below, the progress check is flagged, not merged.
local internalNpcName = "Georgia Rainbird"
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

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Is there someone?" },
	{ text = "Where have I put my wrench?" },
	{ text = "I can hear your steps!" },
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm Georgia Rainbird." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = {"I'm a scientist. I took great pains to build up this laboratory. Researching the {glooth}, its characteristics and {risks} is my self-imposed life task. ...", "I do my researches even at the expense of my health."} })
keywordHandler:addKeyword({ "busy" }, StdModule.say, { npcHandler = npcHandler, text = {"I'm a scientist. I took great pains to build up this laboratory. Researching the {glooth}, its characteristics and {risks} is my self-imposed life task. ...", "I do my researches even at the expense of my health."} })
keywordHandler:addKeyword({ "glooth" }, StdModule.say, { npcHandler = npcHandler, text = "This is a slimy substance which is produced by the {glooth} worms. It was a driving force for the progress in Rathleton. A substance that has great potential but also carries some {risks}." })
keywordHandler:addKeyword({ "blind" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, I lost my eyesight due to a failed experiment. Something went terribly wrong and half of my laboratory equipment exploded in an acidic plume. Thereafter everything was dark. The {risks} of the {glooth}, you know." })
keywordHandler:addKeyword({ "components" }, StdModule.say, { npcHandler = npcHandler, text = "You need five special {gear wheels} I haven't in stock here in the laboratory. Furthermore the converter requires a {glass tube}, a {valve} and a specially calibrated indicator {gauge}." })
keywordHandler:addKeyword({ "problem" }, StdModule.say, { npcHandler = npcHandler, text = "To complete the converter you need five special {gear wheels} I haven't in stock here in the laboratory. Furthermore the converter requires a {glass tube}, a {valve} and a specially calibrated indicator {gauge}." })
keywordHandler:addKeyword({ "gear wheels" }, StdModule.say, { npcHandler = npcHandler, text = "They must have the appropriate size and toothing. I assume the rustheap golems out there in the caves are constructed with some of these gears. Perhaps also the {glooth} golems and metal gargoyles have some." })
keywordHandler:addKeyword({ "glass tube" }, StdModule.say, { npcHandler = npcHandler, text = {"My former laboratory assistant Elbert has an appropriate tube. You might find him at one of the {glooth} pumping stations. ...", "He is very engaged in maintaining these stations now, so unfortunately he can't assist me any more."} })
keywordHandler:addKeyword({ "valve" }, StdModule.say, { npcHandler = npcHandler, text = "You might find a fitting {valve} in the caves down here. Perhaps you can demount one from a pipe or {glooth} tube out there." })
keywordHandler:addKeyword({ "gauge" }, StdModule.say, { npcHandler = npcHandler, text = {"It has to be a special indicator {gauge}. Elbert had already calibrated several {gauges}, but they were stolen by a gang of bandits. These impertinent thieves must have hidden them in their camp. ...", "If you find the camp, you surely will find at least one of these {gauges}."} })
keywordHandler:addKeyword({ "mushroom" }, StdModule.say, { npcHandler = npcHandler, text = {"There is a red {mushroom} that strangely resists all changes and detriments the mutated {glooth} causes in living beings. ...", "Find one of these {mushrooms} and use the alchemical devices here in my laboratory to obtain a distillate of this {mushroom}."} })
keywordHandler:addKeyword({ "statues" }, StdModule.say, { npcHandler = npcHandler, text = "I'm sorry, I know nothing about any {statues}." })

local risksNode = keywordHandler:addKeyword({ "risks" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, in these caves it seems to change in a strange way. This mutation has negative side effects and must be stopped. Unfortunately I'm {blind} and can't fulfil some tasks any more. I need your eyes. Would you help me?" })
risksNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = {"Splendid! So listen: I think I found a way to eliminate the mutated {glooth} by converting it back into its primal state. I have constructed a special device, a {glooth} converter - or at least, I was about to do so. ...", "Then I lost my eyesight and wasn't able to finish my work. There are still some missing {components}. If you could obtain them, we might complete the converter. ...", "Here, I give you the unfinished device, so you can mount the missing parts. Do you know what you need for the repair?"}, reset = true })
risksNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = "Oh dear! What's the {problem}?", reset = true })

npcHandler:setMessage(MESSAGE_GREET, "Greetings. You don't have to shout, my ears are very good! Besides I'm quite {busy}, as you may see.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
