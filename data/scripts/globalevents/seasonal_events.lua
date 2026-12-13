-- Seasonal events scheduler (2026-12-13, events build lane).
-- Grounding: catalog dates/mechanics + angelion seasonalEvents.lua
-- (single-family candidate for positions/amounts, flagged) + era witness
-- raids (otservme/s3kk hare+pumpkin positions). Amounts scaled for live
-- (zzaion precedent): dryad 100->20/wave, jester 300->60.
-- Date override for prover: global storage 600700 = YYYYMMDD (0 = real date).
-- Once-per-day stamps: global storage 600701..600705 = YYYYMMDD last fired.
-- NPC spawns are presence-checked hourly, not once-per-day, so a restart
-- inside the window re-spawns Hoaxette / Jean Pierre.

local OVERRIDE_KEY = 600700
local STAMP = { halloween = 600701, dryad = 600702, jester = 600703 }

local function today()
	local override = Game.getStorageValue(OVERRIDE_KEY)
	if override and override > 20000101 then
		return math.floor(override / 10000),
			math.floor(override / 100) % 100, override % 100, override
	end
	local t = os.date("*t")
	return t.year, t.month, t.day, t.year * 10000 + t.month * 100 + t.day
end

local function oncePerDay(key, stamp)
	if Game.getStorageValue(key) == stamp then
		return false
	end
	Game.setStorageValue(key, stamp)
	return true
end

local function areaSpawn(name, amount, topLeft, bottomRight)
	local spawned = 0
	for _ = 1, amount do
		for _ = 1, 50 do
			local pos = Position(
				math.random(topLeft.x, bottomRight.x),
				math.random(topLeft.y, bottomRight.y), topLeft.z)
			if Tile(pos) and Game.createMonster(name, pos) then
				spawned = spawned + 1
				break
			end
		end
	end
	return spawned
end

local function npcPresent(name, pos)
	for _, creature in ipairs(Game.getSpectators(pos, false, false, 7, 7, 7, 7)) do
		if creature:isNpc() and creature:getName() == name then
			return true
		end
	end
	return false
end

local function ensureNpc(name, pos)
	if not npcPresent(name, pos) then
		Game.createNpc(name, pos)
	end
end

-- Dryad areas: angelion DryadRaidConfig (candidate). Catalog adds
-- Cormaya gardens; no witness box found, held.
local dryadAreas = {
	{ message = "Dryads have returned to protect the forest north of Edron.",
		topLeft = Position(33156, 31683, 7), bottomRight = Position(33208, 31726, 7) },
	{ message = "Dryads have returned to protect the jungle of Tiquanda.",
		topLeft = Position(32733, 32691, 7), bottomRight = Position(32792, 32752, 7) },
	{ message = "Dryads have returned to protect the northern forests near Ab'Dendriel.",
		topLeft = Position(32418, 31693, 7), bottomRight = Position(32469, 31742, 7) },
}

-- Jester city areas: angelion CityRaidAreas subset (candidate).
local jesterAreas = {
	{ city = "Thais", topLeft = Position(32325, 32184, 7), bottomRight = Position(32432, 32270, 7) },
	{ city = "Carlin", topLeft = Position(32307, 31764, 7), bottomRight = Position(32377, 31818, 7) },
	{ city = "Venore", topLeft = Position(32889, 32031, 6), bottomRight = Position(32997, 32109, 6) },
}

local function checkSeasonal()
	local _, month, day, stamp = today()

	-- Halloween Oct 31: pumpkin raid (serving raid xml, witness pos
	-- 33170,32433,7) + hare (angelion: south of Dwarven Bridge +
	-- Rookgaard center; otservme Thais pos differs, candidate).
	if month == 10 and day == 31 and oncePerDay(STAMP.halloween, stamp) then
		Game.startRaid("Mutated Pumpkin")
		Game.broadcastMessage("Beware, beware the halloween hare.", MESSAGE_EVENT_ADVANCE)
		Game.createMonster("The Halloween Hare", Position(32615, 31983, 7))
		Game.createMonster("The Halloween Hare", Position(32097, 32202, 7))
	end

	-- Dryad invasion: June, one area/day, 5 waves 15 min apart.
	if month == 6 and oncePerDay(STAMP.dryad, stamp) then
		local area = dryadAreas[(day % #dryadAreas) + 1]
		for wave = 0, 4 do
			addEvent(function()
				if wave == 0 then
					Game.broadcastMessage(area.message, MESSAGE_EVENT_ADVANCE)
				end
				areaSpawn("Dryad", 20, area.topLeft, area.bottomRight)
			end, wave * 15 * 60 * 1000)
		end
	end

	-- April Fools: Hoaxette Apr 1-30 (dialogue: whole month),
	-- undead jester raid Apr 1-15, one city/day.
	if month == 4 and day <= 30 then
		ensureNpc("Hoaxette", Position(32369, 32214, 7))
	end
	if month == 4 and day <= 15 and oncePerDay(STAMP.jester, stamp) then
		local area = jesterAreas[(day % #jesterAreas) + 1]
		Game.broadcastMessage("Oh no! " .. area.city ..
			" beware! All bad entertainers are returning from their graves to haunt their audience once again!",
			MESSAGE_EVENT_ADVANCE)
		areaSpawn("Undead Jester", 60, area.topLeft, area.bottomRight)
	end

	-- Hot Cuisine: Jean Pierre only in August (serving spawn pos kept;
	-- permanent world-spawn entry removed with this gate).
	if month == 8 then
		ensureNpc("Jean Pierre", Position(33066, 32530, 6))
	end

	addEvent(checkSeasonal, 60 * 60 * 1000)
	return true
end

local seasonalEvents = GlobalEvent("SeasonalEvents")

function seasonalEvents.onStartup()
	addEvent(checkSeasonal, 5000)
	return true
end

seasonalEvents:register()
