local internalNpcName = "Frank The Plank"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 128,
	lookHead = 0,
	lookBody = 87,
	lookLegs = 108,
	lookFeet = 0,
	lookAddons = 1,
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
npcHandler:setMessage(MESSAGE_GREET, "Hello, friend! Norman told me someone would bring us supplies. Do you have a pathfinder kit with you?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Bye, |PLAYERNAME|.")
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Hello again, |PLAYERNAME|. Your {job} is done here for today. Thanks again and go back to Norman." })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "Hello again, |PLAYERNAME|. Your {job} is done here for today. Thanks again and go back to Norman." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "Best place to live in. Thrivin' city. Best manufacturers of wood, famous for its 'haute cuisine' Venorean spice and has got the nicest shops with lots of frills for the lady while a man can enjoy a quiet game o' cards or {dograces}, if ya get my drift." })
keywordHandler:addKeyword({ "dograces" }, StdModule.say, { npcHandler = npcHandler, text = "Our {Venore}'s the only city with an official gambling license. Famous for its {dog races} throughout Tibia's lands! ... You'll find the races in the city centre. For a small fee, I can name ye the dog that's sure to win. <winks>" })
keywordHandler:addKeyword({ "dog races" }, StdModule.say, { npcHandler = npcHandler, text = "Our {Venore}'s the only city with an official gambling license. Famous for its {dog races} throughout Tibia's lands! ... You'll find the races in the city centre. For a small fee, I can name ye the dog that's sure to win. <winks>" })
keywordHandler:addKeyword({ "swamp" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Nice place, ain't it? See the specialty of {Venore}, the spice weed? Only grows here in our {swamp}. Delicious stuff. ...",
		"Mind you, there were some nasty {creatures} on the loose before the wizards cleared the area and {Venore} was built. But that's long ago.",
	},
})
keywordHandler:addKeyword({ "creatures" }, StdModule.say, { npcHandler = npcHandler, text = "Well, there are some that like to live in the deep o' the {swamp}. {Orcs}, {trolls}, some nasty {elves} in the southeast, and some {ratpeople} underground. Vicious stuff, those. Keep stealin' things and sabotagin' our production sites." })
keywordHandler:addKeyword({ "orc" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"{Orcs}? Common as dirt. Find them everywhere in Tibia. They got a camp on the northeastern coast, close to our production site, but they keep to themselves mostly. ...",
		"Still, don't like 'em. They smell like old socks and collect skulls and bones. Nasty.",
	},
})
keywordHandler:addKeyword({ "troll" }, StdModule.say, { npcHandler = npcHandler, text = "Yeah, got {trolls} here, too. They smell almost as bad as {orcs} and have a brain the size of a pea. People say the {trolls} got a real cosy underground settlement tunnelled out just south of {Venore} and that the entrance's someplace in the southern {swamp}." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Some say {elves} are nice folk when you get to know 'em, but that's not the kind of {elves} that live in the southeastern {swamp}! ...",
		"They don't like strangers and keep to themselves in that fortress of theirs, Shadowthorn. Stay out of their way if you value your life.",
	},
})
keywordHandler:addKeyword({ "ratpeople" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Hah! The plague o' the {swamps}, they are. Tunnelling everywhere, worse 'n {trolls}. Thievin' little eels. ...",
		"They steal all kinds of stuff from us. Especially the little coryms, they're worse than magpies - steal everything that's not nailed down.",
	},
})

-- npcType registering the npcConfig table
npcType:register(npcConfig)
