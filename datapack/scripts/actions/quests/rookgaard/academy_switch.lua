-- Rookgaard Academy Switch (AID 3101)
-- Toggles gate at (32095,32173,8).
-- Ported from 7.4 "switch/rook/academy switch.lua" to TFS 1.8.
-- Id retarget for this map's cid space (queued-stamps pass, 2026-10-23):
-- gate sid 1026 -> cid 1271 (brick wall), switches sid 1945/1946 ->
-- cid 2772/2773. The gate wall segment and the switch itself were lost
-- in this map revision and restored on the canonical 7.4 tiles:
-- gate row x 32092..32097 @ (y=32173,z=8), switch @ (32093,32174,8).

local GATE_POS = Position(32095, 32173, 8)
local GATE_ID = 1271  -- brick wall (gate, closed state)
local SWITCH_OFF = 2772
local SWITCH_ON = 2773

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
