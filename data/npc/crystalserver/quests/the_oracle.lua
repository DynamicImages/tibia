local internalNpcName = "The Oracle"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookTypeEx = 2031,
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

local vocation = {}
local town = {}
local config = {
	-- 2026-10-22 traversal fix: TOWNS_LIST comes from the engine's stock
	-- town table, whose ids do NOT match this map (THAIS resolved to
	-- town 13 = Yalahar; a "thais" choice teleported the player to the
	-- Yalahar temple and set town_id 13). Pin this map's real town ids,
	-- read from World.otbm's town nodes (same ids the classic script in
	-- data/npc/scripts uses): Venore 1, Thais 2, Carlin 4.
	towns = {
		["venore"] = 1,
		["thais"] = 2,
		["carlin"] = 4,
	},
	vocations = {
		["sorcerer"] = {
			text = "A SORCERER! ARE YOU SURE? THIS DECISION IS IRREVERSIBLE!",
			vocationId = VOCATION.ID.SORCERER,
		},
		["druid"] = {
			text = "A DRUID! ARE YOU SURE? THIS DECISION IS IRREVERSIBLE!",
			vocationId = VOCATION.ID.DRUID,
		},
		["paladin"] = {
			text = "A PALADIN! ARE YOU SURE? THIS DECISION IS IRREVERSIBLE!",
			vocationId = VOCATION.ID.PALADIN,
		},
		["knight"] = {
			text = "A KNIGHT! ARE YOU SURE? THIS DECISION IS IRREVERSIBLE!",
			vocationId = VOCATION.ID.KNIGHT,
		},
		["monk"] = {
			text = "A MONK! ARE YOU SURE? THIS DECISION IS IRREVERSIBLE!",
			vocationId = VOCATION.ID.MONK,
		},
	},

	-- Starter kit, ported 2026-10-23 from the classic script
	-- (data/npc/scripts/The Oracle.lua, byte-identical to angelion-86's;
	-- the classic grants it at the citizenship confirmation below and
	-- this variant never did). Item ids are translated from the
	-- classic's server-id space to this engine's client-id space via
	-- angelion-86's items.otb sid->cid table, every entry name-verified
	-- against data/items/items.xml and carrying FLAG_PICKUPABLE in our
	-- items.otb, so Player:addItem lands them:
	--   spellbook 2175->648, wand of vortex 2190->3074,
	--   snakebite rod 2182->3066, magician's robe 8819->7991,
	--   mage hat 8820->7992, studded legs 2468->3362,
	--   leather boots 2643->3552, scarf 2661->3572,
	--   dwarven shield 2525->3425, spear 2389->3277,
	--   ranger's cloak 2660->3571, ranger legs 8923->8095,
	--   legion helmet 2480->3374, steel axe 8601->7773,
	--   brass armor 2465->3359, brass helmet 2460->3354,
	--   brass legs 2478->3372, backpack 1988->2854,
	--   jagged sword 8602->7774, daramanian mace 2439->3327,
	--   rope 2120->3003, shovel 2554->3457, bow 2456->3350,
	--   arrow 2544->3447, health potion 7618->266, mana potion 7620->268.
	-- [1] = equipment (granted directly), [2] = backpack contents.
	-- The classic has no monk entry (a fork-only vocation), so monk
	-- grants no kit -- nothing invented.
	starterKits = {
		["sorcerer"] = {
			--equipment spellbook, wand of vortex, magician's robe, mage hat, studded legs, leather boots, scarf
			{{648, 1}, {3074, 1}, {7991, 1}, {7992, 1}, {3362, 1}, {3552, 1}, {3572, 1}},
			--container rope, shovel, mana potion
			{{3003, 1}, {3457, 1}, {268, 1}}
		},

		["druid"] = {
			--equipment spellbook, snakebite rod, magician's robe, mage hat, studded legs, leather boots, scarf
			{{648, 1}, {3066, 1}, {7991, 1}, {7992, 1}, {3362, 1}, {3552, 1}, {3572, 1}},
			--container rope, shovel, mana potion
			{{3003, 1}, {3457, 1}, {268, 1}}
		},

		["paladin"] = {
			--equipment dwarven shield, 5 spear, ranger's cloak, ranger legs, leather boots, scarf, legion helmet
			{{3425, 1}, {3277, 5}, {3571, 1}, {8095, 1}, {3552, 1}, {3572, 1}, {3374, 1}},
			--container rope, shovel, health potion, bow, 50 arrow
			{{3003, 1}, {3457, 1}, {266, 1}, {3350, 1}, {3447, 50}}
		},

		["knight"] = {
			--equipment dwarven shield, steel axe, brass armor, brass helmet, brass legs, leather boots, scarf
			{{3425, 1}, {7773, 1}, {3359, 1}, {3354, 1}, {3372, 1}, {3552, 1}, {3572, 1}},
			--container jagged sword, daramanian mace, rope, shovel, health potion
			{{7774, 1}, {3327, 1}, {3003, 1}, {3457, 1}, {266, 1}}
		}
	},
}

