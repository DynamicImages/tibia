-- STAGED REPLACEMENT for data/npc/crystalserver/services/pig.lua
-- (Kissing a Pig Quest, 8.10, Thais farm south of the Magic Shop,
-- NOT premium, min level 60 for the Banshee Queen mission, rec 70).
-- Served pig answered every "kiss"+"yes" with the same hardcoded
-- line ("Mhm Uhhh. Not bad, not bad at all! ...") and kept no
-- progress: no completion, no reveal, no reward path.
-- This replacement keeps the served greet ("Oink."), farewell
-- ("Bye.") and the opening question, and makes the "yes" answer
-- depend on the completed-mission COUNT (missions completable in
-- any order, no need to revisit the pig between missions):
--   count 0 or 1 -> "Uhhh. Well, that was ... promising. But you
--     are FAR from being the best kisser in the land."
--   count 2 -> "Mhmm. Nice try. You definitely have some experience
--     but you should improve your skill DRASTICALLY."
--   count 3 -> "Mhmmm. Oh my, you have learnt a few tricks indeed.
--     But it takes more to become the best kisser in the world.
--     FAR more."
--   count 4 -> "Mhm Uhhh. Not bad, not bad at all! But you can still
--     improve your skill a LOT." (the served hardcoded line, now at
--     its correct count)
--   count 5 -> "Ahhh. That was really nice. But you STILL lack the
--     refinement of perfection."
--   count 6 -> "Mhm. Ahh. In ... incredible ... but ... I fear
--     there's still something to learn for you."
--   count 7 -> final reveal (4 messages) + PigCompleted=1 +
--     "Passionate Kisser" achievement + hearts effect.
-- COUNT MODEL (inference, labelled): the spoiler's optional pig
-- transcripts are ordered by section (Caramellia, Elvith, Lynda,
-- Zebron, Dwarven Ghost, Toothless Tim, Banshee Queen) and show
-- the start line AGAIN after Caramellia, then one new line per
-- further section. Read cumulatively that gives count 0 = count 1
-- = start line, counts 2-6 = the five intermediate lines, count 7
-- = final reveal -- the only model consistent with "missions in
-- any order" plus distinct lines. If the real pig keys on mission
-- identity rather than count, the lines are still all GT text, only
-- the count->line assignment could differ.
-- Mission flags (Storage.Quest.U8_1.KissingAPig): Caramellia,
-- Elvith, Lynda, Zebron, DwarvenGhost, ToothlessTim; the Banshee
-- Queen mission reuses the served seal-quest flag
-- PlayerStorageKeys.bansheeQuestKiss AND requires level >= 60
-- (transcript: below 60 the queen says the player is "not
-- experienced enough"; the served seal kiss has no level gate, so
-- the gate is applied pig-side, leaving the seal quest untouched).
-- After completion, further "kiss"+"yes" repeats the final reveal
-- (GT text reuse; no second achievement, no second grant).
-- The reward itself (Firlefanz) is NOT granted by the pig: the
-- spoiler sends the player to the farmhouse cellar chest, uid 1350
-- (see firlefanz_chest.lua). The quest lists' "5 Gold Coins" have
-- no transcript line and no map container behind them and are NOT
-- granted (see NOTES.md).
-- SPAWN GAP: no <npc name="Pig"> spawn exists in world-spawn.xml /
-- World-spawn.xml (only monster "Pig" spawns). The quest pig's
-- Thais-farm tile is map work owed; prover proof uses a
-- prover-tree-only temp spawn (see PROOF.md).
-- Storages (see NOTES.md patch): U8_1.KissingAPig.* (41361+).

local internalNpcName = "Pig"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 60,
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

npcHandler:setMessage(MESSAGE_GREET, "Oink.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Bye.")

local function kissCount(player)
	local K = Storage.Quest.U8_1.KissingAPig
	local count = 0
	if player:getStorageValue(K.Caramellia) == 1 then count = count + 1 end
	if player:getStorageValue(K.Elvith) == 1 then count = count + 1 end
	if player:getStorageValue(K.Lynda) == 1 then count = count + 1 end
	if player:getStorageValue(K.Zebron) == 1 then count = count + 1 end
	if player:getStorageValue(K.DwarvenGhost) == 1 then count = count + 1 end
	if player:getStorageValue(K.ToothlessTim) == 1 then count = count + 1 end
	if player:getStorageValue(PlayerStorageKeys.bansheeQuestKiss) == 1 and player:getLevel() >= 60 then
		count = count + 1
	end
	return count
end

local progressLines = {
	"Uhhh. Well, that was ... promising. But you are FAR from being the best kisser in the land.",
	"Uhhh. Well, that was ... promising. But you are FAR from being the best kisser in the land.",
	"Mhmm. Nice try. You definitely have some experience but you should improve your skill DRASTICALLY.",
	"Mhmmm. Oh my, you have learnt a few tricks indeed. But it takes more to become the best kisser in the world. FAR more.",
	"Mhm Uhhh. Not bad, not bad at all! But you can still improve your skill a LOT.",
	"Ahhh. That was really nice. But you STILL lack the refinement of perfection.",
	"Mhm. Ahh. In ... incredible ... but ... I fear there's still something to learn for you.",
}

local finalReveal = {
	"Uhh. Ahh. Mhm. By the gods, you are really and truly the best kisser in the whole land. But ... I'm afraid I have to confess something ...",
	"There is no curse. I'm nothing than an ordinary pig that is able to speak by coincidence and loves to kiss. But your efforts shall not go unrewarded ...",
	"Of course I can't marry you - my mother would turn on her skewer. But I can tell you the hiding-place of some ancient sword ...",
	"Look in the basement of this farm. You should find a chest there containing the mighty Firlefanz.",
}

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "kiss") then
		npcHandler:say("Do you want to try to release me with a kiss?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			local K = Storage.Quest.U8_1.KissingAPig
			if player:getStorageValue(K.PigCompleted) == 1 then
				npcHandler:say(finalReveal, npc, creature)
			else
				local count = kissCount(player)
				if count >= 7 then
					npcHandler:say(finalReveal, npc, creature)
					if CONST_ME_HEARTS then
						npc:getPosition():sendMagicEffect(CONST_ME_HEARTS)
					end
					player:setStorageValue(K.PigCompleted, 1)
					player:addAchievement("Passionate Kisser")
				else
					npcHandler:say(progressLines[count + 1], npc, creature)
				end
			end
			npcHandler:setTopic(playerId, 0)
		end
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
