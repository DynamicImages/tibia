-- RevScript conversion (mechanical) of data/movements/scripts/Quests/paradox_tower_box.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local paradoxTowerBoxAdd = MoveEvent()
local paradoxTowerBoxRemove = MoveEvent()

-- Paradox Tower Quest (Edron paradox tower) -- level 3 crate/ladder mechanic
-- Registered on AddItem/RemoveItem actionid 50004 (tileitem 1).
-- Modern TFS 1.x OO port of realots 7.7
-- movements/scripts/Paradox Tower Quest/paradox_lvl3.lua:
-- placing a crate (1739, from the ghoul-box switch, aid 4110) on the tile
-- creates a ladder (1386) at {32478, 31904, 5}; removing the crate removes it.
--
-- Item IDs verified against this datapack's data/items/items.xml:
--   crate = 1739, ladder = 1386.
-- Coordinates are verbatim from the reference script (real Edron map position).
--
-- MAP NOTE (2026-10-09): our world.otbm is a small custom map
-- (x 722-1285, y 791-1344) -- Edron and the paradox tower do not exist in it.
-- These movevents are registered and dormant until the tower is mapped;
-- no coordinates were invented.

local CRATE = 1739
local LADDER = 1386
local ladderPosition = Position(32478, 31904, 5)

function paradoxTowerBoxAdd.onAddItem(moveItem, tileItem, position)
	if moveItem:getId() == CRATE then
		local tile = Tile(ladderPosition)
		if tile and not tile:getItemById(LADDER) then
			Game.createItem(LADDER, 1, ladderPosition)
		end
	end
	return true
end

function paradoxTowerBoxRemove.onRemoveItem(moveItem, tileItem, position)
	if moveItem:getId() == CRATE then
		local tile = Tile(ladderPosition)
		local ladder = tile and tile:getItemById(LADDER)
		if ladder then
			ladder:remove()
		end
	end
	return true
end

paradoxTowerBoxAdd:type("additem")
paradoxTowerBoxAdd:aid(50004)
paradoxTowerBoxAdd:tileItem(true)
paradoxTowerBoxAdd:register()

paradoxTowerBoxRemove:type("removeitem")
paradoxTowerBoxRemove:aid(50004)
paradoxTowerBoxRemove:tileItem(true)
paradoxTowerBoxRemove:register()
