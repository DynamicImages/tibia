-- Fire Axe Quest (Edron Dragon Lair) - PILE OF BONES
-- Registered on uniqueid: 15092.
--
-- Behavior (confirmed against TibiaWiki Fire Axe Quest spoiler):
--   Player USES the Pile of Bones -> receives fire axe (2432) x1.
--   One-time per player (storage-gated).
-- The chest (uid 15091, fire_axe.lua) holds only the ring, necklace,
-- and diamonds -- NOT the axe.
--
-- MAP NOTE: Edron Dragon Lair does not exist in our current world.otbm.
-- This script is registered and dormant until a Pile of Bones with
-- uniqueid 15092 is placed on the map; no coordinates were invented.

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local storage = PlayerStorageKeys.fireAxeBones

	if player:getStorageValue(storage) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You find nothing of interest.")
		return true
	end

	local itemType = ItemType(2432) -- fire axe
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
