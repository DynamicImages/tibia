local internalNpcName = "A Goblin Exile"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 61,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Hello, hu-man! Away put your weapon, I am meaning no harm.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Goodbye, hu-man. Don't let {ogres} bite you.")
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Used to have one, when still in {city}. Left it behind. Now, old hermit waiting for {goblin} redemption I am. Nemmo Tokrok Argkaz Ar-Vanda Ho'Memot." })
keywordHandler:addKeyword({ "job" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Used to be philosopher priest shaman for East Waterwhirl clans! Keeper of sacredness! Truth teller! But this no say anything to you, hu-man. ...",
		"These days, me {exile} hermit waiting for new {time}. Keep things safe and hallow lost artefacts of {goblins}, for {Frog} God to look kindly on our last hope! ...",
		"{Frog} God leads me to places where find useful stuff needed for salvation of goblinkind. I pray, his golden eyes lead. I find. I hide.",
	},
})
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Hopefully, {time} near when goblinkind free again. Me await sign every day." })
keywordHandler:addKeyword({ "larek" }, StdModule.say, { npcHandler = npcHandler, text = "Fellow hu-man, hmm? Seen him write down things. Think he interested in Krailos. Pity {ogres} caught him." })
keywordHandler:addKeyword({ "vuzrog" }, StdModule.say, { npcHandler = npcHandler, text = "Who he? One {ogre} clan chieftain or other always about to wage war on other {ogre} clan. They all alike." })
keywordHandler:addKeyword({ "ghorza" }, StdModule.say, { npcHandler = npcHandler, text = "Heard of her. Shaman of Great Hunger. Clever ogress, but of unenlightened belief she devoted follower. Dark {times}, dark {times}." })
keywordHandler:addKeyword({ "mugruu" }, StdModule.say, { npcHandler = npcHandler, text = "{Ogre} doing trade? Maybe they able of learning after all." })
keywordHandler:addKeyword({ "grubokk" }, StdModule.say, { npcHandler = npcHandler, text = "That {name} of mine jailer now? I remember other {ogre} jailer. Bit him into shin before me went into {exile}. Heheh." })
keywordHandler:addKeyword({ "goblin" }, StdModule.say, { npcHandler = npcHandler, text = "For long {time}, {goblins} safe in mountains. Lived and prospered! Sang songs of golden {times}, passed on knowledge from old to new {goblins}! Then {ogres} came." })
keywordHandler:addKeyword({ "ogre" }, StdModule.say, { npcHandler = npcHandler, text = "Always hungry, always, take, kill, eat, destroy! Must have been spewn out by {Night Snake} to prey on poor {Frog} God children." })
keywordHandler:addKeyword({ "frog" }, StdModule.say, { npcHandler = npcHandler, text = "Holy, holy, holy. Poor {goblin} pray to {Frog} God for new {time} of {peace} for {goblins}!" })
keywordHandler:addKeyword({ "peace" }, StdModule.say, { npcHandler = npcHandler, text = "{Goblins} wait for Third {Time} of {Peace}. Will be end of world as we know it. {Frog} God will return to be tadpole, {Night Snake} will devour skies and die, and earth will be one with water again." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, text = "Peaceful and prosper. {Goblins} lived in harmony, unbeknownst by {ogres}. Then heavy {ogre} crashed into tunnel. Found tasty {goblin} squash! Begin of {goblin} ordeal." })
keywordHandler:addKeyword({ "sugatrap" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Visionary {goblin} {city} founder, led by {Frog} God golden eyes! Him charismatic as no {goblin} before and after! Everyone say 'I am {Sugatrap}', proverbial for I know right! ...",
		"Him do what right, no matter obstacles! Him sacrifice everything, him slay fiends, him eyes fixed on goal set! Him never stop!",
	},
})
keywordHandler:addKeyword({ "swordfish" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Him best friend of {Sugatrap}. Bravest {goblin} scout, master of disguise and fleet-footed! Found {city} founding stone! Protector of {city}! ...",
		"Dressed up as {ogre} girl to distract hungry {ogres} from holy food finders! ...",
		"Sang snarky songs to lure {ogres} away from wounded {Sugatrap}, then ran back and carried him to nearest hidden tunnel entrance! ...",
		"Lots more stories but no {time} to tell, hu-man!",
	},
})
keywordHandler:addKeyword({ "onyx" }, StdModule.say, { npcHandler = npcHandler, text = "Molten earth from fall of {Frog} God from sky. Old earth burned and bled, except where {Frog} God fell. Then cooled off again, slowly, bleeding stilled. Only {onyx} now to remember it happen." })
keywordHandler:addKeyword({ "obsidian" }, StdModule.say, { npcHandler = npcHandler, text = "Cooled fall of {Frog} God when he fell from sky, but chilled Fire Snake so it kept away from earth for long {time}. Second Age of {Peace}, but long before {time} of {goblins} and hu-mans." })
keywordHandler:addKeyword({ "crime" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"In youth, was blinded by wanting and arrogance. Overbearing. Thought I knew will of {Frog} God. ...",
		"Demanded first place as {goblin} chief from twin brother. Trial by ordeal which I lost. Went away to redeem self, searching for holy things lost.",
	},
})
keywordHandler:addKeyword({ "night snake" }, StdModule.say, { npcHandler = npcHandler, text = "No story to tell in dark {times}, not here. Might come when called! Suffice it to say that it chases {Frog} God and hates cool earth and water, no friend of {goblins}." })
keywordHandler:addKeyword({ "paradox" }, StdModule.say, { npcHandler = npcHandler, text = "Ah yes, very interesting it is! What we caught we not keep, what we keep, we not caught... what is caught that we keep? <sigh> {Ogre} not think this funny." })
keywordHandler:addKeyword({ "riddle" }, StdModule.say, { npcHandler = npcHandler, text = "Ah yes, very interesting it is! What we caught we not keep, what we keep, we not caught... what is caught that we keep? <sigh> {Ogre} not think this funny." })
keywordHandler:addKeyword({ "exile" }, StdModule.say, { npcHandler = npcHandler, text = "Used to have one, when still in {city}. Left it behind. Now, old hermit waiting for {goblin} redemption I am. Nemmo Tokrok Argkaz Ar-Vanda Ho'Memot." })
keywordHandler:addKeyword({ "runaway" }, StdModule.say, { npcHandler = npcHandler, text = "His {name} not told by {goblins} so not even {Night Snake} find trace of him. Him live in secret, even more than {exile} hermit me." })
keywordHandler:addKeyword({ "imprison" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Ah, me know him. Young {goblin} scholar, heart of philosopher. Best pupil he was! ...",
		"Him rally other {goblins} in {time} of need and bear their soul load. Sign of golden eyes looking on him, great deed and burden, oh yes.",
	},
})
keywordHandler:addKeyword({ "password" }, StdModule.say, { npcHandler = npcHandler, text = "Go to trusted friend in dark place to receive true word. Begone! (idle)" })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
