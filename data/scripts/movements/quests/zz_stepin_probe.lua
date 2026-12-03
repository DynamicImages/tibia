-- TEMPORARY PROBE (2026-11-10, quest-proof continuation 8): does the
-- engine fire step-in MoveEvents on a normal player walk? Binds by ITEM
-- ID 599 (astral carving) so it fires on either Explorer Society carving
-- tile. DELETE after the probe; it prints once per step onto a 599 tile.
local probe = MoveEvent()
function probe.onStepIn(creature, item, position, fromPosition)
	print("[STEPIN-PROBE] fired item=" .. item:getId() .. " uid=" .. item:getUniqueId() .. " pos=" .. position.x .. "," .. position.y .. "," .. position.z)
	return true
end
probe:type("stepin")
probe:id(599)
probe:register()
