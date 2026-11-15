dofile(DATA_DIRECTORY .. "/npc/alesar_functions.lua")

local internalNpcName = "Alesar"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 80,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.shop = {
	{ itemName = "ancient shield", clientId = 3432, buy = 5000, sell = 900 },
	{ itemName = "black shield", clientId = 3429, sell = 800 },
	{ itemName = "bonebreaker", clientId = 7428, sell = 10000 },
	{ itemName = "dark armor", clientId = 3383, buy = 1500, sell = 400 },
	{ itemName = "dark helmet", clientId = 3384, buy = 1000, sell = 250 },
	{ itemName = "dragon hammer", clientId = 3322, sell = 2000 },
	{ itemName = "dreaded cleaver", clientId = 7419, sell = 15000 },
	{ itemName = "giant sword", clientId = 3281, sell = 17000 },
	{ itemName = "haunted blade", clientId = 7407, sell = 8000 },
	{ itemName = "ice rapier", clientId = 3284, buy = 5000 },
	{ itemName = "knight armor", clientId = 3370, sell = 5000 },
	{ itemName = "knight axe", clientId = 3318, sell = 2000 },
	{ itemName = "knight legs", clientId = 3371, sell = 5000 },
	{ itemName = "mystic turban", clientId = 3574, sell = 150 },
	{ itemName = "onyx flail", clientId = 7421, sell = 22000 },
	{ itemName = "ornamented axe", clientId = 7411, sell = 20000 },
	{ itemName = "poison dagger", clientId = 3299, sell = 50 },
	{ itemName = "scimitar", clientId = 3307, sell = 150 },
	{ itemName = "serpent sword", clientId = 3297, buy = 6000, sell = 900 },
	{ itemName = "skull staff", clientId = 3324, sell = 6000 },
	{ itemName = "strange helmet", clientId = 3373, sell = 500 },
	{ itemName = "titan axe", clientId = 7413, sell = 4000 },
	{ itemName = "tower shield", clientId = 3428, sell = 8000 },
	{ itemName = "vampire shield", clientId = 3434, sell = 15000 },
	{ itemName = "warrior helmet", clientId = 3369, sell = 5000 },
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

local function endConversationWithDelay(npcHandler, npc, creature)
	addEvent(function()
		npcHandler:unGreet(npc, creature)
	end, 1000)
end

local function greetCallback(npc, creature, message)
	local player = Player(creature)
	local playerId = player:getId()

	--Checks if the player has completed the quest
	if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Mission03) ~= 3 then
		if not MsgContains(message, "djanni'hah") then
			npcHandler:say("Shove off, little one! {Humans} are not welcome here, |PLAYERNAME|!", npc, creature)
			endConversationWithDelay(npcHandler, npc, creature)
			return false
		end

		if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.Start) == 1 then
			npcHandler:say({
				"Hahahaha! ...",
				"|PLAYERNAME|, that almost sounded like the word of greeting. {Humans} - cute they are!",
			}, npc, creature)
			endConversationWithDelay(npcHandler, npc, creature)
			return false
		end
	end

	npcHandler:say("What do you want from me, |PLAYERNAME|?", npc, creature)
	npcHandler:setInteraction(npc, creature)

	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local missionProgress = player:getStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Mission02)
	if MsgContains(message, "mission") then
		if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Mission01) == 3 then
			if missionProgress < 1 then
				npcHandler:say({
					"So Baa'leal thinks you are up to do a mission for us? ...",
					"I think he is getting old, entrusting {human} scum such as you are with an important mission like that. ...",
					"Personally, I don't understand why you haven't been slaughtered right at the gates. ...",
					"Anyway. Are you prepared to embark on a dangerous mission for us?",
				}, npc, creature)
				npcHandler:setTopic(playerId, 1)
			elseif isInArray({ 1, 2 }, missionProgress) then
				npcHandler:say("Did you find the tear of {Daraman}?", npc, creature)
				npcHandler:setTopic(playerId, 2)
			else
				npcHandler:say("Don't forget to talk to {Malor} concerning your next mission.", npc, creature)
			end
		end
	elseif npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "yes") then
			npcHandler:say({
				"All right then, {human}. Have you ever heard of the {'Tears of Daraman'}? ...",
				"They are precious gemstones made of some unknown blue mineral and possess enormous magical power. ...",
				"If you want to learn more about these gemstones don't forget to visit our library. ...",
				"Anyway, one of them is enough to create thousands of our mighty {djinn} blades. ...",
				"Unfortunately my last gemstone broke and therefore I'm not able to create new blades anymore. ...",
				"To my knowledge there is only one place where you can find these gemstones - I know for a fact that the {Marid} have at least one of them. ...",
				"Well... to cut a long story short, your mission is to sneak into Ashta'daramai and to steal it. ...",
				"Needless to say, the {Marid} won't be too eager to part with it. Try not to get killed until you have delivered the stone to me.",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Mission02, 1)
			player:setStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.DoorToMaridTerritory, 1)
		elseif MsgContains(message, "no") then
			npcHandler:say("Then not.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 2 then
		if MsgContains(message, "yes") then
			if player:getItemCount(3233) == 0 or missionProgress ~= 2 then
				npcHandler:say("As I expected. You haven't got the stone. Shall I explain your mission again?", npc, creature)
				npcHandler:setTopic(playerId, 1)
			else
				npcHandler:say({
					"So you have made it? You have really managed to steal a Tear of {Daraman}? ...",
					"Amazing how you {humans} are just impossible to get rid of. Incidentally, you have this character trait in common with many insects and with other vermin. ...",
					"Nevermind. I hate to say it, but it you have done us a favour, {human}. That gemstone will serve us well. ...",
					"Baa'leal, wants you to talk to {Malor} concerning some new mission. ...",
					"Looks like you have managed to extended your life expectancy - for just a bit longer.",
				}, npc, creature)
				player:removeItem(3233, 1)
				player:setStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Mission02, 3)
				npcHandler:setTopic(playerId, 0)
			end
		elseif MsgContains(message, "no") then
			npcHandler:say("As I expected. You haven't got the stone. Shall I explain your mission again?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	end

	return true
end

local function onTradeRequest(npc, creature)
	local player = Player(creature)
	local playerId = player:getId()

	if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Mission03) ~= 3 then
		npcHandler:say("I'm sorry, but you don't have {Malor}'s {permission} to {trade} with me.", npc, creature)
		return false
	end

	return true
