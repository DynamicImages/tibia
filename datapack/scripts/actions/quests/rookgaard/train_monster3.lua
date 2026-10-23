-- Rookgaard Train Monster 3 Switch (AID 3104)
-- Toggles framework wall at (32092,32149,10).
-- Ported from 7.4 "switch/rook/train monster3.lua" to TFS 1.8.

local GATE_POS = Position(32092, 32149, 10)
local WALL_ID = 1282  -- framework wall (cid; sid was 1037)
local SWITCH_OFF = 2772
local SWITCH_ON = 2773

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local tile = Tile(GATE_POS)
    if not tile then
        return false
    end

    if item:getId() == SWITCH_OFF then
        local wall = tile:getItemById(WALL_ID)
        if wall then
            wall:remove()
        end
        item:transform(SWITCH_ON)
    elseif item:getId() == SWITCH_ON then
        if not tile:getItemById(WALL_ID) then
            Game.createItem(WALL_ID, 1, GATE_POS)
        end
        item:transform(SWITCH_OFF)
    else
        player:sendCancelMessage("Sorry not possible.")
        return false
    end

    return true
end

action:aid(3104)
action:register()
