local internalNpcName = "Partos"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 128,
	lookHead = 116,
	lookBody = 56,
	lookLegs = 95,
	lookFeet = 121,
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

	if MsgContains(message, "supplies") then
		if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Mission01) == 1 then
			npcHandler:say({
				"What!? I bet, Baa'leal sent you! ...",
				"I won't tell you anything! Shove off!",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Mission01, 2)
		else
			npcHandler:say("I won't talk about that.", npc, creature)
		end
	elseif MsgContains(message, "ankrahmun") then
		npcHandler:say({
			"Yes, I've lived in {Ankrahmun} for quite some {time}. Ahh, good old {times}! ...",
			"Unfortunately I had to relocate. <sigh> ...",
			"Business reasons - you know.",
		}, npc, creature)
	end
	return true
end

keywordHandler:addKeyword({ "prison" }, StdModule.say, { npcHandler = npcHandler, text = "You mean that's a {JAIL}? They told me it's the finest hotel in town! THAT explains the lousy roomservice!" })
keywordHandler:addKeyword({ "jail" }, StdModule.say, { npcHandler = npcHandler, text = "You mean that's a {JAIL}? They told me it's the finest hotel in town! THAT explains the lousy roomservice!" })
keywordHandler:addKeyword({ "cell" }, StdModule.say, { npcHandler = npcHandler, text = "You mean that's a {JAIL}? They told me it's the finest hotel in town! THAT explains the lousy roomservice!" })
-- Ported 2026-10-23 (TibiaLegacy cross-check): standalone legacy lore dialogue only.
-- No faction/blessing state, storage or sale logic is touched by these lines.
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I hardly hear any {news} down here." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is Partos, but you can call me {Party}." })
keywordHandler:addKeyword({ "party" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yeah! Come in and let's have a {party}." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I love the {city}. I just wish I could see some other part of it now and then." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I love the {city}. I just wish I could see some other part of it now and then." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I love this world. I just wish I could see some other part of it now and then." })
keywordHandler:addKeyword({ "how are you" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am great! Free food, free room, and now and then someone coming down here to ask me silly questions. Wouldn't you love that, too?" })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I would like to {sell} you a secret, but I'm out of business for too long." })
keywordHandler:addKeyword({ "crim" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Bah, I did nothing serious. I just had a little fun. In {Ankrahmun} nobody would have cared about these kind of things..." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {gods} seldom show up down here, so don't ask me." })
keywordHandler:addKeyword({ "citizen" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Rich enough to spare a little, don't you agree? Well, they didn't agree." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yeah, a {king} is a man that can rob people by law, and not by night like me." })
keywordHandler:addKeyword({ "monster" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "At least I am safe from them down here." })
keywordHandler:addKeyword({ "gold" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{gold} got me in here." })
keywordHandler:addKeyword({ "money" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{gold} got me in here." })
keywordHandler:addKeyword({ "fight" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hey, most people I killed were even worse than me." })
keywordHandler:addKeyword({ "slay" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hey, most people I killed were even worse than me." })
keywordHandler:addKeyword({ "noodles" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I bet one could get some fine ransom, if he dognappes this furball." })
keywordHandler:addKeyword({ "quentin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "By the {gods}, he visits us '{criminals}' now and then to 'save' us. Who is going to save me from this boredom on two legs?" })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Bah, the {king}'s pawns. I spit on them." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Geee, someone stole my watch. Bad company down here." })
keywordHandler:addKeyword({ "waterpipe" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {waterpipe}? I lost it. But it doesn't matter. I quit smoking anyway." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Excalibug}? No way that I tell you something about it!" })



-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yes, I've lived in {Ankrahmun} for quite some {time}. Ahh, good old {times}! ..." })
keywordHandler:addKeyword({ "crime" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Bah, I did nothing serious. I just had a little fun. In {Ankrahmun} nobody would have cared about these kind of things..." })
keywordHandler:addKeyword({ "criminal" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Bah, I did nothing serious. I just had a little fun. In {Ankrahmun} nobody would have cared about these kind of things..." })
keywordHandler:addKeyword({ "gods" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {gods} seldom show up down here, so don't ask me." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Guess it! I give you a hint: I am not in this {cell} to clean it up! ..." })
npcHandler:setMessage(MESSAGE_GREET, "Welcome to my little kingdom, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, visit me again. I will be here, promised.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye, visit me again. I will be here, promised.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
