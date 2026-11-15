local internalNpcName = "Larfion The Shaman"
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
	lookHead = 79,
	lookBody = 78,
	lookLegs = 77,
	lookFeet = 94,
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
npcHandler:setMessage(MESSAGE_GREET, "I greet you - and I have to ask you to... just tell me if you have {something} for me.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Yes, yes erm - goodbye.")
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm the spiritual guide and keeper of knowledge for this {community}." })
keywordHandler:addKeyword({ "community" }, StdModule.say, { npcHandler = npcHandler, text = "We are the shame born, the repenters, the pardoners. The sins of our {ancestors} are the poison in our souls and our shame in the eyes of those born in the light of the {suns}." })
keywordHandler:addKeyword({ "ancestors" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Our {ancestors} were outcasts and evil. We still bear their taint and shame. No such sinner is allowed in our ranks, but we welcome all those born down here.",
		"Only who is of the second generation can atone for the unspeakable sins that led to the punishment of the {ancestors}.",
	},
})
keywordHandler:addKeyword({ "suns" }, StdModule.say, { npcHandler = npcHandler, text = "The {suns} are the eternal eyes of the {great judge}. He who is the justice of the {purified}." })
keywordHandler:addKeyword({ "great judge" }, StdModule.say, { npcHandler = npcHandler, text = "The {suns} are the eternal eyes of the {great judge}. He who is the justice of the {purified}." })
keywordHandler:addKeyword({ "purified" }, StdModule.say, { npcHandler = npcHandler, text = "All those who are born without sin in the light of the {suns} are {purified} in death. Unlike us {tainted} ones." })
keywordHandler:addKeyword({ "tainted" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"We are unclean because of the sins of our {ancestors}. In this harsh afterworld we are allowed to distance us from the {ancestors} and atone for their sins. If we die here, we are damned into nothingness.",
		"Only if we live in purity and humility, we might find pardon in the eyes of the {lightborn}.",
	},
})
keywordHandler:addKeyword({ "lightborn" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Those who are born under the light of the {suns}, are born pure. Unlike us. They live a life in light, splendour and without hunger, thirst or fear. They are wise and just and watching us.",
		"If they deem us worthy, they will take us into the light on the day of the {prophecy}.",
	},
})
keywordHandler:addKeyword({ "prophecy" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Our {ancestors} were soaked with evil. They were vile criminals that were cast out of the light and the lands of splendour that the {ancestors} called {Abar Dendri}.",
		"The wise judges of {Abar Dendri} spoke justice and they spoke true. No outcast was ever to see the light of the {suns} again. No single life could atone for their sins.",
		"Through those wise words they gave a clue. A shed of hope which they bestowed upon the sinners in their wisdom and mercy.",
		"But they were blinded by the darkness of the afterworld, they have been banished and their minds were clouded by the evil of their sins.",
		"Only Feridil of the second generation was enlightened enough to see what those words meant. He gathered the second born, slew the sinners and drove off those who escaped to cast them deeper into darkness.",
		"Then the {great judge} spoke to him in a vision. He showed him the path to salvation by purifying the blood by generations of {atonement}.",
	},
})
keywordHandler:addKeyword({ "abar dendri" }, StdModule.say, { npcHandler = npcHandler, text = "{Abar Dendri} it is! As the words of the repenters that came before us told us. It is the land of plenty, without any need and where the light always shines and it is warm without a fire." })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, text = "{Abar Dendri} it is! As the words of the repenters that came before us told us. It is the land of plenty, without any need and where the light always shines and it is warm without a fire." })
keywordHandler:addKeyword({ "atonement" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"In their wisdom the wise of {Abar Dendri} provided the children of the sinners with an harsh environment to work off the sins through hard work.",
		"With every drop of sweat and blood that is shed in our suffering a little bit of the {ancestors} sinfulnesses is driven out.",
		"Only by enduring this trial we can better ourself. It is a slow process, since obviously the {ancestors}' sins were grave.",
		"If we needed any proof for that, the fact that the wise of {Abar Dendri} have not yet deemed us worthy to return into the light should show any doubter that we are not cleansed yet.",
	},
})
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, text = "We are not worthy to be {elves}, perhaps one day the children of our children might see the light again. We have to suffer for our children and for a better future for them." })
keywordHandler:addKeyword({ "bonus" }, StdModule.say, { npcHandler = npcHandler, text = "Talk to Ashari over there." })
keywordHandler:addKeyword({ "something" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, well you see, I am... waiting for {something}. Did Ashari tell you anything? Or ask you to do {something}?" })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, well you see, I am... waiting for {something}. Did Ashari tell you anything? Or ask you to do {something}?" })
keywordHandler:addKeyword({ "task" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, well you see, I am... waiting for {something}. Did Ashari tell you anything? Or ask you to do {something}?" })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, well you see, I am... waiting for {something}. Did Ashari tell you anything? Or ask you to do {something}?" })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
