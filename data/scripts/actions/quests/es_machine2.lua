-- Elemental Spheres Quest: machine pair 844/845 <-> 848/849 (boss area).
-- Source: canary-src @ fe0f932c (v3.6.1 pin),
--   data-otservbr-global/scripts/quests/elemental_spheres/actions_machine2.lua
--   (verbatim copy under originals/actions_machine2.lua).
-- Adaptation for TFS 1.8: NONE. No storage used.
-- PROOF STATUS: prover-proven on the north (33263, 31810/31811, 12) and
-- south (33263, 31860/31861, 12) boss-hallway pairs: 844/845 -> 848/849
-- with "ON", back with "OFF", plus the out-of-area negative (no toggle
-- outside 33238-33297, 31806-31865, 12). The east hallway pair is
-- missing from our map (no 842-849 east of x33274 in the boss area) --
-- a map gap noted for the window, not a script gap: the handler is
-- area-wide and the mechanism is proven.
local elementalSpheresMachine2 = Action()
function elementalSpheresMachine2.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not toPosition:isInRange(Position(33238, 31806, 12), Position(33297, 31865, 12)) then
		return false
	end

	if table.contains({ 844, 845 }, item.itemid) then
		toPosition.y = toPosition.y + (item.itemid == 844 and 1 or -1)
		local machineItem = Tile(toPosition):getItemById(item.itemid == 844 and 845 or 844)
		if machineItem then
			machineItem:transform(machineItem.itemid + 4)
		end
		item:transform(item.itemid + 4)
		player:say("ON", TALKTYPE_MONSTER_SAY, false, player, toPosition)
	else
		toPosition.y = toPosition.y + (item.itemid == 848 and 1 or -1)
		local machineItem = Tile(toPosition):getItemById(item.itemid == 848 and 849 or 848)
		if machineItem then
			machineItem:transform(machineItem.itemid - 4)
		end
		item:transform(item.itemid - 4)
		player:say("OFF", TALKTYPE_MONSTER_SAY, false, player, toPosition)
	end
	return true
end

elementalSpheresMachine2:id(844, 845, 848, 849)
elementalSpheresMachine2:register()
