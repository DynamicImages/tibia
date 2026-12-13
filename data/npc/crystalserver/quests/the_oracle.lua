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
-- Isle-of-Destiny flag mode, read ONCE per greet (see greetCallback):
-- true only when the flag read exactly 1 at greet time. Any other value
-- (including -1 unset) leaves this false and the classic topic machine
-- below runs byte-identically to before this program.
local iodEnabled = {}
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

-- Cheat-hardening 2026-12-13: greet-time checks are not commit-time
-- checks. Level/vocation can change mid-conversation (XP gain, another
-- vocation grant), so both commit paths revalidate before teleporting.
local function oracleCommitAllowed(player)
	local level = player:getLevel()
	return level >= 8 and level <= 10
		and player:getVocation():getId() <= VOCATION.ID.NONE
end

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
		-- Isle-of-Destiny flag read, greet time only (config-flags spec):
		-- the flag changes nothing for a player already mid-conversation;
		-- it affects the next greet. Source is config.lua
		-- (isleOfDestinyEnabled), not the old storage key 30062.
		iodEnabled[playerId] = configManager.getBoolean(configKeys.ISLE_OF_DESTINY_ENABLED)
	end
	return true
end

-- Isle-of-Destiny topic machine (flag ON only, spec §4 Step 1). The town
-- question and the vocation question are both SKIPPED, not replaced:
-- greet -> yes -> one-way warning -> yes -> "SO BE IT!" + town 20 +
-- teleport to the town-20 temple position (never a hardcoded coordinate).
-- No vocation set here, no starter kit: the trainer cellars replace the
-- kit (spec §2.4), and the trainer grant itself is HELD (spec §6).
local function creatureSayIodCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if npcHandler:getTopic(playerId) == 0 then
		if MsgContains(message, "yes") then
			npcHandler:say("I WILL BRING YOU TO THE ISLAND OF DESTINY AND YOU WILL BE UNABLE TO RETURN HERE! ARE YOU SURE?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "yes") then
			if not oracleCommitAllowed(player) then
				npcHandler:say("YOU ARE NOT READY TO FACE YOUR DESTINY!", npc, creature)
				npcHandler:resetNpc(creature)
				return true
			end
			npcHandler:say("SO BE IT!", npc, creature)
			-- Town 20 at arrival (spec §4 Step 1, a spec decision, not
			-- a transcript fact): death on IoD must respawn at the
			-- IoD temple, not the old Rookgaard town, or the player
			-- strands (Oracle refuses the vocated, Kurt unreachable).
			player:setTown(Town(20))
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
			player:teleportTo(Town(20):getTemplePosition())
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		else
			-- Spec §4 Step 1 leaves this branch to the implement
			-- worker: farewell idiom chosen. Interaction ends, no
			-- state changed, no town set, no teleport.
			npcHandler:say("COME BACK WHEN YOU ARE PREPARED TO FACE YOUR DESTINY!", npc, creature)
			npcHandler:resetNpc(creature)
		end
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	-- Flag-ON dispatch (spec §3.4): the classic machine below is
	-- untouched; ON players never reach it, OFF players never reach
	-- the IoD machine above.
	if iodEnabled[playerId] then
		return creatureSayIodCallback(npc, creature, type, message)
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
			if not oracleCommitAllowed(player) then
				npcHandler:say("YOU ARE NOT READY TO FACE YOUR DESTINY!", npc, creature)
				npcHandler:resetNpc(creature)
				return true
			end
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
				for i = 1, #targetVocation[1] do
					player:addItem(targetVocation[1][i][1], targetVocation[1][i][2])
				end
				-- Classic delivery: backpack granted, then filled
				-- through the returned handle. Effect-proven
				-- complete (all four vocations, nested contents,
				-- DB-asserted) on the engine build serving until
				-- 2026-10-23 20:59.
				-- ENGINE REGRESSION on the parallel lane's rebuilt
				-- engine (from 2026-10-23 20:59): script item
				-- grants degrade -- container fills persist nothing
				-- through any idiom (classic, lib fill-first
				-- addItemEx, slot-add + returned handle, slot-add +
				-- getSlotItem handle), WHEREVER container adds are
				-- cloned/scrambled by the quick-loot collect path,
				-- and even loose grant sequences lose their tail
				-- items (knight: 9 of 13 rows). Five delivery
				-- variants were rig-tested against the rebuilt
				-- engine (commits d764871..1d40dcb, all reverted to
				-- this classic form); none is complete on it. This
				-- classic form is the correct script -- it delivers
				-- the full kit again the moment the engine grant
				-- path is fixed. Full record:
				-- readiness/STARTER-KIT.md.
				local backpack = player:addItem(2854)
				if backpack then
					for i = 1, #targetVocation[2] do
						backpack:addItem(targetVocation[2][i][1], targetVocation[2][i][2])
					end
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
	iodEnabled[playerId] = nil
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
