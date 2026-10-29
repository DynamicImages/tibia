local internalNpcName = "Jimmy"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 152,
	lookHead = 0,
	lookBody = 19,
	lookLegs = 38,
	lookFeet = 0,
	lookAddons = 3,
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
npcHandler:setMessage(MESSAGE_GREET, "Hello my friend. What's up?")
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Guess what? I'm a thief!" })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "People call me Jimmy Swiftfinger." })
keywordHandler:addKeyword({ "ninja" }, StdModule.say, { npcHandler = npcHandler, text = "What's that? Never heard of it." })
keywordHandler:addKeyword({ "yalahar" }, StdModule.say, { npcHandler = npcHandler, text = "This city is a huge jail with its keepers in the middle. I've never seen its former brilliance so I rather see it in a negative light." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "Some dwarfs live in Yalahar but they are not very talkative. I have no clue where they came from." })
keywordHandler:addKeyword({ "beregar" }, StdModule.say, { npcHandler = npcHandler, text = "Never heard of that." })
keywordHandler:addKeyword({ "mistrock" }, StdModule.say, { npcHandler = npcHandler, text = "This island is weird. It's definitely no ordinary mist that covers the island most of the days. To me it looks more like....steam from a chimney." })
keywordHandler:addKeyword({ "fenrock" }, StdModule.say, { npcHandler = npcHandler, text = "I've never been there because there is no reason to go. It is cold and the island is small and meagre." })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "We had a deal and I kept my word, so what do you want? You'd better leave now." })
keywordHandler:addKeyword({ "assassin" }, StdModule.say, { npcHandler = npcHandler, text = "I don't kill people." })
keywordHandler:addKeyword({ "alchemist quarter" }, StdModule.say, { npcHandler = npcHandler, text = "I was a little boy when the quarter blew up. It was a huge explosion and the stench was evil. No one made it out there alive. Every living being mutated into some monster." })
keywordHandler:addKeyword({ "factory quarter" }, StdModule.say, { npcHandler = npcHandler, text = "What are they producing there anyway? Tell me if you find out." })
keywordHandler:addKeyword({ "magic quarter" }, StdModule.say, { npcHandler = npcHandler, text = "I sneaked in once. You have to know that it is not allowed for 'normal' citizens like me to enter. They carry out dark experiments there, that's for sure." })
keywordHandler:addKeyword({ "cemetery quarter" }, StdModule.say, { npcHandler = npcHandler, text = "No one knows what really happened there. The whole quarter is overrun with undead and demonic creatures. It's the work of the mages if you ask me." })
keywordHandler:addKeyword({ "sunken quarter" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"A smart person like you has surely seen that most of the city has grown larger than the island it was built on. The Yalahari built metal construction to enlarge the city. ...",
		"Well, in the case of the sunken quarter, it didn't work out. The whole quarter broke away and sunk into the sea.",
	},
})
keywordHandler:addKeyword({ "foreigner quarter" }, StdModule.say, { npcHandler = npcHandler, text = "The foreigner quarter is almost as shabby as the trade quarter. Be careful there or you might get in trouble." })
keywordHandler:addKeyword({ "arena quarter" }, StdModule.say, { npcHandler = npcHandler, text = "I like the zoo quarter. I often go there and watch the animals. One advice, though: Stay away from the arena! The gladiators there are always up for a fight and there are rumours about some very strong undead gladiators deep down under the arena." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
