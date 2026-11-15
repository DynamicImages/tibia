local internalNpcName = "Bolfona"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 160,
	lookHead = 37,
	lookBody = 16,
	lookLegs = 54,
	lookFeet = 114,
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

	if MsgContains(message, "chocolate cake") then
		if player:getStorageValue(Storage.Quest.U8_4.TheHiddenCityOfBeregar.SweetAsChocolateCake) == 1 and player:getItemCount(8019) >= 1 then
			npcHandler:say("Is that for me?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif player:getStorageValue(Storage.Quest.U8_4.TheHiddenCityOfBeregar.SweetAsChocolateCake) == 2 then
			npcHandler:say("So did you tell her that the cake came from me?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:removeItem(8019, 1) then
				npcHandler:say("Err, thanks. I doubt it's from you. Who sent it?", npc, creature)
				npcHandler:setTopic(playerId, 2)
				player:setStorageValue(Storage.Quest.U8_4.TheHiddenCityOfBeregar.SweetAsChocolateCake, 2)
			else
				npcHandler:say("Oh, I thought you have one.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	elseif npcHandler:getTopic(playerId) == 2 then
		if MsgContains(message, "Frafnar") then
			npcHandler:say("Oh, Frafnar. That's so nice of him. I gotta invite him for a {beer}.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		else
			npcHandler:say("Never heard that {name}. Well, I don't mind, thanks for the cake.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

-- Audit (Worker C, Phase 3): Bolfona turns from s2ward Yalahar/Beregar/Bolfona_And_Drog.txt;
-- chocolate-cake quest callback + shop untouched (see specs/audit/bolfona.md).
keywordHandler:addKeyword({ "beer" }, StdModule.say, { npcHandler = npcHandler, text = "Did you hear something about old Borre? Haven't seen him for a while." })
keywordHandler:addKeyword({ "beregar" }, StdModule.say, { npcHandler = npcHandler, text = "These 20 hour shifts kill me." })
keywordHandler:addKeyword({ "rehal" }, StdModule.say, { npcHandler = npcHandler, text = "These 20 hour shifts kill me." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "If you pay for it, no problem." })
keywordHandler:addKeyword({ "shop" }, StdModule.say, { npcHandler = npcHandler, text = "If you pay for it, no problem." })
keywordHandler:addKeyword({ "chatting" }, StdModule.say, { npcHandler = npcHandler, text = "I am not sure if I'd like to {trade} with you." })
keywordHandler:addKeyword({ "tavern" }, StdModule.say, { npcHandler = npcHandler, text = "I am not sure if I'd like to {trade} with you." })
keywordHandler:addKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, text = "I told you 1000 times, it's because of the mushrooms. They grow faster and so the flavour of the mushroom {beer} is better!" })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I told you 1000 times, it's because of the mushrooms. They grow faster and so the flavour of the mushroom {beer} is better!" })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "Guys, I have a good one. Do you know the term for a foolish, tall being that roams through {Beregar}? ....It's a HUMAN! Hahahaha!" })
keywordHandler:addKeyword({ "emperor" }, StdModule.say, { npcHandler = npcHandler, text = "Guys, I have a good one. Do you know the term for a foolish, tall being that roams through {Beregar}? ....It's a HUMAN! Hahahaha!" })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "Have you heard the rumours about that other dwarven city?" })
keywordHandler:addKeyword({ "meat" }, StdModule.say, { npcHandler = npcHandler, text = "Have you heard the rumours about that other dwarven city?" })
keywordHandler:addKeyword({ "grombur" }, StdModule.say, { npcHandler = npcHandler, text = "I'll give a good thrashing to the next lucky {dwarf} who spills {beer} on my counter. Understand?!" })
keywordHandler:addKeyword({ "ham" }, StdModule.say, { npcHandler = npcHandler, text = "Bad?!? It was your 13th {beer} today!!!" })
keywordHandler:addKeyword({ "paladin" }, StdModule.say, { npcHandler = npcHandler, text = "Bad?!? It was your 13th {beer} today!!!" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm standing behind the counter in a {tavern}. What do you think I'm doing?" })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "Hey Drog, have you been in the {mines} when that rotworm attack took place?" })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "Hey Drog, have you been in the {mines} when that rotworm attack took place?" })
keywordHandler:addKeyword({ "knight" }, StdModule.say, { npcHandler = npcHandler, text = "You still owe me 2000 gold from our last game." })
keywordHandler:addKeyword({ "sorcerer" }, StdModule.say, { npcHandler = npcHandler, text = "You still owe me 2000 gold from our last game." })
keywordHandler:addKeyword({ "male" }, StdModule.say, { npcHandler = npcHandler, text = "WHAT DID YOU JUST SAY?!?" })
keywordHandler:addKeyword({ "female" }, StdModule.say, { npcHandler = npcHandler, text = "WHAT DID YOU JUST SAY?!?" })
keywordHandler:addKeyword({ "man" }, StdModule.say, { npcHandler = npcHandler, text = "WHAT DID YOU JUST SAY?!?" })
keywordHandler:addKeyword({ "woman" }, StdModule.say, { npcHandler = npcHandler, text = "WHAT DID YOU JUST SAY?!?" })
keywordHandler:addKeyword({ "mine" }, StdModule.say, { npcHandler = npcHandler, text = "Drog, your next {beer} is on its way!" })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "Drog, your next {beer} is on its way!" })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Who are you that you are interested in a {dwarf} {woman}?!? Pick someone of your own kind." })

npcHandler:setMessage(MESSAGE_WALKAWAY, "See you my friend.")
npcHandler:setMessage(MESSAGE_FAREWELL, "See you my friend.")

npcHandler:setMessage(MESSAGE_GREET, "Are you talking to me? Well, go on {chatting} but don't expect an answer.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "bread", clientId = 3600, buy = 4 },
	{ itemName = "cheese", clientId = 3607, buy = 4 },
	{ itemName = "ham", clientId = 3582, buy = 8 },
	{ itemName = "meat", clientId = 3577, buy = 5 },
	{ itemName = "mug of beer", clientId = 2880, buy = 2, count = 3 },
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
