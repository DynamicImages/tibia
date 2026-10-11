-- RevScript of data/actions/scripts/quests/serpentine_pot.lua.
-- Serpentine Tower Quest: Pot (2562) on open fire -> magic forcefield teleport.

local POT_ITEMID = 2562
local FORCEFIELD_ITEMID = 1387

-- TODO(map): set actual Serpentine Tower coordinates when mapped
local FORCEFIELD_POS = Position(0, 0, 0)
local QUEST_ROOM_POS = Position(0, 0, 0)

local serpentinePot = Action()

function serpentinePot.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getId() ~= POT_ITEMID then
		return false
	end

	local targetId = target and target:getId() or 0
	local isFire = targetId == 1487
		or targetId == 1423 or targetId == 1428
	if not isFire then
		return false
	end

	if FORCEFIELD_POS.x == 0 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The pot sizzles on the fire, but nothing happens yet.")
		return true
	end

	player:removeItem(POT_ITEMID, 1)

	local tile = Tile(FORCEFIELD_POS)
	if tile then
		local field = Game.createItem(FORCEFIELD_ITEMID, 1, FORCEFIELD_POS)
		if field then
			field:setDestination(QUEST_ROOM_POS)
		end
	end

	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "A magic forcefield shimmers into existence.")
	return true
end

-- Registered on pot item id; fires when pot is used (target = fire)
serpentinePot:id(POT_ITEMID)
serpentinePot:register()
