-- The Postman Missions - Present chest in Kevin's post office (uid 3116)
-- Mission05 ("a valuable present for Dermot"): Kevin assigns the
-- mission (storage 1); looting the present here advances it to 2.
-- Dermot accepts the present and advances the mission to 3.
-- The present-open interaction below is registered on the item itself.
--
-- Ported 2026-10-23 from orts2
-- (data/actions/scripts/quests/system_orts.lua quest-chest entry for the
-- present chest + data/scripts/quests/missions/the_postman.lua for the
-- present-open script), with the chest behaviour and messages matching
-- extracted-7.4's postman/present.lua. The two packs number the office
-- chests oppositely (extracted: 3116 present / 3120 letterbag; orts2's
-- chest table swaps them), so the binding follows OUR map plus Kevin's
-- own directions: the present sits behind the lower RIGHT (east) door,
-- and our World.otbm stamps the east chest (32569, 32024, 6) with
-- uniqueid 3116 - bound here; the letterbag chest (west, uid 3120) is
-- postman_package.lua. Step semantics per orts2: Mission05 formerValue
-- 1 -> newValue 2. Storages are this fork's
-- Storage.Quest.U7_24.ThePostmanMissions.Mission05; the present item
-- (sid 2331) is 3218 here.

local chest = Action()
function chest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission05) ~= 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The chest is empty.")
		return true
	end

	player:addItem(3218, 1) -- present
	player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission05, 2)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You've found a present.")
	return true
end

chest:uid(3116)
chest:register()

-- Using the present itself just opens it (Kevin told you not to).
local present = Action()
function present.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	item:remove(1)
	toPosition:sendMagicEffect(CONST_ME_POFF)
	player:say("You open the present.", TALKTYPE_MONSTER_SAY)
	return true
end

present:id(3218)
present:register()