end

-- Lore dialogue ported from leak alesar.npc (FULL BEHAVIOUR Wave 3, djinn family):
-- the serving file answered only the Efreet mission; wording is the leak's own.
-- The leak's per-item trade topic trees are NOT ported: 8.6 trades through the
-- shop window (coverage checked against npcConfig.shop above, full match).
-- The lamp-exchange / M3-gated content exists in no source and is NOT invented.
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is none of your business." })
keywordHandler:addKeyword({ "alesar" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That is my {name}. So what!" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "What does it look like, fool? I'm a {smith}! But I won't {sell} you anything until {Malor} orders me otherwise." })
keywordHandler:addKeyword({ "permission" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I won't {sell} you anything, {human}. {Malor} doesn't want me to {trade} with strangers." })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Don't you dare mention {Daraman} in my presence, {human}. I am through with his insidious lies and through with your accursed race!" })
local harounKeyword = keywordHandler:addKeyword({ "haroun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Haroun}? What? You know ... where do you know that {name} from? Did he send you?" })
harounKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "Treacherous liar! You would not be here if you had really talked to him. Get out of my sight or I will test my latest sabre on you!", reset = true })
harounKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "<sighs> Of course not. How could you ... Well, at least you are honest, {human}. I appreciate that.", reset = true })
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"I used to have illusions about you {humans}. I thought {humans} were {good}, noble creatures. ...",
	"I thought {djinns} and {humans} shared a destiny, and that we could live side by side peacefully. ...",
	"But now I have learnt my lesson. I have had the privilege to look deep into the {human} mind, much deeper than most of my brothers. ...",
	"And guess what! I did not like what I see. You are nothing but a race of cruel, perfidious bloodsuckers who hide their wickedness behind a thin layer of civilisation and so-called humanity. ...",
	"Your race is a blemish on the face of {Tibia}. The sooner it is gone the better!",
} })
keywordHandler:addKeyword({ "djinn" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "One day we will teach your race a lesson it will never forget." })
keywordHandler:addKeyword({ "efreet" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"The {efreet} are those {djinn} who never fell for {Daraman}'s insidious propaganda. I wish I would have been as smart from the start. ...",
	"But errors can be corrected!",
} })
keywordHandler:addKeyword({ "marid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"Those among my brothers and sisters who still do not see the truth call themselves the {Marid}. I used to be one of them, but I left them when the truth dawned upon me. ...",
	"Now I follow {Malor}, although I would never fight against my kind.",
} })
keywordHandler:addKeyword({ "gabel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"{Gabel} is a kind-hearted, honest {djinn}. I would hate to see him die just because he believes in {Daraman}'s lies. ...",
	"After all, I believed them myself. ",
} })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We need a strong {king} to unite us in our struggle against the {humans}." })
keywordHandler:addKeyword({ "malor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"{Malor} is overambitious and unnecessarily cruel, but he is the only {djinn} who could unite our race, so I follow him. ...",
	"The truth is I despise him, but that is of no importance as long as you {humans} will be exterminated.",
} })
keywordHandler:addKeyword({ "mal'ouquah" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"I do not like this place. But then it does not really matter where I am. I have a forge and I don't see any {humans}. That's all I need. ...",
	"Of course, now you are here. Doesn't help me to feel myself at home here.",
} })
keywordHandler:addKeyword({ "ashta'daramai" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I used to live in Ashta'daramai. That was before I realised the extent of my blindness." }, function(player)
	return player:getStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Mission02) < 1
end)
keywordHandler:addKeyword({ "ashta'daramai" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"Ashta'daramai is {Gabel}'s fortress which lies to the north. ...",
	"Of course you cannot enter it through the front door. ...",
	"But from my time there, I know that there is also an unguarded back door in the north of the fortress.",
} }, function(player)
	return player:getStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Mission02) >= 1
