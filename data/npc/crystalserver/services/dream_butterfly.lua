local internalNpcName = "Dream Butterfly"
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
	lookHead = 60,
	lookBody = 24,
	lookLegs = 38,
	lookFeet = 0,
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

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Hello, stranger, stranger, stranger...")
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "A {dream} we are, all are, dear {dream}; dear, {dream}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Dancing the end to the beginning to the end, endless ending beginning {again}." })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, many things, many, many! Bad {dreams} to {soothe}, broken {dreams} to {mend}, or cleanse the land from {horrors} and {fears}. Choose, choose!" })
keywordHandler:addKeyword({ "mission" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"It melted, wilted, was lost, lost, lost? Let's whirl and purl and weave another {dream} {sand} sieve... Here it is. You may leave!",
		"But you have one to sift {sand}, friend. So don't delay, go now, go away!",
	},
})
keywordHandler:addKeyword({ "soothe" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Did you not find what you seek? Use the {pan}! The {dream} {sand}, the {sand}, is in the waters, the waters of the mountain river, quiver, shiver ...",
		"The {blossoms} like fine water spray, they live alone near a water or bay, and a strange thing, an eerie song they {sing}!",
	},
})
keywordHandler:addKeyword({ "blossoms" }, StdModule.say, { npcHandler = npcHandler, text = "Listen! The {blossoms} like fine water spray, they live alone near a water or bay, and a strange thing, an eerie song they {sing}!" })
keywordHandler:addKeyword({ "pan" }, StdModule.say, { npcHandler = npcHandler, text = "It's too exhausting for us to purl another {dream} {sand} {pan} this fast, this fast. Only later, a little later." })
keywordHandler:addKeyword({ "fear" }, StdModule.say, { npcHandler = npcHandler, text = "You killed many fierce a {fear}, my dear. Want to face it {again}, {again}?" })
keywordHandler:addKeyword({ "any word" }, StdModule.say, { npcHandler = npcHandler, text = "Mumble, bumble... Say it clear so we may hear!" })
keywordHandler:addKeyword({ "again" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, the land must breathe {again}, be easy {again}! Go now, go kill at will many a {fear}, my dear!" })
keywordHandler:addKeyword({ "mend" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, my friend, you want to {mend} broken {dreams} {again}, {again}?" })
keywordHandler:addKeyword({ "horrors" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"You know what they do; so do to them as they did to us - kill, kill, bye, bye!",
		"You went to kill the {horrors}, {horrors}? Let's see, let's see, hee, hee!",
	},
})
keywordHandler:addKeyword({ "random word" }, StdModule.say, { npcHandler = npcHandler, text = "You mumble so, so, so... yes or no?" })
keywordHandler:addKeyword({ "dream" }, StdModule.say, { npcHandler = npcHandler, text = "We {dream} you {dream} us, what goes around comes around, around, around." })
keywordHandler:addKeyword({ "sleepwalking" }, StdModule.say, { npcHandler = npcHandler, text = "Dancing between the heartbeats of time, time, time." })
keywordHandler:addKeyword({ "dance" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, yes... all that is {dances} all that is." })
keywordHandler:addKeyword({ "pendulum" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, ah! It swings sideways to the heart beat, so it does, so it does... it alters the melody, the dancers, yes, yes. Be careful with it!" })
keywordHandler:addKeyword({ "sing" }, StdModule.say, { npcHandler = npcHandler, text = "Secret, secret... the melody we hum, we hum, for the {dance}, the {dance}. You cannot hear it, alas, alas." })
keywordHandler:addKeyword({ "morax" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, ah, lost his way, gone astray, fell a prey, fell a prey to the dark." })
keywordHandler:addKeyword({ "sand" }, StdModule.say, { npcHandler = npcHandler, text = "The {dream} {sand}, the {sand}, is in the waters, the waters of the mountain river, quiver, shiver ..." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
