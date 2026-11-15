local internalNpcName = "Eirik"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 251,
	lookHead = 79,
	lookBody = 116,
	lookLegs = 116,
	lookFeet = 116,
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
npcHandler:setMessage(MESSAGE_GREET, "LONG LIVE {JARL} {SVEN}, THE YOUNGER!")
npcHandler:setMessage(MESSAGE_FAREWELL, "MAY YOUR {WEAPON} ALWAYS BE SHARP!")
keywordHandler:addKeyword({ "how are you" }, StdModule.say, { npcHandler = npcHandler, text = "I am healthy and vigilant. Always ready to make some {raiders} one head smaller." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I AM A {BARBARIAN}! {Names} are of no concern during work!! If somebody is calling for help, I will come." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "It's my duty to protect {Svargrond} and its citizens." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "I am busy. Please ask the citizens for {news}." })
keywordHandler:addKeyword({ "rumour" }, StdModule.say, { npcHandler = npcHandler, text = "I have no time to natter. Ask the citizens for {rumours}." })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "{Iskan} told me that he has trouble with one of his {dogs}. I think he could need some help." })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "{Iskan} told me that he has trouble with one of his {dogs}. I think he could need some help." })
keywordHandler:addKeyword({ "guard" }, StdModule.say, { npcHandler = npcHandler, text = "I am a {guard} and proud to be a {barbarian}." })
keywordHandler:addKeyword({ "castle" }, StdModule.say, { npcHandler = npcHandler, text = "You mean Frost Manor? It is the guildhall on top of the cliff." })
keywordHandler:addKeyword({ "graveyard" }, StdModule.say, { npcHandler = npcHandler, text = "The sea is our {graveyard}! Our last journey to {Everspring}." })
keywordHandler:addKeyword({ "sewers" }, StdModule.say, { npcHandler = npcHandler, text = "We don't have {sewers} here in {Svargrond}. Some Carliners told me about that invention. Sounds expedient." })
keywordHandler:addKeyword({ "rebellion" }, StdModule.say, { npcHandler = npcHandler, text = "Who is up for a {rebellion}? Surely no one here in {Svargrond}." })
keywordHandler:addKeyword({ "resistance" }, StdModule.say, { npcHandler = npcHandler, text = "The {raiders} attack us regularly but with that strategical good position of the {city} it is easy to hold them off." })
keywordHandler:addKeyword({ "scum" }, StdModule.say, { npcHandler = npcHandler, text = "We will get rid of all that raider {scum}." })
keywordHandler:addKeyword({ "haunted" }, StdModule.say, { npcHandler = npcHandler, text = "Some people say that {Helheim} is a {haunted} place because there is a rock that looks like a skull. Just a tale to scare kids if you ask me." })
keywordHandler:addKeyword({ "undead" }, StdModule.say, { npcHandler = npcHandler, text = "Some people say that {Helheim} is a {haunted} place because there is a rock that looks like a skull. Just a tale to scare kids if you ask me." })
keywordHandler:addKeyword({ "demon" }, StdModule.say, { npcHandler = npcHandler, text = "We have {tales} about dark, evil creatures that can kill dozens of brave warriors in a blink of an eye. I'm glad that these are only {tales}." })
keywordHandler:addKeyword({ "tales" }, StdModule.say, { npcHandler = npcHandler, text = "Once upon a time there was ..... WHO DO YOU THINK I AM! GO TO YOUR GRANDMOTHER FOR SUCH THINGS!! (idle)" })
keywordHandler:addKeyword({ "captain" }, StdModule.say, { npcHandler = npcHandler, text = "Let me think......where could a {captain} be??? Think twice before you ask me silly questions!!! (idle)" })
keywordHandler:addKeyword({ "barbara" }, StdModule.say, { npcHandler = npcHandler, text = "Is that a {name}?? Maybe it originates from '{barbarian}'. I have to think about that... bye! (idle)" })
keywordHandler:addKeyword({ "noise" }, StdModule.say, { npcHandler = npcHandler, text = "You heard something?? ALARM, RAIDER ATTACK!! (idle)" })
keywordHandler:addKeyword({ "breasts" }, StdModule.say, { npcHandler = npcHandler, text = "NOT ME! With that thick fur clothes we are wearing, it is not easy to see... er... female characteristics." })
keywordHandler:addKeyword({ "busty" }, StdModule.say, { npcHandler = npcHandler, text = "NOT ME! With that thick fur clothes we are wearing, it is not easy to see... er... female characteristics." })
keywordHandler:addKeyword({ "green ferrets" }, StdModule.say, { npcHandler = npcHandler, text = "Never heard of it. Is this some kind of a tree?" })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = "Good idea, how many people do we need for an {army}? Maybe you can recruit a few hundreds of your friends? *GIGGLE*" })
keywordHandler:addKeyword({ "husky" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The huskies here at {Svargrond} are allowed to roam as they like. ...",
		"If they irritate you, hit them and they will run away. But be careful not to kill them if you don't want to get in trouble.",
	},
})
keywordHandler:addKeyword({ "dog" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The huskies here at {Svargrond} are allowed to roam as they like. ...",
		"If they irritate you, hit them and they will run away. But be careful not to kill them if you don't want to get in trouble.",
	},
})
keywordHandler:addKeyword({ "mammoth" }, StdModule.say, { npcHandler = npcHandler, text = "Great animals and very tasty." })
keywordHandler:addKeyword({ "seals" }, StdModule.say, { npcHandler = npcHandler, text = "You find them all around the Ice Islands. These damn Venorians hunt them with no mercy. I heard that {Siflind} wanted to do something against that." })
keywordHandler:addKeyword({ "penguin" }, StdModule.say, { npcHandler = npcHandler, text = "Weird animals. Half fish half bird. They are all around here." })
keywordHandler:addKeyword({ "ice golem" }, StdModule.say, { npcHandler = npcHandler, text = "Let me tell you something. There are so many dangers around here that a wandering ice block couldn't scare me." })
keywordHandler:addKeyword({ "frost giants" }, StdModule.say, { npcHandler = npcHandler, text = "Big, stupid, dangerous and they live on {Tyrsung}. Nothing more to say about them." })
keywordHandler:addKeyword({ "chakoya" }, StdModule.say, { npcHandler = npcHandler, text = "These {chakoyas} are nasty little creatures. Not very dangerous for an ambitious fighter but still nasty." })
keywordHandler:addKeyword({ "dragons" }, StdModule.say, { npcHandler = npcHandler, text = "A special kind of them lives on {Okolnir}, the frost {dragons}. They adapted well to the cold conditions here." })
keywordHandler:addKeyword({ "geyser" }, StdModule.say, { npcHandler = npcHandler, text = "I heard about that phenomenon. It's a pity that you can only find them on {Okolnir}. As this is the home of the frost {dragons}, it would be suicide to go there." })
keywordHandler:addKeyword({ "zora" }, StdModule.say, { npcHandler = npcHandler, text = "Never heard that {name}." })
keywordHandler:addKeyword({ "baltim" }, StdModule.say, { npcHandler = npcHandler, text = "Never heard that {name}." })
keywordHandler:addKeyword({ "nor" }, StdModule.say, { npcHandler = npcHandler, text = "Mhmmm, {Nor}? Nobody with that {name} lives here in {Svargrond}. Maybe he is one of the southerners that came here." })
keywordHandler:addKeyword({ "hjaern" }, StdModule.say, { npcHandler = npcHandler, text = "It's a sacred place for us! Our shamans live there. Ask {Iskan} if you want to go there." })
keywordHandler:addKeyword({ "bertha" }, StdModule.say, { npcHandler = npcHandler, text = "She trades with general goods. You can find her in her shop near the harbour." })
keywordHandler:addKeyword({ "nilsor" }, StdModule.say, { npcHandler = npcHandler, text = "He is one of our shamans that live on {Nibelor}." })
keywordHandler:addKeyword({ "dankwart" }, StdModule.say, { npcHandler = npcHandler, text = "He is the keeper of our {Tavern}. No need to explain where you find him." })
keywordHandler:addKeyword({ "hawkyr" }, StdModule.say, { npcHandler = npcHandler, text = "He is the {paladin} {trainer}. You find him near the {arena}." })
keywordHandler:addKeyword({ "iskan" }, StdModule.say, { npcHandler = npcHandler, text = "He is the {leader} of the {dog} {sled}. Last time I saw him he was with his {dogs} on the shelf ice north of the harbour." })
keywordHandler:addKeyword({ "jessica" }, StdModule.say, { npcHandler = npcHandler, text = "She is the {leader} of the Carlin traders. She spends most of her time in the {jewellery} store which is also the bank of {Svargrond}. You find it south of the road between the harbour and the {depot}." })
keywordHandler:addKeyword({ "kjesse" }, StdModule.say, { npcHandler = npcHandler, text = "You can find him at the temple to the west. He is the shaman of {Svargrond}." })
keywordHandler:addKeyword({ "lurik" }, StdModule.say, { npcHandler = npcHandler, text = "He is the representative of the explorer's society here in {Svargrond}. You find him south of the road between the harbour and the {depot}." })
keywordHandler:addKeyword({ "nelly" }, StdModule.say, { npcHandler = npcHandler, text = "She is the {post} office clerk. Follow the moaning and you will find her." })
keywordHandler:addKeyword({ "robert" }, StdModule.say, { npcHandler = npcHandler, text = "HAA, he thinks his {weapons} are the best!! Too weak to hold a real {barbarian} axe! You find him near the {arena}." })
keywordHandler:addKeyword({ "romir" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"He is an old hermit who lives in a hut on the elevated plain north of {Svargrond} . He is some kind of male witch, you know what I mean? ...",
		"He knows {magic} and all that. Maybe he teaches his knowledge to others.",
	},
})
keywordHandler:addKeyword({ "thorwulf" }, StdModule.say, { npcHandler = npcHandler, text = "He is the {trainer} for {knights}. You find him near the {arena}." })
keywordHandler:addKeyword({ "siflind" }, StdModule.say, { npcHandler = npcHandler, text = "Ohh, old mother {Siflind}! She is a lovely shaman. You find her on {Nibelor}." })
keywordHandler:addKeyword({ "raiders" }, StdModule.say, { npcHandler = npcHandler, text = "In fact they are also {barbarians}. The difference is that WE are civilised and THEY are not!" })
keywordHandler:addKeyword({ "elf" }, StdModule.say, { npcHandler = npcHandler, text = "Too weak to hold a real {weapon} and too soft for the climate here. I've never seen one." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "How can somebody of that size drink that much?? I met a {dwarf} once but my memory of this evening is a little bit clouded." })
keywordHandler:addKeyword({ "svargrond" }, StdModule.say, { npcHandler = npcHandler, text = "{Svargrond} is the only {city} here. Do you want to know where to find a shop, a {trainer} for a profession or a guildhall?" })
keywordHandler:addKeyword({ "hrodmir" }, StdModule.say, { npcHandler = npcHandler, text = "This big, icy rock you're standing at right now. The {raiders} live in the middle and south of the big {Formorgar} glacier." })
keywordHandler:addKeyword({ "formorgar" }, StdModule.say, { npcHandler = npcHandler, text = "There are valuable ores in the {mines} under the {Formorgar} glacier. But nobody who has ever tried to gather some has ever come back. I have no clue what's going on down there." })
keywordHandler:addKeyword({ "fimbul" }, StdModule.say, { npcHandler = npcHandler, text = "{Fimbul} Shelf is the {name} of the big shelf ice west of {Svargrond}. A good spot to go ice fishing." })
keywordHandler:addKeyword({ "grimlund" }, StdModule.say, { npcHandler = npcHandler, text = "Stay away from there! It's the home of the {chakoyas}." })
keywordHandler:addKeyword({ "nibelor" }, StdModule.say, { npcHandler = npcHandler, text = "It's a sacred place for us! Our shamans live there. Ask {Iskan} if you want to go there." })
keywordHandler:addKeyword({ "tyrsung" }, StdModule.say, { npcHandler = npcHandler, text = "That is the big island east of {Hrodmir}. Venorian hunters settled there ..... or maybe they got eaten up by the {frost giants}." })
keywordHandler:addKeyword({ "okolnir" }, StdModule.say, { npcHandler = npcHandler, text = "The third biggest island of all Ice Islands. Home of the frost {dragons}. Give me your money if you want to go there, you won't need it afterwards." })
keywordHandler:addKeyword({ "helheim" }, StdModule.say, { npcHandler = npcHandler, text = "A small island north east of {Tyrsung}. Nothing important there. Maybe one of the fishermen can bring you there if you like to go." })
keywordHandler:addKeyword({ "camps" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The raider {camps} are south of {Hrodmir}. The tribe to the east lives in a glacier cave. They call their settlement Ragnir. ...",
		"The most southern camp is called Krimhorn and the raider caves to the west are called Bittermor.",
	},
})
keywordHandler:addKeyword({ "join" }, StdModule.say, { npcHandler = npcHandler, text = "Go find {Sven} our {jarl} if you want to {join} our community. At this time he should be at the {tavern}. Follow the main road to the west and at the furrier quarter turn south." })
keywordHandler:addKeyword({ "barbarian" }, StdModule.say, { npcHandler = npcHandler, text = "Go find {Sven} our {jarl} if you want to {join} our community. At this time he should be at the {tavern}. Follow the main road to the west and at the furrier quarter turn south." })
keywordHandler:addKeyword({ "jarl" }, StdModule.say, { npcHandler = npcHandler, text = "Our {leader} is {Jarl} {Sven} the Younger! You find him in the {tavern} west of the {city}." })
keywordHandler:addKeyword({ "leader" }, StdModule.say, { npcHandler = npcHandler, text = "Our {leader} is {Jarl} {Sven} the Younger! You find him in the {tavern} west of the {city}." })
keywordHandler:addKeyword({ "sven" }, StdModule.say, { npcHandler = npcHandler, text = "{Sven} the Younger is our {jarl}. At this time he should be at the {tavern}. Follow the main road to the west and at the furrier quarter turn south." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, text = "{Svargrond} is the only {city} here. Do you want to know where to find a shop, a {trainer} for a profession or a guildhall?" })
keywordHandler:addKeyword({ "guild" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The {guild} masters for {paladins} and {knights} are at the {arena}, the shamans on {Nibelor} surely can teach {druids} new things ...",
		"and {Romir} the old hermit who lives in a cave north of {Svargrond} may have some knowledge concerning {magic}.",
	},
})
keywordHandler:addKeyword({ "trainer" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The {guild} masters for {paladins} and {knights} are at the {arena}, the shamans on {Nibelor} surely can teach {druids} new things ...",
		"and {Romir} the old hermit who lives in a cave north of {Svargrond} may have some knowledge concerning {magic}.",
	},
})
keywordHandler:addKeyword({ "queen" }, StdModule.say, { npcHandler = npcHandler, text = "Who?" })
keywordHandler:addKeyword({ "cult" }, StdModule.say, { npcHandler = npcHandler, text = "Let me think .......... Yes there have been a bunch of strange looking guys passing {Svargrond} and heading for the old {mines}. It somehow reminded me of a {cult}." })
keywordHandler:addKeyword({ "mines" }, StdModule.say, { npcHandler = npcHandler, text = "There are valuable ores in the {mines} under the {Formorgar} glacier. But nobody who has ever tried to gather some has ever come back. I have no clue what's going on down there." })
keywordHandler:addKeyword({ "everspring" }, StdModule.say, { npcHandler = npcHandler, text = "The happy hunting grounds are left for the afterlife. Ask the shamans if you want to know more about it." })
keywordHandler:addKeyword({ "years of the serpents" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"All of a sudden the {years of the serpents} ended. I am glad that we regained the contact with the rest of Tibia. ...",
		"Still, if you are very attentive, you may see a sea serpent. Not all of them have disappeared.",
	},
})
keywordHandler:addKeyword({ "uman" }, StdModule.say, { npcHandler = npcHandler, text = "I only know Chyll, the cold north wind, the father of frost." })
keywordHandler:addKeyword({ "banor" }, StdModule.say, { npcHandler = npcHandler, text = "I only know Chyll, the cold north wind, the father of frost." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Wait, wait! Don't say a word, it's, it's ...",
		"that very small guy with the hairy feet? No?",
	},
})
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "I would love to have that legendary {weapon}. If you find it, bring it to me!" })
keywordHandler:addKeyword({ "arena" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"If you think you are strong enough, then try to fight there. You have to challenge waves of monsters that get stronger and stronger. ...",
		"The entrance to the {arena} is a stairway north of the town, left of the town gate.",
	},
})
keywordHandler:addKeyword({ "shops" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Near the harbour you find the equipment shop, the branch of the explorer's society as well as the {post} office and the bank. ...",
		"Right-hand of the {depot}, which is in the centre of {Svargrond}, you find the furniture store ...",
		"All {weapon} and {armor} traders linger at the {arena} in the North and the {tavern} is to the west.",
	},
})
keywordHandler:addKeyword({ "post" }, StdModule.say, { npcHandler = npcHandler, text = "The {post} office is next to the {jewellery} store. It is on the main road near the harbour." })
keywordHandler:addKeyword({ "jewellery" }, StdModule.say, { npcHandler = npcHandler, text = "The {post} office is next to the {jewellery} store. It is on the main road near the harbour." })
keywordHandler:addKeyword({ "tavern" }, StdModule.say, { npcHandler = npcHandler, text = "Follow the main road to the west and at the furrier quarter turn south. It is the big fur tent in the west. You can't miss it." })
keywordHandler:addKeyword({ "depot" }, StdModule.say, { npcHandler = npcHandler, text = "The {depot} is in the centre of {Svargrond}. No way to miss it." })
keywordHandler:addKeyword({ "sled" }, StdModule.say, { npcHandler = npcHandler, text = "You can ask {Iskan} to bring you with his {dog} {sled} to {Nibelor}." })
keywordHandler:addKeyword({ "weapon" }, StdModule.say, { npcHandler = npcHandler, text = "You can find the {weapon} and {armor} {shops} at the {arena} to the north. Talk to {Robert}." })
keywordHandler:addKeyword({ "armor" }, StdModule.say, { npcHandler = npcHandler, text = "You can find the {weapon} and {armor} {shops} at the {arena} to the north. Talk to {Robert}." })
keywordHandler:addKeyword({ "fluids" }, StdModule.say, { npcHandler = npcHandler, text = "I heard {Nelly} talking about {runes} and {fluids}. Ask her." })
keywordHandler:addKeyword({ "runes" }, StdModule.say, { npcHandler = npcHandler, text = "I heard {Nelly} talking about {runes} and {fluids}. Ask her." })
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, text = "I heard {Nelly} talking about {runes} and {fluids}. Ask her." })
keywordHandler:addKeyword({ "spells" }, StdModule.say, { npcHandler = npcHandler, text = "That is a little too general. For what kind of profession do you need {spells}?" })
keywordHandler:addKeyword({ "knight" }, StdModule.say, { npcHandler = npcHandler, text = "You have to look for {Thorwulf}." })
keywordHandler:addKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, text = "You have to look for {Hjaern}." })
keywordHandler:addKeyword({ "paladin" }, StdModule.say, { npcHandler = npcHandler, text = "You have to look for {Hawkyr}." })
keywordHandler:addKeyword({ "sorcerer" }, StdModule.say, { npcHandler = npcHandler, text = "You have to look for {Romir}." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
