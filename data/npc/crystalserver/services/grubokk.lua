local internalNpcName = "Grubokk"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 857,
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
npcHandler:setMessage(MESSAGE_GREET, "Huh! Talking food! Hello!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Hur! <belch>")
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Me guard goblin slaves. Good {job}! Free food! Hur hur!" })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Grrrrrr! Me mighty {Grubokk}! You puny morsel!" })
keywordHandler:addKeyword({ "grubokk" }, StdModule.say, { npcHandler = npcHandler, text = "{Name} of great warrior hero! Ate eighty-eight {goblins} alive in twenty-two mouthfuls while fighting eleven {Thunder Tusk} {ogres} at same time! Belched hugely when won!" })
keywordHandler:addKeyword({ "goblins" }, StdModule.say, { npcHandler = npcHandler, text = "Full of air from too much fan-ci-ful words. Worship puny, powerless frog. Tinker with {tools} without own strength. Not know true power. Not earthed like {ogres}. Deserve to be slaves!" })
keywordHandler:addKeyword({ "thunder tusk" }, StdModule.say, { npcHandler = npcHandler, text = "Other {tribe}, stupid and mean, steal from us. We fight them always!" })
keywordHandler:addKeyword({ "ogre" }, StdModule.say, { npcHandler = npcHandler, text = "{Ogres} strong! And our {tribe} strongest!" })
keywordHandler:addKeyword({ "tools" }, StdModule.say, { npcHandler = npcHandler, text = "Puny {goblins} tinker with fiddly {tools}, huh. Never get anywhere with their repairs! Pah! {Ogre} strong, use big {pliers} to cut through bone and hide!" })
keywordHandler:addKeyword({ "plier" }, StdModule.say, { npcHandler = npcHandler, text = "Puny {goblins} tinker with fiddly {tools}, huh. Never get anywhere with their repairs! Pah! {Ogre} strong, use big {pliers} to cut through bone and hide!" })
keywordHandler:addKeyword({ "krailos" }, StdModule.say, { npcHandler = npcHandler, text = "{Land} of {ogres} you see out there, hu-man!" })
keywordHandler:addKeyword({ "revolt" }, StdModule.say, { npcHandler = npcHandler, text = "Been too quiet! You check on pesky {goblins}? Me reward you! Get tasty sauce!" })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "Huh! {Grubokk} got all under control! {Goblins} quiet! But if not... tell me and {Grubokk} may have {task} for you! Harhar!" })
keywordHandler:addKeyword({ "task" }, StdModule.say, { npcHandler = npcHandler, text = "Arr harr! Pesky {goblins} up to no good? You wanna teach lesson? Me reward you!" })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "Arr harr! Pesky {goblins} up to no good? You wanna teach lesson? Me reward you!" })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "Ow! Don't screech, human! Cannot understand! Say again that you {no help goblin}!" })
keywordHandler:addKeyword({ "no help goblin" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"That will show uppity {goblins}! Will take away {water}. Then they not feel so thirsty for {revolt}, harr! ...",
		"Three things to make them sorry. Cut off {water} supplies in mines first. Then poison {wells} in their wormy {city} {tunnels}. Then {flood} them out of mines with sea {water}! ...",
		"Will be nicely marinated and seasoned when they wash up here! HAHAHAH!",
	},
})
keywordHandler:addKeyword({ "chief" }, StdModule.say, { npcHandler = npcHandler, text = "Me want to be chieftain instead of chieftain!" })
keywordHandler:addKeyword({ "the great hunger" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, I always hungry! Chosen by Great Hunger! Hurhur! I made joke!" })
keywordHandler:addKeyword({ "water" }, StdModule.say, { npcHandler = npcHandler, text = "{Grubokk} prefer {beer}. <belch>" })
keywordHandler:addKeyword({ "beer" }, StdModule.say, { npcHandler = npcHandler, text = "{Tribe} make best {beer}! You see!" })
keywordHandler:addKeyword({ "tribe" }, StdModule.say, { npcHandler = npcHandler, text = "{Tribes} always at war with others! Bash in enemy heads! Harharr!" })
keywordHandler:addKeyword({ "larek" }, StdModule.say, { npcHandler = npcHandler, text = "Scrawny hu-man. Looks as crunchy as his cookies! Hurhur!" })
keywordHandler:addKeyword({ "ghorza" }, StdModule.say, { npcHandler = npcHandler, text = "She {tribe} shaman. She powerful. She keep {tribe} safe from evil {spirits}!" })
keywordHandler:addKeyword({ "spirits" }, StdModule.say, { npcHandler = npcHandler, text = "I not know. Is stuff for shaman." })
keywordHandler:addKeyword({ "vuzrog" }, StdModule.say, { npcHandler = npcHandler, text = "Hah, him chieftain now. Him defeated {Grubokk}'s father who chieftain before! But I bide time! I eat {well}, grow stronger! Then I challenge! One day, I chieftain!" })
keywordHandler:addKeyword({ "mugruu" }, StdModule.say, { npcHandler = npcHandler, text = "Ph, him whimpy {ogre}. Never made as heavy a {hammer} as {Grubokk}! Him do like puny hu-man {Larek} do and trade stuff. Hah, {Grubokk} never trade for any of {Mugruu}'s stuff! Uh-uh!" })
keywordHandler:addKeyword({ "hammer" }, StdModule.say, { npcHandler = npcHandler, text = "Me not give you my {hammer}! Is personal! You find own {hammer}! Puny {hammers} good enough for you! Take one from goblin workers. Me not care." })
keywordHandler:addKeyword({ "salt" }, StdModule.say, { npcHandler = npcHandler, text = "Tasty, but bigger amount give you belly ache! Poison {water}!" })
keywordHandler:addKeyword({ "sabotage" }, StdModule.say, { npcHandler = npcHandler, text = "That not enough to keep {goblins} occupied. Need to damage more! Would do myself if I were puny like you, but no fit in wormy {tunnels}, pah!" })
keywordHandler:addKeyword({ "flood" }, StdModule.say, { npcHandler = npcHandler, text = "Sea {water} {flood} {tunnels}? Hurhur! {Grubokk} eat marinated goblin tonight!" })
keywordHandler:addKeyword({ "tunnel" }, StdModule.say, { npcHandler = npcHandler, text = "Unworthy of {ogre}! Sacrilege to gnaw through bones of earth! Punishable by death! But {goblins} find holy crystals now and then. Needed by {ogre}!" })
keywordHandler:addKeyword({ "bloody skull" }, StdModule.say, { npcHandler = npcHandler, text = "Our {tribe}. Strongest {tribe} of strongest {ogres}! Will one day rule all {Krailos}!" })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, text = "Pah! Goblin {tunnel} like worms. Somewhere hiding, but have to come out to find {water}, oh yes. Hur hur. Then I eat!" })
keywordHandler:addKeyword({ "key" }, StdModule.say, { npcHandler = npcHandler, text = "Huh. Why you should need {key}? I not trust you, wriggly hu-man! If you not find it, not my problem." })
keywordHandler:addKeyword({ "well" }, StdModule.say, { npcHandler = npcHandler, text = "Dry. Salty earth. {Ogre} tough, can survive. But puny {goblins} shrivel. Very crispy crunchy snack, hur hur!" })
keywordHandler:addKeyword({ "land" }, StdModule.say, { npcHandler = npcHandler, text = "{Land} of {ogres} you see out there, hu-man!" })
keywordHandler:addKeyword({ "steppe" }, StdModule.say, { npcHandler = npcHandler, text = "{Land} of {ogres} you see out there, hu-man!" })
keywordHandler:addKeyword({ "lost" }, StdModule.say, { npcHandler = npcHandler, text = "{Lost}? What you {lost}? I say GET {LOST}! Ahahahh!" })
keywordHandler:addKeyword({ "obsidian" }, StdModule.say, { npcHandler = npcHandler, text = "Look like {onyx} to me. Anyway. Lazy {goblins} never dig up enough!" })
keywordHandler:addKeyword({ "onyx" }, StdModule.say, { npcHandler = npcHandler, text = "Precious! Talisman against danger. Lazy {goblins} never dig up enough!" })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
