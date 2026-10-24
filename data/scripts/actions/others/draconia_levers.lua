-- Draconia - lever flip (aid 4254)
--
-- The four entrance levers at (32802-32805, 31584, 1) carry aid 4254
-- (map stamp). This fork's engine implements no items.xml
-- transformUseTo handling at all (zero hits in src/), so an unbound
-- lever is dead - and the items.xml pair for 2772/2773 is stale
-- (2772 -> 1946 "mill"), so the transform must not come from there.
-- This action is the flip, following the Paradox Tower pattern
-- (paradox_tower_switches.lua): 2772 (off) <-> 2773 (on).
-- The portal itself is movements/others/draconia_tp.lua (aid 4253),
-- which reads these levers' ids for the off/on/off/on combination.

local SWITCH_OFF = 2772
local SWITCH_ON = 2773

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getId() == SWITCH_OFF then
		item:transform(SWITCH_ON)
	elseif item:getId() == SWITCH_ON then
		item:transform(SWITCH_OFF)
	end
	return true
end

action:aid(4254)
action:register()
