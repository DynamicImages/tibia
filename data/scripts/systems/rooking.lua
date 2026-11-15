-- Rookgaard rooking system
-- TFS 1.8 downgrade / protocol 8.60 (Mateuzkl fork)
-- Login-based XP check: the death penalty is applied and saved before the
-- player logs back in, so checking on login sees the final experience.
-- Do NOT move this check into onPrepareDeath.
--
-- Verified against this datapack (2026-11-07):
--   rookgaardTownId = 6 (Rookgaard, temple (32097,32219,7), from the live map)
--   rookgaardVocationId = 0 ("None" in data/XML/vocations.xml)
--   experienceThreshold = 1500 (level 6 XP boundary)
--   Temple position is read dynamically via Town:getTemplePosition().
--
-- Fork adaptations (bindings verified in src/):
--   CONST_SLOT_FIRST / CONST_SLOT_LAST are NOT registered as Lua globals.
--   Use CONST_SLOT_HEAD (1) .. CONST_SLOT_AMMO (10) instead
--   (creature.h: CONST_SLOT_FIRST = CONST_SLOT_HEAD, LAST = AMMO).
--   player:setSkillLevel / player:setSkillTries do NOT exist in this fork.
--   Skills are reset with player:removeSkillTries(skill, huge), which the
--   C++ clamps at MINIMUM_SKILL_LEVEL (10) with tries 0 (player.cpp).
--   player:setMagicLevel does NOT exist in this fork. Magic level is left
--   alone (readable via getMagicLevel, not settable).
--   Starter equipment is given directly here: there is no first-items
--   system in the Lua scripts to re-trigger (login gives no items; MyAAC
--   creates characters by copying a sample character). Item IDs are the
--   8.6 IDs from THIS fork's items.xml (translated from the realots-7.7
--   firstitems.lua vocation-0 branch; classic 7.4 IDs are WRONG here,
--   e.g. club is 3270 not 2382, torch is 2920 not 2050).
--   Quest storage is PRESERVED (rooking does not wipe quest progress).
--   GM/god characters (group access) are exempt, so a level-1 GM in a
--   mainland town is never rooked.

local config = {
	-- Characters below this XP threshold are rooked (level 6 = 1500 XP).
	experienceThreshold = 1500,
	-- Rookgaard town ID in this world map (verified from the live map).
	rookgaardTownId = 6,
	-- Rookgaard starting vocation ("None").
	rookgaardVocationId = 0,
	message = "You have been sent back to Rookgaard."
}

-- Rookgaard starter set (8.6 IDs from this fork's items.xml).
local starterItems = {
	{ id = 3561, count = 1 }, -- jacket
	{ id = 3270, count = 1, slot = CONST_SLOT_LEFT }, -- club, equipped
	{ id = 2854, count = 1 }, -- backpack
}
local backpackItems = {
	{ id = 2920, count = 1 }, -- torch
	{ id = 3585, count = 2 }, -- red apple
}

local function removeCarriedItems(player)
	for slot = CONST_SLOT_HEAD, CONST_SLOT_AMMO do
		local item = player:getSlotItem(slot)
		if item then
			item:remove()
		end
	end
end

local function resetSkills(player)
	for skill = SKILL_FIST, SKILL_FISHING do
		-- No setSkillLevel/setSkillTries in this fork. Removing a huge
		-- number of tries drops the skill to MINIMUM_SKILL_LEVEL (10)
		-- with 0 tries (player.cpp: removeSkillTries clamps there).
		player:removeSkillTries(skill, 1000000000000)
	end
end

local function giveStarterItems(player)
	for _, entry in ipairs(starterItems) do
		local item
		if entry.slot then
			item = player:addItem(entry.id, entry.count, true, 1, entry.slot)
		else
			item = player:addItem(entry.id, entry.count)
		end
		if not item then
			print("[Rooking] WARNING: could not give starter item " .. entry.id .. " to " .. player:getName())
		end
	end
	local backpack = player:getSlotItem(CONST_SLOT_BACKPACK)
	if backpack then
		for _, entry in ipairs(backpackItems) do
			if not backpack:addItem(entry.id, entry.count) then
				print("[Rooking] WARNING: could not add " .. entry.id .. " to backpack for " .. player:getName())
			end
		end
	else
		print("[Rooking] WARNING: no backpack slot item for " .. player:getName() .. ", starter food/torch skipped")
	end
end

local function rookPlayer(player)
	local rookTown = Town(config.rookgaardTownId)
	if not rookTown then
		print("[Rooking] ERROR: Invalid Rookgaard town ID.")
		return false
	end

	-- Remove carried equipment and containers.
	removeCarriedItems(player)

	-- Reset experience and level.
	local experience = player:getExperience()
	if experience > 0 then
		player:removeExperience(experience)
	end

	-- Reset vocation.
	if not player:setVocation(config.rookgaardVocationId) then
		print("[Rooking] ERROR: Could not reset vocation for " .. player:getName())
		return false
	end

	-- Reset skills (magic level has no setter in this fork: left alone).
	resetSkills(player)

	-- Restore hometown.
	player:setTown(rookTown)

	-- Restore temple position from the actual map definition.
	local temple = rookTown:getTemplePosition()
	if not temple then
		print("[Rooking] ERROR: Rookgaard temple position missing.")
		return false
	end
	player:teleportTo(temple, true)
	player:addHealth(player:getMaxHealth() - player:getHealth())
	player:addMana(player:getMaxMana() - player:getMana())

	-- Give Rookgaard starter equipment (no first-items system to re-run).
	giveStarterItems(player)

	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, config.message)
	player:save()
	print("[Rooking] " .. player:getName() .. " was rooked.")
	return true
end

local rooking = CreatureEvent("Rooking")

function rooking.onLogin(player)
	-- Flag-gated (config.lua rookingSystemEnabled, default true): OFF
	-- means the whole system is off — no check, no rook.
	if not configManager.getBoolean(configKeys.ROOKING_SYSTEM_ENABLED) then
		return true
	end

	-- GMs/gods are never rooked (a level-1 GM in a mainland town stays put).
	local group = player:getGroup()
	if group and group:getAccess() then
		return true
	end

	-- Already in Rookgaard.
	if player:getTown():getId() == config.rookgaardTownId then
		return true
	end

	-- Only check characters below the configured threshold.
	if player:getExperience() >= config.experienceThreshold then
		return true
	end

	rookPlayer(player)
	return true
end

rooking:register()
