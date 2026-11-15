local internalNpcName = "Lucius"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 325,
	lookHead = 76,
	lookBody = 79,
	lookLegs = 117,
	lookFeet = 114,
	lookAddons = 3,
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

-- Temple of Light passage restored from data/npc/scripts/Lucius.lua
-- (the classic both this datapack's and angelion-86's Lucius.xml bind;
-- the crystal file was an empty shell). The seasonal Luciuslight.lua
-- variant is NOT ported: its magical torch (item 9956) does not exist
-- in this datapack's items.xml, its storages 45250-45253 collide with
-- this datapack's crystal-quest series (45250 = Crystal5), and no
-- Lightbringer basin actions exist here. Lucius is currently unspawned
-- in world-spawn.xml; the behaviour is correct if he is placed.

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Bring some light to the world in these dark days!" },
	{ text = "It's the time of the year where we all need some light." },
	{ text = "Argh... curse those silly dwarves!" },
	{ text = "I think I've seen your face before." },
	{ text = "Welcome, welcome! Come closer!" },
}
npcHandler:setMessage(MESSAGE_GREET, "Want to go back to {Temple} of Light for 50 gold? Just ask me.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye then.")

local travelKeyword = keywordHandler:addKeyword({ "temple" }, StdModule.say, { npcHandler = npcHandler, text = "Do you seek a passage to {Temple} of Light. for |TRAVELCOST|?", cost = 50 })
travelKeyword:addChildKeyword({ "yes" }, StdModule.travel, { npcHandler = npcHandler, premium = false, cost = 50, destination = Position(32441, 31844, 12) })
travelKeyword:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, reset = true, text = "Oh well." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
