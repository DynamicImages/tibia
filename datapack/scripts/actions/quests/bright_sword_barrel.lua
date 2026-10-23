-- Bright Sword quest: barrel lever
-- Moves the barrel and toggles walls/bridges around (32613-32615, 32204-32224, 10).
-- Ported from OTServ 0.6 to TFS 1.8.

local barrelPos = Position(32614, 32209, 10)
local nextTile1 = Position(32613, 32209, 10)
local nextTile2 = Position(32614, 32208, 10)
local ringPos = Position(32613, 32220, 10)
local BARREL_ID = 1774
local RING_ID = 2166

local function getTopItem(pos)
    local tile = Tile(pos)
    return tile and tile:getTopDownItem() or nil
end

local function removeTopItem(pos)
    local item = getTopItem(pos)
    if item then
        item:remove()
    end
end

local function relocate(fromPos, toPos)
    local tile = Tile(fromPos)
    if tile then
        tile:relocateTo(toPos)
    end
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local barrelTile = Tile(barrelPos)
    local barrelItem = barrelTile and barrelTile:getItemById(BARREL_ID) or nil
    local ringTile = Tile(ringPos)
    local ringItem = ringTile and ringTile:getItemById(RING_ID) or nil

    if item:getId() == 1945 then
        if barrelItem and barrelItem:getId() == BARREL_ID then
            barrelItem:remove()
            removeTopItem(Position(32614, 32208, 10))
            relocate(barrelPos, nextTile2)
            Game.createItem(1774, 1, Position(32614, 32208, 10))
            removeTopItem(Position(32614, 32206, 10))
            removeTopItem(Position(32614, 32205, 10))
            Game.createItem(1323, 1, Position(32614, 32204, 10))
            Game.createItem(1336, 1, Position(32614, 32205, 10))
            Game.createItem(1025, 1, Position(32614, 32206, 10))
            Position(32615, 32224, 10):sendMagicEffect(CONST_ME_HITBYFIRE)
            Position(32614, 32224, 10):sendMagicEffect(CONST_ME_HITBYFIRE)
        else
            relocate(barrelPos, nextTile1)
        end
        removeTopItem(Position(32614, 32221, 10))
        removeTopItem(Position(32615, 32223, 10))
        Game.createItem(1309, 1, Position(32615, 32223, 10))
        Game.createItem(1487, 1, Position(32614, 32221, 10))
        Game.createItem(1488, 1, Position(32615, 32223, 10))
        Game.createItem(1487, 1, Position(32613, 32220, 10))
        Position(32613, 32220, 10):sendMagicEffect(CONST_ME_GREEN_RINGS)
        Game.createItem(1025, 1, Position(32614, 32209, 10))
        if ringItem then
            ringItem:remove()
        end
        item:transform(item:getId() + 1)
    elseif item:getId() == 1946 then
        fromPosition:sendMagicEffect(CONST_ME_POFF)
        player:sendCancelMessage("Sorry not possible.")
    else
        player:sendCancelMessage("Sorry not possible.")
    end

    return true
end

action:aid(25011)
action:register()
