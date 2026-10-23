-- The Postman Missions - Waldo's corpse (uid 3118)
-- Mission08 ("find Waldo"): Kevin assigns the mission (storage 1);
-- recovering Waldo's post horn from his corpse advances it to 2, and
-- Kevin takes the horn on report (his topic-23 branch).
--
-- Ported 2026-10-23 from orts2
-- (data/scripts/quests/missions/the_postman.lua postHorn action +
-- data/actions/scripts/quests/system_orts.lua entry: storage formerValue
-- 1 -> newValue 2, reward item Waldo's post horn), matching
-- extracted-7.4's postman/waldo.lua. Our World.otbm stamps the dead
-- human (item 4240) under the troll mountain east of Thais with
-- uniqueid 3118, like both packs. The post horn (sid 2332) is item 3219
-- here; the storage is this fork's
-- Storage.Quest.U7_24.ThePostmanMissions.Mission08.

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission08) == 1 then
		player:addItem(3219, 1) -- Waldo's post horn
		player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission08, 2)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You found Waldo's posthorn.")
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The dead human is empty.")
	end
	return true
end

action:uid(3118)
action:register()
