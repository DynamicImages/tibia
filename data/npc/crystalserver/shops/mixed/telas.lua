local internalNpcName = "Telas"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 133,
	lookHead = 39,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 76,
	lookAddons = 1,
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

local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier
local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "mission") then
		-- SOFT-FAIL: the Shadows of Yalahar quest state does not exist in
		-- this datapack (Storage.Quest.U8_5.ShadowsOfYalahar is an empty
		-- table, cf. scutty.lua), so the transcript's quest-completion
		-- "mission" lines cannot be gated and are not ported. This branch
		-- also keeps "mission" out of the else branch below, which would
		-- otherwise punish a Farmine-stage player for an unrelated word.
		npcHandler:say("My current {research} keeps me {busy} enough for now. Ask me about my {golems} if you are curious.", npc, creature)
	elseif MsgContains(message, "farmine") and player:getStorageValue(TheNewFrontier.Questline) == 14 then
		if player:getStorageValue(TheNewFrontier.Mission05.Telas) == 1 then
			npcHandler:say("I have heard only little about this mine. I am a bit absorbed in my studies. But what does this mine have to do with me?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("You are starting this discussion again? Why should I listen to you this time, do you have anything to convince me to let you even try?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	elseif MsgContains(message, "reason") or MsgContains(message, "flatter") and player:getStorageValue(TheNewFrontier.Mission05.TelasKeyword) <= 2 and player:getStorageValue(TheNewFrontier.Mission05.Telas) == 1 then
		if npcHandler:getTopic(playerId) == 1 then
			if MsgContains(message, "reason") and player:getStorageValue(TheNewFrontier.Mission05.TelasKeyword) == 1 then
				npcHandler:say("Well it sounds like a good idea to test my {golems} in some real environment. I think it is acceptable to send some of them to Farmine.", npc, creature)
				player:setStorageValue(TheNewFrontier.Mission05.Telas, 3)
			elseif MsgContains(message, "flatter") and player:getStorageValue(TheNewFrontier.Mission05.TelasKeyword) == 2 then
				npcHandler:say("Well, of course my worker {golems} are quite usefull and it might indeed be a good idea to see who they operate on realistic conditions. I will send some to farmine soon.", npc, creature)
				player:setStorageValue(TheNewFrontier.Mission05.Telas, 3)
			end
			player:setStorageValue(TheNewFrontier.Mission05.TelasKeyword, 3)
		end
	elseif MsgContains(message, "plea") and player:getStorageValue(TheNewFrontier.Mission05.TelasKeyword) == 3 and player:getStorageValue(TheNewFrontier.Mission05.Telas) == 1 then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("Well, if the situation is that desperate I think it is possible to send some of the {golems} to help the poor {dwarfs} out of their misery.", npc, creature)
			player:setStorageValue(TheNewFrontier.Mission05.Telas, 3)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 2 then
			if player:getStorageValue(TheNewFrontier.Mission05.Telas) == 2 and player:removeItem(10027, 1) then
				npcHandler:say("Oh how nice of you. I might have misjudged you. So let us return to this matter of worker {golems}. Do you have any better arguments this time?", npc, creature)
				player:setStorageValue(TheNewFrontier.Mission05.Telas, 1)
				npcHandler:setTopic(playerId, 1)
			end
		end
	else
		if player:getStorageValue(TheNewFrontier.Questline) == 14 and player:getStorageValue(TheNewFrontier.Mission05.Telas) == 1 then
			npcHandler:say("I don't think that's a very convincing argument. I have nothing more to say about {farmine}.", npc, creature)
			player:setStorageValue(TheNewFrontier.Mission05.Telas, 2)
		end
	end
	return true
end

-- Flavour dialogue from the s2ward wiki transcript (Edron/Telas.txt).
-- Ordering matters: longer phrases that contain a shorter keyword are
-- registered first ("yalahari" before "yalahar", "crystal pedestals"
-- before "crystal pedestal", "gods war" before "gods"), so the specific
-- line wins over the general one. "trade" is deliberately NOT a say
-- keyword: the NPC system owns "trade" (shop window). The serving
-- Farmine quest flow and shop table are untouched; the greet stays the
-- serving "Hello!" (already set).
keywordHandler:addKeyword({ "busy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I guess, my {job} is my passion." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "As you know I'm a scientist, specialising in the field of creating {golems}. That is my mission so to say." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is Telas." })
keywordHandler:addKeyword({ "golem" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"The term {golem} is a bit too broad to describe the actual diversity of these beings. ...",
	"Roughly speaking, most {golems} are based on an {element} which is concentrated until it gains a semblance of sentience. ...",
	"The {element} that is concentrated can be changed to get a different kind of {golem}. ...",
	"The '{element}' does not necessarily have to be {earth}, {fire}, {water} or {air} but, purely theoretically, concentrations of other matter are possible. ...",
	"It is still under debate whether most of the other concentrations of matter could be traced back to one of the core {elements}. ...",
	"Since this {science} is still in its infancy there is a lot to be specified and researched.",
} })
keywordHandler:addKeyword({ "element" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "So far, {science} has recognized four {elements}: {water}, {fire}, {air} and {earth}. It is speculated that there are more {elements} in existence, such as {lightning}, {magic}, {life} and {unlife}." })
keywordHandler:addKeyword({ "earth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Earth} is a rather basic {element} for {golem} construction. {Earth} {golems} can be created without much effort and are quite common." })
keywordHandler:addKeyword({ "water" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"{Water} can sometimes be concentrated by using its ice form as a base. ...",
	"Although concentrating {water} is not as problematic as with most of the other {elements}, it is difficult to keep the concentrated {water} stable for an extended period of time.",
} })
keywordHandler:addKeyword({ "fire" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The brute force of {fire} makes it dangerous to contain and difficult to concentrate without risk of an explosion." })
keywordHandler:addKeyword({ "air" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Air} is elusive and the techniques to concentrate it are exceptionatly complicated." })
keywordHandler:addKeyword({ "lightning" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"{Lightning} is still an unexplained phenomenon. Some assume it is an {element} in its own right, others claim it is the product of opposing {elements}. ...",
	"Others suggest it belongs to the {element} of {magic} and finally there are those who claim that {lightning} is a Godly {element}.",
} })
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"{Magic} is a fascinating field, both in terms of theory and practice. Unfortunately, with all the manpower and resources that have been put into that area, other areas have been somewhat neglected ...",
	"When confronted with a problem people have grown used to turning to {magic} for a solution. We'll never know how many inventions might have been discovered if there weren't already a {spell} for everything.",
} })
keywordHandler:addKeyword({ "life" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"{Life}, as an {element}, is rather speculative. ...",
	"Some argue that we are a form of concentrated {life} and therefore would qualify as {life} {golems}. ...",
	"This is an intriguing concept and when I am done with my current {research} I will probably give that a closer look.",
} })
keywordHandler:addKeyword({ "unlife" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"Well there are necromantic {golems}. ...",
	"That alone is seen as proof by many people although it is dangerously simplified. Still, this subject bears scientific analysis.",
} })
keywordHandler:addKeyword({ "spell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"{Spells} have a tendency to make things easy. Too easy for my taste. People stop thinking for themselves if they have a {spell} for each and every occasion at hand. ...",
	"All the bookish knowledge of a studied master does not make up for the practical experience of an ordinary man who has to solve his problems by original thinking.",
} })
keywordHandler:addKeyword({ "gods war" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"Well, we all know that the {Gods} fight over creation. We're supposed to help them in some way, aren't we? ...",
	"I have to admit, I find it impossible to regard my {life} merely as a means to further that war for one side or the other. ...",
	"On the other hand, we should probably be thankful that we are not involved in an all out war. ...",
	"Still, I try to avoid dwelling on this. It is disturbing to be constantly faced with the possibility of war breaking out.",
} })
keywordHandler:addKeyword({ "gods" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"I admit I have little use for the {Gods} in my own {life}. I like to think that I make my own decisions. ...",
	"I really can't understand devout believers who follow the doctrines of a God, or rather, his priests and subordinate their {life} to the agenda of some heavenly power. ...",
	"If the stories of the God Wars are true, then I am not sure I feel comfortable with the idea of being some kind of a weapon and not an individual.",
} })
keywordHandler:addKeyword({ "research" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I have focused my {research} on the creation of {golems}. While this does involve a lot of {magic}, it also requires a wide range of knowledge in the other fields of {science} as well." })
keywordHandler:addKeyword({ "science" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"Many people actually mean {magic} when they say '{science}'. But there are so many other fields to be explored. ...",
	"The more mundane {sciences} hold many secrets of their own and can be profoundly rewarding for a researcher.",
} })
keywordHandler:addKeyword({ "yalahari" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"The {Yalahari} are a race of contrasts. Though admittedly it's probably better to regard the {Yalahari} of the past and the {Yalahari} of today as two completely different races. ...",
	"In the past the {Yalahari} were reclusive but brilliant. You can still see all the marvels of their city and all the knowledge in different fields of {science} that they must have possessed. ...",
	"Then, at some point in their history something must have happened, causing a shift in their society. ...",
	"{Science} stopped progressing and was gradually forgotten. No new wonders were built and the old ones slowly fell into decay. ...",
	"It seems that over the course of generations, the {Yalahari} increasingly lost touch with their own inventions. ...",
	"We can only speculate what might have happened. ...",
	"I, for my part, think that scientific knowledge was probably exclusive to a small group of Yalaharian elite. ...",
	"I have seen with my own eyes that one quarter of their city was devastated by an explosion and another sunk into the sea because of an earthquake. ...",
	"My theory is that the scientific elite perished along with one of these quarters, thus leading to the downfall of the Yalaharian civilisation. ...",
	"The {Yalahari} of today are quite reclusive and don't like visitors in their inner sanctum - as I learnt the hard way. ...",
	"I used a lot of influence and wealth to gain admittance to their inner city. Unfortunately, they quickly cast me out because they found me too curious.",
} })
keywordHandler:addKeyword({ "yalahar" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"The city itself deeply affects me for many different reasons. ...",
	"For one, the wonders and the technology to be found in the city fill me with awe. ...",
	"And then I am filled with sadness for the decline of their technology and the loss of their knowledge that is palpable everywhere in the city.",
} })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"I came here to study at the {academy} for a while. ...",
	"I grew curious about the northern {ruins} and for a long time hoped that I'd be allowed to lead an expedition there. ...",
	"This came to a halt of course when the criminals and fallen knights took over the {ruins}. ...",
	"Since then I have shifted my focus to creating {golems}.",
} })
keywordHandler:addKeyword({ "ruins" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"The northern {ruins} are probably the remains of one of the extinct races that preceded humanity during the God Wars ...",
	"There are numerous {ruins} all over the world that tell the silent tales of the rise and the fall of their architects. ...",
	"For instance, adventurers discovered subterranean {ruins} in the Ghostlands. ...",
	"The remains of the {bonelord} civilisation are one of the most notable remnants of such ancient races. ...",
	"All over the world you can still see the black pyramids which were typical {bonelord} structures. Some are still inhabited by a small population of {bonelords}. ...",
	"We can only estimate how many races might been wiped out without a trace. ...",
	"However, the {ruins} in the north are certainly one such relic of the past and that is probably why those renegade knights went there. ...",
	"Whoever finds out how to unlock their secrets and make use of them stands to gain considerable wealth and power.",
} })
keywordHandler:addKeyword({ "bonelord" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"The {bonelords} are a race fighting extinction. ...",
	"Unlike other elder races they have proved themselves to be more resilient, but as far as I can tell, they are only postponing the inevitable. ...",
	"How ironical it is that the {bonelords} refuse to admit that they are on the brink of extinction. You would have thought that their skills in {necromancy} would have given them some insight into their situation.",
} })
keywordHandler:addKeyword({ "necromancy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"{Necromancy} is referred to as one of the dark arts. Even from a scientific point of view, I can't deny that this holds a grain of truth. ...",
	"Through dabbling with {necromancy}, one is exposed to certain unhealthy thoughts that can easily corrupt a man. ...",
	"So I only study the theory behind the creation of necromantic {golems}. ...",
	"It is an interesting topic but, as I said, it requires some questionable assumptions and a willingness to cross certain boundaries a human shouldn't ever cross for his own good.",
} })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"In my opinion, {Thais} is far too political. All that kingdom and empire stuff serves to entertain the upper classes. ...",
	"It doesn't change anything for the common man and is all about accumulating power and wealth for the powerful and wealthy",
} })
keywordHandler:addKeyword({ "academy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"The {academy} holds a wealth of knowledge in many fields. Unfortunately, {magic} has become far too important in my opinion. ...",
	"It's a pity that other fields are shunned by researchers. ...",
	"It makes it quite hard for anyone interested in different fields of {science} to find appropriate reference material. ...",
	"The magicians who lock themselves up in ivory towers, far removed from the ordinary people, is an apt metaphor for how distanced {magic} has become from everyday {life}. ...",
	"I think a breakthrough coming from the area of independent {research} might serve as a wake up call for the {academy}'s board.",
} })
keywordHandler:addKeyword({ "elf" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"Because elves look similar to humans, it is easy to forget that they are completely different. ...",
	"They are their own race with their own morals and values. ...",
	"Most misunderstandings between humans and elves arise from the fact that humans just assume that elves think like themselves. ...",
	"However, the elves are not a scientifically inclined people, so there is little in their culture that would interest me personally. ...",
	"Some colleagues of mine at the {academy} took an interest in elven sorcery though. You might ask there for more information.",
} })
keywordHandler:addKeyword({ "laboratory" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"My main {laboratory} in the cellar is stuffed with sophisticated gadgets and gizmos. ...",
	"I don't like having visitors down there and honestly, I don't find the time to tidy it up, so it's quite a mess. ...",
	"When we manage to assemble a {golem} I will invite you downstairs for the activation. ...",
	"It would be a shame to let you assist me and then exclude you from the moment itself.",
} })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I think a {king}'s {job} should be to keep things running and not to pursue his own ambitions." })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I think a {king}'s {job} should be to keep things running and not to pursue his own ambitions." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"I honestly admire the {dwarfs} for their craftsmanship. Admittedly, they are a bit tight lipped about their secrets, but who can blame them for that? ...",
	"Their technomancers are special though. I would love to converse with them about {science} and mechanics but as an outsider there is little chance for me to learn anything from them. ...",
	"Luckily, there are some rare exceptions to the rule. But that's a different story.",
} })
keywordHandler:addKeyword({ "scutty" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"Humans cannot hope to fully understand the dwarven people. Technomancers are even more enigmatic. However, they are brilliant when it comes to things like physics, mechanics and alchemy. ...",
	"{Scutty} is no exception, quite the contrary. His knowledge of materials and the laws of nature is second to none. I was able to convince him to part with a little of his knowledge. Please ask him to send me everything he is willing to share. ...",
	"His knowledge will make the construction of a functional {golem} so much easier.",
} })
keywordHandler:addKeyword({ "milos" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"He is a genius when it comes to theories. He has written some of the greatest scientific texts I have ever read. Although not all of his suppositions are based on empirical evidence, some of his theories are revolutionary. ...",
	"He should be more than happy to have some of his theories put into practice and I have no doubt that he will share his {research} with me quite willingly.",
} })
keywordHandler:addKeyword({ "dreadeye" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"One day, an undead pigeon arrived with a message from him. It unsettled me that he knew about my {research}, but for whatever reason he was willing to assist me. I have no reason to distrust his sincerity. ...",
	"The information he has sent so far has been valid and has filled some significant gaps in my knowledge. Still, I do wonder what he is up to. Maybe one day I'll regret having accepted his help.",
} })
keywordHandler:addKeyword({ "boveas" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"{Boveas} is a bit strange, even by our standards. Recently, he has been researching the minotaur civilisation. ...",
	"As far as I understood it, he has some information to share with me that would probably fill in a few gaps that I have. I assume he is hiding somewhere in {Mintwallin} to conduct his {research} so it might be tricky to find him.",
} })
keywordHandler:addKeyword({ "mintwallin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Mintwallin} is the city of the minotaurs. It is an underground city, rumoured to be located somewhere in the dungeons north of {Thais}. Sadly I can't help you more with finding it. Perhaps you should ask a local for more details." })
keywordHandler:addKeyword({ "cerdras" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"{Cerdras} is a druid who is interested in {science}. Usually druids tend to be more like priests or philosophers but {Cerdras} has invested his energies in researching {life} patterns and energy storage. ...",
	"Though his {magic} is different from what I am used to dealing with, I am convinced that some of his information will prove essential for my {research}.",
} })
-- Transcript lines, verbatim: the "you don't have any" wording is the
-- transcript's own inventory-conditional line, kept as written.
keywordHandler:addKeyword({ "crystal pedestals" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well you don't have any, but in case you find some, let me know!" })
keywordHandler:addKeyword({ "crystal pedestal" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well you don't have any, but in case you find some, let me know!" })

npcHandler:setMessage(MESSAGE_GREET, "Hello!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|.")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "ancient stone", clientId = 9632, sell = 200 },
	{ itemName = "battle stone", clientId = 11447, sell = 290 },
	{ itemName = "broken gladiator shield", clientId = 9656, sell = 190 },
	{ itemName = "coal", clientId = 12600, sell = 20 },
	{ itemName = "crystal of balance", clientId = 9028, sell = 1000 },
	{ itemName = "crystal of focus", clientId = 9027, sell = 2000 },
	{ itemName = "crystal of power", clientId = 9067, sell = 3000 },
	{ itemName = "crystal pedestal", clientId = 9063, sell = 500 },
	{ itemName = "crystalline spikes", clientId = 16138, sell = 440 },
	{ itemName = "flintstone", clientId = 12806, sell = 800 },
	{ itemName = "gear crystal", clientId = 9655, sell = 200 },
	{ itemName = "gear wheel", clientId = 8775, sell = 500 },
	{ itemName = "huge chunk of crude iron", clientId = 5892, sell = 15000 },
	{ itemName = "magma clump", clientId = 16130, sell = 570 },
	{ itemName = "metal spike", clientId = 10298, sell = 320 },
	{ itemName = "piece of draconian steel", clientId = 5889, sell = 3000 },
	{ itemName = "piece of hell steel", clientId = 5888, sell = 500 },
	{ itemName = "piece of hellfire armor", clientId = 9664, sell = 550 },
	{ itemName = "piece of royal steel", clientId = 5887, sell = 10000 },
	{ itemName = "pulverized ore", clientId = 16133, sell = 400 },
	{ itemName = "shiny stone", clientId = 10310, sell = 500 },
	{ itemName = "stone nose", clientId = 16137, sell = 590 },
	{ itemName = "sulphurous stone", clientId = 10315, sell = 100 },
	{ itemName = "vein of ore", clientId = 16135, sell = 330 },
	{ itemName = "war crystal", clientId = 9654, sell = 460 },
}
-- On buy npc shop message
npcType.onBuyItem = function(npc, player, itemId, subType, amount, ignore, inBackpacks, totalCost)
	npc:sellItem(player, itemId, amount, subType, 0, ignore, inBackpacks)
end
-- On sell npc shop message
npcType.onSellItem = function(npc, player, itemId, subtype, amount, ignore, name, totalCost)
	player:sendTextMessage(MESSAGE_INFO_DESCR, string.format("Sold %ix %s for %i gold.", amount, name, totalCost))
end
-- On check npc shop message (look item)
npcType.onCheckItem = function(npc, player, clientId, subType) end

npcType:register(npcConfig)
