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
--     (32648,31905,3) uid4002 bag{cookie130 x7, key2970 aid3801,
--     cookie130 x20}, (32599,31923,6) uid4003 key2970 aid3802.
--     Cookie count 27 = 20+7 SETTLED 2026-12-13 (held-legs packet
--     section 2: angelion map bag{7,key3801,20} + otx2 handler same,
--     wiki agrees); serving map bag verified exact 7/3801/20 by
--     read-only scan, no map stamp. Canonical Cookies storage 40031
--     set on the bag chest only. Locked doors stamped live W50.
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
--     2953, power ring 3050, small amethyst 3033 x2} verified exact
--     on serving map 2026-12-13. Era: angelion bag{2074,2166,2150x2}
--     + otx2 handler same (held-legs packet section 3); canonical
--     storage 40036 set on claim. No second reward chest exists:
--     otx2 uid21978 at (32652,32107,7) is the Key 4055 source, NOT
--     stamped (single-family pos). Key source wired instead on the
--     two-family rock: item1632 aid4055 already stamped serving map
--     at (32643,32128,8) (angelion+otx2 pos/aid, wiki hollow rock);
--     aid handler below grants silver key 2969 aid4055 once per
--     character. Claim storage 21978 = CANDIDATE-ID (otx2 uid number
--     reused as serving-assigned storage; no grade rests on it).
--   Plate Armor: coffin (33327,32182,7) aid5556, empty, no uid.
--     Era contents absent in both witnesses -- HELD, not wired here.
--   Lone Medusa (2026-12-14 census-missing-A): skeleton
--     (32406,32764,1) uid50078 aid2000 contents black pearl3027 x4
--     on serving map. Era grounded >=3 fams pos+contents: otservme-fam
--     + s3kk map uid51140 contents 2144x4, angelion map uid50078
--     contents 2144x4, otx2 handler [51140] {2144x4} (parsers/out
--     *-map.json; otx2 quests.lua Lone Medusa block). Canonical
--     storage U8_5.LoneMedusa (42503) set on claim.

local extraStorage = {
	[4002] = Storage.Quest.U6_1.EmperorsCookies.Rewards.Cookies,
	[2281] = Storage.Quest.U7_6.ExplorerSociety.ExplorerBrooch,
	[9202] = Storage.Quest.PreU6_0.OrnamentedShield.Rewards.OrnamentedShield,
	[19912] = Storage.Quest.U6_1.Panpipe.Rewards.Panpipe,
	[50078] = Storage.Quest.U8_5.LoneMedusa,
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

action:uid(4001, 4002, 4003, 2281, 9202, 19912, 50078)
action:register()

-- Panpipe Key 4055 rock (32643,32128,8) item1632 aid4055: grant
-- silver key 2969 aid4055 once per character (storage 21978,
-- CANDIDATE-ID, see header). Era grant datum: otx2 handler
-- [21978] {2088 silver key aid4055}; rock pos/aid two-family.
local panpipeKeyStorage = 21978
local keyAction = Action()
function keyAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(panpipeKeyStorage) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	if player:getFreeCapacity() < ItemType(2969):getWeight() then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	local key = player:addItem(2969, 1)
	if not key then
		return true
	end
	key:setActionId(4055)
	player:setStorageValue(panpipeKeyStorage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a silver key.")
	return true
end

keyAction:aid(4055)
keyAction:register()

-- Plate Armor / Ghostship coffin (33327,32182,7) serving item2474
-- aid5556 empty. Era: angelion map same pos/item1742 aid5556 +
-- storages.lua GhostShipQuest=5556; otx2 map same pos/item1742
-- uid21964 aid2001 + quests.lua [21964] plate armor era2463 x1
-- storage21964. BR + fandom spoilers: use coffin, receive plate
-- armor. Serving plate armor = 3357 by name. Grant once, storage
-- 5556 (angelion/orts2 key value; no serving consumer collision).
local plateArmorAction = Action()
function plateArmorAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(5556) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end
	if player:getFreeCapacity() < ItemType(3357):getWeight() then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end
	if not player:addItem(3357, 1) then
		return true
	end
	player:setStorageValue(5556, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a plate armor.")
	return true
end

plateArmorAction:aid(5556)
plateArmorAction:register()
