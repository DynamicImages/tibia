-- Ghoul Room Quest: the well (Thais Ancient Temple)
-- "Use" the well in the skeleton/rotworm room to climb down into the
-- ghoul chamber below. The RL 8.6 map marks these wells with AID 1000
-- (verified at e.g. 32507,32176,13 with walkable ground and ghoul spawns
-- on the floor below).
-- Registered on actionid 1000 in data/actions/actions.xml.

local WELL_AID = 1000

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if item:getActionId() ~= WELL_AID then
        return false
    end

    local dest = Position(toPosition.x, toPosition.y, toPosition.z + 1)
    local tile = Tile(dest)
    if not tile or tile:hasFlag(TILESTATE_BLOCKSOLID) then
        player:sendCancelMessage("You cannot climb down here.")
        return true
    end

    player:teleportTo(dest, false)
    dest:sendMagicEffect(CONST_ME_TELEPORT)
    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You climb down the well.")
    return true
end

action:aid(1000)
action:register()
