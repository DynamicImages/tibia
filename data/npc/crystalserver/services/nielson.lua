local internalNpcName = "Nielson"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 129,
	lookHead = 114,
	lookBody = 113,
	lookLegs = 68,
	lookFeet = 67,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "{Passages} to {Senja}, {Folda} and {Vega}." },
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

-- Travel
local function addTravelKeyword(keyword, cost, destination)
	local travelKeyword = keywordHandler:addKeyword({ keyword }, StdModule.say, {
		npcHandler = npcHandler,
		text = "Do you want a {round}-{trip} {passage} to " .. keyword:titleCase() .. " for |TRAVELCOST|?",
		cost = cost,
		discount = "postman",
	})
	travelKeyword:addChildKeyword({ "yes" }, StdModule.travel, {
		npcHandler = npcHandler,
		text = "Have a nice {trip}!",
		premium = false,
		cost = cost,
		discount = "postman",
		destination = destination,
	})
	travelKeyword:addChildKeyword({ "no" }, StdModule.say, {
		npcHandler = npcHandler,
		text = "You shouldn't miss the experience.",
		reset = true,
	})
end

addTravelKeyword("vega", 20, { x = 32020, y = 31692, z = 7 })
addTravelKeyword("senja", 20, { x = 32128, y = 31664, z = 7 })
addTravelKeyword("folda", 20, { x = 32046, y = 31578, z = 7 })

-- Basic
keywordHandler:addKeyword({ "passage" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Where do you want to go today? We serve the {routes} to {Folda}, {Senja} and {Vega} and back to {Tibia}.",
})
keywordHandler:addKeyword({ "job" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "We are ferrymen. We transport {goods} and {passengers} to the Ice {Islands}.",
})
keywordHandler:addKeyword({ "captain" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "We are ferrymen. We transport {goods} and {passengers} to the Ice {Islands}.",
})

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is {Nielson} from the Nordic {Tibia} {Ferries}." })
keywordHandler:addKeyword({ "anderson" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The four of us are the {captains} of the Nordic {Tibia} {Ferries}." })
keywordHandler:addKeyword({ "svenson" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The four of us are the {captains} of the Nordic {Tibia} {Ferries}." })
keywordHandler:addKeyword({ "carlson" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The four of us are the {captains} of the Nordic {Tibia} {Ferries}." })
keywordHandler:addKeyword({ "nielson" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The four of us are the {captains} of the Nordic {Tibia} {Ferries}." })
keywordHandler:addKeyword({ "ship" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our {ferries} are strong enough to stand the high waves of the Nordic Ocean." })
keywordHandler:addKeyword({ "ferry" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our {ferries} are strong enough to stand the high waves of the Nordic Ocean." })
keywordHandler:addKeyword({ "ferries" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our {ferries} are strong enough to stand the high waves of the Nordic Ocean." })
keywordHandler:addKeyword({ "water" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our {ferries} are strong enough to stand the high waves of the Nordic Ocean." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We can transport everything you want." })
keywordHandler:addKeyword({ "passanger" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We would like to welcome you on board our {ferries}." })
keywordHandler:addKeyword({ "passenger" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We would like to welcome you on board our {ferries}." })
keywordHandler:addKeyword({ "trip" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Where do you want to go today? We serve the {routes} to {Senja}, {Folda}, and {Vega}, and back to {Tibia}." })
keywordHandler:addKeyword({ "round" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The fee for the {trip} back to {Tibia} is included." })
keywordHandler:addKeyword({ "island" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We serve the {routes} to {Senja}, {Folda}, and {Vega}, and back to {Tibia}." })
keywordHandler:addKeyword({ "route" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We serve the {routes} to {Senja}, {Folda}, and {Vega}, and back to {Tibia}." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This is {Tibia}, the continent." })

npcHandler:setMessage(MESSAGE_GREET, "Ahoi, young man |PLAYERNAME| and welcome to the Nordic {Tibia} {Ferries}. If you need a {passage}, let me know.")
npcHandler:setMessage(MESSAGE_FAREWELL, "{Good} bye. You are welcome.")

npcHandler:setMessage(MESSAGE_WALKAWAY, "{Good} bye. You are welcome.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
