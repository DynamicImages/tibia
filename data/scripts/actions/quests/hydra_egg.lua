-- RevScript conversion (mechanical) of data/actions/scripts/quests/hydra_egg.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local hydraEgg = Action()

-- Hydra Egg Quest (Tiquanda hydra caves)
-- Registered on uniqueid: 15089 (the dedicated 7.4 "hydra-egg-quest.lua" chest uid).
--
-- Original behavior (7.4 "hydra-egg-quest.lua", actions.xml uid 15089):
--   * one-shot: storage 15089 set to 1 after looting; repeat use -> "it's empty."
--   * capacity gate: needs MORE than 50 oz free capacity
--     ("You need 50 cap or more to loot this!")
--   * reward: hydra egg (4850) x1
-- Alternate classic variants (same reward) exist in the 7.4 sources on uids
-- 8029 ("Old Quest file.lua", 5-cap gate) and 8079 ("quest.lua", 5-cap gate);
-- the dedicated script/uid pair is the most complete and is the one ported.
--
-- MAP NOTE (2026-10-09): neither data/world/world.otbm (4.1 MB, the map the
-- engine actually loads per config.lua mapName="world") nor data/world/World.otbm
-- (95 MB) contains any item with uniqueid 15089 (OTBM scan: zero hits).
-- Tiquanda/Banuta and the hydra caves do not exist in either map. This script
-- is registered and dormant until a chest with uniqueid 15089 is added to the
-- map; no coordinates were invented.

function hydraEgg.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local storage = PlayerStorageKeys.hydraEggQuest

	if player:getStorageValue(storage) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	if player:getFreeCapacity() <= 50 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need 50 cap or more to loot this!")
		return true
	end

	player:addItem(4850, 1) -- hydra egg
	player:setStorageValue(storage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a hydra egg.")
	return true
end

hydraEgg:uid(15089)
hydraEgg:register()
