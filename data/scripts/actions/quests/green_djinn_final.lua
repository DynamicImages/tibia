-- DORMANT 2026-12-13 (quest_lint fixes): uid 8501 registration commented out,
-- file kept. No map item carries uid 8501; tower access is via the quest-door
-- stamp aid 40432 (EfreetDoor storage), not this handler.
-- Green Djinn Quest (final): tower access (uid 8501).
-- Grants Green Djinn Tower access, sets storage, teleports the player.
--
-- Rewritten 2026-10-21 (P3): the previous version used the dead 0.x API
-- (onUse(cid, ...), doPlayer*, item.uid) and never fired on TFS 1.8.
-- Storage uses the uid==storage convention (no storages.lua entry).

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getUniqueId() ~= 8501 then
		return false
	end

	if player:getFreeCapacity() <= 100 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need 100 cap or more to loot this!")
		return true
	end

	local destination = Position(33122, 32656, 7)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have now access to enter Green Djinn Tower.")
	player:setStorageValue(8501, 1)
	player:teleportTo(destination)
	destination:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

--action:uid(8501)
--action:register()
