-- The Spirit Will Get You Quest (run943): three faded last will
-- (11544) quest boxes in the Souleater Mountains ruins. Positions
-- retrieved from TibiaWiki spoiler mapper links (tibiaworkshop.com
-- mirror, 2026-12-20): box1 upstairs near ramp, box2 south stairs
-- up, chest3 south ramp down. Serving-map tile contents at these
-- positions are NOT yet verified (OTBM dump OOM run943) and no
-- prover proof exists yet; handler is position-bound so it is
-- inert everywhere else. One will per chest per player, only
-- while the mission is accepted (Questline 42967 == 1).
local Spirit = Storage.Quest.U8_6.TheSpiritWillGetYou

local willChests = {
	["33177,31021,5"] = Spirit.Chest01,
	["33161,31056,4"] = Spirit.Chest02,
	["33166,31056,6"] = Spirit.Chest03,
}

local willAction = Action()
function willAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local key = toPosition.x .. "," .. toPosition.y .. "," .. toPosition.z
	local storage = willChests[key]
	if not storage then
		return false
	end
	if player:getStorageValue(Spirit.Questline) ~= 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end
	if player:getStorageValue(storage) == 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end
	local itemType = ItemType(11544)
	if player:getFreeCapacity() < itemType:getWeight() then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end
	if not player:addItem(11544, 1, false) then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHROOM)
		return true
	end
	player:setStorageValue(storage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a faded last will.")
	return true
end
-- box 119/2469/2473, chest 2472/2480/2481/2482 (items.xml names);
-- exact serving tile item ids unverified, position gate decides.
willAction:id(119, 2469, 2473, 2472, 2480, 2481, 2482)
willAction:register()
