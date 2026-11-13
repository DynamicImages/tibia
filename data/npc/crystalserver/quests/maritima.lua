local internalNpcName = "Maritima"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookTypeEx = 5811,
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

	if MsgContains(message, "quara") then
		if player:getStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.Questline) == 41 and player:getStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.QuaraInky) < 1 and player:getStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.QuaraSplasher) < 1 and player:getStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.QuaraSharptooth) < 1 then
			npcHandler:say({
				"The quara in this area are a strange race that seeks for inner perfection rather than physical one. ...",
				"Considering that they are quara, they are rather peaceful as long no one enters their territory. ...",
				"However, recently the quara got mad because their area is flooded with toxic sewage from the city. If you could inform someone about it, they might stop the sewage and the quara could return to their own business.",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.Questline, 42)
			player:setStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.Mission07, 3) -- StorageValue for Questlog "Mission 07: A Fishy Mission"
			player:setStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.QuaraState, 1)
			npcHandler:setTopic(playerId, 0)
		elseif player:getStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.Questline) == 42 and player:getStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.QuaraState) == 2 then
			-- Post-kill branch (authored 2026-10-25, mechanics lane): the
			-- player took Maritima's assignment (Questline 42, QuaraState 1)
			-- and then slew quara leaders, which sets QuaraState 2 on the
			-- first kill. Palimuth's completion needs Questline 42 +
			-- QuaraState 1, so without this branch the quest softlocks:
			-- neither NPC completes it. The gate is deliberately broader
			-- than "all three leaders slain" because ANY single kill sets
			-- QuaraState 2 and softlocks identically, and Palimuth never
			-- checks kill credits. This branch does NOT advance Questline
			-- or Mission07 itself -- it only restores QuaraState to 1 so
			-- Palimuth's own completion (42 + QuaraState 1 -> 43,
			-- Mission07 5, GoodSide +1) can fire, with its bookkeeping
			-- intact. At Questline 42, QuaraState 2 implies
			-- post-assignment kills: the assignment itself overwrites any
			-- earlier QuaraState 2 with 1.
			npcHandler:say({
				"So you slew the quara leaders after all? I told you they are peaceful unless provoked, and that the sewage is what drives them mad -- not their nature. ...",
				"The leaders are dead, but the poison still flows into their waters, and nothing is solved. Take your report to Palimuth -- he must close those pipes, or more quara will rise in their place.",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.QuaraState, 1)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Oh hello, visitor from the dry land.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Use your knowledge wisely, |PLAYERNAME|.")

-- npcType registering the npcConfig table
npcType:register(npcConfig)
