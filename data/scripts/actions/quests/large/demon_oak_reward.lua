-- Demon Oak Quest - era 1-of-4 reward chests uid9008-9011
-- Datum: CONFLICT-ADJUDICATION era set (Demon Legs / Rainbow Shield /
-- Royal Crossbow / Spellbook of Dark Mysteries; Thorn Spitter + Ancient
-- Arcana are 9.5 replacements, excluded). Per-chest order otservme-fam
-- demonOakChests.lua uid12901-12904 + klonera/orts uid9008-9011 table +
-- canary Done 2->3 gate. Serving ids name-joined. Chests on serving map
-- (32710/32712/32714/32716,32393,8), contents empty, handler-given.
local rewards = {
	[9008] = 3389, -- demon legs
	[9009] = 8077, -- rainbow shield
	[9010] = 8023, -- royal crossbow
	[9011] = 8090, -- spellbook of dark mysteries
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local done = Storage.Quest.U8_2.TheDemonOak.Done
	if player:getStorageValue(done) == 3 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end
	if player:getStorageValue(done) ~= 2 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end
	local rewardId = rewards[item:getUniqueId()]
	if not rewardId then
		return false
	end
	if player:getFreeCapacity() < ItemType(rewardId):getWeight() then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end
	if not player:addItem(rewardId, 1) then
		return true
	end
	player:setStorageValue(done, 3)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format("You have found a %s.", ItemType(rewardId):getName()))
	toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	return true
end

action:uid(9008, 9009, 9010, 9011)
action:register()
