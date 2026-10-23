-- Rookgaard Katana Door (AID 3107)
-- Toggles door/teleport at the katana quest room.
-- Gate at (32177,32148,11), teleport destination (32171,32149,11).
-- Ported from 7.4 "switch/rook/katana door.lua" to TFS 1.8.

local GATE_POS = Position(32177, 32148, 11)
local TELEPORT_DEST = Position(32171, 32149, 11)
local DOOR_OPEN_POS = Position(32173, 32148, 11)
local DOOR_CLOSED_POS = Position(32178, 32148, 11)
local TELEPORT_ID = 1387
local DOOR_OPEN_ID = 1210
local DOOR_CLOSED_ID = 1025
local SWITCH_OFF = 1945
local SWITCH_ON = 1946

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local gateTile = Tile(GATE_POS)
    if not gateTile then
        return false
    end

    if item:getId() == SWITCH_OFF then
        -- Open: remove gate and old teleport, create teleport to open door
        local gate = gateTile:getTopDownItem()
        if gate then
            gate:remove()
        end
        -- Remove any existing teleport at door positions
        for _, pos in ipairs({DOOR_OPEN_POS, DOOR_CLOSED_POS}) do
            local t = Tile(pos)
            if t then
                local tp = t:getItemById(TELEPORT_ID)
                if tp then
                    tp:remove()
                end
            end
        end
        Game.createItem(DOOR_OPEN_ID, 1, GATE_POS)
        local tp = Game.createItem(TELEPORT_ID, 1, DOOR_OPEN_POS)
        if tp then
            tp:setDestination(TELEPORT_DEST)
        end
        item:transform(SWITCH_ON)
    elseif item:getId() == SWITCH_ON then
        -- Close: remove gate and teleport, restore closed door
        local gate = gateTile:getTopDownItem()
        if gate then
            gate:remove()
        end
        for _, pos in ipairs({DOOR_OPEN_POS, DOOR_CLOSED_POS}) do
            local t = Tile(pos)
            if t then
                local tp = t:getItemById(TELEPORT_ID)
                if tp then
                    tp:remove()
                end
            end
        end
        Game.createItem(DOOR_CLOSED_ID, 1, GATE_POS)
        local tp = Game.createItem(TELEPORT_ID, 1, DOOR_CLOSED_POS)
        if tp then
            tp:setDestination(TELEPORT_DEST)
        end
        item:transform(SWITCH_OFF)
    else
        player:sendCancelMessage("Sorry not possible.")
        return false
    end

    return true
end

action:aid(3107)
action:register()
