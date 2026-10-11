-- RevScript conversion (mechanical) of data/actions/scripts/quests/hellgate_lever.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local hellgateLever = Action()

-- Hellgate Quest bridge lever (Ab'Dendriel Hellgate)
-- Ported from the 7.4 "hellgate switch.lua" (uniqueid 25084), which toggled six
-- water tiles (item 493) into drawbridges (item 1284) and back.
--
-- 8.6 map objects verified via OTBM scan of data/world/World.otbm:
--   lever (item 1945, aid 50027) at (32625, 31698, 11), above the water pool
--   six bridge tiles at z=10, all currently holding 493 (bridge down):
--     (32627, 31701), (32628, 31701), (32629, 31701),
--     (32621, 31701), (32622, 31701), (32623, 31701)
-- Pull once (1945 -> 1946): the water becomes a walkable drawbridge.
-- Pull again (1946 -> 1945): the bridge sinks back to water.
-- Which of 493/1284 blocks movement comes from items.otb (same item ids as
-- the 7.4 reference, so the mechanic is unchanged).
local bridgeTiles = {
	Position(32627, 31701, 10),
	Position(32628, 31701, 10),
	Position(32629, 31701, 10),
	Position(32621, 31701, 10),
	Position(32622, 31701, 10),
	Position(32623, 31701, 10),
}
local WATER = 493
local BRIDGE = 1284

function hellgateLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local raise = (item:getId() == 1945)
	if not raise and item:getId() ~= 1946 then
		return false
	end

	local oldId = raise and WATER or BRIDGE
	local newId = raise and BRIDGE or WATER
	for _, pos in ipairs(bridgeTiles) do
		local tile = Tile(pos)
		if tile then
			local piece = tile:getItemById(oldId)
			if piece then
				piece:transform(newId)
			elseif not tile:getItemById(newId) then
				-- Tile not in the expected state (e.g. manual map edit):
				-- create the target piece so the bridge never ends up
				-- half-built, mirroring the 7.4 script's doCreateItem.
				Game.createItem(newId, 1, pos)
			end
		end
	end

	item:transform(raise and 1946 or 1945)

	if raise then
		player:setStorageValue(PlayerStorageKeys.hellgateQuest, 2)
	end
	return true
end

hellgateLever:aid(50027)
hellgateLever:register()
