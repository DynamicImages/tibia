-- Inquisition Quest Mission 4: The Haunted Ruin
-- Use vial of holy water on the haunted house in Liberty Bay
-- Spawns Pirate Ghost, door closes for ~10 seconds
--
-- Also handles Rest in Hallowed Ground Quest: the same vial (item 133)
-- used on a grave blesses it (see quests/hallowed_ground_graves.lua).

dofile("data/scripts/actions/quests/hallowed_ground_graves.lua")

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    -- Check if on Mission 4 (item must be vial of holy water, id 133)
    if item:getId() ~= 133 then
        return false
    end

    -- Rest in Hallowed Ground: vial on a grave -> bless it
    if isHallowedGrave(target) then
        return hallowedGroundGraveUse(player, item, target, toPosition)
    end

    if player:getStorageValue(41695) < 1 then
        player:sendCancelMessage("Nothing happens.")
        return true
    end

    -- Check if already completed this step
    if player:getStorageValue(41695) >= 2 then
        player:sendCancelMessage("You have already cleansed this place.")
        return true
    end

    -- Holy cross effect, spawn Pirate Ghost
    toPosition:sendMagicEffect(CONST_ME_HOLYAREA)
    Game.createMonster("Pirate Ghost", toPosition, false, true)
    player:setStorageValue(41695, 2)
    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "A holy cross appears and a Pirate Ghost emerges!")
    
    -- Remove the vial
    item:remove(1)
    return true
end

action:id(133)
action:register()
