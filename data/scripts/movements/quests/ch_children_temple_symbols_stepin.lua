-- Children of the Revolution — adapted from Canary v3.6.1.
-- Canary sources: movements_temple.lua (MoveEvent :uid(3163) stepin),
--   movements_symbol.lua (MoveEvent :position(33357,31123,5) stepin).
-- Translation: Canary U8_54 family -> serving FLAT family (see
--   ch_children_chest_poison_grease.lua header). No new storage key.
-- TRIGGER-TYPE NOTE (prover must settle): branch p1p2_children_revolution.lua
--   binds the SAME uids as Actions (:uid(3163) onUse, :uid(3166) onUse).
--   Both tiles are item 10180 (Canary "groud" — a ground tile). MoveEvent
--   and Action registries are separate, so both forms coexist in the
--   prover tree; the run tests stepin and use independently and the
--   window keeps whichever trigger the game actually honours (or both —
--   they set identical values under identical guards, so double-fire
--   is idempotent, not corrupting).
local C = Storage.Quest.U8_54.ChildrenOfTheRevolution

-- Mission 1 temple: step onto (33177,31193,7) (uid 3163, item 10180).
-- Q4 -> 5, Mission01 = 2.
local temple = MoveEvent()
function temple.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(C.Questline) == 4 then
		player:setStorageValue(C.Mission01, 2)
		player:setStorageValue(C.Questline, 5)
		player:say("The temple has been corrupted and is lost. Zalamon should be informed about this as soon as possible.", TALKTYPE_MONSTER_SAY)
	end
	return true
end
temple:type("stepin")
temple:uid(3163)
temple:register()

-- Mission 4 symbols: step onto (33357,31123,5) (uid 3166, item 10180).
-- First visit with Mission03 >= 2 -> Mission04 = 2, StrangeSymbols = 1.
local symbol = MoveEvent()
function symbol.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(C.StrangeSymbols) < 1 and player:getStorageValue(C.Mission03) >= 2 then
		player:setStorageValue(C.Mission04, 2)
		player:setStorageValue(C.StrangeSymbols, 1)
		player:say("A part of the floor before you displays an arrangement of strange symbols.", TALKTYPE_MONSTER_SAY)
	end
	return true
end
symbol:type("stepin")
symbol:position({ x = 33357, y = 31123, z = 5 })
symbol:register()
