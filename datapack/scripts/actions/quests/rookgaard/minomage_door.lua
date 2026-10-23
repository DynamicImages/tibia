-- Rookgaard Minomage Door (AID 3111)
-- Opens a one-way door at (32118,32059,12) for the minotaur mage quest.
-- Creates door (1223) with AID 7037. Switch gets stuck after use.
-- Ported from 7.4 "switch/rook/minomage door.lua" to TFS 1.8.

local WALL_POS = Position(32118, 32059, 12)
local DOOR_ID = 1223
local DOOR_AID = 7037
local SWITCH_OFF = 1945
local SWITCH_ON = 1946

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if item:getId() == SWITCH_OFF then
        local tile = Tile(WALL_POS)
        if tile then
            local wall = tile:getTopDownItem()
            if wall then
                wall:remove()
            end
            local door = Game.createItem(DOOR_ID, 1, WALL_POS)
            if door then
                door:setActionId(DOOR_AID)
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

action:aid(3111)
action:register()
