-- The Inquisition Quest: special flask of holy water (item 7494) interactions.
-- Ported from canary data-otservbr-global/scripts/quests/others/actions_holy_water.lua
-- (which triggers on item 133, the classic vial of holy water).
--
-- Adaptations for this datapack / map (World.otbm, verified by OTBM scan):
-- * The used item is 7494 ("special flask"), granted by Henricus.
-- * Eclipse (Mission 2): the witches' cauldron could not be identified in the
--   map, so using the flask on the witches' grimoire chest (uid 1016 at
--   32649,31932,1) destroys the brew. The chest itself then yields the grimoire
--   via inquisition_grimoire_chest.lua (uniqueid registration wins over this
--   itemid registration by Actions::getAction precedence: uniqueid > actionid
--   > itemid; no conflict).
-- * Haunted Ruin (Mission 4): target is the wooden floor tile with aid 2003 at
--   32256,32790,7 (Liberty Bay). Summons "Pirate Ghost" and opens the house
--   door (8696 closed <-> 8697 open) for 10 seconds.
-- * Shadow Nexus (Mission 7): target is item 8753 ("the shadow nexus") at
--   33115,31702,12. The map only has the single nexus object (none of the
--   classic 7925-7931 burn stages exist here or in items.xml), so each use
--   destroys it outright; it may be destroyed again after 60 seconds.

local HAUNTED_SPOT_AID = 2003
local HAUNTED_DOOR_POS = Position(32260, 32791, 7)
local HAUNTED_DOOR_CLOSED = 8696
local HAUNTED_DOOR_OPEN = 8697

local GRIMOIRE_CHEST_UID = 1016

local SHADOW_NEXUS_ITEMID = 8753

local SHADOW_NEXUS_EFFECTS = {
	Position(33113, 31702, 12),
	Position(33116, 31702, 12),
}

local function revertHauntedDoor()
	local tile = Tile(HAUNTED_DOOR_POS)
	if not tile then
		return
	end
	local door = tile:getItemById(HAUNTED_DOOR_OPEN)
	if door then
		door:transform(HAUNTED_DOOR_CLOSED)
	end
end

local function resetNexusCounter()
	Game.setStorageValue(GlobalStorageKeys.inquisitionShadowNexus, 0)
end

local holyWater = Action()

function holyWater.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if type(target) ~= "userdata" or not target:isItem() then
		return false
	end

	local targetId = target:getId()

	-- Mission 2: Eclipse - destroy the witches' brew at their hideout.
	if target:getUniqueId() == GRIMOIRE_CHEST_UID then
		if player:getStorageValue(PlayerStorageKeys.inquisitionQuestline) ~= 4 then
			return true
		end
		item:remove(1)
		toPosition:sendMagicEffect(CONST_ME_FIREAREA)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You pour the holy water over the witches' brew. It sizzles and evaporates.")
		player:setStorageValue(PlayerStorageKeys.inquisitionMission02, 2)
		player:setStorageValue(PlayerStorageKeys.inquisitionQuestline, 5)
		return true
	end

	-- Mission 4: The Haunted Ruin - exorcise the Liberty Bay house.
	if target:getActionId() == HAUNTED_SPOT_AID then
		if player:getStorageValue(PlayerStorageKeys.inquisitionQuestline) ~= 12 then
			return true
		end
		Game.createMonster("Pirate Ghost", toPosition)
		item:remove(1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You sprinkle the holy water. An angry ghost rises!")
		player:setStorageValue(PlayerStorageKeys.inquisitionQuestline, 13)
		player:setStorageValue(PlayerStorageKeys.inquisitionMission04, 2)

		local doorTile = Tile(HAUNTED_DOOR_POS)
		if doorTile then
			local doorItem = doorTile:getItemById(HAUNTED_DOOR_CLOSED)
			if doorItem then
				doorItem:transform(HAUNTED_DOOR_OPEN)
			end
		end
		addEvent(revertHauntedDoor, 10 * 1000)
		return true
	end

	-- Mission 7: The Shadow Nexus - destroy the nexus in the Demon Forge.
	if targetId == SHADOW_NEXUS_ITEMID then
		if player:getStorageValue(PlayerStorageKeys.inquisitionQuestline) < 21 then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The shadow nexus burns your hand. Henricus must prepare you for this task first.")
			return true
		end
		if Game.getStorageValue(GlobalStorageKeys.inquisitionShadowNexus) > 0 then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The shadow nexus is still reforming. Wait a moment.")
			return true
		end
		Game.setStorageValue(GlobalStorageKeys.inquisitionShadowNexus, 1)
		addEvent(resetNexusCounter, 60 * 1000)
		if player:getStorageValue(PlayerStorageKeys.inquisitionQuestline) < 22 then
			player:setStorageValue(PlayerStorageKeys.inquisitionMission07, 2)
			player:setStorageValue(PlayerStorageKeys.inquisitionQuestline, 22)
		end
		for i = 1, #SHADOW_NEXUS_EFFECTS do
			SHADOW_NEXUS_EFFECTS[i]:sendMagicEffect(CONST_ME_HOLYAREA)
		end
		player:say(player:getName() .. " destroyed the shadow nexus!", TALKTYPE_MONSTER_YELL)
		item:remove(1)
		toPosition:sendMagicEffect(CONST_ME_HOLYAREA)
		return true
	end

	return false
end

holyWater:id(7494)
holyWater:register()
