local internalNpcName = "The Gate Keeper"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 551,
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

-- The Gatekeeper's destiny tree, ported from the legacy (Jiddo 7.7) script.
-- Town ids are THIS map's ids, read from the town nodes of
-- data/world/World.otbm (the legacy script's ids belong to the legacy map:
-- Ab'Dendriel 1->5, Kazordoon 2->3, Ankrahmun 6->9, Port Hope 8 kept,
-- Darashia 7->10). The destination is the town's temple position, the
-- the_oracle.lua idiom; every legacy destination coincides with that
-- temple (Port Hope's legacy landing is one tile east of it).
local LEVEL = 8

local function greetCallback(npc, creature)
	local player = Player(creature)
	if player:getLevel() < LEVEL then
		npcHandler:say("CHILD! COME BACK WHEN YOU HAVE GROWN UP!", npc, creature)
		npcHandler:resetNpc(creature)
		return false
	end
	return true
end

local function oracle(cid, message, keywords, parameters, node)
	local player = Player(cid)
	if not player then
		return false
	end

	local cityNode = node:getParent():getParent()
	local vocNode = node:getParent()
	local townid = cityNode:getParameters().townid
	local voc = vocNode:getParameters().voc

	if townid ~= nil and voc ~= nil then
		if player:getLevel() < parameters.level then
			npcHandler:say("CHILD! COME BACK WHEN YOU HAVE GROWN UP!", cid)
		else
			npcHandler:say("SO BE IT!", cid)
			player:setVocation(Vocation(voc))
			player:setTown(Town(townid))
			player:teleportTo(Town(townid):getTemplePosition())
			player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
		end
	end
	npcHandler:resetNpc(cid)
	return true
end

-- Pre-create the shared yes/no confirmation nodes.
local yesNode = KeywordNode:new({ "yes" }, oracle, { level = LEVEL })
local noNode = KeywordNode:new({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, moveup = 1, text = "AND WHAT PROFESSION HAVE YOU CHOSEN: {KNIGHT}, {PALADIN}, {SORCERER}, OR {DRUID}?" })

local function addVocationChildren(townNode)
	local vocNode = townNode:addChildKeyword({ "sorcerer" }, StdModule.say, { npcHandler = npcHandler, voc = VOCATION.ID.SORCERER, onlyFocus = true, text = "A {SORCERER}! ARE YOU SURE? THIS DECISION IS IRREVERSIBLE!" })
	vocNode:addChildKeywordNode(yesNode)
	vocNode:addChildKeywordNode(noNode)
	vocNode = townNode:addChildKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, voc = VOCATION.ID.DRUID, onlyFocus = true, text = "A {DRUID}! ARE YOU SURE? THIS DECISION IS IRREVERSIBLE!" })
	vocNode:addChildKeywordNode(yesNode)
	vocNode:addChildKeywordNode(noNode)
	vocNode = townNode:addChildKeyword({ "paladin" }, StdModule.say, { npcHandler = npcHandler, voc = VOCATION.ID.PALADIN, onlyFocus = true, text = "A {PALADIN}! ARE YOU SURE? THIS DECISION IS IRREVERSIBLE!" })
	vocNode:addChildKeywordNode(yesNode)
	vocNode:addChildKeywordNode(noNode)
	vocNode = townNode:addChildKeyword({ "knight" }, StdModule.say, { npcHandler = npcHandler, voc = VOCATION.ID.KNIGHT, onlyFocus = true, text = "A {KNIGHT}! ARE YOU SURE? THIS DECISION IS IRREVERSIBLE!" })
	vocNode:addChildKeywordNode(yesNode)
	vocNode:addChildKeywordNode(noNode)
end

local node1 = keywordHandler:addKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "IN WHICH TOWN DO YOU WANT TO LIVE: AB'DENDRIEL, {KAZORDOON}, {ANKRAHMUN}, {PORT} {HOPE} OR {DARASHIA}?" })
local node2 = node1:addChildKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, townid = 5, text = "IN AB'DENDRIEL! AND WHAT PROFESSION HAVE YOU CHOSEN: {KNIGHT}, {PALADIN}, {SORCERER}, OR {DRUID}?" })
addVocationChildren(node2)
node2 = node1:addChildKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, townid = 3, text = "IN {KAZORDOON}! AND WHAT PROFESSION HAVE YOU CHOSEN: {KNIGHT}, {PALADIN}, {SORCERER}, OR {DRUID}?" })
addVocationChildren(node2)
node2 = node1:addChildKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, townid = 9, text = "IN {ANKRAHMUN}! AND WHAT PROFESSION HAVE YOU CHOSEN: {KNIGHT}, {PALADIN}, {SORCERER}, OR {DRUID}?" })
addVocationChildren(node2)
node2 = node1:addChildKeyword({ "port" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, townid = 8, text = "IN {PORT} {HOPE}! AND WHAT PROFESSION HAVE YOU CHOSEN: {KNIGHT}, {PALADIN}, {SORCERER}, OR {DRUID}?" })
addVocationChildren(node2)
node2 = node1:addChildKeyword({ "hope" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, townid = 8, text = "IN {PORT} {HOPE}! AND WHAT PROFESSION HAVE YOU CHOSEN: {KNIGHT}, {PALADIN}, {SORCERER}, OR {DRUID}?" })
addVocationChildren(node2)
node2 = node1:addChildKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, townid = 10, text = "IN {DARASHIA}! AND WHAT PROFESSION HAVE YOU CHOSEN: {KNIGHT}, {PALADIN}, {SORCERER}, OR {DRUID}?" })
addVocationChildren(node2)

keywordHandler:addKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "COME BACK WHEN YOU ARE PREPARED TO FACE YOUR DESTINY!" })

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
