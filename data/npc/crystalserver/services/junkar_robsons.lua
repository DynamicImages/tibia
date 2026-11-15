local internalNpcName = "Junkar"
local npcType = Game.createNpcType("Junkar (Robsons)")
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 66,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "So much to do. So many things to be fixed." },
	{ text = "Still so much work." },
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

-- Audit (Worker C, Phase 3): lore from s2ward Thais/Underground_Isle/Junkar.txt;
-- travel/passage untouched (passage/price disagreement flagged).
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I run this steamboat of course. As long as there is enough {coal} left, that is. Are you looking for a {passage}?" })
keywordHandler:addKeyword({ "coal" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, the black gold, dropped by many {beasts}." })
keywordHandler:addKeyword({ "beasts" }, StdModule.say, { npcHandler = npcHandler, text = {"Oh there are so many {beasts} that swallow {coal} in their ravenousness, unable to digest it. The carrion worms are the first that come to my mind. ...", "Other monsters pick up {coal} for different reasons. Cyclopes who are famous for their ironwork often carry some {coal} with them."} })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = {"My people are hardly understood by you humans. Only due to my constant contacts with humans I recognised the differences in our thought processes. ...", "Even if we can communicate and some motivation might be understood, there are things that cannot be grasped by the other race. ...", "For most things our communication is fine but when it comes to philosophy and outlook on life, there are differences that cannot be easily bridged."} })
keywordHandler:addKeyword({ "technomancers" }, StdModule.say, { npcHandler = npcHandler, text = "I'm somewhat of a loner among the techmomancers. Given that we are all rather reclusive, it means that I'm always following my own ideas and plans of which many are {practical} rather than {experimental}." })
keywordHandler:addKeyword({ "practical" }, StdModule.say, { npcHandler = npcHandler, text = "Unless we can prove to the other {dwarfs} how useful our inventions are, they will always treat us like kids. This is happening since centuries and won't change anytime soon but we have to work on it nonetheless." })
keywordHandler:addKeyword({ "routes" }, StdModule.say, { npcHandler = npcHandler, text = {"Most of the tunnels I explored were not navigable. Sometimes the water was too shallow, the ceiling too low, the water too wild. ...", "When I had the feeling that it might continue after such a point I put my knowledge into use and used earth magic and technomantic devices to pass such points. It often took years only to reach some dead end. ...", "Sometimes I discovered a mineral vein which earned me some meagre profit to finance my expeditions. When my geomantic scrying revealed to me that I had reached caves beneath Thais, I wondered if I could dig my way up somehow. ...", "I loaned some rotworms from a business partner that owed me a favour and drove them upwards. I was somewhat nervous I might hit the royal treasury or something and get arrested but as you can see I was lucky. ...", "I would have preferred some more central spot in Thais but that was not meant to be and I guess the Thaians like it better the way it is. Still my {service} is somewhat unknown and underused. ...", "So tell your friends about it!"} })
keywordHandler:addKeyword({ "experimental" }, StdModule.say, { npcHandler = npcHandler, text = {"Most {technomancers} have some ultimate goal but lack any idea how to get there. That is why they are experimenting. They try and try again and again. ...", "Eventually they will discover something useful, although admittedly rarely what they originally pursued. ...", "In theory, every technomancer is supposed to keep note of his experiments but usually the notes are at best useful for himself. So there is little shared {wisdom} beyond the apprenticeship we have."} })
keywordHandler:addKeyword({ "wisdom" }, StdModule.say, { npcHandler = npcHandler, text = {"Sometimes {technomancers} keep contact via letters to a colleague. And then there are the great meetings of course. Once every few years, we meet in {Kazordoon} to discuss our inventions and share what we've found out. ...", "Most are remarkably reluctant though to pass any knowledge that could give another one an edge or help someone to surpass him. ...", "Those, the randomness of our results and the danger of some of our inventions, keep the other {dwarfs} from accepting us."} })
keywordHandler:addKeyword({ "service" }, StdModule.say, { npcHandler = npcHandler, text = {"Oh, well. I know it's not such a big deal to travel from Thais to {Kazordoon} and I won't get rich or something but if there are more {dwarfs} visiting Thais and humans visiting {Kazordoon}, then I have changed something. ...", "If enough {coal} is donated I can keep the {service} running for a while. ...", "The price I can charge for a trip barely covers the repairs on the ship, but if I ask for more, people will probably travel to {Kazordoon} on their own."} })
keywordHandler:addKeyword({ "steamship" }, StdModule.say, { npcHandler = npcHandler, text = {"My {steamship} was once used on the regular {routes} until it was replaced by a newer version. I bought it, repaired it and improved most of it and started my explorations. ...", "Admittedly this is not typical for a technomancer but I'm more interested in the {practical} use of our inventions and their improvement than in inventing something completely new."} })

-- Travel
local function addTravelKeyword(keyword, cost, destination)
	local travelKeyword = keywordHandler:addKeyword({ keyword }, StdModule.say, { npcHandler = npcHandler, text = (text or "So you wish for a trip to ") .. keyword:titleCase() .. "? |TRAVELCOST|?", cost = cost, discount = "postman" })
	travelKeyword:addChildKeyword({ "yes" }, StdModule.travel, { npcHandler = npcHandler, premium = false, text = "Full speed ahead!", cost = cost, discount = "postman", destination = destination })
	travelKeyword:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = "Well, then you stay here, simple as that.", reset = true })
end

addTravelKeyword("kazordoon", 80, Position(32660, 31957, 15))
addTravelKeyword("mines", 70, Position(32555, 32069, 10))

keywordHandler:addKeyword({ "passage" }, StdModule.say, { npcHandler = npcHandler, text = "Where do you want me to take you? To {Kazordoon}? Occasionally we can even reach the {mines} if they are cleared." })

npcHandler:setMessage(MESSAGE_GREET, "Welcome, |PLAYERNAME|! You are lucky that the {service} is running right now. Save your {coal} for the days to come though!")
npcHandler:setMessage(MESSAGE_FAREWELL, "See you next time!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "<Sigh> No patience!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
