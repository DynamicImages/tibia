-- The Hidden City of Beregar: ore-wagon family (aids 50098-50109).
-- One Action object per aid (Batch 1 lesson: multi-aid binds failed
-- to fire); all share the destination table and the gate below.
-- Gate is the fork OreWagon flag == 1, else the gate message.
-- CART-ONLY GUARD: aid 50109 also stamps rock ground 295 at
-- (32571, 31508, 9), which is inert on use — only cart items
-- (7131/7132) teleport. The real 50109 cart is 7131 at
-- (32615, 31514, 9) with rail 7122 on the tile.
-- Aid 50105/50106 tiles here are Beregar carts (7132/7131), not POI
-- switches: the POI-batch name collision does not apply to any tile
-- on our map (full scan shows no POI tile carrying these aids).
local BER = Storage.Quest.U8_4.TheHiddenCityOfBeregar

local DESTINATIONS = {
	[50098] = Position(32687, 31470, 13),
	[50099] = Position(32600, 31504, 13),
	[50100] = Position(32604, 31338, 11),
	[50101] = Position(32611, 31513, 9),
	[50102] = Position(32652, 31507, 10),
	[50103] = Position(32692, 31501, 11),
	[50104] = Position(32687, 31470, 13),
	[50105] = Position(32687, 31470, 13),
	[50106] = Position(32687, 31470, 13),
	[50107] = Position(32580, 31487, 9),
	[50108] = Position(32687, 31470, 13),
	[50109] = Position(32617, 31514, 9),
}

local function useWagon(player, item, destination)
	if item:getId() ~= 7131 and item:getId() ~= 7132 then
		return true
	end
	if player:getStorageValue(BER.OreWagon) == 1 then
		player:teleportTo(destination)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You don't know how to use this yet.")
	end
	return true
end

local wagon50098 = Action()
function wagon50098.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	return useWagon(player, item, DESTINATIONS[50098])
end
wagon50098:aid(50098)
wagon50098:register()

local wagon50099 = Action()
function wagon50099.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	return useWagon(player, item, DESTINATIONS[50099])
end
wagon50099:aid(50099)
wagon50099:register()

local wagon50100 = Action()
function wagon50100.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	return useWagon(player, item, DESTINATIONS[50100])
end
wagon50100:aid(50100)
wagon50100:register()

local wagon50101 = Action()
function wagon50101.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	return useWagon(player, item, DESTINATIONS[50101])
end
wagon50101:aid(50101)
wagon50101:register()

local wagon50102 = Action()
function wagon50102.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	return useWagon(player, item, DESTINATIONS[50102])
end
wagon50102:aid(50102)
wagon50102:register()

local wagon50103 = Action()
function wagon50103.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	return useWagon(player, item, DESTINATIONS[50103])
end
wagon50103:aid(50103)
wagon50103:register()

local wagon50104 = Action()
function wagon50104.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	return useWagon(player, item, DESTINATIONS[50104])
end
wagon50104:aid(50104)
wagon50104:register()

local wagon50105 = Action()
function wagon50105.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	return useWagon(player, item, DESTINATIONS[50105])
end
wagon50105:aid(50105)
wagon50105:register()

local wagon50106 = Action()
function wagon50106.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	return useWagon(player, item, DESTINATIONS[50106])
end
wagon50106:aid(50106)
wagon50106:register()

local wagon50107 = Action()
function wagon50107.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	return useWagon(player, item, DESTINATIONS[50107])
end
wagon50107:aid(50107)
wagon50107:register()

local wagon50108 = Action()
function wagon50108.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	return useWagon(player, item, DESTINATIONS[50108])
end
wagon50108:aid(50108)
wagon50108:register()

local wagon50109 = Action()
function wagon50109.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	return useWagon(player, item, DESTINATIONS[50109])
end
wagon50109:aid(50109)
wagon50109:register()
