local internalNpcName = "Dr Merlay"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 285,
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

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Oh, it's you! Wonderful! What brings you here, my friend? Did you see {Maro}? {Emily}? And my friends?")
npcHandler:setMessage(MESSAGE_FAREWELL, "<sadly> Good bye. I envy you.")
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I used to be Dr. Henry Merlay, but now.... <howls>" })
keywordHandler:addKeyword({ "dr merlay" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, yes, the one who disappeared years ago in that tragic {glooth} {factory} incident." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "{Job}? {JOB}? Are you mocking me? I try to find a {cure}!" })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "<anxiously> The {time}? Which year is it? How long have I been here underground?" })
keywordHandler:addKeyword({ "cure" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, my basic idea is that of a lozenge, to and counteract the evil from the inside out! But I need a sort of liquid, both gloothy and magical, which I don't exactly know how to mix. <sigh> {Alaistar} would be the ideal man for this." })
keywordHandler:addKeyword({ "letter" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, yes! I should write to {Emily} again! I have been silent for too long! At least SHE will recognise me by my style." })
keywordHandler:addKeyword({ "scientist" }, StdModule.say, { npcHandler = npcHandler, text = "The {glooth} has been my nemesis! It caused this strange transformation and now I dare not even walk the street at nights anymore." })
keywordHandler:addKeyword({ "glooth" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, that strange enticing stuff! It is incredibly versatile, so fascinatingly useful! And yet, and yet... <looks down at himself>" })
keywordHandler:addKeyword({ "potion" }, StdModule.say, { npcHandler = npcHandler, text = "That looks like {Alaistar}'s design, but it is much too unstable to use it! Quickly now, maybe there's a stabilising element that you forgot to add! Go back to my friends if you're unsure, they will know what to do. I hope." })
keywordHandler:addKeyword({ "particle accelerator" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, my latest invention when I was stilll above ground! A revolutionary principle, that accelerates and restructures the {glooth} particles according to temperature, coagents, and liquid formulas such as - <talks on and on>" })
keywordHandler:addKeyword({ "wife" }, StdModule.say, { npcHandler = npcHandler, text = "My beautiful, lovely {Emily}. Is she still alive? Did she forget me? ... I can't bear to think of it!" })
keywordHandler:addKeyword({ "rot" }, StdModule.say, { npcHandler = npcHandler, text = "These elementals seem to be attracted to this place, or me, I can't tell which. Perhaps they see me as one of theirs because of my {glooth} transformation. They are company of some sort at least. <sighs>" })
keywordHandler:addKeyword({ "factory" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, it was the pride of my days! An experimental {glooth} and working units production {factory} - nobody could construct metal golems like I did! <sadly> All in the past, now... all in the past." })
keywordHandler:addKeyword({ "alaistar" }, StdModule.say, { npcHandler = npcHandler, text = "I knew I could count on him to help me. There is no one like {Alaistar} when it comes to mixing potent fluids and liquids!" })
keywordHandler:addKeyword({ "emily" }, StdModule.say, { npcHandler = npcHandler, text = "I hope in {time} to tell her the truth in my {letters}, but for now, I have so much to tell her - so many years of silence to breach, so many things to learn!" })
keywordHandler:addKeyword({ "fyodor" }, StdModule.say, { npcHandler = npcHandler, text = "Please tell him that I am most grateful for him to copy out my {letters} to Carefew. It is a credit to his character that he does not take advantage of these strange circumstances to enrich himself, but chooses to be a herald of justice instead!" })
keywordHandler:addKeyword({ "graham" }, StdModule.say, { npcHandler = npcHandler, text = "A son! I have a son! <sadly> Oh, he is right in having rejected the fruitless hopes of seeing me again. It is too hard to bear." })
keywordHandler:addKeyword({ "maro" }, StdModule.say, { npcHandler = npcHandler, text = "It is good to know he can make spare parts for my sensitive equipment, I was running low on supplies. <coughs> And his maintenance advice is always appreciated." })
keywordHandler:addKeyword({ "mordecai" }, StdModule.say, { npcHandler = npcHandler, text = "We appreciated each other, though we never became quite as good friends as {Alaistar} and I." })
keywordHandler:addKeyword({ "virgil" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"It must be a deep-rooted dislike of my character. Why he constantly chooses to question the veracity of {Emily}, and rather believes me to be dead than alive, I will never understand. ...",
		"At least now he must regularly give {Emily} her due share of our fortune, when {Fyodor} has copied out one of my bank {letters} to him. I have at least that satisfaction.",
	},
})

-- npcType registering the npcConfig table
npcType:register(npcConfig)
