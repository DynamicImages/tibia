local internalNpcName = "Llathriel"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 63,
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

-- Greeting message
keywordHandler:addGreetKeyword({ "ashari" }, { npcHandler = npcHandler, text = "Greetings, |PLAYERNAME|." })
--Farewell message
keywordHandler:addFarewellKeyword({ "asgha thrazi" }, { npcHandler = npcHandler, text = "Goodbye, |PLAYERNAME|." })

npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye!")

npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|.")
keywordHandler:addKeyword({ "here/job" }, StdModule.say, { npcHandler = npcHandler, text = "I am a {mystic} of the {Cenath} caste." })
keywordHandler:addKeyword({ "mystic" }, StdModule.say, { npcHandler = npcHandler, text = "I connect beings. Souls. Lives. You {humans} call the {ceremony} a {wedding}." })
keywordHandler:addKeyword({ "wedding" }, StdModule.say, { npcHandler = npcHandler, text = "If you wish to initiate a marriage {ceremony}, each of you need to give me a blank {wedding} {ring} and a box with a {wedding} {outfit}. |PLAYERNAME|, do you have a {wedding} {ring} and {outfit} with you and can give them to me now?" })
keywordHandler:addKeyword({ "cenath" }, StdModule.say, { npcHandler = npcHandler, text = "Not all {Cenath} are as arrogant as our reputation suggests. However, there is sadly some truth in this stereotype." })
keywordHandler:addKeyword({ "ring" }, StdModule.say, { npcHandler = npcHandler, text = "Support the local elfish economy! Briasol here in Ab'Dendriel just happens to have some in stock." })
keywordHandler:addKeyword({ "outfit" }, StdModule.say, { npcHandler = npcHandler, text = "You can buy a box with your {wedding} {outfit} from the tailor Norbert in Venore." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Llathriel Hopedawner." })
keywordHandler:addKeyword({ "elves/elf" }, StdModule.say, { npcHandler = npcHandler, text = "Our people are the children of light and darkness, the heirs of dusk and dawn." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "If you're indicating that our underground tunnels were dug by {dwarfs}, you're wrong. We just used what was already there. It is not our way to force nature to our will!" })
keywordHandler:addKeyword({ "humans" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"I've lived among {humans} for a while and get along with most of them.",
		"venore",
		"I cannot understand how one could possibly reside above a swamp. The rotten stench offends my nose even from the {dwarf} bridge.",
	},
})
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "The druids of {Carlin} are striving to live in peace with nature and they're doing quite well, for {humans}." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "Don't mention that filth hole in front of me!" })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "I've heard your legends about that. You {humans} always believe that power is to be gained through wielding metal. If you lived as long as we do, you would be wiser." })
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, text = "{Magic} surrounds us constantly. Some beings have receptors for this kind of power, like us {Cenath}." })
keywordHandler:addKeyword({ "abdaisim" }, StdModule.say, { npcHandler = npcHandler, text = "Unfortunately they left us long ago. But I believe some day we will be united again with both {Abdaisim} and the long lost {Teshial}." })
keywordHandler:addKeyword({ "teshial" }, StdModule.say, { npcHandler = npcHandler, text = "The {Teshial} had impressive powers over dreams and could work their {magic} in them. Even though they are physically absent, I believe they still exercise their influence over our dreams." })
keywordHandler:addKeyword({ "asha thrazi/bye/farewell" }, StdModule.say, { npcHandler = npcHandler, text = "Asha Thrazi, human child." })
keywordHandler:addKeyword({ "ceremony" }, StdModule.say, { npcHandler = npcHandler, text = "If you wish to initiate a marriage {ceremony}, each of you need to give me a blank {wedding} {ring} and a box with a {wedding} {outfit}. |PLAYERNAME|, do you have a {wedding} {ring} and {outfit} with you and can give them to me now?" })
keywordHandler:addKeyword({ "citizen/member/home/inhabitants" }, StdModule.say, { npcHandler = npcHandler, text = "To become a child of light and darkness you have to pass through the {labyrinth}. Enter the teleporter in the middle and you are one of us." })
keywordHandler:addKeyword({ "labyrinth" }, StdModule.say, { npcHandler = npcHandler, text = "You can find it within the city walls in the south-west. The bushes there grow very fast so you would be well advised to take a machete to get through them." })
keywordHandler:addKeyword({ "crunor" }, StdModule.say, { npcHandler = npcHandler, text = "Praise him! The life-giving father of trees. Though many elves have abandoned their belief in our Gods, I worship {Crunor}, {Nera}, {Priyla} and {Krynierr}." })
keywordHandler:addKeyword({ "nera" }, StdModule.say, { npcHandler = npcHandler, text = "She's the lady of spring. Just look around you and see her work her {magic}! Haven't you ever wondered why Ab'Dendriel is always blooming, always green?" })
keywordHandler:addKeyword({ "priyla" }, StdModule.say, { npcHandler = npcHandler, text = "The daughter of the stars and closely related to mystery and {magic}. What a gift she has given to us!" })
keywordHandler:addKeyword({ "krynierr" }, StdModule.say, { npcHandler = npcHandler, text = "He is also known as 'the silver tongue'. Without his inspiration, poetry, love and music would be unknown art forms in Tibia. He enriches our spiritual lives." })
keywordHandler:addKeyword({ "deraisim" }, StdModule.say, { npcHandler = npcHandler, text = "Our {Deraisim} brothers and sisters are skilled huntsmen and providers of food." })
keywordHandler:addKeyword({ "divorces" }, StdModule.say, { npcHandler = npcHandler, text = "A divorce? You {humans} never cease to amaze me. Sorry, but what I have bound is meant to last for eternity. Maybe you'll find another priest for that if you're desperate enough." })
keywordHandler:addKeyword({ "king/tibianus" }, StdModule.say, { npcHandler = npcHandler, text = "From what {humans} tell me, he is supposed to be a wise man. To us elves he seems like a young and inexperienced adolescent" })
keywordHandler:addKeyword({ "kuridai" }, StdModule.say, { npcHandler = npcHandler, text = "The {Kuridai} are quite hot-tempered, especially for elves. They would never accept {humans} in Ab'dendriel if it wasn't for the other castes, who protect your interests." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "I heard the new human settlement in the west has become independent from the human empire." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Love is timeless. At least for elves. {Humans} may have a different view on that." })
npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell then..")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
