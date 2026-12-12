-- Grounded quest chests, batch B (quest-grounding/CROSS-MATCH.md
-- 2026-12-12; >=2 era families per datum; packs are candidates).
--
-- Audit of serving World.otbm at witness positions: all six quests
-- already carry aid-2000 containers with exact modern contents, so
-- the generic handler (quests.lua, storage = serving uid) already
-- claims Silver Amulet (32506,32269,9) uid1246 {3054}, Steel Helmet
-- (32462,31947,4) uid1273 {3351} (103-gold part absent era-side, not
-- wired), Time Ring chests (33038..40,32171,9) uid50060/61/62
-- {3076}/{3053}/{3082}, Troll Cave (33143,31719,10) uid9220 {3083}
-- + (33143,31721,10) uid9219 {3372}, and Fire Axe second chest
-- (33078,31657,11) uid9218 bag{3098,3085,3028x7}. No canonical
-- storage exists for those in storages.lua; serving-uid storage
-- stands (batch A convention).
--
-- Missing were the two script-grounded datum storages, wired here
-- batch-C style: this uid-registered handler (uid wins over aid)
-- claims the SAME map contents and additionally sets the datum
-- storage. No contents invented; counts read from the map.
--   Shaman Treasure: box (33089,32030,9) uid50048 contents
--     bag{magic lightwand 3046, axe ring 3092, blank rune 3147}.
--     Era: uid7451 orcshaman.lua storage39784, reward
--     bag1987+2162+2208+2260 name-converted. Alternate chest
--     (33127,31885,9) unadjudicated -- NOT wired here.
--   Fire Axe: bones (33084,31651,12) uid9139 contents fire axe
--     3320. Era: uid14260 fire_axe.lua storage14260 item2432
--     name-converted. (Legacy stamped uid15091/15092 pair elsewhere
--     keeps its own storages; untouched.)

local extraStorage = {
	[50048] = 39784,
	[9139] = 14260,
}

local action = Action()
function action.onUse(player, chest, fromPosition, target, toPosition, isHotkey)
	local questId = chest:getUniqueId()
	if not questId then
		return false
	end

	local extra = extraStorage[questId]
	if player:getStorageValue(questId) ~= -1
			or (extra and player:getStorageValue(extra) ~= -1) then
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

action:uid(50048, 9139)
action:register()
