local internalNpcName = "Donald McRonald"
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
	lookHead = 22,
	lookBody = 94,
	lookLegs = 79,
	lookFeet = 117,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

-- Vocation helpers for the leak's vocation-variant lines (don.npc).
-- getBase() folds promoted vocations onto their base (6->2, 5->1, 8->4),
-- the same idiom keywordhandler.lua's addSpellKeyword uses.
local function isDruid(player)
	return player:getVocation():getBase():getId() == 2
end
local function isSorcerer(player)
	return player:getVocation():getBase():getId() == 1
end
local function isKnight(player)
	return player:getVocation():getBase():getId() == 4
end

-- Dead-spider trade (leak don.npc topic 2 + classic Donald McRonald.lua):
-- the shop window already buys dead spiders at 2 gp each; this is the
-- dialogue form of the same trade (remove all fresh dead spiders, 2 gp
-- each). Handled here, not as a keyword, because the "yes" step needs
-- topic state. The default callback only fires when no keyword matches.
local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "spider") then
		npcHandler:say("I will give you 2 gold for every spider you bring me. But not a rotten spider that was already dead for some {time}. Do you have any with you?", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 2 then
		local count = player:getItemCount(3988)
		if count >= 1 then
			if player:removeItem(3988, count) then
				player:addMoney(count * 2)
				npcHandler:say("Here you are.", npc, creature)
			end
		else
			npcHandler:say("You have no spider that died recently.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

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

-- Classic dialogue ported from data/npc/scripts/Donald McRonald.lua
-- (dialect-residual sweep): the crystal file answered none of these;
-- wording is the classic's own. "crops" is registered before "crop"
-- (substring matching).
keywordHandler:addKeyword({ "weather" }, StdModule.say, { npcHandler = npcHandler, text = "{Weather} is good enough to work on the {fields}." })
keywordHandler:addKeyword({ "crops" }, StdModule.say, { npcHandler = npcHandler, text = "I take care of our {crops}" })
keywordHandler:addKeyword({ "crop" }, StdModule.say, { npcHandler = npcHandler, text = "It is hard to grow but worth the effort." })
keywordHandler:addKeyword({ "field" }, StdModule.say, { npcHandler = npcHandler, text = "My {fields} are enchanted by the druids and the wheat grows very quickly." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, text = "The {city} is to the north." })
keywordHandler:addKeyword({ "mill" }, StdModule.say, { npcHandler = npcHandler, text = "I somtimes have to bring the wheat there." })
keywordHandler:addKeyword({ "spooked" }, StdModule.say, { npcHandler = npcHandler, text = "I dont know." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "{King} Tibianus is our {king}." })
keywordHandler:addKeyword({ "frodo" }, StdModule.say, { npcHandler = npcHandler, text = "{Frodo}? He is a friend of mine." })
keywordHandler:addKeyword({ "oswald" }, StdModule.say, { npcHandler = npcHandler, text = "He ignores us and we ignore him." })
keywordHandler:addKeyword({ "bloodblade" }, StdModule.say, { npcHandler = npcHandler, text = "A general in the army." })
keywordHandler:addKeyword({ "elane" }, StdModule.say, { npcHandler = npcHandler, text = "Too noble to care about us." })
keywordHandler:addKeyword({ "gorn" }, StdModule.say, { npcHandler = npcHandler, text = "Hardly know him." })
keywordHandler:addKeyword({ "sam" }, StdModule.say, { npcHandler = npcHandler, text = "A blacksmith, eh?" })
keywordHandler:addKeyword({ "quentin" }, StdModule.say, { npcHandler = npcHandler, text = "A generous person." })
keywordHandler:addKeyword({ "lynda" }, StdModule.say, { npcHandler = npcHandler, text = "She has a good soul." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you wheat, cheese, carrots, and corncobs." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you wheat, cheese, carrots, and corncobs." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you wheat, cheese, carrots, and corncobs." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "Are you looking for {food}? I have wheat, cheese, carrots, and corn to {sell}. If you want to {sell} {bread}, talk to my {wife}, Sherry." })
keywordHandler:addKeyword({ "bread" }, StdModule.say, { npcHandler = npcHandler, text = "If you want to {sell} {bread}, talk to my {wife}, Sherry." })

-- Leak additions (don.npc): the serving file had none of these. Each
-- vocation-variant line is registered BEFORE its generic line: a failed
-- condition falls through to the next sibling node, so druids/sorcerers/
-- knights hear their variant and everyone else hears the generic line.
-- Note the classic layer's copy-paste bug is NOT ported: classic answers
-- "time" with the name line and leaves "name" unanswered; the leak keeps
-- name and time distinct, and the leak wins.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "My {wife} and I run this {farm} as good as we can." }, isDruid)
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I run a {farm}, what else?!" })
keywordHandler:addKeyword({ "wife" }, StdModule.say, { npcHandler = npcHandler, text = "Sherry is my beloved {wife}." }, isDruid)
keywordHandler:addKeyword({ "wife" }, StdModule.say, { npcHandler = npcHandler, text = "Sherry is my {wife}." })
keywordHandler:addKeyword({ "donald" }, StdModule.say, { npcHandler = npcHandler, text = "I was named {Donald}, like my grandfather." }, isDruid)
keywordHandler:addKeyword({ "donald" }, StdModule.say, { npcHandler = npcHandler, text = "I am {Donald}." })
keywordHandler:addKeyword({ "farm" }, StdModule.say, { npcHandler = npcHandler, text = "It's a hard but rewarding task to run this {farm}." }, isDruid)
keywordHandler:addKeyword({ "farm" }, StdModule.say, { npcHandler = npcHandler, text = "It is my {farm}, yes." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is {Donald} McRonald, noble druid." }, isDruid)
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "{Donald} McRonald." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Unfortunately I can't help you with that, noble druid." }, isDruid)
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Who cares?" })
keywordHandler:addKeyword({ "muriel" }, StdModule.say, { npcHandler = npcHandler, text = "I dont trust sorcerers like you." }, isSorcerer)
keywordHandler:addKeyword({ "muriel" }, StdModule.say, { npcHandler = npcHandler, text = "I dont trust sorcerers." })
keywordHandler:addKeyword({ "gregor" }, StdModule.say, { npcHandler = npcHandler, text = "Knights like you always feel superior to us farmers." }, isKnight)
keywordHandler:addKeyword({ "gregor" }, StdModule.say, { npcHandler = npcHandler, text = "Knights always feel superior to us farmers." })
keywordHandler:addKeyword({ "marvik" }, StdModule.say, { npcHandler = npcHandler, text = "Druids like you are a great help for us, they know much about nature." }, isDruid)
keywordHandler:addKeyword({ "marvik" }, StdModule.say, { npcHandler = npcHandler, text = "Druids are a great help for us, they know much about nature." })

-- Greet/farewell from the leak (don.npc) and angelion-86 Donald
-- McRonald.xml (identical greet); the serving file set none.
npcHandler:setMessage(MESSAGE_GREET, "Hmmm, well, hello |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Yes, bye!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Yes, bye!")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "beetroot", clientId = 8017, buy = 2 },
	{ itemName = "bunch of wheat", clientId = 3605, buy = 1 },
	{ itemName = "carrot", clientId = 3595, buy = 3 },
	{ itemName = "cheese", clientId = 3607, buy = 5 },
	{ itemName = "corncob", clientId = 3597, buy = 3 },
	{ itemName = "cucumber", clientId = 8014, buy = 3 },
	{ itemName = "dead spider", clientId = 3988, sell = 2 },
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
