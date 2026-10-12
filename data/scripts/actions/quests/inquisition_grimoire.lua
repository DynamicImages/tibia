-- Inquisition Quest Mission 2: Eclipse
-- Chest containing the Witches' Grimoire
-- Sets storage 41709 when looted

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    -- Check if on Mission 2
    if player:getStorageValue(41693) < 1 then
        player:sendCancelMessage("You have no business here.")
        return true
    end

    -- Check if already looted
    if player:getStorageValue(41709) == 1 then
        player:sendCancelMessage("The chest is empty.")
        return true
    end

    -- Give the grimoire (item 8702)
    local grimoire = player:addItem(8702, 1)
    if grimoire then
        player:setStorageValue(41709, 1)
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found the Witches' Grimoire.")
    else
        player:sendCancelMessage("You need more capacity or room.")
    end
    return true
end

action:uid(41719)
action:register()
