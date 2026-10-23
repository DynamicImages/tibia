-- Rookgaard Spike Sword Door (AID 3112)
-- Two switches at (31987,32229,11) and (31998,32231,11) control
-- the door at (31992,32231,12). Door opens if either switch is ON.
-- Creates door (1225) with AID 7037. Switch gets stuck after use.
-- Ported from 7.4 "switch/rook/spike sword door.lua" to TFS 1.8.

local SWITCH1_POS = Position(31987, 32229, 11)
local SWITCH2_POS = Position(31998, 32231, 11)
local DOOR_POS = Position(31992, 32231, 12)
local DOOR_ID = 1225
local DOOR_AID = 7037
local SWITCH_OFF = 1945
local SWITCH_ON = 1946

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if item:getId() == SWITCH_OFF then
        -- Check if either switch is already ON
        local s1tile = Tile(SWITCH1_POS)
        local s2tile = Tile(SWITCH2_POS)
        local s1on = s1tile and s1tile:getItemById(SWITCH_ON)
        local s2on = s2tile and s2tile:getItemById(SWITCH_ON)

        if s1on or s2on then
            local dtile = Tile(DOOR_POS)
            if dtile then
                local door = dtile:getTopDownItem()
                if door then
                    door:remove()
                end
                local newDoor = Game.createItem(DOOR_ID, 1, DOOR_POS)
                if newDoor then
                    newDoor:setActionId(DOOR_AID)
                end
            end
        end
        item:transform(SWITCH_ON)
    elseif item:getId() == SWITCH_ON then
        player:sendCancelMessage("The switch seems to be stuck.")
        return false
    else
        player:sendCancelMessage("Sorry not possible.")
        return false
    end

    return true
end

action:aid(3112)
action:register()
