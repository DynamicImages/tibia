local internalNpcName = "Admiral Wyrmslicer"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 132,
	lookHead = 19,
	lookBody = 113,
	lookLegs = 112,
	lookFeet = 114,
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
npcHandler:setMessage(MESSAGE_GREET, "Greetings, |PLAYERNAME|. Have you anything to {report}?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye |PLAYERNAME|, you may leave.")
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am admiral of the Thaian fleet and commander of this fort and the local military." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Sooner or later {Carlin} will be nothing more than a footnote in history. Look at the size of our kingdom and compare it with {Carlin} ...",
		"One day they will accept that it is better to rejoin the kingdom and to combine our efforts and resources for the good of all.",
	},
})
keywordHandler:addKeyword({ "charlotta" }, StdModule.say, { npcHandler = npcHandler, text = "I believe she is this old healer in town. I don't think she is happy with our presence here but she did nothing yet that would justify to arrest her." })
keywordHandler:addKeyword({ "chondur" }, StdModule.say, { npcHandler = npcHandler, text = "I heard about that man. For some people he is some kind of father figure. If he should ever misuse that, we will take a closer look at him." })
keywordHandler:addKeyword({ "cult" }, StdModule.say, { npcHandler = npcHandler, text = "The talks about the {cult} are getting tiresome. There is no such thing. It is only another superstition here." })
keywordHandler:addKeyword({ "eleonore" }, StdModule.say, { npcHandler = npcHandler, text = "This young lady truly graces {Liberty Bay} with her presence. It is always a pleasure to meet her." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "{Excalibug} is an inspiring myth, but after all, only a myth." })
keywordHandler:addKeyword({ "explorer society" }, StdModule.say, { npcHandler = npcHandler, text = "We welcome the representatives of the society here and will do our best to support them." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "I am not familiar with witchcraft and sorcery. Perhaps you should ask someone else." })
keywordHandler:addKeyword({ "gossip" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Spare me the nonsense that people made up, like sinister cultists, {quara} infiltrators, {pirate} hideouts {voodoo} curses and whatnot! ...",
		"I've heard it all, and it is completely rubbish and a waste of my time! We have everything firmly under control. And to ensure this, I warn you not to talk to the townspeople about such issues!",
	},
})
keywordHandler:addKeyword({ "governor" }, StdModule.say, { npcHandler = npcHandler, text = "The {governor} is a fine man, and I do my best to support him in all his efforts." })
keywordHandler:addKeyword({ "isolde" }, StdModule.say, { npcHandler = npcHandler, text = "Competent and efficient. I give nothing about ugly rumours, and she never, ever, betrayed the trust put into her." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "LONG LIVE THE {KING}!" })
keywordHandler:addKeyword({ "liberty bay" }, StdModule.say, { npcHandler = npcHandler, text = "It might take some time, but with our guidance the city will flourish and prosper." })
keywordHandler:addKeyword({ "loveless" }, StdModule.say, { npcHandler = npcHandler, text = "Mr. {Loveless} has a sharp and quick mind. If he were no trader, he would have made a great officer." })
keywordHandler:addKeyword({ "theodore" }, StdModule.say, { npcHandler = npcHandler, text = "Mr. {Loveless} has a sharp and quick mind. If he were no trader, he would have made a great officer." })
keywordHandler:addKeyword({ "natives" }, StdModule.say, { npcHandler = npcHandler, text = "I don't want to hear talks about '{natives}' or such. We are all subjects of his majesty, the {King} of {Thais}." })
keywordHandler:addKeyword({ "pirate" }, StdModule.say, { npcHandler = npcHandler, text = "{Pirates} are vermin and we will wipe them from the map wherever they raise their ugly heads." })
keywordHandler:addKeyword({ "plantations" }, StdModule.say, { npcHandler = npcHandler, text = "There is always trouble at the {plantations}, either with the rotworms or with drunken or rebellious workers." })
keywordHandler:addKeyword({ "quara" }, StdModule.say, { npcHandler = npcHandler, text = "The {quara} are treacherous foes who don't fight with common tactics. This and the security of the seas, to which they can withdraw, make it difficult to handle them properly." })
keywordHandler:addKeyword({ "raymond striker" }, StdModule.say, { npcHandler = npcHandler, text = "Captain Striker is one of the more cunning {pirates}. Up to now, he managed to escape but sooner or later he will run out of luck." })
keywordHandler:addKeyword({ "rum" }, StdModule.say, { npcHandler = npcHandler, text = "{Rum} can be just as good for morale as it can be bad. It has to be administered with care." })
keywordHandler:addKeyword({ "sugar" }, StdModule.say, { npcHandler = npcHandler, text = "We need the {sugar}. We will ensure with everything that is at our command that the supply of {sugar} is kept up." })
keywordHandler:addKeyword({ "report" }, StdModule.say, { npcHandler = npcHandler, text = "I heard enough of the {gossip} and superstitions. I am fed up with that nonsense!" })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "{Thais} is of course the crown of our kingdom and the place our hearts will belong to forever." })
keywordHandler:addKeyword({ "tristan" }, StdModule.say, { npcHandler = npcHandler, text = "A fine knight indeed. I am very pleased with his efforts." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "The efforts {Venore} put into this city are admirable. It's only fair that they gain a certain profit from that." })
keywordHandler:addKeyword({ "voodoo" }, StdModule.say, { npcHandler = npcHandler, text = "Superstition! We have real sorcerers and none of them uses such prankish trickery." })
keywordHandler:addKeyword({ "wyrmslicer" }, StdModule.say, { npcHandler = npcHandler, text = "My family is respected for many deeds of heroism. There is a well-known dragon slayer in our bloodline which earned us that name of honour." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
