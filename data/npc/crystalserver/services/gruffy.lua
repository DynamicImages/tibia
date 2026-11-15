-- Wave 6 W6-D: Gruffy — transcript port from s2ward Various/Gruffy.txt.
-- No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- No outfit() — transcript-silent, use-time decision. No shop/travel/storage wired — none sourced
-- (the winterberry treading event and the Thais return transport are dialogue only here; the
-- transport "yes" is NOT wired — no destination sourced from the transcript).
-- The transcript's opening lines (before any Player turn) are idle voice lines, wired as voices.
-- The greet's "Player" is the transcript's player-name placeholder, wired as |PLAYERNAME|.
-- The mission text's "[repeat]" marker is transcript notation for the repeat telling and is
-- stripped, not spoken. OPEN (flat branches, flagged not merged): the second "status" turn
-- ("24 loads have been processed") is event-state dependent — the first status text is wired.
local internalNpcName = "Gruffy"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Hey what are you doing there - leave that barrel alone!" },
	{ text = "Man, I wish I could join you treading, this must be the most boring {job} in all Tibia." },
	{ text = "Proper treading is essential for proper juice." },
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = {"{Name}'s Gruffy, I'm a proud *sigh* representative of the... etcetera, etcetera... Combiwintersociety etcetera. You get the idea. ...", "As you probably already know, we have a {mission} for you - and, based on your presence here, I assume you recently accepted to help us."} })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "The Combined Magical Winterberry Society and its members try to ensure the harvesting and processing of {winterberries} to all sorts of useful, magical fluids." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, text = "The Combined Magical Winterberry Society and its members try to ensure the harvesting and processing of {winterberries} to all sorts of useful, magical fluids." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "Well it's the Annual {Autumn} Vintage. We should try to gather and process as much {winterberries} as possible this year." })
keywordHandler:addKeyword({ "autumn" }, StdModule.say, { npcHandler = npcHandler, text = "The Annual {Autumn} Vintage is our chance to gather the rare and valuable {winterberries}. Our {job} is it to oversee the gathering and especially the treading of the {berries} which then will be used to refine all sorts of magical {potions}." })
keywordHandler:addKeyword({ "combined magic winterberry society" }, StdModule.say, { npcHandler = npcHandler, text = {"The Combined Magical Winterberry Society was founded more than one hundred years ago by mage Tolwyn Winter. ...", "It is our duty to ensure the harvesting and processing of {winterberries} to secure a steady flow of the appropriate magical resources for {potions} and other magical fluids in this world. ...", "What? No, all further information is on a... a 'need to know' basis. Where? No! That's not - I mean I won't tell you where our... IF we even HAVE any headquarters."} })
keywordHandler:addKeyword({ "winterberries" }, StdModule.say, { npcHandler = npcHandler, text = {"{Winterberries} are special {berries} only harvestable during a short time of the year. They are used to refine {potions} of all sorts. They can severely enhance their magical effects. ...", "Without them it is generally a little more difficult to create effective {potions}."} })
keywordHandler:addKeyword({ "berries" }, StdModule.say, { npcHandler = npcHandler, text = {"{Winterberries} are special {berries} only harvestable during a short time of the year. They are used to refine {potions} of all sorts. They can severely enhance their magical effects. ...", "Without them it is generally a little more difficult to create effective {potions}."} })
keywordHandler:addKeyword({ "potions" }, StdModule.say, { npcHandler = npcHandler, text = {"We oversee the treading of {winterberries} in all of Tibia. The processed {berries} will be used to refine magical {potions} such as health or mana {potions}."} })
keywordHandler:addKeyword({ "status" }, StdModule.say, { npcHandler = npcHandler, text = "As of now, no {berries} have been processed. Try to find some {winterberries} and join the Winterberry Society in their everlasting struggle to provide even better {potions} for everyone!" })

local missionNode = keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = {"Alright, first thing is - you deliver your {berries} and put them into one of the moulds over there. We need to fill the vat with {berries} before the actual treading can start. ...", "When enough {winterberries} have been put into the moulds, the vat is full and the treading starts. When this time has come, everyone needs to enter the vat and start TREADING like they never trod before. ...", "It's possible that you may have to deal with the berry pest, a whole swarm of small flying buggers who will try to feed on the {winterberries}. ...", "If that happens, you will have to remove them. All of them, or the treading cannot continue. ...", "Depending on the state of the {berries}, you will need to add water or sugar to the mix after some time. I will tell you which, just listen to me when the time comes. ...", "Whenever you want to return to {Thais}, simply ask me to {transport} you back. And that's basically it. All clear or do you want me to repeat it?"} })
missionNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = "There you go, happy treading!", reset = true })

local thaisNode = keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "Alright, so you want to return to {Thais}. Are you ready to leave?" })
thaisNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = "Well, just ask me again if you really want to leave.", reset = true })
local transportNode = keywordHandler:addKeyword({ "transport" }, StdModule.say, { npcHandler = npcHandler, text = "Alright, so you want to return to {Thais}. Are you ready to leave?" })
transportNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = "Well, just ask me again if you really want to leave.", reset = true })

npcHandler:setMessage(MESSAGE_GREET, "Hello there |PLAYERNAME|! It's {good} to see you.")
npcHandler:setMessage(MESSAGE_FAREWELL, "See you around.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Ok no goodbye then, fine with me.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
