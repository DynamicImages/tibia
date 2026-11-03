-- Walkback (adapted replacement for data/scripts/movements/others/walkback.lua).
--
-- THE BUG (map fact, full-map scan 2026-11-03): ours binds :aid(...) with
-- the container numbers, but those numbers appear on our map as ITEM ids
-- (2,158 tiles) and NEVER as aids (0 tiles). Ours' walkback therefore
-- never fires. Canary binds :id(...) with the identical number list —
-- the correct binding for our map. This file changes ONLY the binding
-- (plus the guard below); all logic is ours verbatim.
--
-- NIL/STAFF GUARD (Canary others/walkback.lua, line 8): ours calls
-- player:isPlayer() in the temple branch with player = creature:getPlayer(),
-- which is nil for monsters — a crash the dead aid binding currently
-- masks. Canary's guard (return early for non-players and staff) fixes
-- that and adds the staff exemption. Translated, not copied: Canary's
-- GROUP_TYPE_SENIORTUTOR is group id 3 in our groups.xml (1 player,
-- 2 tutor, 3 senior tutor, 4 gamemaster, 5 community manager, 6 god);
-- ACCOUNT_TYPE_NORMAL exists in our tree. The bounce keeps ours'
-- CONST_ME_NONE flag (Canary omits it); the container test keeps ours'
-- isInArray idiom (Canary uses table.contains).
--
-- Provenance: logic + bounce from ours (serving); :id binding + guard
-- from Canary others/walkback.lua; binding choice proven by our own map
-- scan, not by Canary alone.

local SPECIAL_QUESTS = {3099, 3100, 9628, 11418, 11557, 23644, 24632, 14338}

local moveevent = MoveEvent()
function moveevent.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()

	if not player or (player:getAccountType() ~= ACCOUNT_TYPE_NORMAL and player:getGroup():getId() > 3) then
		return true
	end

	if (Container(item.uid) and not isInArray(SPECIAL_QUESTS, item.actionid) and item.uid > 65535) then
		return true
	end

	if position == fromPosition then
		if player:isPlayer() then
			local temple = creature:getTown():getTemplePosition()
			player:teleportTo(temple, false)
		else
			player:remove()
		end
	else
		creature:teleportTo(fromPosition, true, CONST_ME_NONE)
	end

	return true
end

moveevent:type("stepin")
moveevent:id(2431, 2432, 2433, 2434, 2469, 2472, 2473, 2478, 2480, 2481, 2482, 21427, 21428, 21429, 21430, 21431, 21432, 21433, 21434)
moveevent:register()
