local internalNpcName = "Absaan"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

-- No outfit: none sourced (s2ward transcript is dialogue-only, no leak
-- file, no legacy/pack outfit found) -- use-time decision, see W6-C spec.
-- Deliberately no npcConfig.outfit block; do not invent one.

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

-- WAVE 6, worker W6-C (Dream Labyrinth): dialogue from the s2ward wiki
-- transcript (research-inputs/s2ward-tibia/data/npcs/text/Feyrist/
-- Dream_Labyrinth/Absaan.txt), wired as flat root keywords in the
-- StdModule.say idiom. No leak file exists for Absaan; no shop, travel,
-- storage or item mechanics in the transcript, so none are wired.
-- Multi-part responses keep the transcript's trailing " ..." on non-final
-- parts and are delivered by the engine's delayed multi-say.
-- OPEN (see npc-leak-program/specs/s2ward/absaan.md): outfit (unsourced);
-- the transcript keyword is literally "Guilding" -- wired verbatim, and
-- whether the intended keyword is "guiding" is left for the coordinator;
-- no spawn is placed (era ruling: banked, no new world-spawn entries).
keywordHandler:addKeyword({ "poison" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Just a figure of speech. Though we also serve actual {poison} in this {tavern}. Some people have odd tastes and I don't question that." })
keywordHandler:addKeyword({ "tavern" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"It has been a family {business} since more generations than I could count. In the old days it was merely a hole where my ancestors hid, when the {court} guys came for a visit to bash their own heads. ...",
		"But soon enough people learned, the courtiers saw it beneath them to become a threat and their fights became a spectacle to watch. One of my ancestors saw a chance to earn some coin and opened a {business}. ...",
		"The fights became a spectacle because of him. His daughter, who took over at some point, even secured some agreements with the {courts} and made several subtle suggestions that were adopted into the battles. ...",
		"More and more it became quite a spectacle in certain circles and the {business} flourished. People from all over the world come here to watch the fights or even participate.",
	},
})
keywordHandler:addKeyword({ "business" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Like many of my ancestors I dream to use our earnings to restore some of the {goblin} {empire} of old." })
keywordHandler:addKeyword({ "court" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Ah, those {courts} are all the same to me. Snobbish and so full of themselves. ...",
		"But you can get along with them, as long as you know how to handle them and I'm dealing with worse people in this {tavern} day to day. Not looking at you here, of course.",
	},
})
keywordHandler:addKeyword({ "empire" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It might have been small in size but through the guidance of an {enlightened} nobility it prospered." })
keywordHandler:addKeyword({ "enlightened" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "As you will know, most {goblins} are not born with many gifts of the mind, so to say. They needed an upper {class} for a firm guidance, else they'd only manage to get themselves killed." })
keywordHandler:addKeyword({ "class" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Of course you can't entrust meaningful tasks to some {goblin} who is thick as a brick. They can only do the most simple tasks whereas the smarter ones have to oversee them. ...",
		"So it's only to their best that there is a {class} who is overseeing and guiding them.",
	},
})
keywordHandler:addKeyword({ "guilding" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"They might not be strong or skilled but there are lots of them. If you just send enough of them to do a job they will eventually get it done. ...",
		"Casualties are just a normal thing. The lower classes breed like mad anyway. ...",
		"This is why only they recovered from the onslaught of the other races whereas the upper {class} was nearly extinguished.",
	},
})
keywordHandler:addKeyword({ "gods" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I have little use of {gods}. I think it's wise not to drawn their attention upon me. So I can have a life of my own and do as I like." })
keywordHandler:addKeyword({ "arena" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"In the past the {court} guys just cut down each other wherever they met. Then their leaders decided that they did not like to loose their hotheads without their consent, ...",
		"so they agreed upon some rules such as formal challenges and a dedicated spot to fight at. With some order established the caverns here were made a bit more cozy and my ancestors opened {business}. ...",
		"Later on some beasts were introduced, that the champions of the houses could fight, and even later foreign gladiators were allowed. ...",
		"The catching of beasts and hiring of gladiators was done with the money of my family so they had a slight say in the way the fights were set up. ...",
		"To increase the frequency of the fights we finally convinced them to allow strangers to become champions of their houses. Since then the {business} is prospering like never before.",
	},
})
keywordHandler:addKeyword({ "goblin" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"I consider myself a bit more sophisticated than your average standard {goblin}. ...",
		"My family belongs to a long line of {goblin} nobility, from the days before our culture was destroyed by other races.",
	},
})

npcHandler:setMessage(MESSAGE_GREET, "Welcome to the Jolly Nightmare, stranger. Just name your {poison}.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Well, bye then.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Well, bye then.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
