-- The Paradox Tower: reward-room step-in triggers (aids 50308-50311).
--
-- Ported 2026-10-28 (P0 partials, RE-PORTED from the audit best
-- source) from crystalserver-zimbadev
-- data-global/scripts/quests/the_paradox_tower/movement_last_floor_reward.lua.
-- Mechanism ported, code never copied; fork conventions applied.
-- This file SUPERSEDES the earlier realots-derived draft (aids
-- 50009-50012): the pack audit (pack-quest-coverage-2026-10-28)
-- names zimbadev the best source for Paradox Tower, and zimbadev's
-- trigger aids are 50308-50311, not realots' 50009-50012. Neither
-- aid set exists on the branch map today (full-map scan 2026-10-28:
-- all eight ABSENT), so the change costs nothing and follows the
-- audit.
--
-- What it does: stepping on a reward-room trigger tile sets the
-- per-reward fork storage and plays a fire effect on the matching
-- chest, once (repeat steps are no-ops, per zimbadev).
--   aid 50308 -> phoenix egg, chest (32477, 31900, 1)
--   aid 50309 -> 100 platinum coins, chest (32478, 31900, 1)
--   aid 50310 -> 32 talons, chest (32479, 31900, 1)
--   aid 50311 -> wand of cosmic energy, chest (32480, 31900, 1)
-- Chest positions are IDENTICAL in zimbadev's table
-- (startup/tables/chest.lua [6089-6092]) and on the branch
-- World.otbm (chests 2472, aid 2000, uids 1275-1278, verified by
-- tile read). Chest rewards per zimbadev: egg 3215 / platinum coin
-- 3035 x100 / talon 3034 x32 / wand 3073, each gated on its own
-- Reward storage (no shared gate — see the one-of-four note below).
--
-- Fork adaptations (zimbadev -> this fork):
--   * One MoveEvent per aid. Zimbadev binds all four aids on ONE
--     MoveEvent (loop registration); on THIS fork a single
--     multi-aid registration fired for the first aid only (Batch 1
--     prover lesson), so each aid gets its own MoveEvent.
--   * getActionId()/getUniqueId() only, never item.actionid /
--     item.itemid property access (fork convention).
--   * Storage remap, never imported: zimbadev
--     Storage.Quest.U7_24.TheParadoxTower.Reward.{Egg,Gold,Talon,Wand}
--     -> fork PlayerStorageKeys.paradoxTowerReward{Egg,Gold,Talons,Wand}
--     (600566-600569, data/lib/core/storages.lua:3718-3721).
--   * Effect: zimbadev's CONST_ME_FIREAREA, kept verbatim (the
--     earlier realots draft used EXPLOSIONAREA from realots' literal
--     effect 5; zimbadev is explicit and wins).
--   * Census-uid aliases 15044-15047 retained from the fork's own
--     retired file (paradox_tower_reward.lua, removed 2026-10-23):
--     dormant, harmless (a step-in bind on a chest tile never fires
--     because the tile is unwalkable), and they fire if a mapper
--     ever stamps those uids on walkable trigger tiles.
--
-- Chest contents are served by the generic aid-2000 handler
-- (data/scripts/actions/quests/quests.lua); this file adds ONLY the
-- step-in markers. It does NOT enforce the real-Tibia one-of-four
-- rule: zimbadev's chest entries likewise gate each chest on its
-- OWN storage (no shared gate found), and the generic chests do not
-- check these storages at all. Enforcing one-of-four would require
-- changing quests.lua or replacing the chest handlers and is
-- flagged for the coordinator, not smuggled in here.
--
-- MAP-CONTENT FLAG (not a script issue): zimbadev's egg reward is
-- item 3215, which zimbadev names "phoenix egg"; our chest 1275
-- holds item 3606 (fork items.xml names both 3215 and 3606 plain
-- "egg", so the fork's own data does not distinguish them). Per
-- the best source the chest child should be 3215, not 3606 — a
-- mapper/map-op correction for the coordinator, NOT made here
-- (this lane never edits the branch map).
--
-- This script is dormant until a mapper stamps trigger tiles: the
-- approach row (32477-32480, 31901, 1) holds no items today, so
-- set_aid cannot stamp it — a create_item choice is required (see
-- ../p0-map-ops/paradox/, prover stand-in: red carpet 2576).

local REWARDS = {
	[50308] = { storage = PlayerStorageKeys.paradoxTowerRewardEgg, chest = Position(32477, 31900, 1) },
	[50309] = { storage = PlayerStorageKeys.paradoxTowerRewardGold, chest = Position(32478, 31900, 1) },
	[50310] = { storage = PlayerStorageKeys.paradoxTowerRewardTalons, chest = Position(32479, 31900, 1) },
	[50311] = { storage = PlayerStorageKeys.paradoxTowerRewardWand, chest = Position(32480, 31900, 1) },
	-- Census-uid aliases for the same four rewards (fork history).
	[15044] = { storage = PlayerStorageKeys.paradoxTowerRewardEgg, chest = Position(32477, 31900, 1) },
	[15045] = { storage = PlayerStorageKeys.paradoxTowerRewardGold, chest = Position(32478, 31900, 1) },
	[15046] = { storage = PlayerStorageKeys.paradoxTowerRewardTalons, chest = Position(32479, 31900, 1) },
	[15047] = { storage = PlayerStorageKeys.paradoxTowerRewardWand, chest = Position(32480, 31900, 1) },
}

local function questroomStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local uid, aid = item:getUniqueId(), item:getActionId()
	local key = REWARDS[uid] and uid or aid
	local row = REWARDS[key]
	if not row then
		return true
	end
	-- Zimbadev: if already stepped on, nothing happens.
	if player:getStorageValue(row.storage) == 1 then
		return true
	end
	player:setStorageValue(row.storage, 1)
	row.chest:sendMagicEffect(CONST_ME_FIREAREA)
	return true
end

local questroom50308 = MoveEvent()
function questroom50308.onStepIn(creature, item, position, fromPosition)
	return questroomStepIn(creature, item, position, fromPosition)
end
questroom50308:type("stepin")
questroom50308:aid(50308)
questroom50308:register()

local questroom50309 = MoveEvent()
function questroom50309.onStepIn(creature, item, position, fromPosition)
	return questroomStepIn(creature, item, position, fromPosition)
end
questroom50309:type("stepin")
questroom50309:aid(50309)
questroom50309:register()

local questroom50310 = MoveEvent()
function questroom50310.onStepIn(creature, item, position, fromPosition)
	return questroomStepIn(creature, item, position, fromPosition)
end
questroom50310:type("stepin")
questroom50310:aid(50310)
questroom50310:register()

local questroom50311 = MoveEvent()
function questroom50311.onStepIn(creature, item, position, fromPosition)
	return questroomStepIn(creature, item, position, fromPosition)
end
questroom50311:type("stepin")
questroom50311:aid(50311)
questroom50311:register()

local questroom15044 = MoveEvent()
function questroom15044.onStepIn(creature, item, position, fromPosition)
	return questroomStepIn(creature, item, position, fromPosition)
end
questroom15044:type("stepin")
questroom15044:uid(15044)
questroom15044:register()

local questroom15045 = MoveEvent()
function questroom15045.onStepIn(creature, item, position, fromPosition)
	return questroomStepIn(creature, item, position, fromPosition)
end
questroom15045:type("stepin")
questroom15045:uid(15045)
questroom15045:register()

local questroom15046 = MoveEvent()
function questroom15046.onStepIn(creature, item, position, fromPosition)
	return questroomStepIn(creature, item, position, fromPosition)
end
questroom15046:type("stepin")
questroom15046:uid(15046)
questroom15046:register()

local questroom15047 = MoveEvent()
function questroom15047.onStepIn(creature, item, position, fromPosition)
	return questroomStepIn(creature, item, position, fromPosition)
end
questroom15047:type("stepin")
questroom15047:uid(15047)
questroom15047:register()
