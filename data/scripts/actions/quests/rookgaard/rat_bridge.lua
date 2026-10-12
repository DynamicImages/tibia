-- Rookgaard Rat Bridge (AID 15074)
-- Toggles bridge over water at the rat cave entrance.
-- Two switches at (32098,32204,8) and (32104,32204,8) control
-- bridge tiles at (32100,32205,8) and (32101,32205,8).
-- Ported from 7.4 "switch/rook-lader-switch.lua" to TFS 1.8.

local bridgePositions = {
    Position(32100, 32205, 8),
    Position(32101, 32205, 8),
}

local switchPositions = {
    Position(32098, 32204, 8),
    Position(32104, 32204, 8),
}

local BRIDGE_ID = 1284  -- bridge
local WATER_ID = 493   -- water (bridge removed)
local SWITCH_OFF = 1945
local SWITCH_ON = 1946

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    -- Check both switches are in the same state
    local switch1 = Tile(switchPositions[1]):getItemById(SWITCH_OFF) or Tile(switchPositions[1]):getItemById(SWITCH_ON)
    local switch2 = Tile(switchPositions[2]):getItemById(SWITCH_OFF) or Tile(switchPositions[2]):getItemById(SWITCH_ON)

    if not switch1 or not switch2 then
        return false
    end

    local isOff = (switch1:getId() == SWITCH_OFF)

    for _, bridgePos in ipairs(bridgePositions) do
        local tile = Tile(bridgePos)
        if tile then
            -- Remove existing bridge/water
            local old = tile:getItemById(BRIDGE_ID) or tile:getItemById(WATER_ID)
            if old then
                old:remove()
            end
            -- Create new state
            if isOff then
                Game.createItem(BRIDGE_ID, 1, bridgePos)
            else
                Game.createItem(WATER_ID, 1, bridgePos)
            end
        end
    end

    -- Toggle switches
    for _, switchPos in ipairs(switchPositions) do
        local tile = Tile(switchPos)
        if tile then
            local sw = tile:getItemById(SWITCH_OFF) or tile:getItemById(SWITCH_ON)
            if sw then
                sw:transform(isOff and SWITCH_ON or SWITCH_OFF)
            end
        end
    end

    return true
end

action:aid(15074)
action:register()
