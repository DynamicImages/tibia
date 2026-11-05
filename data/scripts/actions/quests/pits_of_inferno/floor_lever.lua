-- The Pits of Inferno Quest: floor/rock/drawbridge levers.
-- Registered on actionids 51921, 51922, 51932, 51940, 51941 (the 7.4 Full
-- Global "rempedra, criaramp, rempedra2, criapiso, rempiso" scripts,
-- consolidated into one).
--
--   51921 (rempedra):  removes/creates the stalagmites (389) at (32860,32313,11)
--   51922 (criaramp):  builds/removes the drawbridge (5770) over the lava at
--                      (32861,32305,11) and (32861,32306,11)
--   51932 (rempedra2): removes/creates the magic wall at (32849,32282,10)
--   51940 (criapiso):  swaps black marble floor (410) <-> lava (727) at
--                      (32910,32196,15)
--   51941 (rempiso):   same spot, opposite direction
--
-- Deviations from the 7.4 reference:
--   - the ramp ids 4816/4818 do not exist in this 8.6 items.xml; when the
--     drawbridge lever is pulled back the drawbridges are replaced with
--     lava (727) instead of the 7.4 ramp+lava combo.
--
-- FIX BATCH 1 (2026-11-05): 7.4 carry-over ids corrected to 8.6 ids, verified
-- in data/items/items.xml AND against the prover map (World.otbm 7097c5ac):
--   598 'strange carving' -> 727 'lava' (86,528 lava-ground tiles on the map;
--     the sibling POI bridge tile (32851,32309,11) has ground 727)
--   1284 'framework wall' -> 5770 'drawbridge' (the fork's proven drawbridge:
--     oil_lever.lua, sewer_lever.lua, lever_system.lua all use 5770; the oil
--     gate (32802,32336,11) holds 5770 on the map)
--   387 'small hole' -> 389 'stalagmites' (389 is ON the target tile
--     (32860,32313,11) on the map; giant_smithhammer_lever.lua also uses 389)
--   407 'grass' -> 410 'black marble tile' (66,416 ground uses vs 118 for
--     7351; Thais temple ground and the dreamers shortcut floors are 410)
--
-- Ground truth (2026-10-11): 1304 ("a stone wall" per CipSoft 2006 leak
-- objects.srv) IS in this 8.6 items.xml and IS on the map at (32849,32282,10).
-- The earlier claim that it "does not exist" was false (copy-pasted from the
-- behemoth script). 1497 is a decaying rune field, wrong for a permanent wall.

local MAGIC_WALL = 1304
local LAVA = 727
local DRAWBRIDGE = 5770
local STALAGMITES = 389
local BLACK_MARBLE_FLOOR = 410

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
