local internalNpcName = "Emperor Kruzak"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 66,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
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

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if (MsgContains(message, "outfit")) or (MsgContains(message, "addon")) then
		npcHandler:say("In exchange for a truly generous donation, I will offer a special outfit. Do you want to make a donation?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") then
		-- vamos tratar todas condições para YES aqui
		if npcHandler:getTopic(playerId) == 1 then
			-- para o primeiro Yes, o npc deve explicar como obter o outfit
			npcHandler:say({
				"Excellent! Now, let me explain. If you donate 1.000.000.000 {gold} pieces, you will be entitled to wear a unique outfit. ...",
				"You will be entitled to wear the {armor} for 500.000.000 {gold} pieces, {helmet} for an additional 250.000.000 and the {boots} for another 250.000.000 {gold} pieces. ...",
				"What will it be?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
			-- O NPC só vai oferecer os addons se o player já tiver escolhido.
		elseif npcHandler:getTopic(playerId) == 2 then
			-- caso o player repita o yes, resetamos o tópico para começar de novo?
			npcHandler:say("In that case, return to me once you made up your mind.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			-- Inicio do outfit
		elseif npcHandler:getTopic(playerId) == 3 then -- ARMOR/OUTFIT
			if player:getStorageValue(Storage.OutfitQuest.GoldenOutfit) < 1 then
				if player:getMoney() + player:getBankBalance() >= 500000000 then
					local inbox = player:getStoreInbox()
					local inboxItems = inbox:getItems()
					if inbox and #inboxItems < inbox:getMaxCapacity() then
						local decoKit = inbox:addItem(ITEM_DECORATION_KIT, 1)
						local decoItemName = ItemType(31510):getName()
						decoKit:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION, "You bought this item in the Store.\nUnwrap it in your own house to create a " .. decoItemName .. ".")
						decoKit:setActionId(36345)
						npcHandler:say("Take this armor as a token of great gratitude. Let us forever remember this day, my friend!", npc, creature)
						player:removeMoneyBank(500000000)
						player:addOutfit(1211)
						player:addOutfit(1210)
						player:getPosition():sendMagicEffect(171)
						player:setStorageValue(Storage.OutfitQuest.GoldenOutfit, 1)
					else
						npcHandler:say("Please make sure you have free slots in your store inbox.", npc, creature)
					end
				else
					npcHandler:say("You do not have enough {money} to donate that amount.", npc, creature)
				end
			else
				npcHandler:say("You alread have that addon.", npc, creature)
			end
			npcHandler:setTopic(playerId, 2)
			-- Fim do outfit
			-- Inicio do helmet
		elseif npcHandler:getTopic(playerId) == 4 then
			if player:getStorageValue(Storage.OutfitQuest.GoldenOutfit) == 1 then
				if player:getStorageValue(Storage.OutfitQuest.GoldenOutfit) < 2 then
					if player:getMoney() + player:getBankBalance() >= 250000000 then
						npcHandler:say("Take this helmet as a token of great gratitude. Let us forever remember this day, my friend. ", npc, creature)
						player:removeMoneyBank(250000000)
						player:addOutfitAddon(1210, 1)
						player:addOutfitAddon(1211, 1)
						player:getPosition():sendMagicEffect(171)
						player:setStorageValue(Storage.OutfitQuest.GoldenOutfit, 2)
						npcHandler:setTopic(playerId, 2)
					else
						npcHandler:say("You do not have enough {money} to donate that amount.", npc, creature)
						npcHandler:setTopic(playerId, 2)
					end
				else
					npcHandler:say("You alread have that outfit.", npc, creature)
					npcHandler:setTopic(playerId, 2)
				end
			else
				npcHandler:say("You need to donate {armor} outfit first.", npc, creature)
				npcHandler:setTopic(playerId, 2)
			end
			npcHandler:setTopic(playerId, 2)
			-- Fim do helmet
			-- Inicio da boots
		elseif npcHandler:getTopic(playerId) == 5 then
			if player:getStorageValue(Storage.OutfitQuest.GoldenOutfit) == 2 then
				if player:getStorageValue(Storage.OutfitQuest.GoldenOutfit) < 3 then
					if player:getMoney() + player:getBankBalance() >= 250000000 then
						npcHandler:say("Take this boots as a token of great gratitude. Let us forever remember this day, my friend. ", npc, creature)
						player:removeMoneyBank(250000000)
						player:addOutfitAddon(1210, 2)
						player:addOutfitAddon(1211, 2)
						player:getPosition():sendMagicEffect(171)
						player:setStorageValue(Storage.OutfitQuest.GoldenOutfit, 3)
						npcHandler:setTopic(playerId, 2)
					else
						npcHandler:say("You do not have enough {money} to donate that amount.", npc, creature)
						npcHandler:setTopic(playerId, 2)
					end
				else
					npcHandler:say("You alread have that outfit.", npc, creature)
					npcHandler:setTopic(playerId, 2)
				end
			else
				npcHandler:say("You need to donate {helmet} addon first.", npc, creature)
				npcHandler:setTopic(playerId, 2)
			end
			-- Fim da boots
			npcHandler:setTopic(playerId, 2)
		end
		--inicio das opções armor/helmet/boots
		-- caso o player não diga YES, dirá alguma das seguintes palavras:
	elseif (MsgContains(message, "armor")) and npcHandler:getTopic(playerId) == 2 then
		npcHandler:say("So you wold like to donate 500.000.000 {gold} pieces which in return will entitle you to wear a unique armor?", npc, creature)
		npcHandler:setTopic(playerId, 3) -- alterando o tópico para que no próximo YES ele faça o outfit
	elseif (MsgContains(message, "helmet")) and npcHandler:getTopic(playerId) == 2 then
		npcHandler:say("So you would like to donate 250.000.000 {gold} pieces which in return will entitle you to wear unique helmet?", npc, creature)
		npcHandler:setTopic(playerId, 4) -- alterando o tópico para que no próximo YES ele faça o helmet
	elseif (MsgContains(message, "boots")) and npcHandler:getTopic(playerId) == 2 then
		npcHandler:say("So you would like to donate 250.000.000 {gold} pieces which in return will entitle you to wear a unique boots?", npc, creature)
		npcHandler:setTopic(playerId, 5) -- alterando o tópico para que no próximo YES ele faça a boots
	end
	-- fim das opções armor/helmet/boots
end

-- Promotion
local node1 = keywordHandler:addKeyword({ "promot" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can promote you for 20000 {gold} coins. Do you want me to promote you?" })
node1:addChildKeyword({ "yes" }, StdModule.promotePlayer, { npcHandler = npcHandler, cost = 20000, level = 20, text = "Congratulations! You are now promoted." })
node1:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Alright then, come back when you are ready.", reset = true })


-- Ported from the legacy (Jiddo 7.7) script: legacy-only dialogue keywords
keywordHandler:addKeyword({ "adventurer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, we dwarfs produced some of the greatest heroes of all {times}." })
keywordHandler:addKeyword({ "age" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, I don't want to talk about my {age}." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, you better ask the general." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well we are at peace with {Carlin} and {Thais}." })
keywordHandler:addKeyword({ "castle" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, our people need no {castle}, our home IS a fortress." })
keywordHandler:addKeyword({ "chaos" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, {chaos} is the ancient enemy. Dwarfs bring {order} to the world and give things shape. We are enemies of {chaos}." })
keywordHandler:addKeyword({ "citizen" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, all dwarfs could be considered {citizens}. We are brothers and sisters in Fire and Earth." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, go and see the wonders of our cities yourself." })
keywordHandler:addKeyword({ "craftsmen" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, there are some in our {city}. Go and visit them." })
keywordHandler:addKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, we have almost no {druids} in our town. If need arises we can call for them from {Carlin}." })
keywordHandler:addKeyword({ "dungeon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, there are a lot of {dungeons} in the {lands}, waiting to be explored by the daring ones." })
keywordHandler:addKeyword({ "durin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, {Durin} is one of the celestial {paladins}, messenger of the {gods}. He is the protector of the dwarfish race." })
keywordHandler:addKeyword({ "elane" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, the High {Paladin} is a woman that deserves respect. I admired most {Elanes} I met in my life." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, they are not as bad as one might think." })
keywordHandler:addKeyword({ "emperor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, I am the {emperor} of the dwarfs and the oldest living dwarf, jawoll!" })
keywordHandler:addKeyword({ "enem" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, only a dead enemy is a {good} enemy." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, go and buy it in the {city}." })
keywordHandler:addKeyword({ "evil" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, {good} and {evil} will fight each other for all eternity." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, well, well, the godblade. A myth? Perhaps. Even in my {youth}, it was only a legend." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, we are prepared even for him." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, go and buy it in the {city}." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, we honor Father Earth and Mother Fire. Some of us even follow the teachings of additional {gods}." })
keywordHandler:addKeyword({ "gold" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, our people love {gold}; that's common knowledge." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, {good} and {evil} will fight each other for all eternity." })
keywordHandler:addKeyword({ "guild" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, we have two {guilds} in our town, the {Knights} and the Sorcerers." })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, I am too busy to {help} you, but feel free to ask around." })
keywordHandler:addKeyword({ "hero" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, we dwarfs produced some of the greatest heroes of all {times}." })
keywordHandler:addKeyword({ "how are you" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, I'm fine, the last centuries have been {good} to me, jawoll." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, I am the {emperor} of the dwarfs. It's my duty to protect my folk and give them {justice}." })
keywordHandler:addKeyword({ "justice" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, {justice} is a difficult thing. Can one be just to all at once, and if not, to whom should he be just?" })
keywordHandler:addKeyword({ "knight" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, dwarfish {knights} are feared by our enemies in the whole world." })
keywordHandler:addKeyword({ "land" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, the {gods} handed the {lands} over to the younger races, but my people will leave this word in dignity." })
keywordHandler:addKeyword({ "legola" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, isn't that the leader of the {Carlin} {Paladins}?" })
keywordHandler:addKeyword({ "merchant" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, there are some in our {city}. Go and visit them." })
keywordHandler:addKeyword({ "mines" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, our {mines} have been invaded by a basilisk. We trapped him with a cave in. The {hero} that could bring me the body of the beast will get a great {reward}." })
keywordHandler:addKeyword({ "minotaur" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, we don't fear them. They seem more occupied with the humans anyway." })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, if you wander the world with open eyes, you will see the {quests} without asking." })
keywordHandler:addKeyword({ "money" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, our people love {gold}; that's common knowledge." })
keywordHandler:addKeyword({ "monster" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, it's up to the younger ones to slay the beasts that roam the {lands} and the tunnels." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, I am {Emperor} Kruzak Dustbeard, son of Fire and Earth, second only to the {gods}, jawoll." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, I am too {old} to care about gossip anymore." })
keywordHandler:addKeyword({ "noodles" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "WAAAH! Don't mention that beast! It was after the bones of our ancestors, last {time} King Tibianus visted us!" })
keywordHandler:addKeyword({ "old" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, I don't want to talk about my {age}." })
keywordHandler:addKeyword({ "order" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, {order} is of great importance. Life has to follow rules, so do we." })
keywordHandler:addKeyword({ "padreia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, thats an trustworthy ally of dwarfs." })
keywordHandler:addKeyword({ "paladin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, we have some crossbowmen in our {army} but rely more on our {knights}." })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, if you wander the world with open eyes, you will see the {quests} without asking." })
keywordHandler:addKeyword({ "reward" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, isn't it {reward} enough to talk to the {emperor} of all dwarfs?" })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, what do you expect kings to {sell}?" })
keywordHandler:addKeyword({ "shop" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, my subjects maintain many fine {shops}. Go and have a look at their wares." })
keywordHandler:addKeyword({ "sorceror" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, the sorcerers are followers of the elemental powers." })
keywordHandler:addKeyword({ "t.b.i" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, I don't think our southern allies have agents in our town." })
keywordHandler:addKeyword({ "tax" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, our people love {gold}; that's common knowledge." })
keywordHandler:addKeyword({ "tbi" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, I don't think our southern allies have agents in our town." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well we are at peace with {Carlin} and {Thais}." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, the {gods} handed the {lands} over to the younger races, but my people will leave this word in dignity." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, after some centuries I stopped to worry about {time} anymore." })
keywordHandler:addKeyword({ "treasure" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, we are not poor people, but we have ways to defend our wealth." })
keywordHandler:addKeyword({ "trisha" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, that's the {Carlin} High {Knight}, isn't she? Not to bad as fighter for a big one." })
keywordHandler:addKeyword({ "youth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, I don't want to talk about my {age}." })
-- Greeting message
keywordHandler:addGreetKeyword({ "hail emperor" }, { npcHandler = npcHandler, text = "Hiho, may fire and earth bless you, my child. Are you looking for a promotion?" })
keywordHandler:addGreetKeyword({ "salutations emperor" }, { npcHandler = npcHandler, text = "Hiho, may fire and earth bless you, my child. Are you looking for a promotion?" })
keywordHandler:addGreetKeyword({ "hi emperor" }, { npcHandler = npcHandler, text = "Hiho, may fire and earth bless you, my child. Are you looking for a promotion?" })
keywordHandler:addGreetKeyword({ "hello emperor" }, { npcHandler = npcHandler, text = "Hiho, may fire and earth bless you, my child. Are you looking for a promotion?" })

npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell, |PLAYERNAME|, my child!")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell, |PLAYERNAME|, my child!")

-- npcType registering the npcConfig table
npcType:register(npcConfig)
