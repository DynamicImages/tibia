-- Zzaion raid (Zao orc invasion)
--
-- SPEC: readiness/TIER2-WAVEB-DECISIONS-2026-10-24.md §1. Mechanics source:
-- angelion-86 data/globalevents/scripts/events/ZzaionRaid.lua, rewritten to
-- modern API. Angelion's script is dead 0.x API (getThingfromPos /
-- doRemoveItem) and carries bugs; nothing below is copied verbatim from it
-- except the wave table, delays, and broadcast messages.
--
-- TRIGGER (decision §1a, AUTHORED wiring, ATTESTED mechanism): NOT angelion's
-- 4-hour onThink globalevent — this fork's GlobalEvent think does not tick
-- reliably (measured 2026-10-23: 4 fires in ~25 min, 0 in a 65 s window).
-- Instead a RevScript GlobalEvent "ZzaionRaidStartup" fires onStartup and
-- arms a self-rescheduling addEvent chain: first run 4 hours after boot
-- (matching angelion's 14400000 interval), each run re-scheduling the next
-- 4 hours after its breach. No onThink anywhere in this event, and no
-- raids.xml registration (a raid entry cannot express the waves, the
-- breach, or the three single spawns).
--
-- GATE RULES (decision §1b, AUTHORED rebuild): checkGates() inspects ALL 15
-- gate tiles, fixing angelion's bug (its loop read gatePosTable[1] fifteen
-- times, never pieces 2-15). A run fires only when all 15 gate items are
-- present; otherwise it prints a skip notice and re-schedules. The gate
-- item is 8569 ("gate") in OUR space — never angelion's 9485, which is
-- "pavement" here. At the breach (30 min) the gates are removed; 4 hours
-- later the script re-creates them, ONLY on tiles where 8569 is currently
-- absent (never duplicating an existing gate, never touching the jungle
-- grass / debris sharing those tiles). A server restart also restores the
-- gates on its own via map reload — that is the real meaning of angelion's
-- "reset the following day" comment, and no second rebuild mechanism is
-- built. Ordering note: rebuild and next-run are both scheduled at
-- breach + 4 h, rebuild registered first so it executes first; if that
-- ordering ever inverts, the next run's checkGates skips cleanly and
-- re-schedules instead of running gateless.
--
-- BREACH TIMING: the 20-minute wave message ("The gates to Zzaion have
-- been breached!") is angelion's flavor text; the actual gate removal
-- happens at 30 minutes together with the three single spawns, exactly as
-- angelion's addEvent(removeGate, 1800000) schedules it.
--
-- FLOOR-SAFE SPAWNING (deviation from angelion, reason: void floors):
-- angelion's last two area boxes span z 7→5 with a random z per spawn,
-- which can place monsters on void floors. This rewrite spawns ONLY on
-- z 7 (the verified open-ground floors) and verifies each spawn position's
-- tile exists before creating the monster, keeping angelion's
-- retry-then-skip pattern (100 attempts for area spawns, 10 for singles).
-- The three single spawns keep angelion's exact positions (their rooms
-- are fixed, not random boxes).
--
-- WAVE VOLUME (flagged, NOT redesigned): angelion spawns the full
-- 400-monster table at EACH of the 5 waves (110 + 80 + 80 + 50 + 35 + 15 +
-- 20 + 10 = 400 per wave, 2000 total). This rewrite keeps that structure
-- verbatim; the "~400 orcs" summary in the decision document understates
-- it. Whether that volume is sane for this server's population is the
-- carried live-tuning follow-up, not a redesign made here.
--
-- Gate rows, all 15 verified holding item 8569 on our map:
-- (33303-33309, 31491, 7) and (33303-33310, 31498, 7).

local GATE_ITEM_ID = 8569
local RUN_INTERVAL = 4 * 60 * 60 * 1000 -- 4 hours, matching angelion's interval
local BREACH_DELAY = 30 * 60 * 1000 -- 30 minutes, angelion's removeGate delay

local gatePositions = {
	Position(33303, 31491, 7),
	Position(33304, 31491, 7),
	Position(33305, 31491, 7),
	Position(33306, 31491, 7),
	Position(33307, 31491, 7),
	Position(33308, 31491, 7),
	Position(33309, 31491, 7),
	Position(33303, 31498, 7),
	Position(33304, 31498, 7),
	Position(33305, 31498, 7),
	Position(33306, 31498, 7),
	Position(33307, 31498, 7),
	Position(33308, 31498, 7),
	Position(33309, 31498, 7),
	Position(33310, 31498, 7),
}

local monsters = {
	{ name = "Orc", amount = 110 },
	{ name = "Orc Spearman", amount = 80 },
	{ name = "Orc Warrior", amount = 80 },
	{ name = "Orc Shaman", amount = 50 },
	{ name = "Orc Leader", amount = 35 },
	{ name = "Orc Berserker", amount = 15 },
	{ name = "Orc Marauder", amount = 20 },
	{ name = "Orc Warlord", amount = 10 },
}

