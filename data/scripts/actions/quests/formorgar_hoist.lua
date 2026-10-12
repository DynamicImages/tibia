-- Formorgar Mines Hoist Quest
-- Use the hoist to travel between mine floors. Per the wiki you must first
-- find the Paper and the Map in the mines and open the box containing them
-- (tracked in storage); you do not need to carry them. A lever by the
-- second floor's hoist changes its destination in RL - simplified here to
-- two hoists: one up (AID 15100), one down (AID 15101).
-- Map note: stamp AIDs 15100/15101 on the hoist tiles.
-- Registered in data/actions/actions.xml.

local HOIST_UP_AID = 15100
local HOIST_DOWN_AID = 15101

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local aid = item:getActionId()
    if aid ~= HOIST_UP_AID and aid ~= HOIST_DOWN_AID then
        return false
    end

    if player:getStorageValue(PlayerStorageKeys.formorgarHoist) < 1 then
        player:sendCancelMessage(
            "You have no idea how to operate this machinery. " ..
            "Maybe the paper and the map hidden somewhere in these mines would help.")
        return true
    end

    local dest = Position(toPosition.x, toPosition.y,
        toPosition.z + (aid == HOIST_UP_AID and -1 or 1))
    local tile = Tile(dest)
    if not tile or tile:hasFlag(TILESTATE_BLOCKSOLID) then
        player:sendCancelMessage("The hoist rattles but does not move.")
        return true
    end

    player:teleportTo(dest, false)
    dest:sendMagicEffect(CONST_ME_TELEPORT)
    return true
end

action:aid(15100, 15101)
action:register()
