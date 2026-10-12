-- Demon Legs quest lever (UID 25102)
-- Toggles gate at (33154,31667,12).
-- Ported from OTServ 0.6 to TFS 1.8.

local gatePos = Position(33154, 31667, 12)
local GATE_ID = 1498

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local gateTile = Tile(gatePos)
    local gate = gateTile and gateTile:getTopDownItem()

    if item:getUniqueId() == 25102 and item:getId() == 1945 then
        if gate then
            gate:remove()
        end
        item:transform(item:getId() + 1)
    elseif item:getUniqueId() == 25102 and item:getId() == 1946 then
        Game.createItem(GATE_ID, 1, gatePos)
        item:transform(item:getId() - 1)
    else
        player:sendCancelMessage("Sorry not possible.")
    end
    return true
end

action:uid(25102)
action:register()
