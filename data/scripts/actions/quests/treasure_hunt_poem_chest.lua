-- Treasure Hunt Mission 1 poem chest (8.50, run945).
-- Chest (2472) at (33272, 31838, 6): 1-tile sealed alcove east of
-- Wyrdin (33266, 31835, 6), walls N/S/E, closed door (1674) west at
-- (33271, 31838, 6). Serving-map datum verified run945 by bounded
-- streaming scan (quest-hourly/treasure_poem_chest_scan2_run945.log):
-- the only chest and only closed door within radius 30 on z6, no
-- uid/aid/kids on either. Wyrdin transcript (run944): "I put it in
-- the chest over there. Just get it."
-- Stamp owed: uid 50175 on the chest (map-free and script-free,
-- verified run945: quest-hourly/uid_free_scan_run945.log). Stamp +
-- prover proof land together in a prover-up window so the manifest
-- map hash flips once, with the re-prove queue.
-- Gate: Questline (42971) == 2 (decryption ready) grants the old
-- pirate poem (9204) and sets Questline 3. Before 2 and after 3
-- the chest reads empty.

local TreasureHunt = Storage.Quest.U8_6.TreasureHunt

local poemChest = Action()
function poemChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(TreasureHunt.Questline) ~= 2 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local poemType = ItemType(9204)
	if player:getFreeCapacity() < poemType:getWeight() then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	if not player:addItem(9204, 1) then
		return false
	end

	player:setStorageValue(TreasureHunt.Questline, 3)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found an old pirate poem.")
	return true
end

poemChest:uid(50175)
poemChest:register()
