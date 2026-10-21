-- Blue Djinn Quest part 1: the spy report (uid 8604).
-- Gives the spy report (2345), sets storage, teleports the player back.
--
-- Rewritten 2026-10-21 (P3): the previous version used the dead 0.x API
-- (onUse(cid, ...), doPlayer*, item.uid) and never fired on TFS 1.8.
-- Storage uses the uid==storage convention (no storages.lua entry).

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getUniqueId() ~= 8604 then
		return false
	end

	if player:getFreeCapacity() <= 100 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need 100 cap or more to loot this!")
		return true
	end

	local destination = Position(33239, 32397, 7)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have get the Spy report, you are now teleported back.")
	player:addItem(2345, 1)
	player:setStorageValue(8604, 1)
	player:teleportTo(destination)
	destination:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

action:uid(8604)
action:register()