local function greetCallback(npc, creature)
	local playerId = creature:getId()
	local player = Player(creature)
	local level = player:getLevel()
	-- 2026-10-22 traversal fix: configKeys.MIN_LEVEL_LEAVE_ROOK /
	-- MAX_LEVEL_LEAVE_ROOK do not exist in this engine (no such keys in
	-- config.lua, configmanager, or src); the lookups returned a garbage
	-- minimum that made the Oracle refuse EVERY player as "CHILD!".
	-- Canonical Rookgaard bounds, matching the classic script in
	-- data/npc/scripts and this file's own "LEVEL 9 OR LOWER" text.
	local minLevelLeaveRook = 8
	local maxLevelLeaveRook = 10

	if level < minLevelLeaveRook then
		npcHandler:say("CHILD! COME BACK WHEN YOU HAVE GROWN UP!", npc, creature)
		npcHandler:resetNpc(creature)
		return false
	elseif level > maxLevelLeaveRook then
		npcHandler:say(player:getName() .. ", I CAN'T LET YOU LEAVE - YOU ARE TOO STRONG ALREADY! \z
		YOU CAN ONLY LEAVE WITH LEVEL " .. (maxLevelLeaveRook - 1) .. " OR LOWER.", npc, creature)
		npcHandler:resetNpc(creature)
		return false
	elseif player:getVocation():getId() > VOCATION.ID.NONE then
		npcHandler:say("YOU ALREADY HAVE A VOCATION!", npc, creature)
		npcHandler:resetNpc(creature)
		return false
	else
		npcHandler:setMessage(MESSAGE_GREET, player:getName() .. ", ARE YOU PREPARED TO FACE YOUR DESTINY?")
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if npcHandler:getTopic(playerId) == 0 then
		if MsgContains(message, "yes") then
			npcHandler:say("IN WHICH TOWN DO YOU WANT TO LIVE: {CARLIN}, {THAIS}, OR {VENORE}?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif npcHandler:getTopic(playerId) == 1 then
		local cityTable = config.towns[message:lower()]
		if cityTable then
			town[playerId] = cityTable
			npcHandler:say("IN " .. string.upper(message) .. "! AND WHAT PROFESSION HAVE YOU CHOSEN: \z
			{KNIGHT}, {PALADIN}, {SORCERER}, {DRUID} OR {MONK}?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		else
			npcHandler:say("IN WHICH TOWN DO YOU WANT TO LIVE: {CARLIN}, {THAIS}, OR {VENORE}?", npc, creature)
		end
	elseif npcHandler:getTopic(playerId) == 2 then
		local vocationTable = config.vocations[message:lower()]
		if vocationTable then
			npcHandler:say(vocationTable.text, npc, creature)
			npcHandler:setTopic(playerId, 3)
			vocation[playerId] = vocationTable.vocationId
		else
			npcHandler:say("{KNIGHT}, {PALADIN}, {SORCERER}, {DRUID}, OR {MONK}?", npc, creature)
		end
	elseif npcHandler:getTopic(playerId) == 3 then
		if MsgContains(message, "yes") then
			npcHandler:say("SO BE IT!", npc, creature)
			-- Capture the chosen vocation BEFORE the teleport: this
			-- handler's FocusModule releases the interaction the moment
			-- the teleport moves the player out of range, and
			-- onReleaseFocus clears vocation[playerId] -- reading it
			-- after teleportTo returns nil (proven in the rig,
			-- 2026-10-23). The classic script reads its own state after
			-- the teleport safely because the classic npc system does
			-- not clear talk state mid-callback.
			local chosenVocation = vocation[playerId]
			player:setVocation(Vocation(chosenVocation))
			player:setTown(Town(town[playerId]))
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
			player:teleportTo(Town(town[playerId]):getTemplePosition())
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
			-- Starter kit grant: same position in the flow and same
			-- shape as the classic script -- message first, then the
			-- equipment, then a backpack filled with the container
			-- items. Runs only on this confirmation, so it can fire
			-- exactly once: afterwards the greet gate refuses the
			-- player with "YOU ALREADY HAVE A VOCATION!".
			local targetVocation = config.starterKits[Vocation(chosenVocation):getName():lower()]
			if targetVocation then
				player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have received a backpack with starting items for reaching the mainlands.")
				-- The backpack is granted BEFORE the equipment: this
				-- engine capacity-gates every add (Player::queryAdd /
				-- hasCapacity), and with the modern FirstItems login
				-- kit stacked (493.7 oz total vs cap 470) something
				-- must overflow -- in this order the overflow is a
				-- single equipment piece, floor-dropped at the
				-- temple (recoverable), instead of the whole filled
				-- backpack. When everything fits -- the normal case
				-- -- the order is unobservable and the end state is
				-- exactly the classic's.
				--
				-- Container delivery on the current engine build
				-- (rig-proven 2026-10-23, three failed idioms):
				-- a plain WHEREVER add routes through the build's
				-- quick-loot collect path, which clones and
				-- scrambles containers (two backpacks in random
				-- slots, contents split/lost); a fill-first
				-- addItemEx hits the same path; and filling through
				-- the handle RETURNED by any add silently loses the
				-- contents (the saved instance is a different one).
				-- What works: place the shell with an explicit slot
				-- add, then fetch the LIVE container back with
				-- getSlotItem and fill that handle.
				-- If the backpack slot is already taken (the
				-- FirstItems login backpack), the contents go into
				-- that backpack and the extra backpack is granted
				-- as a plain item -- the player still receives
				-- every classic item.
				local hadBackpack = player:getSlotItem(CONST_SLOT_BACKPACK) ~= nil
				if not hadBackpack then
					player:addItem(2854, 1, true, 1, CONST_SLOT_BACKPACK)
				end
				local fillTarget = player:getSlotItem(CONST_SLOT_BACKPACK)
				if fillTarget then
					for i = 1, #targetVocation[2] do
						fillTarget:addItem(targetVocation[2][i][1], targetVocation[2][i][2])
					end
				end
				if hadBackpack then
					player:addItem(2854)
				end
				for i = 1, #targetVocation[1] do
					player:addItem(targetVocation[1][i][1], targetVocation[1][i][2])
				end
			end
		else
			npcHandler:say("THEN WHAT? {KNIGHT}, {PALADIN}, {SORCERER}, {DRUID} OR {MONK}?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	end
	return true
end

local function onAddFocus(npc, player)
	local playerId = player:getId()
	town[playerId] = 0
	vocation[playerId] = 0
end

local function onReleaseFocus(npc, player)
	local playerId = player:getId()
	town[playerId] = nil
	vocation[playerId] = nil
end

npcHandler:setCallback(CALLBACK_SET_INTERACTION, onAddFocus)
npcHandler:setCallback(CALLBACK_REMOVE_INTERACTION, onReleaseFocus)
npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_FAREWELL, "COME BACK WHEN YOU ARE PREPARED TO FACE YOUR DESTINY!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "COME BACK WHEN YOU ARE PREPARED TO FACE YOUR DESTINY!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
