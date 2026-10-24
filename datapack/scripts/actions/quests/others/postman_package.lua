-- The Postman Missions - Letterbag chest in Kevin's post office (uid 3120)
-- Mission09 ("letters for Santa"): Kevin assigns the mission (storage 1);
-- looting the letterbag here advances it to 2. Using the letterbag on
-- Santa's mailbox is handled by postman_package_use.lua.
--
-- Ported 2026-10-23 from two shelf sources for the same mechanism:
-- extracted-7.4 (data/actions/scripts/postman/package.lua - the chest's
-- behaviour, capacity check and messages) and orts2
-- (data/actions/scripts/quests/system_orts.lua quest-chest entry for uid
-- 3120 + data/scripts/quests/missions/the_postman.lua - the step
-- semantics for this chain design: Mission09 formerValue 1 -> newValue
-- 2). The packs' flat storage 250 / PlayerStorageKeys.postman keys are
-- this fork's Storage.Quest.U7_24.ThePostmanMissions.Mission09, and the
-- letterbag (sid 2330) is item 3217 here.
-- Our World.otbm stamps this chest with uniqueid 3120, like both packs.

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission09) ~= 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The chest is empty.")
		return true
	end

	if player:getFreeCapacity() < 500 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You cannot take the letterbag, it is too heavy.")
		return true
	end

	player:addItem(3217, 1) -- letterbag
	player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission09, 2)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You've found a letterbag.")
	return true
end

action:uid(3120)
action:register()
