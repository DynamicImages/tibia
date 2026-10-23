-- Rookgaard Bear Room Stone (AID 3106)
-- Toggles stone wall at (32145,32101,11) blocking the bear room.
-- Ported from 7.4 "switch/rook/bear room stone.lua" to TFS 1.8.
-- Note: simple_levers.lua also handles UID 5638 for this; this AID version
-- is the 7.4 actionid-based variant.

local GATE_POS = Position(32145, 32101, 11)
local STONE_ID = 1304  -- stone wall
local SWITCH_OFF = 1945
local SWITCH_ON = 1946

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local tile = Tile(GATE_POS)
    if not tile then
        return false
    end

    if item:getId() == SWITCH_OFF then
        local stone = tile:getItemById(STONE_ID)
        if stone then
            stone:remove()
        end
        item:transform(SWITCH_ON)
    elseif item:getId() == SWITCH_ON then
        if not tile:getItemById(STONE_ID) then
            Game.createItem(STONE_ID, 1, GATE_POS)
        end
        item:transform(SWITCH_OFF)
    else
        player:sendCancelMessage("Sorry not possible.")
        return false
    end

    return true
end

action:aid(3106)
action:register()
