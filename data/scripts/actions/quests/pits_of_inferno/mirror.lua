-- DORMANT 2026-12-13 (quest_lint fixes): aid 51943 registration commented out,
-- file kept. No map item carries aid 51943; re-register only with grounded stamp.
-- The Pits of Inferno Quest: the wall mirror (espelho).
-- Registered on actionid 51943 (the 7.4 Full Global "espelho" script).
--
-- Using the mirror (item 1847, "wall mirror") teleports the player to
-- (32726, 32512, 13), deeper inside the Pits of Inferno.
--
-- MAP NOTE (2026-10-11): world.otbm is the real 8.6 map since 2026-10-09. the POI area does not exist in it. Registered
-- and dormant; no coordinates were invented.

local MIRROR_ID = 1847
local MIRROR_DESTINATION = Position(32726, 32512, 13)

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getActionId() == 51943 and item:getId() == MIRROR_ID then
		player:teleportTo(MIRROR_DESTINATION)
	else
		player:sendCancelMessage(RETURNVALUE_NOTPOSSIBLE)
	end
	return true
end

--action:aid(51943)
--action:register()
