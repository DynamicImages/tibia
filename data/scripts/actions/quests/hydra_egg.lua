-- Hydra Egg Quest (Tiquanda hydra caves)
-- Registered on uniqueid: 12125 (the Hydra's Nest 5676 on our map at
-- (32954,32695,8), aid 2001 -- the orts2 quest-system uid, whose entry
-- grants the hydra egg; see research-inputs/orts2/data/actions/scripts/
-- quests/system_orts.lua [12125] = {items = {{itemId = 4850}},
-- storage = PlayerStorageKeys.HydraEggQuest}).
--
-- UID HISTORY (run 153, 2026-11-16): the 7.4 dedicated script used uid
-- 15089 ("hydra-egg-quest.lua", storage 15089, reward 4850). A 4-map OTBM
-- scan (J.Dre oracle, Angelion, OTG, ours) finds uid 15089 on NO map --
-- the 7.4 chest uid is dead in 8.6, and the script as registered could
-- never fire. The 8.6 trigger is the nest: our map holds 5676 "hydra
-- eggs" x5, of which (32954,32695,8) carries uid 12125 + aid 2001 (the
-- other four are unmarked decoration); J.Dre holds 43x 5676, all
-- unmarked, none at the Tiquanda cluster -- so the uid-12125 nest is
-- OUR map's own stamp, corroborated by orts2's uid, not by J.Dre.
-- Tiquanda/Banuta DO exist on our map (hydra spawns incl. the lone
-- (32951,32701,8) r1 guard 6 tiles south of the nest) -- the run-114
-- "not on either map" note is corrected here.
--
-- Original behavior (7.4 "hydra-egg-quest.lua", actions.xml uid 15089):
--   * one-shot: storage set to 1 after looting; repeat use -> "it's empty."
--   * capacity gate: needs MORE than 50 oz free capacity
--     ("You need 50 cap or more to loot this!")
--   * reward: hydra egg (7.4 id 4850; 8.6 id 4839) x1
-- Storage here is PlayerStorageKeys.hydraEggQuest (600545 in this tree),
-- not the 7.4 storage 15089 -- this tree's storage namespace, consistent
-- within the tree. A quests.xml entry (startstorageid 600545) rides with
-- the fix so the quest shows in the log (Inukaya precedent).

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local storage = PlayerStorageKeys.hydraEggQuest

	if player:getStorageValue(storage) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	if player:getFreeCapacity() <= 50 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need 50 cap or more to loot this!")
		return true
	end

	player:addItem(4839, 1) -- hydra egg
	player:setStorageValue(storage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a hydra egg.")
	return true
end

action:uid(12125)
action:register()
