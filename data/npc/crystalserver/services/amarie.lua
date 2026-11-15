local internalNpcName = "Amarie"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 159,
	lookHead = 128,
	lookBody = 34,
	lookLegs = 28,
	lookFeet = 116,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Please leave me alone... I have to {study}." },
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

-- Greeting message
keywordHandler:addGreetKeyword({ "ashari" }, { npcHandler = npcHandler, text = "Greetings, |PLAYERNAME|." })
--Farewell message
keywordHandler:addFarewellKeyword({ "asgha thrazi" }, { npcHandler = npcHandler, text = "Good bye, |PLAYERNAME|." })

npcHandler:setMessage(MESSAGE_GREET, "Greetings, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell.")
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, those coarse barbarians!" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm a scholar. I believe that the ultimate aim in life is the pursuit of perfect knowledge through {study}." })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, text = "It's pretty here with all these trees and flowers." })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "{Mission}? You should read more {books}. Take that as your {mission}." })
keywordHandler:addKeyword({ "dating" }, StdModule.say, { npcHandler = npcHandler, text = "Well... maybe there is a chance for me to find {love}, after all..." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Amarie Leafdancer." })
keywordHandler:addKeyword({ "interesting" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, {interesting}, isn't it? I could read about them all day." })
keywordHandler:addKeyword({ "book" }, StdModule.say, { npcHandler = npcHandler, text = "Do you like {books}, too? I really think there's nothing better than a good {book} and a cup of {bug milk} to relax." })
keywordHandler:addKeyword({ "study" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, you're interested in what I {study}? Really? <blushes> That's unusual. Well, it's about the... no wait. I don't want to bore you. Are you really interested?" })
keywordHandler:addKeyword({ "bug milk" }, StdModule.say, { npcHandler = npcHandler, text = "It's really sweet and nutritious. You should try it while you're in Ab'Dendriel." })
keywordHandler:addKeyword({ "care" }, StdModule.say, { npcHandler = npcHandler, text = "Sigh... so caring, yes. <gets a dreamy look in her eyes> Sometimes I {dream} of.... ah .. forget what I said. <blushes>" })
keywordHandler:addKeyword({ "dream" }, StdModule.say, { npcHandler = npcHandler, text = "What do I {dream} of? I think... no one has asked me that for a long time. In my favourite {book} it says... oh, but it isn't really {interesting}." })
keywordHandler:addKeyword({ "meaningful" }, StdModule.say, { npcHandler = npcHandler, text = "{Meaningful} like... it really touches something {deep} inside your {heart} and that just makes perfect {sense} to you." })
keywordHandler:addKeyword({ "deep" }, StdModule.say, { npcHandler = npcHandler, text = "I... don't know how I can explain that better." })
keywordHandler:addKeyword({ "heart" }, StdModule.say, { npcHandler = npcHandler, text = "No, no, that's getting far too personal... <blushes>" })
keywordHandler:addKeyword({ "sense" }, StdModule.say, { npcHandler = npcHandler, text = "I... don't know how I can explain that better." })
keywordHandler:addKeyword({ "poetry" }, StdModule.say, { npcHandler = npcHandler, text = "Would you like me to... re... recite some {poetry}? <blushes>" })
keywordHandler:addKeyword({ "love" }, StdModule.say, { npcHandler = npcHandler, text = "{Love}? Hah... you don't know me. I'm really not good at this stuff. Or what is it you're implying?" })
keywordHandler:addKeyword({ "bye" }, StdModule.say, { npcHandler = npcHandler, text = "{Asha Thrazi}." })
keywordHandler:addKeyword({ "asha thrazi" }, StdModule.say, { npcHandler = npcHandler, text = "{Asha Thrazi}." })
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
