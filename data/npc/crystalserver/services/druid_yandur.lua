local internalNpcName = "Druid Yandur"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 140,
	lookHead = 60,
	lookBody = 24,
	lookLegs = 38,
	lookFeet = 0,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Follow your instincts and let nature guide you." },
	{ text = "Are you injured? Come and get a free healing at my little hut." },
	{ text = "Sometimes it's not the loudest voice which has the most valuable {information} to give." },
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

-- Audit (Worker A, IoD anchor batch): dialogue from the s2ward wiki
-- transcript (research-inputs/s2ward-tibia/data/npcs/text/Isle_of_Destiny/),
-- wired as flat root keywords in the file's existing StdModule.say idiom.
-- Multi-part responses keep the transcript's trailing " ..." on non-final
-- parts and are delivered by the engine's delayed multi-say.
-- Isle-of-Destiny trainer chain (Oracle-flag follow-up, 2026-10-28): the
-- lecture (short/detailed Y1-Y6, yes/no stepping), quiz and grant state
-- machines below are wired as child keywords of the same KeywordHandler
-- tree (the_destiny_seer.lua question-tree pattern). Bye/walkaway reset
-- is engine behaviour (npchandler unGreet/onWalkAway call resetNpc ->
-- keywordHandler:reset), so quitting mid-chain restarts at the lecture
-- entry, never mid-chain.
-- WIRED: grant confirmation -> setVocation DRUID + spell teaching +
-- cellar-door access (see the grant node). The second "information" turn
-- ("Depending on how much time you have, I can either give you the short
-- or the detailed version...") is NOT separately wired: it shares the
-- "information" trigger with the flat topic list, so the flat text
-- necessarily plays instead; the lecture stays reachable via
-- "information" -> "short"/"detailed" and via bare "short"/"detailed".
-- Still HELD, NOT invented: unrecorded Q2 retry branches (Q2r1 "fire",
-- Q2r2 "holy", Q2r3 "fire"/"holy", Q2r4 "fire"/"holy" -- flat fallback,
-- quiz lost). The festival-gate greet is NOT wired (festival is 9.8, out
-- of era scope, spec §6.3). Cellar GEAR contents are unsourced (flat lore
-- only: first rod and comfortable robes "in the cellar of this building";
-- z8 chests uid 61915-61918 are empty in the branch map and unreferenced
-- by any script) -- see the program report.
keywordHandler:addKeyword({ "magic level" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "With each spell you cast, you will slowly get better at using {magic}. Those '{magic} levels' are similar to character levels. With each new level, you will deal more damage with your {spells}." })
keywordHandler:addKeyword({ "heal" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I just ran out of {mana} - but simply use that rune on my table on yourself to get healed." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is {Yandur} Brighthand. I was told I had some {elvish} roots." })
keywordHandler:addKeyword({ "yandur" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} means 'servant of the {holy}' in an old language." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I teach new Tibians the basic knowledge about {druids}." })
keywordHandler:addKeyword({ "knight" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Knights} are capable fighters and excellent blockers. Talk to {Hykrion} if you want to know more." })
keywordHandler:addKeyword({ "hykrion" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He's never afraid to fight for his friends. He can have quite a bad temper, though, if you catch him on the wrong foot." })
keywordHandler:addKeyword({ "paladin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Paladins} are very good distance fighters and even blessed with some {magic} skills. Talk to {Narai} if you want to know more." })
keywordHandler:addKeyword({ "narai" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "One of the most warmhearted and gentle people I know." })
keywordHandler:addKeyword({ "sorcerer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Sorcerers} are on the more destructive side of elemental {magic}, but otherwise very similar to us. Talk to {Estrella} if you want to know more." })
keywordHandler:addKeyword({ "estrella" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I respect every being... even if it's as arrogant and self-centred as {Estrella}, haha. Just kidding, below the surface she is a decent person." })
keywordHandler:addKeyword({ "druids" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"As a {druid}, your spirit is close to nature and its powers. Your aim is also to protect your friends with powerful healing {magic}. Don't assume, though, that {druids} are weak and can't defend themselves. ...",
		"Our {magic} is as strong as that of {sorcerers}, just in a different way. Whereas {sorcerers} call forth hellfire and {death} itself, {druids} ask nature for assistance to conjure powerful {ice} storms and rock showers. ...",
		"Like all magicians, we do not have that much health and should be careful when fighting strong {monsters}, but we can easily keep distance and deal great damage anyway. ...",
		"That's why {druids} are welcome in parties not only as healers and supporters but also as fighters. ...",
		"Last but not least, we can create {runes} storing {magic} power and enchant gems at elemental {shrines} to be used in {weapons}. Once a {druid} reaches level 20, he or she can receive a vocation promotion and become an {elder druid}. ...",
		"That's it! If you need other {information}, let me know.",
	},
})
keywordHandler:addKeyword({ "kurt" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I rather avoid his company. He's a little too rough for my taste." })
keywordHandler:addKeyword({ "raffael" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't need to shop at his booth. Nature gives me everything that I need." })
keywordHandler:addKeyword({ "vocations" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This might be one of the biggest choices you have to make. All the {vocations} - {druids}, {sorcerers}, {paladins} and {knights} - have their good sides." })
local informationKeyword = keywordHandler:addKeyword({ "information" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Which {information} do you require? I can tell you about {druids}, {spells}, {monsters}, {rods}, {runes}, {potions}, {shrines} or {equipment} as well as about some other topics, just ask me." })
keywordHandler:addKeyword({ "spells" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"We know a range of instant {spells} such as '{Ice} Strike', for example, with which we can deal direct damage. We can also cast {magic} onto blank {runes} to turn them into {magic} {runes} to be used whenever we need them ...",
		"Your {magic} will do more damage the higher your {magic level} is. Our most devastating {spells} are called 'Wrath of Nature' and 'Eternal Winter'. ...",
		"Only really experienced {druids} can unleash their power, though. You can buy new {spells} in each {city}, just look for a {druid} trainer.",
	},
})
keywordHandler:addKeyword({ "monsters" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"As a young {druid} you won't be able to kill strong {monsters} all by yourself. For this reason you should rather team up with a friend or hunt easy {monsters}. ...",
		"Trolls or rotworms, for example, are good {monsters} for a start, or anything that is slow enough for you to hit it with your {magic} rod while outrunning it.",
	},
})
keywordHandler:addKeyword({ "rods" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"{Rods} are very useful magical tools for {druids}. They are also really easy to use - simply equip one like you would a weapon and aim at a monster to unleash a {magic} attack which consumes {mana}. ...",
		"As a new {druid}, you can find your first rod in the cellar of this building. Currently, there are eight different {rods}. The higher your level, the more powerful is the rod that you can use.",
	},
})
keywordHandler:addKeyword({ "runes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We can cast {magic} onto blank {runes} to turn them into {magic} {runes} to be used whenever we need them. Popular rune {spells} are 'Stone Shower' or 'Stalagmite'." })
keywordHandler:addKeyword({ "potions" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"For us {druids}, only {mana} {potions} are actually interesting. We usually don't need health {potions} since we have healing {spells}. ...",
		"{Mana} {potions} can be bought in different sizes and in each large {city} from the {magic} shop. They will come in handy once you run out of {mana}. ...",
		"Simply use one on yourself to drink it and refill your magical {energy}. They aren't cheap, though, so you might want to save your money until it's really worth it.",
	},
})
keywordHandler:addKeyword({ "mana" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our {magic} {energy}. Each spell costs {mana} and will decrease your magical {energy}, but your {mana} storage slowly refills itself as {long} as you regularly eat something. You can also use {potions} to fill up your {mana} instantly." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We don't really rely on protective {equipment} because we actually try to avoid close contact. It's better for us to wear light gear such as {robes} so that we can save our {capacity} for resources like {runes}." })
keywordHandler:addKeyword({ "armor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Although we can wear most heavy {armors}, it's preferable for us to wear light gear such as {robes} and save our {capacity} for resources." })
keywordHandler:addKeyword({ "capacity" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Each item has a certain weight. {Capacity} determines how much resources and other things you can carry around with you. With each character level, you can carry a little bite more. However, {druids} will never be able to carry as much as a {knight}." })
keywordHandler:addKeyword({ "robes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I keep comfortable {robes} for new {druids} in the cellar of this building." })
keywordHandler:addKeyword({ "shrines" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "From every main {city}, special portals close to the local {depot} lead to elemental {shrines}. Common gems can be used on these {shrines} to enchant them with elemental powers which then can be used on {knight} {weapons}." })
keywordHandler:addKeyword({ "depot" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A {depot} is basically some sort of a locker room - each large {city} has at least one. You can store your belongings there safely." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are many cities worthwhile staying in. The {captain} can tell you more. My personal favourite? The {elvish} {city}." })
keywordHandler:addKeyword({ "elvish" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The most popular {elvish} {city} is Ab'Dendriel. It's almost completely made of plants and trees, you should visit it!" })
keywordHandler:addKeyword({ "captain" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You'll find him just to the north, up the hill and on the {ship} docking there." })
keywordHandler:addKeyword({ "ship" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's docked north of here. Once you decided which {city} you want to move to from here, he'll bring you there." })
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I know a lot about {magic}, what's of interest to you? I can tell you about {elements}, {spells} or {runes}." })
keywordHandler:addKeyword({ "elements" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are six {elements} in Tibia: {fire}, {energy}, {ice}, {earth}, {holy} and {death}. Each element has its counterpart against which it is especially effective." })
keywordHandler:addKeyword({ "fire" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Sorcerers} are best at using {fire} {magic}, but we also have some basic {fire} {magic} at our disposal. I recommend using it against {earth} creatures such as spiders." })
keywordHandler:addKeyword({ "energy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Energy} is one of the main strengths that {sorcerers} have. The basic {spells} which {druids} can use work well against {ice} or water creatures such as polar bears." })
keywordHandler:addKeyword({ "ice" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "One of the great forces of nature. We can call powerful {ice} storms to fight {fire} {monsters} such as {fire} elementals." })
keywordHandler:addKeyword({ "earth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Earth} itself will come to our help when we ask for it. Our {earth} {spells} are very good against {energy} creatures and spirit beings. Some even poison the enemy." })
keywordHandler:addKeyword({ "holy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Holy} {magic} has been researched by {paladins}. It's especially feared by undead {monsters} like skeletons." })
keywordHandler:addKeyword({ "death" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Death} defies life. Go away with that!" })

-- Isle-of-Destiny trainer chain (transcript Druid_Yandur.txt). Greet
-- callback: always returns true; selects the druid-friend greet when the
-- player IS a druid and re-selects the default greet on every other greet
-- (MESSAGE_GREET is handler state, not per-player). The festival greet
-- ("You did not learn all there is to know at the festival...") is NOT
-- wired: the festival is 9.8, out of era scope (spec §6.3). No hi-yes or
-- hi-no turns are recorded for Yandur -- no root "yes"/"no" nodes exist;
-- lecture entry is "information"/"short"/"detailed".
local function greetCallback(npc, creature)
	local player = Player(creature)
	if player:getVocation():getId() == VOCATION.ID.DRUID then
		npcHandler:setMessage(MESSAGE_GREET, "Welcome, my dear {druid} friend |PLAYERNAME|! I'm sure you are looking for {information} - I will also gladly {heal} you if you are injured!")
	else
		npcHandler:setMessage(MESSAGE_GREET, "Welcome to my humble hut, |PLAYERNAME|! Are you interested in learning something about the {druid} vocation?")
	end
	return true
end
npcHandler:setCallback(CALLBACK_GREET, greetCallback)

-- Short summary (root node, shared from the flat "information" node).
-- Terminal: no recorded continuation to quiz/grant -- do NOT invent one.
local shortNode = keywordHandler:addKeyword({ "short" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "In {short}: {Druids} are focused on {ice}, {earth} and healing {magic}. We use {runes}, {spells} and {rods} to hunt our enemies and usually try to avoid body contact. Easy, right?" })
local y1Node = keywordHandler:addKeyword({ "detailed" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That's wonderful. As a {druid}, your spirit is close to nature and its powers. Your aim is also to protect your friends with powerful healing {magic}. Can you follow me so far?" })
informationKeyword:addChildKeywordNode(shortNode)
informationKeyword:addChildKeywordNode(y1Node)

-- Detailed lecture, steps Y1-Y6. Each step's "yes" child is the next step;
-- each step's "no" child is a simplified repeat that loops on "no"
-- (self-loop) and advances on "yes" (shared next-step node). The loop
-- mechanism needs prover verification (static luac cannot prove it).
local y1NoNode = y1Node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, in {short}, {druids} use nature {spells} and healing {magic}. Can you follow me so far?" })
local y2Node = y1Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Good. Don't assume that {druids} are weak and can't defend themselves. Our {magic} is as strong as that of {sorcerers}, just in a different way. Do you understand that so far?" })
y1NoNode:addChildKeywordNode(y2Node)
y1NoNode:addChildKeywordNode(y1NoNode)
local y2NoNode = y2Node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "To say it in easy words: {Druids} and {sorcerers} have similar powers, but different types of {spells}. Do you understand that so far?" })
local y3Node = y2Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Good. Whereas {sorcerers} call forth hellfire and {death} itself, {druids} ask nature for assistance to conjure powerful {ice} storms and rock showers. Can you follow me so far?" })
y2NoNode:addChildKeywordNode(y3Node)
y2NoNode:addChildKeywordNode(y2NoNode)
local y3NoNode = y3Node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I said, the difference between {sorcerer} and {druid} {spells} is the focus. {Sorcerers} use black {magic} and {druids} white {magic}, so to speak. Can you follow me so far?" })
local y4Node = y3Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Good. Like all mages, we do not have that much health and should be careful when fighting strong {monsters}, but we can easily keep our distance and deal great damage anyway. Do you understand?" })
y3NoNode:addChildKeywordNode(y4Node)
y3NoNode:addChildKeywordNode(y3NoNode)
local y4NoNode = y4Node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "To put this differently: Don't get hit by {monsters}. Rather shoot {spells} on them from a distance as {druids} don't have a lot of hit points. Do you understand?" })
local y5Node = y4Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Good. Last but not least, we can create {runes} storing {magic} power and enchant gems at elemental {shrines} to be used in {weapons}. Do you understand that so far?" })
y4NoNode:addChildKeywordNode(y5Node)
y4NoNode:addChildKeywordNode(y4NoNode)
local y5NoNode = y5Node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, I just said that {druids} can create {runes} and enchant gems which are used in {weapons}. Do you understand that so far?" })
local y6Node = y5Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Once a {druid} reaches character level 20, he or she can receive a vocation promotion and become an {elder druid}. Did you listen to everything I told you?" })
y5NoNode:addChildKeywordNode(y6Node)
y5NoNode:addChildKeywordNode(y5NoNode)
local y6NoNode = y6Node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Again, at level 20 a {druid} can be promoted to an {elder druid}. Did understand everything I told you?" })

-- Quiz Q1 (Y6 "yes" child). Any other answer is the transcript "(any)"
-- line, handled by the default callback below.
local q1Node = y6Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "So, dear |PLAYERNAME|, let's test your newly gained knowledge! Let me ask you: How is a promoted {druid} called? {Master Druid}, {Elder Druid} or {Royal Druid}?" })
y6NoNode:addChildKeywordNode(q1Node)
y6NoNode:addChildKeywordNode(y6NoNode)
local q2ElderNode = q1Node:addChildKeyword({ "elder druid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yes, well done! Elder {druids} are well respected among Tibians. Another question for you: {Name} one of the {elements} which we mastered - is it {ice}, {holy} or {fire}?" })
local q2RoyalNode = q1Node:addChildKeyword({ "royal druid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm sorry |PLAYERNAME|, but the {paladins} are the ones which gain a 'Royal' title. We {druids} will become 'Elder'. Another question for you: {Name} one of the {elements} which we mastered - is it {ice}, {holy} or {fire}?" })
local q2MasterNode = q1Node:addChildKeyword({ "master druid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm sorry |PLAYERNAME|, but the {sorcerers} are the ones which gain a 'Master' title. We {druids} will become 'Elder'. Another question for you: {Name} one of the {elements} which we mastered - is it {ice}, {holy} or {fire}?" })
-- Quiz Q2 (shared children of all three Q1 answers). "earth" is correct
-- even though it was not among the offered options (transcript). Wrong
-- element answers retry with a narrowed option list; unrecorded retry
-- branches (Q2r1 "fire", Q2r2 "holy", Q2r3 "fire"/"holy", Q2r4
-- "fire"/"holy") have NO children -- HELD, flat fallback, quiz lost.
local q3IceNode = q2ElderNode:addChildKeyword({ "ice" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Very good |PLAYERNAME|, you remembered that detail about the {ice} storms. Next question: Where are magically enchanted gems used? In {weapons}, as {decoration} or as {food}?" })
local q3EarthNode = q2ElderNode:addChildKeyword({ "earth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Although that wasn't one of the answers I gave you, you're right, {earth} is also correct. Next question: Where are magically enchanted gems used? In {weapons}, as {decoration} or as {food}?" })
local q2r1Node = q2ElderNode:addChildKeyword({ "holy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Although one can easily mistake healing {magic} for '{holy} {magic}', it's not the same thing. Only {paladins} can use {holy} {magic}. So just try again: {Fire}, {Ice} or {earth}?" })
local q2r2Node = q2ElderNode:addChildKeyword({ "fire" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That's rather a {sorcerer}'s {job}, although we can use some basic {fire} {magic}, too. You may want to try again: {Ice} or {holy}?" })
local q2r3Node = q2ElderNode:addChildKeyword({ "death" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "No! {Death} {magic} is mainly for {sorcerers} and I personally don't like it. Although, {druids} can use some basic {death} {magic}, too. You may want to try again: {Ice}, {fire} or {holy}?" })
local q2r4Node = q2ElderNode:addChildKeyword({ "energy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That's rather a {sorcerer}'s {job}, although we can use some basic {energy} {magic}, too. You may want to try again: {Ice}, {fire} or {holy}?" })
q2RoyalNode:addChildKeywordNode(q3IceNode)
q2RoyalNode:addChildKeywordNode(q3EarthNode)
q2RoyalNode:addChildKeywordNode(q2r1Node)
q2RoyalNode:addChildKeywordNode(q2r2Node)
q2RoyalNode:addChildKeywordNode(q2r3Node)
q2RoyalNode:addChildKeywordNode(q2r4Node)
q2MasterNode:addChildKeywordNode(q3IceNode)
q2MasterNode:addChildKeywordNode(q3EarthNode)
q2MasterNode:addChildKeywordNode(q2r1Node)
q2MasterNode:addChildKeywordNode(q2r2Node)
q2MasterNode:addChildKeywordNode(q2r3Node)
q2MasterNode:addChildKeywordNode(q2r4Node)
q2r1Node:addChildKeywordNode(q3IceNode)
q2r1Node:addChildKeywordNode(q3EarthNode)
q2r2Node:addChildKeywordNode(q3IceNode)
q2r3Node:addChildKeywordNode(q3IceNode)
q2r4Node:addChildKeywordNode(q3IceNode)
-- Quiz Q3 (shared children of both Q2-correct nodes).
local q4WeaponsNode = q3IceNode:addChildKeyword({ "weapons" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Right, enchanted gems add elemental damage to {weapons}. I have one last question for you, |PLAYERNAME|. What do you think a {druid} will spend most of his money on - buying {runes} or buying {weapons}?" })
local q4FoodNode = q3IceNode:addChildKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"Nyargh! I hope you don't ruin your teeth when trying to bite on them...! They are used on {weapons} to add elemental damage. ...",
	"I have one last question for you, |PLAYERNAME|. What do you think a {druid} will spend most of his money on - buying {runes} or buying {weapons}?",
} })
local q4DecorationNode = q3IceNode:addChildKeyword({ "decoration" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"Well... although some may use them for {decoration}, that's not their main purpose. They are used on {weapons} to add elemental damage. ...",
	"I have one last question for you, |PLAYERNAME|. What do you think a {druid} will spend most of his money on - buying {runes} or buying {weapons}?",
} })
q3EarthNode:addChildKeywordNode(q4WeaponsNode)
q3EarthNode:addChildKeywordNode(q4FoodNode)
q3EarthNode:addChildKeywordNode(q4DecorationNode)
-- Quiz Q4 (shared children of all three Q3 nodes) -> "easy" nodes.
local easyRunesNode = q4WeaponsNode:addChildKeyword({ "runes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Right, although we need of course some basic {equipment}, most of our money is spent on buying new {runes} and {mana} {potions}. That was easy, don't you think?" })
local easyWeaponsNode = q4WeaponsNode:addChildKeyword({ "weapons" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Although we can use {weapons}, {spells} and {runes} are so much more effective. This is why we usually buy {runes} and {mana} {potions}. That was easy, don't you think?" })
q4FoodNode:addChildKeywordNode(easyRunesNode)
q4FoodNode:addChildKeywordNode(easyWeaponsNode)
q4DecorationNode:addChildKeywordNode(easyRunesNode)
q4DecorationNode:addChildKeywordNode(easyWeaponsNode)
-- "easy" nodes: both "yes" and "no" (transcript label "no / yes") lead to
-- the grant-question node. KeywordNode keys are ANDed (checkMessage
-- requires every key in order), so one node cannot carry both "yes" and
-- "no": the "yes" node is shared, and each "no" is a separate node with
-- identical text whose children are the shared confirm/farewell nodes.
local grantQNode = easyRunesNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, anyway |PLAYERNAME|, after having learnt a few basic things about {druids}, do you think that vocation would be fine for you?" })
easyWeaponsNode:addChildKeywordNode(grantQNode)
local grantQNoRunesNode = easyRunesNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, anyway |PLAYERNAME|, after having learnt a few basic things about {druids}, do you think that vocation would be fine for you?" })
local grantQNoWeaponsNode = easyWeaponsNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, anyway |PLAYERNAME|, after having learnt a few basic things about {druids}, do you think that vocation would be fine for you?" })
-- Grant question children (shared by all three grant-question nodes):
-- "druid" and "yes" (transcript label "druid / yes") -> confirm nodes
-- with identical text and shared children; "no" -> farewell (reset=true).
local confirmNode = grantQNode:addChildKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Are you sure that you have all needed {information} and are ready to become a {druid} forever?" })
local confirmYesNode = grantQNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Are you sure that you have all needed {information} and are ready to become a {druid} forever?" })
local grantQF = grantQNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, reset = true, text = "Well, the other {vocations} have their own advantages and disadvantages. Maybe you will find something more suitable for you by talking to {Hykrion}, {Estrella} and {Narai}. Come and talk to me anytime!" })
grantQNoRunesNode:addChildKeywordNode(confirmNode)
grantQNoRunesNode:addChildKeywordNode(confirmYesNode)
grantQNoRunesNode:addChildKeywordNode(grantQF)
grantQNoWeaponsNode:addChildKeywordNode(confirmNode)
grantQNoWeaponsNode:addChildKeywordNode(confirmYesNode)
grantQNoWeaponsNode:addChildKeywordNode(grantQF)
-- Confirm "no" -> choice node ("The short version or the long version?").
-- Its "short" child is the shared short summary; "detailed" is the shared
-- Y1 node; "long" (the choice text's own wording) is a separate node with
-- Y1's text that shares Y1's children (a bare "long" node without them
-- would strand the lecture, since only the current node, its parent and
-- root are searched). Shared with the "yes"-confirm node.
local choiceNode = confirmNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'll give you all the {information} you require. The {short} version or the {long} version?" })
choiceNode:addChildKeywordNode(shortNode)
choiceNode:addChildKeywordNode(y1Node)
local longNode = choiceNode:addChildKeyword({ "long" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That's wonderful. As a {druid}, your spirit is close to nature and its powers. Your aim is also to protect your friends with powerful healing {magic}. Can you follow me so far?" })
longNode:addChildKeywordNode(y1NoNode)
longNode:addChildKeywordNode(y2Node)
confirmYesNode:addChildKeywordNode(choiceNode)
-- GRANT (transcript "yes" -> "SO BE IT! ..."). Condition AND action both
-- guard on vocation == NONE (task rule: a player who already has ANY
-- vocation must never be grantable). The condition runs before the action,
-- so a vocated player never matches this node at all. Order inside the
-- action is setVocation FIRST, then learnSpell. Transcript spell words ->
-- engine spell names (verified in data/scripts/spells/): "UTEVO LUX" =
-- Light, "EXURA" = Light Healing, "EXORI MIN FLAM" = Apprentice's Strike
-- (see the Estrella grant node for the full mapping note).
-- Cellar access: the z8 quest door (32111,32003,8), action id 4532, is in
-- QuestDoorTable; the generic quest-door action opens it iff
-- storageValue(actionid) ~= -1. The key IS the door's action id by engine
-- design -- no storages.lua entry can substitute for it, so none is
-- reserved (see report). Cellar GEAR contents are HELD (unsourced).
-- NOTE: the grant text below copies two transcript quirks verbatim:
-- "'EXORI MIN FLAM' !" (space before "!") and "' EXORI MIN FLAM'" (space
-- inside the opening quote in the second occurrence).
local grantNode = confirmNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, reset = true, text = {
	"SO BE IT! Let the {energy} of nature fill you, {druid} |PLAYERNAME|! Learn the words of your first three {spells}: 'UTEVO LUX', 'EXURA' and 'EXORI MIN FLAM' ! Light, Light healing and Apprentice's strike. ...",
	"You may cast it by saying the {magic} words 'UTEVO LUX', 'EXURA' and ' EXORI MIN FLAM' while you have enough {mana}. Also, you have earned the right to enter the cellar of this house. What you will find inside the chests there is yours to take. ...",
	"Equip yourself well and gather some experience in the caves below. You may stay there for a while, but you should leave for the main continent soon. ...",
	"The {captain} on the {ship} to the north will bring you to a {city} of your choice when you are prepared. Farewell, young {druid}, and don't hesitate to ask me if you have any questions.",
} }, function(player) return player:getVocation():getId() == VOCATION.ID.NONE end, function(player)
	if player:getVocation():getId() ~= VOCATION.ID.NONE then
		return
	end
	player:setVocation(Vocation(VOCATION.ID.DRUID))
	player:learnSpell("Light")
	player:learnSpell("Light Healing")
	player:learnSpell("Apprentice's Strike")
	player:setStorageValue(4532, 1)
end)
confirmYesNode:addChildKeywordNode(grantNode)

-- Default callback for the transcript "(any)" quiz line (oracle idiom).
-- Fires only when no keyword matched; lastNode stays on the quiz node
-- so the player can re-answer. Anything else returns false (silence).
local function creatureSayCallback(npc, creature, type, message)
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local player = Player(creature)
	local lastNode = keywordHandler:getLastNode(player:getId())
	if lastNode == q1Node then
		npcHandler:say("This isn't an answer to my question, |PLAYERNAME|. Please think again: how is a promoted {druid} called? {Master Druid}, {Elder Druid} or {Royal Druid}?", npc, creature)
		return true
	end
	return false
end
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_GREET, "Welcome to my humble hut, |PLAYERNAME|! Are you interested in learning something about the {druid} vocation?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell |PLAYERNAME|, may you always have friends in your company.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell |PLAYERNAME|, may you always have friends in your company.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
