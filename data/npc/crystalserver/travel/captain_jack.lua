local internalNpcName = "Captain Jack"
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
	lookHead = 0,
	lookBody = 128,
	lookLegs = 95,
	lookFeet = 115,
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

-- White Raven Monastery (leak ferrymanJack.npc, 2026-11-10 port):
-- the sail back to the continent is gated on the abbot's permission
-- (Costello's "passage" grant, AbbotPermission 62), costs 20 gp, and
-- lands at (32205, 31756, 6). The old node was ungated, free, and one
-- tile off (32204). "continent" is a separate keyword in the leak with
-- its own offer/refusal lines; both keywords share the travel below.
local function addJackOffer(keywords, text, condition)
	local node = keywordHandler:addKeyword(keywords, StdModule.say, { npcHandler = npcHandler, text = text }, condition)
	node:addChildKeyword({ "yes" }, StdModule.travel, { npcHandler = npcHandler, premium = false, level = 0, cost = 20, destination = Position(32205, 31756, 6) })
	node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, reset = true, text = "Well, I'll be here if you change your mind." })
end

local function abbotIs(value)
	return function(player)
		return player:getStorageValue(Storage.Quest.U7_24.TheWhiteRavenMonastery.AbbotPermission) == value
	end
end

local function abbotBelow(value)
	return function(player)
		return player:getStorageValue(Storage.Quest.U7_24.TheWhiteRavenMonastery.AbbotPermission) < value
	end
end

addJackOffer({ "tibia" }, "Friends of Dalbrect are my friends too! So you are looking for a passage to the continent for 20 gold?", abbotIs(2))
addJackOffer({ "continent" }, "Friends of Dalbrect are my friends too! So you are looking for a passage to the continent for 20 gold?", abbotIs(2))
addJackOffer({ "tibia" }, "Tibia is the main continent. Do you want a passage to the continent for 20 gold?", abbotIs(1))
addJackOffer({ "continent" }, "Do you want a passage to the continent for 20 gold?", abbotIs(1))
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "Without the abbots permission I won't take you anywhere! Go and ask him for a {passage} first." }, abbotBelow(1))
keywordHandler:addKeyword({ "continent" }, StdModule.say, { npcHandler = npcHandler, text = "Without the abbots permission I won't take {sail} you anywhere! Go and ask him for a {passage} first." }, abbotBelow(1))

keywordHandler:addKeyword({ "passage" }, StdModule.say, { npcHandler = npcHandler, text = "I can travel you to {Tibia}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I can travel you to {Tibia}." })

-- leak-first pilot (ferrymanjack.npc): lore lines added verbatim from the
-- leak. Serving job/passage/tibia-travel nodes are untouched (serving
-- wins on those disagreements; see spec). "monastery" precedes "monk" on
-- purpose (substring matching, insertion order).
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm m ol' {Captain} Jack." })
keywordHandler:addKeyword({ "ship" }, StdModule.say, { npcHandler = npcHandler, text = "All right she's small. But she's a real beauty, don't you think?" })
keywordHandler:addKeyword({ "ferry" }, StdModule.say, { npcHandler = npcHandler, text = "All right she's small. But she's a real beauty, don't you think?" })
keywordHandler:addKeyword({ "wares" }, StdModule.say, { npcHandler = npcHandler, text = "They always need provisions from the cities, and they sell their wine there." })
keywordHandler:addKeyword({ "traveller" }, StdModule.say, { npcHandler = npcHandler, text = "Sometimes pilgrims come to this place. And now and then a {monk} leaves the {monastery} for some time." })
keywordHandler:addKeyword({ "trip" }, StdModule.say, { npcHandler = npcHandler, text = "Where do you want to go today?" })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "For some obscure political reason the {monks} never {sail} to {Carlin} or Thais directly." })
keywordHandler:addKeyword({ "island" }, StdModule.say, { npcHandler = npcHandler, text = "This is the isle of the kings. All the great Tibian leaders have found their final rest here under the {monastery}." })
keywordHandler:addKeyword({ "monastery" }, StdModule.say, { npcHandler = npcHandler, text = "The {white raven} {monastery} is a place of wisdom and contemplation, or so the {monks} say. Sounds like a pretty boring place to me! HAR HAR!" })
keywordHandler:addKeyword({ "monk" }, StdModule.say, { npcHandler = npcHandler, text = "The order of the {white raven}." })
keywordHandler:addKeyword({ "white", "raven" }, StdModule.say, { npcHandler = npcHandler, text = "I prefer parrots. And monkeys! And snakes! HAR! HAR!" })
keywordHandler:addKeyword({ "sail" }, StdModule.say, { npcHandler = npcHandler, text = "I work as a kind of ferryman. I transport {wares} and {travellers} for the {monks}." })
keywordHandler:addKeyword({ "captain" }, StdModule.say, { npcHandler = npcHandler, text = "I work as a kind of ferryman. I transport {wares} and {travellers} for the {monks}." })

npcHandler:setMessage(MESSAGE_GREET, "Ahoy, matey. You are lucky to catch me here. I was preparing to set {sail}.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye. You are welcome.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye. You are welcome.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
