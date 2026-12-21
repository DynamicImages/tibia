local internalNpcName = "Klaus"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 96,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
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

local TreasureHunt = Storage.Quest.U8_6.TreasureHunt
local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	-- Treasure Hunt Mission 3 (run947, TibiaWiki transcript): with
	-- the top right part (9181, Mission 2) Klaus sells the top left
	-- part (9182) for 5000 gp and opens his logbook chest; the
	-- pirate names from the logbook get their transcript lines;
	-- with all four parts he stitches the pirate treasure map
	-- (9205). Logbook chest / boat / Mac Noodles tiles unverified
	-- on the serving map (run947 scan: no chest north of the Klaus
	-- spawn in radius 25) -- handlers in treasure_hunt_mission3.lua
	-- carry reserved uids 50183-50185, stamps held.
	if MsgContains(message, "treasure map") then
		if player:getStorageValue(TreasureHunt.Questline) == 3 and player:getStorageValue(TreasureHunt.MapPartTopRight) == 1 then
			npcHandler:say({
				"Ohhh, look what we got here! It's been a long long time since I last saw that map. Up for the big treasure, huh? I tell you what ...",
				"I'm also have a part of that {treasure map}. Sooooo if you are interested I'll sell it to you for 5000 gold. What d'ya say?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 2 then
		if player:getStorageValue(TreasureHunt.Questline) == 3 and player:getStorageValue(TreasureHunt.MapPartTopRight) == 1 then
			if player:getMoney() >= 5000 then
				player:removeMoney(5000)
				player:addItem(9182, 1)
				player:setStorageValue(TreasureHunt.MapPartTopLeft, 1)
				player:setStorageValue(TreasureHunt.Questline, 4)
				npcHandler:say("Alright, here you go. See that door behind me? You'll find my old {Logbook} there. Get it and read it. If you have any questions, just ask me.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("You don't have enough gold.", npc, creature)
			end
		end
	elseif MsgContains(message, "logbook") then
		if player:getStorageValue(TreasureHunt.Questline) >= 4 then
			npcHandler:say("Alright what do you want to know about the story?", npc, creature)
		end
	elseif MsgContains(message, "nutty jack") then
		if player:getStorageValue(TreasureHunt.Questline) >= 4 then
			npcHandler:say("Errrr.....yes....Nutty Jack, that crazy fish! He was......did I say 'was' I mean IS....errrr...Har har har....a very nice guy. I don't have a clue where he is living at the moment.", npc, creature)
		end
	elseif MsgContains(message, "rapp scallion") then
		if player:getStorageValue(TreasureHunt.Questline) >= 4 then
			npcHandler:say({
				"He was the worst sailor I have ever met in my whole life. Fortunately, he realised it and traded the sea for the land.",
				"Wanted to open up a tavern where you don't have to wait at all. ...",
				"He bought a house near the dwarf bridge but died before he could open his 'fast booze tavern'.",
			}, npc, creature)
		end
	elseif MsgContains(message, "captain nathaniel") then
		if player:getStorageValue(TreasureHunt.Questline) >= 4 then
			npcHandler:say("Last thing I heared he was in command of a really huge ship. People say it was destroyed in a seafight between Darama and Tiquanda. Maybe you'll find what's left of the ship washed up in one of the smuggler caves in the mountains.", npc, creature)
		end
	elseif MsgContains(message, "map") then
		if player:getStorageValue(TreasureHunt.Questline) == 4 and player:getItemCount(9181) >= 1 and player:getItemCount(9182) >= 1 and player:getItemCount(9183) >= 1 and player:getItemCount(9184) >= 1 then
			player:removeItem(9181, 1)
			player:removeItem(9182, 1)
			player:removeItem(9183, 1)
			player:removeItem(9184, 1)
			player:addItem(9205, 1)
			player:setStorageValue(TreasureHunt.Questline, 5)
			npcHandler:say("Not bad matey! You've got all four parts together. I'll stitch them together for you.....here you are.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "mission") then
		if player:getStorageValue(Storage.Quest.U7_8.TheShatteredIsles.RaysMission4) == 1 then
			npcHandler:say("Hmm, you look like a seasoned seadog. Kill Captain Ray Striker, bring me his lucky pillow as a proof and you are our hero!", npc, creature)
			player:setStorageValue(Storage.Quest.U7_8.TheShatteredIsles.RaysMission4, 2)
		elseif player:getStorageValue(Storage.Quest.U7_8.TheShatteredIsles.RaysMission4) == 3 then
			npcHandler:say("Do you have Striker's pillow?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "yes") then
		if player:getStorageValue(Storage.Quest.U7_8.TheShatteredIsles.RaysMission4) == 3 then
			if npcHandler:getTopic(playerId) == 1 then
				if player:removeItem(6105, 1) then
					npcHandler:say("You DID it!!! Incredible! Boys, lets have a PAAAAAARTY!!!!", npc, creature)
					player:setStorageValue(Storage.Quest.U7_8.TheShatteredIsles.RaysMission4, 4)
					npcHandler:setTopic(playerId, 0)
				else
					npcHandler:say("Come back when you have his lucky pillow.", npc, creature)
					npcHandler:setTopic(playerId, 0)
				end
			end
		end
	end
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "Ho matey.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Whenever your throat is dry, you know where to find my tavern.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