-- Angelion's wave boxes, delays, and messages verbatim, except the last
-- two boxes are pinned to z 7 (see header: floor-safe spawning).
local areaSpawns = {
	{
		topLeft = Position(33277, 31468, 7),
		bottomRight = Position(33334, 31482, 7),
		delay = 1000,
		message = "A massive orc force is gathering at the gates of Zzaion.",
	},
	{
		topLeft = Position(33283, 31476, 7),
		bottomRight = Position(33331, 31489, 7),
		delay = 180000,
		message = "Orc reinforcements have arrived at the gates of Zzaion! The gates are under heavy attack!",
	},
	{
		topLeft = Position(33283, 31476, 7),
		bottomRight = Position(33331, 31489, 7),
		delay = 600000,
		message = "More orc reinforcements have arrived at the gates of Zzaion! The gates are under heavy attack!",
	},
	{
		topLeft = Position(33284, 31503, 7),
		bottomRight = Position(33356, 31614, 7),
		delay = 1200000,
		message = "The gates to Zzaion have been breached! Orcs are invading the city!",
	},
	{
		topLeft = Position(33284, 31503, 7),
		bottomRight = Position(33356, 31614, 7),
		delay = 1800000,
		message = "More orcs have arrived in Zzaion! The city is under attack! Strong lizard leaders have come to defend the city.",
	},
}

-- Angelion's single spawns verbatim (fixed positions, no broadcast).
local singleSpawns = {
	{ pos = Position(33307, 31540, 7), monster = "Cublarc the Plunderer", delay = 1800000 },
	{ pos = Position(33348, 31610, 1), monster = "Zulazza the Corruptor", delay = 1800000 },
	{ pos = Position(33345, 31608, 4), monster = "Chizzoron the Distorter", delay = 1800000 },
}

local function checkGates()
	for _, gatePos in ipairs(gatePositions) do
		local tile = Tile(gatePos)
		if not tile or not tile:getItemById(GATE_ITEM_ID) then
			return false
		end
	end
	return true
end

local function removeGate()
	for _, gatePos in ipairs(gatePositions) do
		local tile = Tile(gatePos)
		local gate = tile and tile:getItemById(GATE_ITEM_ID)
		if gate then
			gate:remove()
		end
	end
	return true
end

local function rebuildGates()
	for _, gatePos in ipairs(gatePositions) do
		local tile = Tile(gatePos)
		if tile and not tile:getItemById(GATE_ITEM_ID) then
			Game.createItem(GATE_ITEM_ID, 1, gatePos)
		end
	end
	return true
end

local function executeAreaSpawn(areaMonsters, area)
	for i = 1, #areaMonsters do
		for _ = 1, areaMonsters[i].amount do
			local spawnedSuccessfully = false
			local attempts = 0
			while attempts < 100 and not spawnedSuccessfully do
				local pos = Position(
					math.random(area.topLeft.x, area.bottomRight.x),
					math.random(area.topLeft.y, area.bottomRight.y),
					7
				)
				if Tile(pos) then
					local monster = Game.createMonster(areaMonsters[i].name, pos)
					if monster and monster:isCreature() then
						spawnedSuccessfully = true
					end
				end
				attempts = attempts + 1
			end
		end
	end

	Game.broadcastMessage(area.message, MESSAGE_EVENT_ADVANCE)
	return true
end

local function executeSingleSpawn(spawn)
	local spawnedSuccessfully = false
	local attempts = 0
	while attempts < 10 and not spawnedSuccessfully do
		local monster = Game.createMonster(spawn.monster, spawn.pos)
		if monster and monster:isCreature() then
			spawnedSuccessfully = true
		end
		attempts = attempts + 1
	end
	return true
end

local function runZzaionRaid()
	if not checkGates() then
		print("[ZzaionRaid] Gates already open! Skipping run.")
		addEvent(runZzaionRaid, RUN_INTERVAL)
		return true
	end

	for _, area in ipairs(areaSpawns) do
		addEvent(executeAreaSpawn, area.delay, monsters, area)
	end

	for _, spawn in ipairs(singleSpawns) do
		addEvent(executeSingleSpawn, spawn.delay, spawn)
	end

	-- Breach at 30 min; rebuild + next run both 4 h after the breach.
	-- Rebuild is registered first so it executes before the next run's
	-- gate check (see header ordering note).
	addEvent(removeGate, BREACH_DELAY)
	addEvent(rebuildGates, BREACH_DELAY + RUN_INTERVAL)
	addEvent(runZzaionRaid, BREACH_DELAY + RUN_INTERVAL)
	return true
end

local zzaionRaidStartup = GlobalEvent("ZzaionRaidStartup")

function zzaionRaidStartup.onStartup()
	addEvent(runZzaionRaid, RUN_INTERVAL)
	return true
end

zzaionRaidStartup:register()