end)
keywordHandler:addKeyword({ "zathroth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"Legend has it that {Zathroth} was trying to make us beings of unalloyed evil, but he found us to be impure, so he abandoned us and started over. ...",
	"It is not flattering to think we are nothing but examples of bad workmanship, but I see it from a different perspective: Since our god left us on our own it is up to ourselves to forge our destiny. ...",
	"One day {Zathroth} will look at us in amazement.",
} })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "One day we {djinn} will rid this world of evil." })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't care about {human} cities. If I had my way, they would all be burnt to down today." })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't care about {human} cities. If I had my way, they would all be burnt to down today." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't care about {human} cities. If I had my way, they would all be burnt to down today." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't care about {human} cities. If I had my way, they would all be burnt to down today." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't care about {human} cities. If I had my way, they would all be burnt to down today." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't care about {human} cities. If I had my way, they would all be burnt to down today." })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't care about {human} cities. If I had my way, they would all be burnt to down today." })
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't care about {human} cities. If I had my way, they would all be burnt to down today." })
keywordHandler:addKeyword({ "pharaoh" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {pharaoh} in {Ankrahmun} is a dangerous fool. Just your typical {human}, in other words." })
keywordHandler:addKeyword({ "palace" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "So?" })
keywordHandler:addKeyword({ "ascension" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "What are you talking about? More {human} pseudo-philosophical flapdoodle?" })
keywordHandler:addKeyword({ "rah" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "What are you talking about? More {human} pseudo-philosophical flapdoodle?" })
keywordHandler:addKeyword({ "uthun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "What are you talking about? More {human} pseudo-philosophical flapdoodle?" })
keywordHandler:addKeyword({ "akh" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "What are you talking about? More {human} pseudo-philosophical flapdoodle?" })
keywordHandler:addKeyword({ "scarab" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I like them. They are peaceful, but if they are provoked they fight ferociously. And they are know to eat {humans}!" })
keywordHandler:addKeyword({ "kha'zeel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "These mountains are our refuge from those pesky {humans}. Too bad there are always some who come up here anyway. You, for example." })
keywordHandler:addKeyword({ "kha'labal" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The desert Kha'labal was once a beautiful land, but it was devastated in the course of the war. Damn {humans}! This is all your fault!" })
keywordHandler:addKeyword({ "melchior" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I remember him. He was a greedy, double-dealing hyena. As far as I know his bleached bones are now lying somewhere in the Kha'labal." })
keywordHandler:addKeyword({ "djema" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Djema}? Well - I suppose she is the only {human} I still like. But she has been brought up by {djinns}. Who knows - perhaps {humans} can learn." })
keywordHandler:addKeyword({ "baa'leal" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Baa'leal is {Malor}'s lieutenant. Unflinchingly loyal, but not quite as clever as he thinks he is." })
keywordHandler:addKeyword({ "bo'ques" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I miss Bo'ques' cooking, but not his pompous airs and graces." })
keywordHandler:addKeyword({ "fa'hradin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Fa'hradin, that old cynic is way too smart to believe in {Daraman}'s lies. He should reconsider his loyalties." })
keywordHandler:addKeyword({ "wares" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} and buy {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} and buy {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} and buy {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "smith" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} and buy {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} and buy {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} and buy {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} and buy {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "weapon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "At this time I'm only selling ice rapiers and serpent swords. But I would buy scimitars, giant swords, serpent swords, poison daggers, knight axes, dragon hammers and skull staffs from you." })
keywordHandler:addKeyword({ "shield" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am selling only ancient {shields}. But I buy tower {shields}, black {shields}, ancient {shields} and vampire {shields}." })
keywordHandler:addKeyword({ "armor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am buying and selling dark {armors}. But I would also buy a knight {armor} from you." })
keywordHandler:addKeyword({ "helmet" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am buying and selling dark {helmets}. Furthermore I'm buying warrior {helmets}, strange {helmets} and mystic turbans." })
keywordHandler:addKeyword({ "trousers" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "At this time I'm only buying knight {legs}." })
keywordHandler:addKeyword({ "legs" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "At this time I'm only buying knight {legs}." })

keywordHandler:addCustomGreetKeyword({ "djanni'hah" }, greetCallback, { npcHandler = npcHandler })


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} and buy {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} and buy {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} and buy {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
npcHandler:setMessage(MESSAGE_FAREWELL, "Finally.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Finally.")
npcHandler:setMessage(MESSAGE_SENDTRADE, "At your service, just browse through my {wares}.")

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_ON_TRADE_REQUEST, onTradeRequest)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
