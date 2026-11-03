-- What a Foolish Quest, mission 5 (magic watch time travel) — adapted from
-- Canary data-otservbr-global/scripts/quests/what_a_foolish_quest/action_watch.lua
-- TRANSLATION T1: Canary binds :id(112) "magical watch". Our map's watch
-- chest at (32563, 32115, 4) (the same tile as Canary's chest) contains
-- item 6092 "very noble-looking watch", granted by the serving generic
-- aid-2000 chest handler (storage key = chest uid 4000). Our 112 "watch"
-- is a different generic item. Binding 112 would let any generic watch
-- time-travel and would never fire for the chest's watch, so this file
-- binds 6092. No :id(112) or :id(6092) action binding exists elsewhere
-- in the serving tree (verified by grep).
-- table.contains exists in our data/lib/compat/compat.lua.
-- F-NOTE (kept verbatim, coordinator call): Canary removes the watch only
-- when destination.z == 6, but both destinations are z 13 / z 3, so the
-- watch is never consumed. Not "fixed" here — consumption changes quest
-- economics and is not ours to decide silently.
local targetDestination = {
	Position(32659, 31853, 13),
	Position(32646, 31903, 3),
}

local whatFoolishWatch = Action()
function whatFoolishWatch.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Questline) ~= 11 then
		return false
	end

	local playerPos = player:getPosition()
	if not table.contains(targetDestination, playerPos) then
		return false
	end

	local destination = playerPos == targetDestination[2] and targetDestination[1] or targetDestination[2]
	if destination.z == 6 then
		item:remove()
	end

	player:teleportTo(destination)
	destination:sendMagicEffect(CONST_ME_TELEPORT)
	player:say("You are travelling in time", TALKTYPE_MONSTER_SAY)
	return true
end

whatFoolishWatch:id(6092)
whatFoolishWatch:register()
