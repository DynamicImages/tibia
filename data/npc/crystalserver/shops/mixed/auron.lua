local internalNpcName = "Auron"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 508,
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

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Welcome to the post office.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Bye.")
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "This unit is referred to as {Auron}." })
keywordHandler:addKeyword({ "auron" }, StdModule.say, { npcHandler = npcHandler, text = "That is the correct identifier for this unit." })
keywordHandler:addKeyword({ "gnome" }, StdModule.say, { npcHandler = npcHandler, text = "All hail our gnomish overlords!" })
keywordHandler:addKeyword({ "job" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"This unit is a sophisticated gnomish crystal {golem}, responsible for maintaining communication with other places in the world, even in a hostile and dangerous environment. ...",
		"This unit is responsible for keeping the local post office and spreading the word about gnomish accomplishments and products.",
	},
})
keywordHandler:addKeyword({ "demon" }, StdModule.say, { npcHandler = npcHandler, text = "{Demons} are to be avoided by this unit. This unit has to engage into combat only in emergency situations. For protection against demonic forces, {gnome}-forged armour is highly recommended." })
keywordHandler:addKeyword({ "golem" }, StdModule.say, { npcHandler = npcHandler, text = "Crystal {golems} are only one example of gnomish ingenuity. Please contact your local {gnome} for more information about other astonishing gnomish products." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "{Excalibug} is not available via gnomish supply posts. Feel free to try other insanely cheap gnomish weaponry supplied by the gnomish arms dealer of your trust." })
keywordHandler:addKeyword({ "measurements" }, StdModule.say, { npcHandler = npcHandler, text = "This unit is not authorised to supply information that might be considered gnomish {trade} secrets." })
keywordHandler:addKeyword({ "isle" }, StdModule.say, { npcHandler = npcHandler, text = "A place categorised as extremely dangerous. Artificial workforces are suggested to keep harm away from living beings." })

npcConfig.shop = {
	{ itemName = "label", clientId = 3507, buy = 1 },
	{ itemName = "letter", clientId = 3505, buy = 8 },
	{ itemName = "parcel", clientId = 3503, buy = 15 },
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
