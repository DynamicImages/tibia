-- Ancient Tombs: helmet altar (aid 60626, altar stone 2344 at
-- (33198, 32876, 11)). MoveEvent additem.
-- Fork ids translated by name from data/items/items.xml (the pack's
-- 2335-2341 helmet parts are tables/doors on this fork; the parts
-- here are helmet ornament 3222, gem holder 3223, right horn 3224,
-- left horn 3225, damaged helmet 3226, helmet piece 3227, helmet
-- adornment 3228; the pack's small ruby 2147 is small ruby 3030
-- here; altar stones 2342/2343 match).
-- (1) Dropping a small ruby onto a tile holding altar stone 2342
-- transforms it to 2343, decays it, shows a fire area and consumes
-- the ruby. (2) Dropping a helmet part when all seven parts are on
-- the tile removes all seven, creates altar stone 2342 and shows a
-- fire area. Anything else is inert.
local HELMET_PARTS = { 3222, 3223, 3224, 3225, 3226, 3227, 3228 }
local SMALL_RUBY = 3030
local ALTAR_UNLIT = 2342
local ALTAR_LIT = 2343

local craftHelmet = MoveEvent()
function craftHelmet.onAddItem(moveitem, tileitem, position)
	if moveitem:getId() == SMALL_RUBY then
		local tile = Tile(position)
		local altar = tile and tile:getItemById(ALTAR_UNLIT)
		if altar then
			altar:transform(ALTAR_LIT)
			altar:decay()
			position:sendMagicEffect(CONST_ME_FIREAREA)
			moveitem:remove(1)
		end
		return true
	end
	if not table.contains(HELMET_PARTS, moveitem:getId()) then
		return true
	end
	local tile = Tile(position)
	if not tile then
		return true
	end
	local parts = {}
	for i = 1, #HELMET_PARTS do
		local part = tile:getItemById(HELMET_PARTS[i])
		if not part then
			return true
		end
		parts[#parts + 1] = part
	end
	for i = 1, #parts do
		parts[i]:remove()
	end
	Game.createItem(ALTAR_UNLIT, 1, position)
	position:sendMagicEffect(CONST_ME_FIREAREA)
	return true
end
craftHelmet:type("additem")
craftHelmet:aid(60626)
-- tileItem(true) is REQUIRED: without it the event stays ADD_ITEM
-- type, whose dispatch only consults the moved item (parts/ruby
-- carry no aid, so the handler never fired). With tileItem(true)
-- the event becomes ADD_ITEM_ITEMTILE and dispatch matches the
-- tile's own 2344 (aid 60626) - the stoneAdd pattern in
-- pits_of_inferno/dreamers_movements.lua.
craftHelmet:tileItem(true)
craftHelmet:register()
