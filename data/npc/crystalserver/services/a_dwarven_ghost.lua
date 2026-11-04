local internalNpcName = "A Dwarven Ghost"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 69,
	lookHead = 28,
	lookBody = 85,
	lookLegs = 104,
	lookFeet = 66,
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

-- STAGED REPLACEMENT for data/npc/crystalserver/services/a_dwarven_ghost.lua
-- (Kissing a Pig Quest, mission "Favour for Dwarven Ghost", 8.10).
-- Served ghost had greet/farewell only, no dialogue at all.
-- Added here (diff = this header + the kiss/favour/beard
-- callback, nothing else): "kiss" -> the two transcript messages
-- (secrets died with me ... / ... one favour for one favour);
-- "favour" (British spelling ONLY -- the transcript notes
-- "favor" does not trigger) -> the three transcript messages
-- (drawer, false beard, light the coal basin and burn it);
-- "beard" -> if BeardBurnt == 1: transcript completion lines
-- ("Indeed, you have served me well. ..." + "Ahhh, it's done. ...")
-- + DwarvenGhost flag = 1; if BeardBurnt == 0: the favour
-- instructions again as a reminder (GT text reuse -- the player
-- has not burnt the beard yet).
-- HELD: the burn itself. No fake dwarven beard (item 170) exists
-- in ANY container in the Kazordoon region in our map (wide OTBM
-- scan x32400-32700, y31800-32050: zero hits), so the ghost's
-- room chest + the coal basin to burn it in are unplaced map work
-- (Kazordoon Quarters west of the Upper Barracks per the spoiler;
-- the ghost's room is 4 floors below Budrik, 5th floor, south of
-- the rope hole). Until the burn script exists, BeardBurnt can
-- never become 1 in-game, so this mission is completable only via
-- storage in the prover -- the dialogue is staged and provable,
-- the burn mechanic is held (see NOTES.md). Firebug item 5467
-- and coal basin ids (171, 2110-2115, 3510-3514) exist in data.
-- SPAWN GAP: no <npc name="A Dwarven Ghost"> spawn exists in
-- world-spawn.xml / World-spawn.xml. Prover proof uses a
-- prover-tree-only temp spawn (see PROOF.md).
-- Storages (see NOTES.md patch): U8_1.KissingAPig.DwarvenGhost
-- (41365), BeardBurnt (41373).

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local K = Storage.Quest.U8_1.KissingAPig
	if MsgContains(message, "kiss") then
		npcHandler:say({
			"My secrets about kissing have died with me. I alone know them, so they are well kept ... But ... thinking about it ...",
			"Not all of my secrets are really well kept. There is one thing you could do for me, mortal. One favour by you to gain a favour of me.",
		}, npc, creature)
	elseif MsgContains(message, "favour") then
		npcHandler:say({
			"I don't want the legend about myself to be ruined. Therefore, I need you to do something for me. Go to my quarters in Kazordoon ...",
			"In my drawer you will find ... a false beard ... don't ask any questions mortal! Light the coal basin in my chambers and burn the damned beard in it ...",
			"If you are done, forget that you have ever entered my quarters. Come here and I will tell you what you want to know!",
		}, npc, creature)
	elseif MsgContains(message, "beard") then
		if player:getStorageValue(K.BeardBurnt) == 1 then
			npcHandler:say({
				"Indeed, you have served me well. Now my legend is preserved once and for all. I will grant you the knowledge that you are seeking. Hereby, I pass a portion ofmy knowledge to your mind ...",
				"Ahhh, it's done. Now you know as much about kissing as I did during my lifetime.",
			}, npc, creature)
			player:setStorageValue(K.DwarvenGhost, 1)
		else
			npcHandler:say({
				"I don't want the legend about myself to be ruined. Therefore, I need you to do something for me. Go to my quarters in Kazordoon ...",
				"In my drawer you will find ... a false beard ... don't ask any questions mortal! Light the coal basin in my chambers and burn the damned beard in it ...",
				"If you are done, forget that you have ever entered my quarters. Come here and I will tell you what you want to know!",
			}, npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Do not disturb the dead for nothing, mortal.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Death will find you, too.")

-- npcType registering the npcConfig table
npcType:register(npcConfig)
