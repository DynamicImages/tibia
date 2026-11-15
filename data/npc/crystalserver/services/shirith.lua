local internalNpcName = "Shirith"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 159,
	lookHead = 59,
	lookBody = 39,
	lookLegs = 58,
	lookFeet = 76,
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

	if MsgContains(message, "key") then
		npcHandler:say("Do you want to buy a key for 50 gold?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			local player = Player(creature)
			if player:getMoney() + player:getBankBalance() >= 50 then
				npcHandler:say("Here it is.", npc, creature)
				local key = player:addItem(2969, 1)
				if key then
					key:setActionId(3033)
				end
				player:removeMoneyBank(50)
			else
				npcHandler:say("You don't have enough money.", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

keywordHandler:addGreetKeyword({ "ashari" }, { npcHandler = npcHandler, text = "Greetings, |PLAYERNAME|." })
--Farewell message
keywordHandler:addFarewellKeyword({ "asgha thrazi" }, { npcHandler = npcHandler, text = "Good bye!." })

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "asha thrazi" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Asha Thrazi}." })
keywordHandler:addKeyword({ "dwarfs" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They could be of ... some use." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Trolls} are boring, I have no {news} to tell." })
npcHandler:setMessage(MESSAGE_GREET, "Ashari |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye!")

keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am the overseer of the {mines}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am called Shirith Blooddancer." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I think those {humans} are trespassing elven teritory far too often." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Thais} is far away as all {humans} should be." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "If it comes to trade, I can respect those merchants. As long as they leave as soon as they finished buisness, that is." })
keywordHandler:addKeyword({ "roderick" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We don't need him or any other ambassador here." })
keywordHandler:addKeyword({ "olrik" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "As a post officer he has some use ... as a {troll} has some use for mining." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We are a superior race, indeed." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They could be of ... some use." })
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Humans} are more annoying than our {trolls}" })
keywordHandler:addKeyword({ "troll" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We give these useless creatures a reason to live by serving us." })
keywordHandler:addKeyword({ "cenath" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They think they are better then us." })
keywordHandler:addKeyword({ "kuridai" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We keep this society running. Without our tools and work our case would be a lost one." })
keywordHandler:addKeyword({ "deraisim" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They could do more for us if they would try more hard." })
keywordHandler:addKeyword({ "abdaisim" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Let them go, we don't need them." })
keywordHandler:addKeyword({ "teshial" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Who needs dreamers in these days?" })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He should be destroyed." })
keywordHandler:addKeyword({ "mines" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We hardly get the ore we need. The worthless {trolls} are lazy workers. I keep them {locked} up the whole {time}." })
keywordHandler:addKeyword({ "locked" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I keep the keys to the {mines}." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Nonsense." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Trolls} are boring, I have no {news} to tell." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It is |{TIME}|." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
