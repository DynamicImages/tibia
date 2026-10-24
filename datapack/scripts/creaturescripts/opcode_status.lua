-- Opcode 137/138 endpoints: login push + on-demand "get" replies.
-- State building, diff caching and the per-player 1s sync loop live
-- in data/lib/functions/opcode_status.lua (the OpcodeStatus table);
-- registration shape follows the opcode 136 party-icons precedent.
local OPCODE_TASK_TRACKER = 137
local OPCODE_BLESSINGS = 138

local taskLoginEvent = CreatureEvent("TaskTrackerLogin")
local taskExtendedEvent = CreatureEvent("TaskTrackerExtended")
local blessLoginEvent = CreatureEvent("BlessingsStatusLogin")
local blessExtendedEvent = CreatureEvent("BlessingsStatusExtended")

function taskLoginEvent.onLogin(player)
	player:registerEvent("TaskTrackerExtended")
	OpcodeStatus.pushTaskTracker(player, true, false)
	OpcodeStatus.startSyncLoop(player)
	return true
end

function taskExtendedEvent.onExtendedOpcode(player, opcode, buffer)
	if opcode ~= OPCODE_TASK_TRACKER then
		return true
	end
	if OpcodeStatus.isGetRequest(buffer) then
		OpcodeStatus.pushTaskTracker(player, true)
	end
	return true
end

function blessLoginEvent.onLogin(player)
	player:registerEvent("BlessingsStatusExtended")
	OpcodeStatus.pushBlessings(player, true, false)
	return true
end

function blessExtendedEvent.onExtendedOpcode(player, opcode, buffer)
	if opcode ~= OPCODE_BLESSINGS then
		return true
	end
	if OpcodeStatus.isGetRequest(buffer) then
		OpcodeStatus.pushBlessings(player, true)
	end
	return true
end

taskLoginEvent:type("login")
taskLoginEvent:register()
taskExtendedEvent:type("extendedopcode")
taskExtendedEvent:register()
blessLoginEvent:type("login")
blessLoginEvent:register()
blessExtendedEvent:type("extendedopcode")
blessExtendedEvent:register()
