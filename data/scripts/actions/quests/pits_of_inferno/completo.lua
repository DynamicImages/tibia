-- DORMANT 2026-12-13 (quest_lint fixes): registration commented out, file kept.
-- No map item carries this binding; re-register only with a grounded map stamp.
-- The Pits of Inferno Quest: the completion lever in the treasure room.
-- Registered on actionid 51954 (the 7.4 Full Global "completo" script).
--
-- The lever only flips if the player has completed the quest (storage
-- pitsOfInfernoComplete == 1, set when the arcane staff / epee / crystal
-- arrow reward chest is claimed).
--
-- MAP NOTE (2026-10-11): world.otbm is the real 8.6 map since 2026-10-09. the POI area does not exist in it. Registered
-- and dormant; no coordinates were invented.

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(PlayerStorageKeys.pitsOfInfernoComplete) == 1 then
		item:transform(item:getId() == 1945 and 1946 or 1945)
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You did not complete The Pits of Inferno Quest.")
	end
	return true
end

--action:aid(51954)
--action:register()
