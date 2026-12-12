-- Grounded quest chests, batch C (quest-grounding/CROSS-MATCH.md
-- 2026-12-12; >=2 era families per datum; packs are candidates).
--
-- Serving map already carries these containers aid 2000 with contents;
-- the generic handler (quests.lua) claims them with storage = uid but
-- never sets the canonical quest storages, and nothing set the
-- Explorer Brooch hand-in gate. This uid-registered handler (uid wins
-- over aid, src/actions.cpp getAction) claims the SAME map contents
-- and additionally sets the canonical storage. No contents are
-- invented here: contents are read from the map, counts included.
--
--   Emperor's Cookies: chests (32605,31908,3) uid4001 key2970 aid3800,
--     (32648,31905,3) uid4002 bag{cookie130 x?, key2970 aid3801},
--     (32599,31923,6) uid4003 key2970 aid3802. Era: otx2 uid21979-81
--     same pos, angelion same pos contents copper key/bag/copper key.
--     Cookie count inside bag unresolved era-side; map count stands.
--     Canonical Cookies storage 40031 set on the bag chest only.
--     Door half NOT wired here: serving doors are closed-form (open
--     keyless); locked-form stamp held for map/cache window.
--   Explorer Brooch: dead human (32636,31873,10) uid2281 contents
--     explorer brooch 4871. Era: otservme-fam+s3kk+otx2 uid8900
--     explorer.lua storage8900; angelion same pos contents 4873
--     (era) = 4871 serving by name. Setter: claim sets
--     ExplorerSociety.ExplorerBrooch (40659) = 1, the value
--     Angus/Mortimer hand-in reads. Hand-in reward absent era-side;
--     existing NPC script grants nothing beyond storage = 2, left as is.
--   Ornamented Shield: skeleton (32778,32282,11) uid9202 contents
--     bag{ornamented shield3424, crystal key2971 aid3702, spike
--     sword3271, dragon necklace3085, might ring3048, time ring3053,
--     black book2821, garlic necklace3083}. Era contents
--     bag{2524,2090,2383,2201,2164,2169,1955,2199} name-converted to
--     serving ids; serving map contents match exactly. Canonical
--     storage 40006 set on claim.
--   Panpipe: chest (32644,32131,8) uid19912 contents bag{panpipes
--     2953, 3050, 3033} as already on serving map. Era: otx2 uid21977
--     same pos, angelion same pos contents bag; panpipe inside bag
--     UNCONFIRMED era-side, contents not invented or altered here.
--     Canonical storage 40036 set on claim. Second chest
--     (32652,32107,7) era uid21978: serving tile holds item 1777
--     with no aid/uid and era contents unknown -- HELD, not wired.
--   Plate Armor: coffin (33327,32182,7) aid5556, empty, no uid.
--     Era contents absent in both witnesses -- HELD, not wired here.

local extraStorage = {
	[4002] = Storage.Quest.U6_1.EmperorsCookies.Rewards.Cookies,
	[2281] = Storage.Quest.U7_6.ExplorerSociety.ExplorerBrooch,
	[9202] = Storage.Quest.PreU6_0.OrnamentedShield.Rewards.OrnamentedShield,
	[19912] = Storage.Quest.U6_1.Panpipe.Rewards.Panpipe,
}

local action = Action()
function action.onUse(player, chest, fromPosition, target, toPosition, isHotkey)
	local questId = chest:getUniqueId()
	if not questId then
		return false
	end

	if player:getStorageValue(questId) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local items = chest:getItems()
	if #items == 0 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local totalWeight = 0
	for _, item in pairs(items) do
		totalWeight = totalWeight + item:getWeight()
	end
	if player:getFreeCapacity() < totalWeight then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	player:setStorageValue(questId, 1)
	local extra = extraStorage[questId]
	if extra then
		player:setStorageValue(extra, 1)
	end
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
		string.format("You have found %s.", chest:getContentDescription()))
	for _, item in pairs(items) do
		player:addItemEx(item:clone(), true)
	end
	return true
end

action:uid(4001, 4002, 4003, 2281, 9202, 19912)
action:register()
