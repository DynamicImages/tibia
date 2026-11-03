-- ZAO DEPLOY UNIT — New Frontier way-out + jail-exit (STAGED ONLY, 2026-11-02).
-- Source: mateuzkl-86 (branch tip 9b30eae9)
--   data/scripts/movements/quests/a149_zao_new_frontier.lua
--   (md5 96436054ca70eddf084213644891b8f2), hunks wayOut8000 + jailExit12138
--   extracted verbatim. Verdict: map-diff-86/a149-zao-new-frontier-verdict-2026-11-02.md
--   (c) PARTIAL — deploy these two hunks only.
-- NOT carried forward (retired per verdict, deliberately absent here):
--   trap8007 (aid 8007) — dead: zero aid-8007 tiles on the live map (W19
--   cleared the trap tiles to aid 0); its teleport+say are covered by the live
--   W19 position handler and its 22->23 step by the live secret door.
--   minotaurBoss12135 (aid 12135) — double-bind: the single aid-12135 tile
--   (33146,31413,6) is owned by the live W17 Canary handler.
-- ADAPTATION LOG (TFS 1.8 registration): NONE. The branch hunks already use
--   the TFS 1.8 MoveEvent form (MoveEvent() + :aid() + :register()), identical
--   to the live serving handlers (new_frontier_prison_trap.lua uses
--   :position() + :register(); a149_ancient_tombs_helmet_altar.lua uses
--   :aid() + :register()). No :type(), no uid, no logic line changed.
-- Storages (branch data/lib/core/storages.lua, Quest.U8_54.TheNewFrontier):
--   Questline = 42701, Mission01 = 42703, Mission08 = 42720.
-- Chain anchors (branch serving files, re-verified 2026-11-02):
--   Ongulf sets Questline = 1, Mission01 = 1 and advances ONLY at
--   Questline == 2 -> Questline = 3, Mission01 = 3, so this file's 1->2
--   step is the sole Mission 01 link and nothing else sets Questline 2.
--   The live W19 trap sets Mission08 = 1, which is this file's jail-exit
--   gate; the secret door covers 22->23 (the retired trap's step).
--   NOTHING in this file depends on trap8007, minotaurBoss12135, Mission07,
--   or Questline 22/23.
-- POSITION GATING (8000): aid 8000 is shared by 32 live-map tiles. ONLY the
--   two way-out tiles are bound here: dirt 353 at (33082, 31532, 7) and
--   dark rock 7081 at (33082, 31533, 7), each also holding item 1953.
--   Every other aid-8000 tile must NOT fire this handler.
-- Live-map anchors (live World.otbm md5 d198962a1ee69819b839bd92d44948be,
--   verified 2026-11-02): both way-out tiles aid 8000; jail-exit trigger
--   (33163, 31227, 11) is the single aid-12138 tile (item 1949);
--   jail-exit destination (33145, 31247, 6) exists (items 4397, 1100).
-- Prover gate (NOT yet run — prover locked by ES worker, see STAGING-REPORT.md):
--   prover_test_zao_way_out_jail_exit.py in this dir.

local newFrontier = Storage.Quest.U8_54.TheNewFrontier

-- 8000: way out through the mountains. Position-gated (see header).
-- NOTE: coordinates are compared as scalars, never as Position table keys
-- (Lua table lookup on userdata is by identity, not by value equality).
local function isWayOutTile(position)
	return position.z == 7 and position.x == 33082 and (position.y == 31532 or position.y == 31533)
end
local wayOut8000 = MoveEvent()
function wayOut8000.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if not isWayOutTile(position) then
		return true
	end
	if player:getStorageValue(newFrontier.Questline) == 1 then
		player:setStorageValue(newFrontier.Mission01, 2)
		player:setStorageValue(newFrontier.Questline, 2)
		player:say("You have found the passage through the mountains and can report about your success.", TALKTYPE_MONSTER_SAY)
	end
	return true
end
wayOut8000:aid(8000)
wayOut8000:register()

-- 12138: jail exit. Mission08 >= 1 teleports out with TELEPORT effects
-- at both ends; otherwise bounce with "You don't have access to this area."
local jailExit12138 = MoveEvent()
function jailExit12138.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(newFrontier.Mission08) >= 1 then
		fromPosition:sendMagicEffect(CONST_ME_TELEPORT)
		player:teleportTo(Position(33145, 31247, 6))
		Position(33145, 31247, 6):sendMagicEffect(CONST_ME_TELEPORT)
	else
		player:teleportTo(fromPosition)
		player:sendTextMessage(MESSAGE_STATUS_SMALL, "You don't have access to this area.")
	end
	return true
end
jailExit12138:aid(12138)
jailExit12138:register()
