local internalNpcName = "Guide Meruka"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 1199,
	lookHead = 95,
	lookBody = 10,
	lookLegs = 74,
	lookFeet = 3,
	lookAddons = 2,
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
npcHandler:setMessage(MESSAGE_GREET, "Bastesh's {blessings}, |PLAYERNAME| and welcome to {Issavi}! Would you like some {information} and a {map} guide?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye and enjoy your stay in {Issavi}, |PLAYERNAME|.")
keywordHandler:addKeyword({ "information" }, StdModule.say, { npcHandler = npcHandler, text = "Currently, I can tell you all about the {town}, its {temples}, the {bank}, {shops} and the {depot}, as well as about the {world status}." })
keywordHandler:addKeyword({ "town" }, StdModule.say, { npcHandler = npcHandler, text = "The city {Issavi} with its {shops} and magnificent buildings is built between two branches of the river Nykri. Remarkable buildings are the {palace}, the {temples}, the Hanging {Gardens} and the great southern gate. We also have a {theatre}." })
keywordHandler:addKeyword({ "issavi" }, StdModule.say, { npcHandler = npcHandler, text = "The city {Issavi} with its {shops} and magnificent buildings is built between two branches of the river Nykri. Remarkable buildings are the {palace}, the {temples}, the Hanging {Gardens} and the great southern gate. We also have a {theatre}." })
keywordHandler:addKeyword({ "shops" }, StdModule.say, { npcHandler = npcHandler, text = "You can buy {distance weapons}, {gems}, magical equipment and {food} here." })
keywordHandler:addKeyword({ "gems" }, StdModule.say, { npcHandler = npcHandler, text = "Yonan's jewel store is at the market place in the centre of {Issavi}." })
keywordHandler:addKeyword({ "distance weapons" }, StdModule.say, { npcHandler = npcHandler, text = "Eliyas sells {distance weapons} and ammunition at the market place in the centre of {Issavi}." })
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, text = "Magical equipment like runes, wands and potions can be bought from Khanna and Faloriel. Their {shops} are at the market place in the centre of {Issavi}. Khanna sells runes and wands, Faloriel sells potions." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "Ramina sells different delicacies north of the market place, just behind the {post} office." })
keywordHandler:addKeyword({ "palace" }, StdModule.say, { npcHandler = npcHandler, text = "The {palace} is the most magnificent building in {Issavi} and the residence of our Empress. I can {mark} it on your {map}." })
keywordHandler:addKeyword({ "temples" }, StdModule.say, { npcHandler = npcHandler, text = "Suon's Temple of Eternal Light is near the Hanging {Gardens} in the eastern part of the city. Just go upstairs. There is also another temple, the Temple of Sun and Sea, in the western part of {Issavi}." })
keywordHandler:addKeyword({ "gardens" }, StdModule.say, { npcHandler = npcHandler, text = "The Hanging {Gardens} of Meketre are one of {Issavi}'s most impressive sights. I can {mark} them on your {map}." })
keywordHandler:addKeyword({ "bank" }, StdModule.say, { npcHandler = npcHandler, text = "Our local {bank} clerk is called Atur. You can find him just behind the southern gate." })
keywordHandler:addKeyword({ "depot" }, StdModule.say, { npcHandler = npcHandler, text = "The {depot} is a place where you can safely store your belongings. You are also protected against attacks there. I {escort} newcomers there." })
keywordHandler:addKeyword({ "world status" }, StdModule.say, { npcHandler = npcHandler, text = "If you'd like to know the status of this world just say the {keyword} for a world {change}." })
keywordHandler:addKeyword({ "keyword" }, StdModule.say, { npcHandler = npcHandler, text = "Valid {keywords} are: Horestis, Mage Tower, Master's Voice, Swamp Fever, Thornfire, Twisted Waters, Awash, Steamship, Horses, Overhunting, Demon War, Sea Serpent, Deepling or Hive." })
keywordHandler:addKeyword({ "change" }, StdModule.say, { npcHandler = npcHandler, text = "Valid {keywords} are: Horestis, Mage Tower, Master's Voice, Swamp Fever, Thornfire, Twisted Waters, Awash, Steamship, Horses, Overhunting, Demon War, Sea Serpent, Deepling or Hive." })
keywordHandler:addKeyword({ "escort" }, StdModule.say, { npcHandler = npcHandler, text = "This service is only for newcomers below level 10. I think you can manage the way on your own! If you need {marks} on your {map}, let me know." })
keywordHandler:addKeyword({ "map" }, StdModule.say, { npcHandler = npcHandler, text = "Would you like me to {mark} locations like - for example - the {depot}, {bank} and {shops} on your {map}?" })
keywordHandler:addKeyword({ "mark" }, StdModule.say, { npcHandler = npcHandler, text = "Would you like me to {mark} locations like - for example - the {depot}, {bank} and {shops} on your {map}?" })
keywordHandler:addKeyword({ "harbour" }, StdModule.say, { npcHandler = npcHandler, text = "That's where we are standing right now. You can travel between the Tibian settlements using this ship - if you have a premium account, that is." })
keywordHandler:addKeyword({ "post" }, StdModule.say, { npcHandler = npcHandler, text = "Ninos is in charge of our {post} office. You can find it north of the {shops} at the market place." })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "Hm, if you're looking for a mission, {Eshaya} or {Kallimae} would be a good address. You could also ask {Alyxo}." })
keywordHandler:addKeyword({ "eshaya" }, StdModule.say, { npcHandler = npcHandler, text = "You can find him in his house at the market place." })
keywordHandler:addKeyword({ "kallimae" }, StdModule.say, { npcHandler = npcHandler, text = "Most often you will find her in the Hanging {Gardens}." })
keywordHandler:addKeyword({ "alyxo" }, StdModule.say, { npcHandler = npcHandler, text = "You will find her at the Seaside {Theatre}." })
keywordHandler:addKeyword({ "theatre" }, StdModule.say, { npcHandler = npcHandler, text = "We call it the Seaside {Theatre}. {Alyxo} is managing this {theatre} since several decades to entertain the good people of {Issavi}. I can {mark} it on your {map}." })
keywordHandler:addKeyword({ "blessings" }, StdModule.say, { npcHandler = npcHandler, text = "{Blessings} reduce the death penalty, meaning that if you should die, you will lose less experience, fewer skill points and fewer to no items, if you have all five {blessings}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm Meruka. Pleased to meet you." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "It's 10:34 pm right now. Almost {time} for my lunch break, so hurry up if you need some {information} from me!" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm your guide to {Issavi}, the Golden City. I can {mark} important locations on your {map} and give you some {information} about the {town} and the {world status}." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
