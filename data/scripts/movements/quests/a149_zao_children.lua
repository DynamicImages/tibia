-- A149 B3 — Children of the Revolution stepins + Zztonezz lever puzzle (Zao)
-- Aids: 8009, 8010, 8011 (stepins), 8013 (lever action)
-- Source mechanism: research-inputs/orts2 data/scripts/movements/quests/children_of_the_revolution.lua
--   (mechanism paraphrased; orts2 Player(cid) idiom modernized).
-- Fork storage keys (verified in mateuzkl-86 data/lib/core/storages.lua,
-- the FLAT family the serving Zalamon NPC uses — NOT the Quest.U8_54
-- 42601+ equivalents, which Zalamon does not read):
--   Storage.Quest.U8_54.ChildrenOfTheRevolution.Questline = 600015,
--   Mission02 = 600011, Mission04 = 600013,
--   SpyBuilding01 = 600016, SpyBuilding02 = 600017, SpyBuilding03 = 600018
-- Fork itemid notes:
--   * Lever pair is 9125 <-> 9126 (both "lever" on the fork), NOT orts2's
--     10044/10045 (absent from fork items.xml). Lever tiles confirmed on
--     the live map: 9125 aid 8013 x5 at (33349, 31123-31127, 5).
--   * MAP-INCOMPLETE (8013): the pass ground list [10856, 10853, 10855,
--     10850] is absent from fork items.xml, and the target-row tiles
--     (33352-33355, 31126, 5) hold NO items at all on the live map
--     (source-row grounds are debris 6380/6381/6377/6375). The mechanism
--     is ported faithfully with nil guards, but the puzzle CANNOT complete
--     on the current map. Mapper item: restore target-row grounds and
--     identify the fork pass-ground set. Do NOT invent a pass list.
--   * The grease-oil step (Questline 13 -> 14, item 11106 on a lever) is a
--     separate use-on-lever action, NOT aid 8013, and is out of this file.
-- One MoveEvent per aid; one Action for 8013.

-- Spy stepins: first visit to each building increments Mission02 and marks
-- the building visited, with the building's line.
local spyBuildings = {
	[8009] = { key = Storage.Quest.U8_54.ChildrenOfTheRevolution.SpyBuilding01, text = "An impressive ammount of fish is stored here." },
	[8010] = { key = Storage.Quest.U8_54.ChildrenOfTheRevolution.SpyBuilding02, text = "A seemingly endless array of weapon stretches before you into the darkness." },
	[8011] = { key = Storage.Quest.U8_54.ChildrenOfTheRevolution.SpyBuilding03, text = "These barracks seem to be home for quite a lot of soldiers." },
}

local function spyStepIn(aid)
	local stepIn = MoveEvent()
	function stepIn.onStepIn(creature, item, position, fromPosition)
		local player = creature:getPlayer()
		if not player then
			return true
		end
		local building = spyBuildings[aid]
		if player:getStorageValue(building.key) < 1 then
			player:setStorageValue(Storage.Quest.U8_54.ChildrenOfTheRevolution.Mission02, player:getStorageValue(Storage.Quest.U8_54.ChildrenOfTheRevolution.Mission02) + 1)
			player:setStorageValue(building.key, 1)
			player:say(building.text, TALKTYPE_MONSTER_SAY)
		end
		return true
	end
	stepIn:aid(aid)
	stepIn:register()
end

spyStepIn(8009)
spyStepIn(8010)
spyStepIn(8011)

-- 8013: Zztonezz lever puzzle. Levers sit at (33349, 31123-31127, 5);
-- lever index = lever y - 31122 (1-5). Each pull rearranges the target-row
-- grounds (33352-33355, 31126, 5) from the source-row grounds
-- (33355-33358, 31126, 7) per the permutation for that lever. When the
-- rearranged row matches the pass order, Questline -> 17, Mission04 -> 5,
-- and the used lever flips. Gate: Questline must be 14, else
-- "The lever does not budge."
local leverChange = {
	[1] = { 1, 3, 2, 4 },
	[2] = { 2, 1, 3, 4 },
	[3] = { 2, 3, 1, 4 },
	[4] = { 3, 2, 4, 1 },
	[5] = { 4, 2, 1, 3 },
}
local passOrder = { 10856, 10853, 10855, 10850 }
local sourceRow = { Position(33355, 31126, 7), Position(33356, 31126, 7), Position(33357, 31126, 7), Position(33358, 31126, 7) }
local targetRow = { Position(33352, 31126, 5), Position(33353, 31126, 5), Position(33354, 31126, 5), Position(33355, 31126, 5) }

local zztonezzLevers = Action()
function zztonezzLevers.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.Quest.U8_54.ChildrenOfTheRevolution.Questline) ~= 14 then
		player:say("The lever does not budge.", TALKTYPE_MONSTER_SAY)
		return true
	end
	local lever = toPosition.y - 31122
	if lever < 1 or lever > 5 then
		return true
	end
	local tmp = {}
	for i = 1, 4 do
		local ground = Tile(sourceRow[i]):getGround()
		tmp[i] = ground and ground:getId() or 0
	end
	local permutation = leverChange[lever]
	for i = 1, 4 do
		local ground = Tile(targetRow[i]):getGround()
		if ground then
			ground:transform(tmp[permutation[i]])
			targetRow[i]:sendMagicEffect(CONST_ME_POFF)
		end
	end
	local pass = 0
	for i = 1, 4 do
		local ground = Tile(targetRow[i]):getGround()
		if ground and ground:getId() == passOrder[i] then
			pass = pass + 1
		end
	end
	if pass == 4 then
		player:setStorageValue(Storage.Quest.U8_54.ChildrenOfTheRevolution.Questline, 17)
		player:setStorageValue(Storage.Quest.U8_54.ChildrenOfTheRevolution.Mission04, 5)
		player:say("After a cracking noise a deep humming suddenly starts from somewhere below.", TALKTYPE_MONSTER_SAY)
		item:transform(item:getId() == 9125 and 9126 or 9125)
	end
	return true
end
zztonezzLevers:aid(8013)
zztonezzLevers:register()
