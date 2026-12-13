-- DORMANT 2026-12-13 (quest_lint fixes): uid 8604 registration commented out,
-- file kept. No map item carries uid 8604; live report source is Rata'mari.
-- Blue Djinn Quest part 1: the spy report (uid 8604).
-- Gives the spy report (3232), sets storage, teleports the player back.
--
-- Rewritten 2026-10-21 (P3): the previous version used the dead 0.x API
-- (onUse(cid, ...), doPlayer*, item.uid) and never fired on TFS 1.8.
-- Storage uses the uid==storage convention (no storages.lua entry).
-- Stamp pass 3 (2026-10-22): report id 2345 was the period server id --
-- in the live client-id space 2345 is an altar stone; the spy report is
-- 3232. Using this endpoint also records the report as obtained
-- (MaridFaction.RataMari = 2, the value Fa'hradin checks), so this legacy
-- pickup stays consistent with the Rata'mari hand-off. NOTE: no tile in
-- the current World.otbm carries uid 8604 (no canonical object for it
-- exists in either fortress), so this action is dormant until a mapper
-- places it; the live report source is Rata'mari himself.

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
	player:addItem(3232, 1) -- spy report
	player:setStorageValue(8604, 1)
	player:setStorageValue(600068, 2) -- Storage.DjinnWar.MaridFaction.RataMari
	player:teleportTo(destination)
	destination:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

--action:uid(8604)
--action:register()
