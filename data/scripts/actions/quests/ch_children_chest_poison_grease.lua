-- Children of the Revolution — adapted from Canary v3.6.1 (DETACHED HEAD fe0f932c).
-- Canary sources: actions_mission3_chest.lua, actions_mission3_poison_water.lua,
--   actions_mission4_grease_oil.lua.
-- Translation: Canary Storage.Quest.U8_54.ChildrenOfTheRevolution.* (42601-42615)
--   -> serving FLAT family Storage.Quest.U8_54.ChildrenOfTheRevolution.* (600009-600019),
--   because the serving Zalamon NPC (data/npc/scripts/Zalamon.lua) reads ONLY
--   the flat family. No new storage key. No quests.xml edit (entry already
--   exists on the 42601 display family; display fork is coordinator-owned).
-- Item correction vs branch p1p2_children_revolution.lua: branch binds legacy
--   fork ids 10760 (poison) / 11106 (grease) from the DISABLED legacy Black
--   Bert, and its chest never gives the poison. The SERVING crystal Black
--   Bert sells 10183 (flask of poison) / 10189 (flask of extra greasy oil)
--   — the Canary ids, present in our OTB (USEABLE/PICKUPABLE/MOVEABLE).
--   This file uses the Canary ids. Branch file must be retired if this
--   deploys (same :uid(3164) + same questline numbers would double-fire).
local C = Storage.Quest.U8_54.ChildrenOfTheRevolution

-- Mission 3 chest (uid 3164, tile (33318,31410,8) item 2472 chest).
local chest = Action()
function chest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(C.Questline) == 9 then
		player:setStorageValue(C.Questline, 10)
		player:addItem(10183, 1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a flask of poison.")
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The chest is empty.")
	end
	return true
end
chest:uid(3164)
chest:register()

-- Mission 3 poison: use flask 10183 on rice-field water (aid 8012, 22 tiles,
-- item 10133 rice). Q10 -> 11, Mission03 = 2, flask consumed.
local poison = Action()
function poison.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target.actionid ~= 8012 then
		return false
	end
	if player:getStorageValue(C.Questline) == 10 then
		player:setStorageValue(C.Questline, 11)
		player:setStorageValue(C.Mission03, 2)
		item:remove()
		player:say("The rice has been poisoned. This will weaken the Emperor's army significantly. Return and tell Zalamon about your success.", TALKTYPE_MONSTER_SAY)
	end
	return true
end
poison:id(10183)
poison:register()

-- Mission 4 grease: use oil 10189 on a lever (aid 8013, 5 tiles at
-- (33349,31123-31127,5)). Q13 -> 14, Mission04 = 4, oil consumed.
-- Dispatch note: used item is the oil (:id), the a149 lever-puzzle handler
-- is :aid(8013) on the lever itself — different used items, no key clash.
-- Prover run must confirm both fire in their own contexts (see PROOF.md).
local grease = Action()
function grease.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target.actionid ~= 8013 then
		return false
	end
	if player:getStorageValue(C.Questline) == 13 then
		player:setStorageValue(C.Questline, 14)
		player:setStorageValue(C.Mission04, 4)
		item:remove()
		player:say("Due to being extra greasy, the leavers can now be moved.", TALKTYPE_MONSTER_SAY)
	end
	return true
end
grease:id(10189)
grease:register()
