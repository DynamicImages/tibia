-- The Hunt for the Sea Serpent Quest: ship teleports (Canary adaptation).
-- Source: canary-src @ fe0f932c (v3.6.1 pin),
--   data-otservbr-global/scripts/quests/the_hunt_for_the_sea_serpent/movements_teleports.lua
--   (verbatim copy under originals/movements_teleports.lua).
-- Adaptations for our 8.6 tree (3, all stated):
-- 1. Helmet list restricted to { 5460 } (helmet of the deep). Canary also
--    accepts 11585 and 13995; both are ABSENT from our data/items/items.xml
--    (later helmet variants), so accepting them would gate on items no
--    player can hold. Same restriction as the serving
--    data/scripts/movements/others/yalahar_quara_vortex.lua (comment there:
--    "only 5460 (helmet of the deep) exists").
-- 2. Canary's 4th teleport (31939, 31050, 6) -> (31912, 31187, 9), the
--    cave entry, is WITHHELD, not adapted: the destination column is VOID
--    on our map (no tile at any floor 0-15; the whole block
--    x 31900-31930, y 31170-31200, z 7-10 is empty in the branch OTBM
--    scan model, while neighbouring serpent-ground tiles parse fine).
--    Teleporting a player there would strand them. The window must NOT
--    stage this branch until a map stamp supplies the cave entrance; the
--    withheld entry is recorded in NOTES.md §4 as NO-GO (map-blocked).
-- 3. Canary's 3rd teleport (31938, 31041, 6) -> (31938, 31041, 8), the
--    helmet-gated dive, is WITHHELD, not adapted: the trigger tile on our
--    map holds ONLY wooden-roof items (571 x2) and NO ground item, so it
--    is unwalkable -- prover walks onto it from the west are cancelled
--    ("Sorry, not possible.") and from the south do not move at all, and
--    the east/north neighbours are void, so no approach reaches the
--    handler (runs 3-4; run1/run2 "bounce" results for this tile were
--    vacuous and are retracted in PROOF.md). The dive branch must NOT
--    ship until the map gives that tile walkable ground; staging it now
--    would be dead code that looks live.
--    Everything else below is Canary-verbatim. No new storage keys:
--    the gate reads QuestLine 41685, already in storages.lua (U8_2).
-- WINDOW NOTE: stage as a NEW file under data/scripts/movements/quests/
-- (no existing movement binds these positions; grep for 31046/31041/31050
-- in data/scripts/movements/ returns nothing).
local TheHuntForTheSeaSerpent = Storage.Quest.U8_2.TheHuntForTheSeaSerpent
local config = {
	{ teleportPos = { x = 31943, y = 31046, z = 7 }, destination = Position(31943, 31045, 2) },
	{ teleportPos = { x = 31943, y = 31046, z = 2 }, destination = Position(31943, 31044, 7) },
	-- WITHHELD (unwalkable trigger tile, see header):
	-- { teleportPos = { x = 31938, y = 31041, z = 6 }, destination = Position(31938, 31041, 8), condition = TheHuntForTheSeaSerpent.QuestLine },
	-- WITHHELD (map-void destination, see header):
	-- { teleportPos = { x = 31939, y = 31050, z = 6 }, destination = Position(31912, 31187, 9), condition = TheHuntForTheSeaSerpent.QuestLine },
}

local teleports = MoveEvent()
function teleports.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	for b = 1, #config do
		if player:getPosition() == Position(config[b].teleportPos) then
			if config[b].condition then
				if player:getStorageValue(config[b].condition) == 2 then
					if player:getSlotItem(CONST_SLOT_HEAD) then
						if table.contains({ 5460 }, player:getSlotItem(CONST_SLOT_HEAD).itemid) then
							player:teleportTo(config[b].destination)
							player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
						else
							player:teleportTo(fromPosition)
							player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
							player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have to wear a helmet of the deep.")
						end
					else
						player:teleportTo(fromPosition)
						player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
						player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have to wear a helmet of the deep.")
					end
				else
					player:teleportTo(fromPosition)
					player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
					player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You are not yet at the right spot.")
				end
			else
				player:teleportTo(config[b].destination)
				player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
			end
		end
	end
	return true
end

for a = 1, #config do
	teleports:position(config[a].teleportPos)
end
teleports:register()
