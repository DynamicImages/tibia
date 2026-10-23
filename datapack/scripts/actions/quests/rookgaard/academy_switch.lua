-- Rookgaard Academy Switch (AID 3101)
-- Toggles gate at (32095,32173,8).
-- Ported from 7.4 "switch/rook/academy switch.lua" to TFS 1.8.

local GATE_POS = Position(32095, 32173, 8)
local GATE_ID = 1026  -- gate (closed state)
local SWITCH_OFF = 1945
local SWITCH_ON = 1946

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local tile = Tile(GATE_POS)
    if not tile then
        return false
    end

    if item:getId() == SWITCH_OFF then
        local gate = tile:getItemById(GATE_ID)
        if gate then
            gate:remove()
        end
        item:transform(SWITCH_ON)
    elseif item:getId() == SWITCH_ON then
        if not tile:getItemById(GATE_ID) then
            Game.createItem(GATE_ID, 1, GATE_POS)
        end
        item:transform(SWITCH_OFF)
    else
        player:sendCancelMessage("Sorry not possible.")
        return false
    end

    return true
end

action:aid(3101)
action:register()
