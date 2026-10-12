-- Bright Sword quest: oven lever
-- Moves the oven between (32623,32188,9) and (32623,32189,9).
-- Ported from OTServ 0.6 to TFS 1.8.

local ovenPos = Position(32623, 32188, 9)
local nextTile = Position(32623, 32189, 9)
local nextTile2 = Position(32623, 32190, 9)
local OVEN_ID = 1787

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if item:getId() == 1945 then
        local ovenTile = Tile(ovenPos)
        local ovenItem = ovenTile and ovenTile:getTopDownItem()
        if ovenItem then
            ovenItem:remove()
        end
        local relocateTile = Tile(nextTile)
        if relocateTile then
            relocateTile:relocateTo(nextTile2)
        end
        Game.createItem(OVEN_ID, 1, nextTile)
        item:transform(item:getId() + 1)
    elseif item:getId() == 1946 then
        local nextTileObj = Tile(nextTile)
        local ovenItem = nextTileObj and nextTileObj:getTopDownItem()
        if ovenItem then
            ovenItem:remove()
        end
        local ovenTile = Tile(ovenPos)
        if ovenTile then
            ovenTile:relocateTo(nextTile)
        end
        Game.createItem(OVEN_ID, 1, ovenPos)
        item:transform(item:getId() - 1)
    else
        player:sendCancelMessage("Sorry not possible.")
    end

    return true
end

action:aid(25009)
action:register()
