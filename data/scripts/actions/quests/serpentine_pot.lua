-- Serpentine Tower Quest: Pot on Fire -> Magic Forcefield
-- (White Pearl Quest, Ankrahmun)
--
-- Wiki behavior:
--   "In the room north, place a Pot on the open fire in the room.
--    This will activate the Magic Forcefield on the east side of the room,
--    so that it teleports you into the quest room."
--
-- Mechanism:
--   Player uses Pot (2562) on an open fire -> magic forcefield (1387,
--   teleport) is created at FORCEFIELD_POS, destination set to QUEST_ROOM_POS.
--   Player steps into forcefield -> teleported to quest room with the chest.
--
-- CONFIG: set these when the Serpentine Tower is mapped.
--   Serpentine Tower is SE of Ankrahmun depot. North room, ground floor.
local POT_ITEMID = 2562
local FORCEFIELD_ITEMID = 1387 -- magic forcefield (teleport)

-- TODO(map): set actual Serpentine Tower coordinates
local FORCEFIELD_POS = Position(0, 0, 0) -- east side of north room, ground floor
local QUEST_ROOM_POS = Position(0, 0, 0) -- quest room with chest uid 15040

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	-- Only trigger when using a pot on a fire
	if item:getId() ~= POT_ITEMID then
		return false
	end

	-- Target should be an open fire (fire/campfire variants)
	local targetId = target and target:getId() or 0
	local isFire = targetId == 1487 -- fire
		or targetId == 1423 or targetId == 1428 -- campfire (lit)
	if not isFire then
		return false
	end

	-- Positions not configured yet (map gap) -> inform, don't crash
	if FORCEFIELD_POS.x == 0 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The pot sizzles on the fire, but nothing happens yet.")
		return true
	end

	-- Remove the pot (consumed in the ritual)
	player:removeItem(POT_ITEMID, 1)

	-- Create the magic forcefield teleport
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

action:id(2562)
action:register()
