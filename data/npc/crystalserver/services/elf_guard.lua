local internalNpcName = "Elf Guard"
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

keywordHandler:addKeyword({ "elf" }, StdModule.say, { npcHandler = npcHandler, text = "The {elves} of this {city} are the casts of the {Cenath}, the {Kuridai}, and the {Deraisim}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am a guardian of this {town}. I have no {time} to chat!" })
keywordHandler:addKeyword({ "cenath" }, StdModule.say, { npcHandler = npcHandler, text = "The {Cenath} are {magic} users. Look for them on the upper levels of the {town}." })
keywordHandler:addKeyword({ "deraisim" }, StdModule.say, { npcHandler = npcHandler, text = "The {Deraisim} are scouts and hunters. You may find them on the groundlevel of the {city}." })
keywordHandler:addKeyword({ "teshial" }, StdModule.say, { npcHandler = npcHandler, text = "There are no {Teshial}." })
keywordHandler:addKeyword({ "weapon" }, StdModule.say, { npcHandler = npcHandler, text = "If you are looking for that kind of equipment you should ask a {Kuridai}." })
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, text = "Ask around in Ab'Dendriel. Many {elves} can teach you something about {magic}. The {Cenath} love {magic} most of all." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "The {city} of the humans lies somewhere far to the south beyond the mountains of the dwarfs." })

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is unimportant, only my duty does matter." })
keywordHandler:addKeyword({ "town" }, StdModule.say, { npcHandler = npcHandler, text = "This is the elven {town} of Ab'Dendriel." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, text = "This is the elven {town} of Ab'Dendriel." })
keywordHandler:addKeyword({ "tha'shi ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, text = "In the crude human language you would translate it with 'My life for Ab'Dendriel' or even 'I am one with Ab'Dendriel'." })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, text = "This is the elven {town} of Ab'Dendriel." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "This {city} of humankind is located to the west of our area." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "The dwarfish settlement is hidden somewhere in the mountains in the south." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, text = "The {elves} of this {city} are the casts of the {Cenath}, the {Kuridai}, and the {Deraisim}." })
keywordHandler:addKeyword({ "kuridai" }, StdModule.say, { npcHandler = npcHandler, text = "The {Kuridai} are the smiths and craftsmen. Look for them in the underground parts of the {city}." })
keywordHandler:addKeyword({ "abdaisim" }, StdModule.say, { npcHandler = npcHandler, text = "The {Abdaisim} are wanderers. Since they live as nomads and travel the world you won't find them here." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "He is not allowed to enter this {city}." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = "Such a thing is a human concept. We have no need for that, though some {Kuridai} might think otherwise." })
keywordHandler:addKeyword({ "spell" }, StdModule.say, { npcHandler = npcHandler, text = "Ask around in Ab'Dendriel. Many {elves} can teach you something about {magic}. The {Cenath} love {magic} most of all." })
keywordHandler:addKeyword({ "armor" }, StdModule.say, { npcHandler = npcHandler, text = "If you are looking for that kind of equipment you should ask a {Kuridai}." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "Ask some {Deraisim} where you can get {food}." })
keywordHandler:addKeyword({ "bahaha aka" }, StdModule.say, { npcHandler = npcHandler, text = "This means 'Take your punishment, defiler'." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "It's |{TIME}|." })

-- Greeting message
keywordHandler:addGreetKeyword({ "ashari" }, { npcHandler = npcHandler, text = "Ashari, |PLAYERNAME|." })
--Farewell message
keywordHandler:addFarewellKeyword({ "asgha thrazi" }, { npcHandler = npcHandler, text = "Asha Thrazi, |PLAYERNAME|." })

npcHandler:setMessage(MESSAGE_GREET, "Ashari |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Asha Thrazi, |PLAYERNAME|!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Asha Thrazi, |PLAYERNAME|!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
