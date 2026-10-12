-- The Pits of Inferno Quest: floor/rock/drawbridge levers.
-- Registered on actionids 51921, 51922, 51932, 51940, 51941 (the 7.4 Full
-- Global "rempedra, criaramp, rempedra2, criapiso, rempiso" scripts,
-- consolidated into one).
--
--   51921 (rempedra):  removes/creates the stalagmites (387) at (32860,32313,11)
--   51922 (criaramp):  builds/removes the drawbridge (1284) over the lava at
--                      (32861,32305,11) and (32861,32306,11)
--   51932 (rempedra2): removes/creates the magic wall at (32849,32282,10)
--   51940 (criapiso):  swaps black marble floor (407) <-> lava (598) at
--                      (32910,32196,15)
--   51941 (rempiso):   same spot, opposite direction
--
-- Deviations from the 7.4 reference:
--   - the ramp ids 4816/4818 do not exist in this 8.6 items.xml; when the
--     drawbridge lever is pulled back the drawbridges are replaced with
--     lava (598) instead of the 7.4 ramp+lava combo.
--
-- Ground truth (2026-10-11): 1304 ("a stone wall" per CipSoft 2006 leak
-- objects.srv) IS in this 8.6 items.xml and IS on the map at (32849,32282,10).
-- The earlier claim that it "does not exist" was false (copy-pasted from the
-- behemoth script). 1497 is a decaying rune field, wrong for a permanent wall.

local MAGIC_WALL = 1304
local LAVA = 598
local DRAWBRIDGE = 1284
local STALAGMITES = 387
local BLACK_MARBLE_FLOOR = 407

local floorLevers = {
	[51921] = {type = "stone",  pos = Position(32860, 32313, 11), itemId = STALAGMITES},
	[51932] = {type = "stone",  pos = Position(32849, 32282, 10), itemId = MAGIC_WALL},
	[51922] = {type = "bridge", positions = {Position(32861, 32305, 11), Position(32861, 32306, 11)}},
	[51940] = {type = "floor",  pos = Position(32910, 32196, 15), primary = BLACK_MARBLE_FLOOR, secondary = LAVA},
	[51941] = {type = "floor",  pos = Position(32910, 32196, 15), primary = LAVA, secondary = BLACK_MARBLE_FLOOR},
}

local function replaceTileItem(pos, oldId, newId)
	local tile = Tile(pos)
	if not tile then
		return
	end
	if oldId then
		local old = tile:getItemById(oldId)
		if old then
			old:remove()
		end
	end
	if newId then
		Game.createItem(newId, 1, pos)
	end
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local config = floorLevers[item:getActionId()]
	if not config then
		return false
	end

	local pulled = (item:getId() == 1945)
	if item:getId() ~= 1945 and item:getId() ~= 1946 then
		player:sendCancelMessage(RETURNVALUE_NOTPOSSIBLE)
		return true
	end

	if config.type == "stone" then
		if pulled then
			replaceTileItem(config.pos, config.itemId, nil)
		else
			replaceTileItem(config.pos, nil, config.itemId)
		end
	elseif config.type == "bridge" then
		for _, pos in ipairs(config.positions) do
			if pulled then
				replaceTileItem(pos, nil, DRAWBRIDGE)
			else
				replaceTileItem(pos, DRAWBRIDGE, LAVA)
			end
		end
	elseif config.type == "floor" then
		if pulled then
			replaceTileItem(config.pos, config.secondary, config.primary)
		else
			replaceTileItem(config.pos, config.primary, config.secondary)
		end
	end

	item:transform(pulled and 1946 or 1945)
	return true
end

action:aid(51921, 51922, 51932, 51940, 51941)
action:register()
