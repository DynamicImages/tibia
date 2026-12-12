-- The Family Brooch - Brooch chest in the White Raven Monastery (uid 9011)
-- One-time chest: grants the family brooch (3205) and records the find.
-- Dalbrect takes item 3205 back in Greenshore; Costello's "fugio" branch
-- keys on Storage.Quest.U7_24.FamilyBrooch.Brooch, which only this chest
-- sets.
--
-- Ported 2026-10-23 from extracted-7.4 (7.4 Full Global tibiaservers.net,
-- data/actions/scripts/main/familybrooch.lua, bound there to actionid
-- 9011), converted to this fork's Action revscript style and re-keyed to
-- our stamps and quest storage: our World.otbm stamps the chest with
-- UNIQUE id 9011 (aid 0), so the binding is :uid(9011). The shelf's flat
-- storage 81431 is our Storage.Quest.U7_24.FamilyBrooch.Brooch (= 9000),
-- and the shelf's brooch item (sid 2318) is item 3205 in this fork's
-- item space (4834 is the thieves-guild brooch variant, not this one).

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.Quest.U7_24.FamilyBrooch.Brooch) >= 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The chest is empty.")
		return true
	end

	local brooch = player:addItem(3205, 1) -- family brooch
	if not brooch then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have no capacity for the brooch.")
		return true
	end

	player:setStorageValue(Storage.Quest.U7_24.FamilyBrooch.Brooch, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found family brooch.")
	return true
end

-- DORMANT 2026-12-12 (quest-grounding/ORPHAN-ID.md): uid 9011 is the
-- fourth Demon Oak chest (9008-9011 row, 32716,32393,8) on the real
-- map; this binding gave the brooch there. Real brooch chest
-- uid/position needs re-grounding — re-register only on grounded ids.
-- action:uid(9011)
-- action:register()
