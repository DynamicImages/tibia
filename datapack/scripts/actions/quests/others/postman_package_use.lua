-- The Postman Missions - Using the letterbag on Santa's mailbox (item 3217)
-- Mission09 step 2 -> 3: deliver Santa's letters, then report to Kevin.
-- The used letterbag turns into the empty delivery receipt item.
--
-- Ported 2026-10-23 from orts2
-- (data/scripts/quests/missions/the_postman.lua: using the letterbag on a
-- target with actionid 101 and itemid 2334 advances Mission09 2 -> 3,
-- green effect, letterbag transforms), which matches this chain design;
-- extracted-7.4 carries the same interaction with its own numbering
-- (target actionid 7816). Item translation to this fork's item space:
-- letterbag sid 2330 = 3217 here; the mailbox target (orts2 item 2334,
-- "Santa's Mailbox") = mailbox item 3221 here, keeping the shelf's
-- actionid gate (101); the transform target (orts2 item 1993, "red
-- bag") = item 2859 here - all translated by item name.
-- NOTE: no tile on our World.otbm currently carries actionid 101 with a
-- mailbox item, so this half is armed but its map stamp is a known gap
-- (see readiness/TIER1-PORTS-2026-10-23.md). The chest half
-- (postman_package.lua) is live on its own.

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target and target.actionid == 101 and target.itemid == 3221 then
		if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission09) == 2 then
			player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission09, 3)
			toPosition:sendMagicEffect(CONST_ME_MAGIC_GREEN)
			item:transform(2859) -- red bag (the emptied letterbag)
		end
	end
	return true
end

action:id(3217)
action:register()
