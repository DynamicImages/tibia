-- Elemental Spheres Quest: charging a boss-room machine with a rare item.
-- Source: canary-src @ fe0f932c (v3.6.1 pin),
--   data-otservbr-global/scripts/quests/elemental_spheres/actions_soils2.lua
--   (verbatim copy under originals/actions_soils2.lua).
-- Adaptation for TFS 1.8, ONE call-shape change: Canary passes plain
-- tables {x, y, z} to toPosition:isInRange; TFS 1.8's binding takes
-- Position objects, so the range corners are Position(...) here. Same
-- range (33238-33297, 31806-31865, 12), same semantics.
-- Global machine flags 10005-10008 are Canary-verbatim (Game storage,
-- separate namespace from player storage; no branch collision found).
-- NOTE (Canary behaviour, preserved): these globals are written here
-- and never read by any Canary file -- the lord lever gates on the
-- Machine1-4 globals (41659-41662), which it sets itself. The
-- player-facing effect proven in-game is: rare item consumed +
-- CONST_ME_PURPLEENERGY at the machine. Do not read a charge gate into
-- this file that Canary does not implement.
-- PROOF STATUS: prover-proven for THREE vocation/item pairs at the
-- west/north/south boss-hallway machines (rare item consumed, purple
-- effect, global set): paladin 942, knight 948, druid 947 -- plus the
-- wrong-vocation negative (no consume) and the OFF-machine negative
-- ("Turn off the machine first.", no consume). SORCERER 946 is
-- CONDITIONAL (harness-blocked, not a handler defect): 946 does not
-- dispatch via the 0x83 hotkey-use path in this rig (proven by debug
-- actions: a 946-only debug handler never fires via use-with, while
-- 947 fires the same handler for the same char; 946 DOES fire via
-- plain 0x82 use). The handler code is identical for all four rows
-- (same table, same machine, same path); the window must verify
-- sorcerer 946 with a real client drag or a container-aware harness.
-- ROOT CAUSE UPDATE (2026-11-03, OTB data gap, not a harness gap):
-- item 946's OTB flags are 0x60 (PICKUPABLE + MOVEABLE, NO USEABLE
-- 0x10); siblings 942/947/948 are 0x70 (USEABLE set). TFS checks
-- isUseable() on the from-item before use-with dispatch, so 946-use
-- never reaches ANY handler (proven: temp DBG action + temp 946-only
-- action both silent; 947 fires the same handler; 0x82 plain use
-- fires 946 while 0x83 use-with never does). A real client drag is
-- ALSO a use-with, so it would ALSO fail until the flag is set.
-- WINDOW ACTION: set FLAG_USEABLE (0x10) on item 946 in items.otb
-- (items.xml cannot set this), then re-prove the 946 use. No script
-- change is needed or possible (the check runs before Lua dispatch).
-- The east hallway machine pair is missing from our map --
-- a map gap for the window, not a script gap: the handler is area-wide.
local spheres = {
	[942] = VOCATION.BASE_ID.PALADIN,
	[946] = VOCATION.BASE_ID.SORCERER,
	[947] = VOCATION.BASE_ID.DRUID,
	[948] = VOCATION.BASE_ID.KNIGHT,
}

local globalTable = {
	[VOCATION.BASE_ID.SORCERER] = 10005,
	[VOCATION.BASE_ID.DRUID] = 10006,
	[VOCATION.BASE_ID.PALADIN] = 10007,
	[VOCATION.BASE_ID.KNIGHT] = 10008,
}

local elementalSpheresSoils2 = Action()
function elementalSpheresSoils2.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not table.contains({ 842, 843, 844, 845, 846, 847, 848, 849 }, target.itemid) then
		return false
	end

	if not toPosition:isInRange(Position(33238, 31806, 12), Position(33297, 31865, 12)) then
		return false
	end

	if spheres[item.itemid] ~= player:getVocation():getBaseId() then
		return false
	end

	if table.contains({ 846, 847, 848, 849 }, target.itemid) then
		player:say("Turn off the machine first.", TALKTYPE_MONSTER_SAY)
		return true
	end

	toPosition:sendMagicEffect(CONST_ME_PURPLEENERGY)
	Game.setStorageValue(globalTable[player:getVocation():getBaseId()], 1)
	item:remove(1)
	return true
end

elementalSpheresSoils2:id(942, 946, 947, 948)
elementalSpheresSoils2:register()
