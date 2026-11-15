local internalNpcName = "Velvet"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 136,
	lookHead = 59,
	lookBody = 96,
	lookLegs = 115,
	lookFeet = 95,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Silky smooth {pillows} and {tapestries}! No home is perfect without them!" },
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

keywordHandler:addKeyword({ "tapestry" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} green, yellow, orange, red, blue and white {tapestry}." })
keywordHandler:addKeyword({ "tapestries" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} green, yellow, orange, red, blue and white {tapestry}." })
keywordHandler:addKeyword({ "pillow" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} small purple, green, red, blue, orange, turqoise and white {pillows}. and round blue, red, purple and turqoise {pillows}. and square blue, red, green and yellow {pillows}. and also heart {pillows}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am Velvet. How can I help you?" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm working here in this shop. Are you interested in any of our {goods}?" })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} {pillows} and {tapestries}." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} {pillows} and {tapestries}." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} {pillows} and {tapestries}." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} {pillows} and {tapestries}." })
keywordHandler:addKeyword({ "furniture" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} {pillows} and {tapestries}." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} {pillows} and {tapestries}." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} {pillows} and {tapestries}." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} {pillows} and {tapestries}." })
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} {pillows} and {tapestries}." })

-- Real-Tibia time answer (leak velvet.npc), gendered like the original.
local function timeCallback(cid, message, keywords, parameters, node)
	local player = Player(cid)
	if not player or not parameters.npcHandler:isFocused(cid) then
		return false
	end
	local suffix = player:getSex() == PLAYERSEX_FEMALE and "my lady" or "sire"
	parameters.npcHandler:say("It's " .. Game.getFormattedWorldTime() .. ", " .. suffix .. ".", cid)
	return true
end
keywordHandler:addKeyword({ "time" }, timeCallback, { npcHandler = npcHandler, onlyFocus = true })

npcHandler:setMessage(MESSAGE_GREET, "Welcome to our {pillow} and {tapestry} shop, |PLAYERNAME|!")
npcHandler:setMessage(MESSAGE_FAREWELL, "{Good} bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "{Good} bye.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "blue pillow", clientId = 2394, buy = 25 },
	{ itemName = "blue tapestry", clientId = 2659, buy = 25 },
	{ itemName = "green pillow", clientId = 2396, buy = 25 },
	{ itemName = "green tapestry", clientId = 2647, buy = 25 },
	{ itemName = "heart pillow", clientId = 2393, buy = 30 },
	{ itemName = "orange tapestry", clientId = 2653, buy = 25 },
	{ itemName = "purple tapestry", clientId = 2644, buy = 25 },
	{ itemName = "red pillow", clientId = 2395, buy = 25 },
	{ itemName = "red tapestry", clientId = 2656, buy = 25 },
	{ itemName = "round blue pillow", clientId = 2398, buy = 25 },
	{ itemName = "round purple pillow", clientId = 2400, buy = 25 },
	{ itemName = "round red pillow", clientId = 2399, buy = 25 },
	{ itemName = "round turquoise pillow", clientId = 2401, buy = 25 },
	{ itemName = "small blue pillow", clientId = 2389, buy = 20 },
	{ itemName = "small green pillow", clientId = 2387, buy = 20 },
	{ itemName = "small orange pillow", clientId = 2390, buy = 20 },
	{ itemName = "small purple pillow", clientId = 2386, buy = 20 },
	{ itemName = "small red pillow", clientId = 2388, buy = 20 },
	{ itemName = "small turquoise pillow", clientId = 2391, buy = 20 },
	{ itemName = "small white pillow", clientId = 2392, buy = 20 },
	{ itemName = "white tapestry", clientId = 2667, buy = 25 },
	{ itemName = "yellow pillow", clientId = 2397, buy = 25 },
	{ itemName = "yellow tapestry", clientId = 2650, buy = 25 },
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
