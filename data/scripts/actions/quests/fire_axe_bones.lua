-- Fire Axe Quest (Edron Dragon Lair) - PILE OF BONES
-- Registered on uniqueid: 15092.
--
-- Behavior (confirmed against TibiaWiki Fire Axe Quest spoiler):
--   Player USES the Pile of Bones -> receives fire axe (3320) x1.
--   One-time per player (storage-gated).
-- The chest (uid 15091, fire_axe.lua) holds only the ring, necklace,
-- and diamonds -- NOT the axe.
--
-- NOTE 2026-10-21: an earlier draft of this file referenced item 2432
-- ("drawers" in this datapack's items.xml) for the weight check and in
-- comments. The real fire axe is 3320 ("fire axe"); the addItem call was
-- already correct, the weight check and comments are fixed here.
--
-- MAP NOTE: Edron Dragon Lair did not exist in the pre-8.6 custom map; the
-- real 8.6 map (in use since 2026-10-20) has the lair, and the bones object
-- is stamped by the P3 pass.

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local storage = PlayerStorageKeys.fireAxeBones

	if player:getStorageValue(storage) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You find nothing of interest.")
		return true
	end

	local itemType = ItemType(3320) -- fire axe
	if player:getFreeCapacity() < itemType:getWeight() then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	player:addItem(3320, 1) -- fire axe
	player:setStorageValue(storage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a fire axe.")
	return true
end

action:uid(15092)
action:register()
