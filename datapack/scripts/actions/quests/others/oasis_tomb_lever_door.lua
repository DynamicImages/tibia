-- Oasis Tomb - lever and gate (actionid 12107)
-- Three switches and the door in Mahatheb's tomb all carry actionid
-- 12107. Pulling a switch is a guess: one time in three the carrot
-- appears beside the switch and the door opens; a wrong guess and the
-- carrot "changes to the hat". Pulling the switch back closes the
-- door again.
--
-- Ported 2026-10-23 from extracted-7.4 (7.4 Full Global
-- tibiaservers.net, data/actions/scripts/hota/OasisTombLeverDoor.lua,
-- bound there to actionid 12107 - the same stamp our World.otbm carries
-- on all four tiles, verified against a fresh map dump: switches item
-- 2772 at (33118, 32761-32763, 14), door item 1662 at
-- (33122, 32765, 14)). Neither angelion-86 nor orts2 binds this
-- actionid (their 12107 is a Helmet of the Ancients storage id).
-- Item translation to this fork's space, by name: lever 1945/1946 =
-- switch 2772/2773; the shelf's created item 2684 = carrot 3595; the
-- door is this map's own item 1662 (closed door), whose open form is
-- its items.xml transformUseTo (1244). Two adaptations for this map:
-- the shelf script removed whatever item sat west of its single lever
-- (that tile is bare floor here, so the carrot is simply created
-- there), and the door transform is explicit because this map stamps
-- a real door item with the same actionid (the shelf pack's door was
-- the removed item).
-- Correction 2026-10-23: an early region dump misread the door item
-- as 1666 (gate of expertise); a full attr-level re-parse of
-- World.otbm - agreeing with the absence census - shows 1662.

local SWITCH_OFF = 2772
local SWITCH_ON = 2773
local CARROT = 3595
local GATE_CLOSED = 1662
local GATE_OPEN = 1244
local gatePosition = Position(33122, 32765, 14)

local function getGateItem()
	local tile = Tile(gatePosition)
	if not tile then
		return nil
	end
	return tile:getItemById(GATE_CLOSED) or tile:getItemById(GATE_OPEN)
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	-- The gate itself carries the same actionid; leave it alone here.
	if item:getId() ~= SWITCH_OFF and item:getId() ~= SWITCH_ON then
		return true
	end

	local gate = getGateItem()

	if item:getId() == SWITCH_ON then
		item:transform(SWITCH_OFF)
		if gate and gate:getId() == GATE_OPEN then
			gate:transform(GATE_CLOSED)
		end
		return true
	end

	item:transform(SWITCH_ON)
	if math.random(1, 3) == 1 then
		if gate and gate:getId() == GATE_CLOSED then
			gate:transform(GATE_OPEN)
		end
		local westPosition = Position(item:getPosition().x - 1, item:getPosition().y, item:getPosition().z)
		local westTile = Tile(westPosition)
		if westTile and not westTile:getItemById(CARROT) then
			Game.createItem(CARROT, 1, westPosition)
		end
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You found the carrot! The door is open!")
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "you guess wrong! Take this! Carrot changed now the Hat!")
	end
	return true
end

action:aid(12107)
action:register()
