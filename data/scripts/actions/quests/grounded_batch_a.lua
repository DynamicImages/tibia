-- Grounded batch A (2026-12-12, quest-grounding/CROSS-MATCH.md).
-- Audit of serving World.otbm (md5 150c829b) at witness positions:
--   Barbarian Axe: boxes aid 2000 but contents SWAPPED vs datum and
--     angelion-convention uids: (33184,31945,11) uid 9147 holds
--     barbarian axe 3317, datum scimitar uid 1452; (33185,31945,11)
--     uid 9146 holds scimitar 3307, datum barbarian axe uid 1451.
--   Orc Fortress: boxes aid 2000 uids 50035-50037; (32980,31727,9)
--     knight axe 3318 matches datum uid 43987, but (32981,31727,9)
--     holds knight armor 3370 (datum fire sword uid 43981) and
--     (32985,31727,9) holds fire sword 3280 (datum knight armor
--     uid 43985) -- swapped pair.
-- Handler-given datum rewards (modern ids by name, ITEM-ID-SCHEME.md)
-- instead of a map-contents stamp, which cannot deploy without its
-- matching cache (W50 rule). Storage = datum uid; legacy generic
-- storage (= serving uid) also checked so prior claimants cannot
-- re-claim. All other batch A quests already wired via generic
-- aid-2000 handler with exact contents (Berserker uid 50041 bag
-- {3x3026, 77+98x3031}, Edron Goblin uid 9216/9215, Iron Hammer
-- uid 50074, Poison Daggers uid 9141 backpack {30x3448, 2x3299}).

local rewards = {
	[9147] = { storage = 1452, item = 3307 }, -- scimitar
	[9146] = { storage = 1451, item = 3317 }, -- barbarian axe
	[50035] = { storage = 43987, item = 3318 }, -- knight axe
	[50036] = { storage = 43981, item = 3280 }, -- fire sword
	[50037] = { storage = 43985, item = 3370 }, -- knight armor
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local uid = item:getUniqueId()
	local reward = rewards[uid]
	if not reward then
		return false
	end
	if player:getStorageValue(reward.storage) ~= -1
			or player:getStorageValue(uid) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end
	local itemType = ItemType(reward.item)
	if player:getFreeCapacity() < itemType:getWeight() then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end
	if not player:addItem(reward.item, 1) then
		return false
	end
	player:setStorageValue(reward.storage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
		"You have found a " .. itemType:getName() .. ".")
	return true
end

action:uid(9146, 9147, 50035, 50036, 50037)
action:register()
