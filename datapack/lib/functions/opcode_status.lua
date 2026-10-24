--[[
	Opcode status sync -- server side of extended opcodes 137 (Task
	Tracker) and 138 (Blessings status), the companion server handlers
	for the client mods game_taskTracker / game_blessings (monorepo
	PR #8). The contracts live in the client module headers
	(mods/game_taskTracker/tasktracker.lua, mods/game_blessings/
	blessings.lua) and this file implements them exactly:

	137: C2S JSON { action = "get" } -> S2C JSON full state, every time:
		{ points = <number>,
		  current = { name = <string>, kills = <number>,
		              target = <number> },   -- key omitted when no task
		  completed = <number> }
		Pushed on login, on any state change, and in reply to "get".
		State derives from the live Paw & Fur system only
		(data/lib/functions/killing_in_the_name_of.lua): points via
		Player:getPawAndFurPoints(), started tasks via
		Player:getStartedTasks(), kill counts at
		MonsterKillCount.KillCount (42179) + taskId, lifetime
		completions as the sum of REPEATSTORAGE_BASE + taskId.
		The game allows up to tasksByPlayer (3) concurrent tasks while
		the contract carries a single "current": the first started
		task in the game's own order (ascending task id) is reported.

	138: C2S JSON { action = "get" } -> S2C JSON full state, every time:
		{ slots = { { slot = 1..8, name = <string>, owned = <bool> },
		            ... all 8, in display order } }
		Pushed on login, on any blessing-set change, and in reply to
		"get". Ownership via Player:hasBlessing(slot); numbering and
		names are the canonical slot map (engine ground truth,
		tranche-7 audit): 1 Twist of Fate, 2 Wisdom of Solitude,
		3 Spark of the Phoenix, 4 Fire of the Suns, 5 Spiritual
		Shielding, 6 Embrace of Tibia, 7 Heart of the Mountain,
		8 Blood of the Mountain.

	Change pushes: a per-player addEvent loop started at login
	(OpcodeStatus.startSyncLoop, 1s cadence) rebuilds both payloads
	and sends only on a diff against the last payload sent -- so
	every contract trigger (task accepted, kill increment,
	completion, points change, blessing gained or lost incl. on
	death) is covered within a second without hooking any mutation
	site. (A GlobalEvent think was tried first and does not tick
	anywhere near its nominal interval in this fork, so it cannot
	carry the change pushes.) Login pushes and "get" replies are
	forced (diff bypassed) and re-seed the diff cache.
]]

local OPCODE_TASK_TRACKER = 137
local OPCODE_BLESSINGS = 138

local KILL_COUNT_BASE = Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.KillCount

local BLESSING_NAMES = {
	[1] = "Twist of Fate",
	[2] = "Wisdom of Solitude",
	[3] = "Spark of the Phoenix",
	[4] = "Fire of the Suns",
	[5] = "Spiritual Shielding",
	[6] = "Embrace of Tibia",
	[7] = "Heart of the Mountain",
	[8] = "Blood of the Mountain",
}

local function buildTaskTrackerState(player)
	local state = { points = player:getPawAndFurPoints() }

	local started = player:getStartedTasks()
	if #started > 0 then
		local taskId = started[1]
		local task = tasks.GrizzlyAdams[taskId]
		if task then
			state.current = {
				name = task.raceName,
				kills = math.max(0, player:getStorageValue(KILL_COUNT_BASE + taskId)),
				target = task.killsRequired,
			}
		end
	end

	local completed = 0
	for taskId in pairs(tasks.GrizzlyAdams) do
		completed = completed + math.max(0, player:getStorageValue(REPEATSTORAGE_BASE + taskId))
	end
	state.completed = completed

	return state
end

local function buildBlessingsState(player)
	local slots = {}
	for slot = 1, 8 do
		slots[#slots + 1] = {
			slot = slot,
			name = BLESSING_NAMES[slot],
			owned = player:hasBlessing(slot) and true or false,
		}
	end
	return { slots = slots }
end

OpcodeStatus = {
	-- [guid] = { [opcode] = last JSON payload sent }
	lastPayload = {},
	-- [guid] = sync loop generation (a relog supersedes older loops)
	loopGeneration = {},
}

local function push(player, opcode, payload, force, seedCache)
	local guid = player:getGuid()
	local cache = OpcodeStatus.lastPayload[guid]
	if not cache then
		cache = {}
		OpcodeStatus.lastPayload[guid] = cache
	end
	if force or cache[opcode] ~= payload then
		if player:sendExtendedOpcode(opcode, payload) and seedCache ~= false then
			cache[opcode] = payload
		end
	end
end

-- Login pushes pass seedCache = false: the login-moment packet can be
-- lost in the client's login burst (feature handshake / window
-- recreation), so the diff cache is left unseeded and the 1s sync
-- loop re-sends the same state once the client has settled. "get"
-- replies and change pushes seed the cache normally.
function OpcodeStatus.pushTaskTracker(player, force, seedCache)
	push(player, OPCODE_TASK_TRACKER, json.encode(buildTaskTrackerState(player)), force, seedCache)
end

function OpcodeStatus.pushBlessings(player, force, seedCache)
	push(player, OPCODE_BLESSINGS, json.encode(buildBlessingsState(player)), force, seedCache)
end

-- True when a C2S buffer on 137/138 is the contract's { action = "get" }
-- request. An empty or undecodable buffer is answered too (the 136
-- precedent: always reply with full state so clients can never sit on
-- stale state); only a decodable request for a different action is
-- ignored.
function OpcodeStatus.isGetRequest(buffer)
	if type(buffer) ~= "string" or buffer == "" then
		return true
	end
	local ok, data = pcall(json.decode, buffer)
	if ok and type(data) == "table" and data.action ~= nil then
		return data.action == "get"
	end
	return true
end

function OpcodeStatus.syncPlayer(player)
	OpcodeStatus.pushTaskTracker(player, false)
	OpcodeStatus.pushBlessings(player, false)
end

local function syncTick(guid, generation)
	if OpcodeStatus.loopGeneration[guid] ~= generation then
		return -- superseded by a newer login (or stopped)
	end
	local player = nil
	for _, online in ipairs(Game.getPlayers()) do
		if online:getGuid() == guid then
			player = online
			break
		end
	end
	if not player then
		OpcodeStatus.lastPayload[guid] = nil
		OpcodeStatus.loopGeneration[guid] = nil
		return
	end
	OpcodeStatus.syncPlayer(player)
	addEvent(syncTick, 1000, guid, generation)
end

function OpcodeStatus.startSyncLoop(player)
	local guid = player:getGuid()
	local generation = (OpcodeStatus.loopGeneration[guid] or 0) + 1
	OpcodeStatus.loopGeneration[guid] = generation
	addEvent(syncTick, 1000, guid, generation)
end
