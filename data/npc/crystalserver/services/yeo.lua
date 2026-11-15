-- Wave 6 W6-D: Yeo — transcript port from s2ward Rathleton/Rathleton_Workshops/Yeo.txt.
-- No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- No outfit() — transcript-silent, use-time decision. No shop/travel/storage wired — none sourced.
-- OPEN (flat branch): the first "glooth" turn is an item-give turn ("What, again? Well, to a
-- faithful customer... here you go.") — the lore "glooth" text is wired below and the give turn
-- is flagged, not merged, since no item exchange is sourced from the transcript alone.
local internalNpcName = "Yeo"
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Call me {Yeo}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Looks like {fishing}, doesn' it? Mending nets, boats, {fishing} for clams... yup, sounds like a fisherman's {job} to me." })
keywordHandler:addKeyword({ "yeo" }, StdModule.say, { npcHandler = npcHandler, text = "Yup. Want your net or boat mended, come to me." })
keywordHandler:addKeyword({ "rathleton" }, StdModule.say, { npcHandler = npcHandler, text = "Good town for tradesmen and artisans. Interesting stuff they do with {glooth}, nowadays." })
keywordHandler:addKeyword({ "glue" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, you need some kind of really sticky {glue}? Impervious to water, too? That's a {job} for old {Yeo}. Yeah, I can make you some gloo." })
keywordHandler:addKeyword({ "glooth" }, StdModule.say, { npcHandler = npcHandler, text = "Useful stuff. My specialty is a secret {glooth} tar-{glue} that I use to caulk boats with. Trust me, nobody caulks it better than old {Yeo}." })
keywordHandler:addKeyword({ "nacre" }, StdModule.say, { npcHandler = npcHandler, text = "Love the shimmer of it! Been {fishing} for clams'n stuff for some years now. If you got a nice specimen of mother-of-pearl or so, I'd like to see it." })
keywordHandler:addKeyword({ "fishing" }, StdModule.say, { npcHandler = npcHandler, text = "I find the most interesting stuff, you know. Broken statues. Stones. Clams. {Nacre}. Bones. Fish. I sell the fish and clams and keep the rest." })
keywordHandler:addKeyword({ "mr brandon" }, StdModule.say, { npcHandler = npcHandler, text = "Been on some ships together. Not on the last trip, though. Never heard of the Beneficence after he left on it." })
keywordHandler:addKeyword({ "captain blight" }, StdModule.say, { npcHandler = npcHandler, text = "A good man, only a bit rough with people. Pity he went down with the Beneficence." })
keywordHandler:addKeyword({ "crest" }, StdModule.say, { npcHandler = npcHandler, text = "Dunno. Never heard of such a beast before, but in my dreams it stood before me bright and clear as you do now. Magnificent hair it had, like a wave {crest}, aye." })

npcHandler:setMessage(MESSAGE_GREET, "Ah, it's you. Nice to see you.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Mhm.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Mhm.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
