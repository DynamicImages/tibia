-- Bright Sword quest: ring lever
-- Toggles walls around (32593-32607, 32216, 9) when the ring at
-- (32594, 32214, 9) is present.
-- Ported from OTServ 0.6 to TFS 1.8.

local ringPos = Position(32594, 32214, 9)
local RING_ID = 2166
local wallPos0 = Position(32593, 32216, 9)
local nextTile0 = Position(32593, 32217, 9)
local wallPos1 = Position(32594, 32216, 9)
local nextTile1 = Position(32594, 32217, 9)
local wallPos8 = Position(32601, 32216, 9)
local wallPos9 = Position(32602, 32216, 9)
local wallPos10 = Position(32603, 32216, 9)
local nextTile10 = Position(32603, 32217, 9)
local wallPos11 = Position(32604, 32216, 9)
local nextTile11 = Position(32604, 32217, 9)
local wallPos13 = Position(32606, 32216, 9)
local wallPos14 = Position(32607, 32216, 9)

local function getTopItem(pos)
    local tile = Tile(pos)
    return tile and tile:getTopDownItem() or nil
end

local function getItemById(pos, id)
    local tile = Tile(pos)
    return tile and tile:getItemById(id) or nil
end

local function relocate(fromPos, toPos)
    local tile = Tile(fromPos)
    if tile then
        tile:relocateTo(toPos)
    end
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local ringItem = getItemById(ringPos, RING_ID)

    if item:getId() == 1945 and ringItem and ringItem:getId() == RING_ID then
        ringPos:sendMagicEffect(CONST_ME_GREEN_RINGS)
        ringItem:remove()
        relocate(wallPos0, nextTile0)
        Game.createItem(1271, 1, wallPos0)
        relocate(wallPos1, nextTile1)
        Game.createItem(1271, 1, wallPos1)
        local wallItem8 = getTopItem(wallPos8)
        if wallItem8 then
            wallItem8:transform(1207)
        end
        local wallItem9 = getTopItem(wallPos9)
        if wallItem9 then
            wallItem9:transform(1208)
        end
        relocate(wallPos10, nextTile10)
        local wallItem10 = getTopItem(wallPos10)
        if wallItem10 then
            wallItem10:transform(1271)
        end
        relocate(wallPos11, nextTile11)
        local wallItem11 = getTopItem(wallPos11)
        if wallItem11 then
            wallItem11:transform(1271)
        end
        local wallItem13 = getItemById(wallPos13, 1271)
        if wallItem13 then
            wallItem13:remove()
        end
        local wallItem14 = getItemById(wallPos14, 1271)
        if wallItem14 then
            wallItem14:remove()
        end
        item:transform(item:getId() + 1)
    elseif item:getId() == 1946 and ringItem and ringItem:getId() == RING_ID then
        ringPos:sendMagicEffect(CONST_ME_GREEN_RINGS)
        ringItem:remove()
        local wallItem0 = getTopItem(wallPos0)
        if wallItem0 then
            wallItem0:remove()
        end
        local wallItem1 = getTopItem(wallPos1)
        if wallItem1 then
            wallItem1:remove()
        end
        local wallItem8 = getTopItem(wallPos8)
        if wallItem8 then
            wallItem8:transform(1271)
        end
        local wallItem9 = getTopItem(wallPos9)
        if wallItem9 then
            wallItem9:transform(1271)
        end
        local wallItem10 = getTopItem(wallPos10)
        if wallItem10 then
            wallItem10:transform(1207)
        end
        local wallItem11 = getTopItem(wallPos11)
        if wallItem11 then
            wallItem11:transform(1208)
        end
        Game.createItem(1271, 1, wallPos13)
        Game.createItem(1271, 1, wallPos14)
        item:transform(item:getId() - 1)
    else
        ringPos:sendMagicEffect(CONST_ME_POFF)
    end

    return true
end

action:aid(25010)
action:register()
