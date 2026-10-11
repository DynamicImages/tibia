-- Thieves Guild Quest (8.2) - Essential mechanics
-- Join the thieves guild

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if player:getStorageValue(40400) == 1 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You are already a member of the Thieves Guild.")
    else
        -- Simplified: requires level 50 and 5000 gold donation
        if player:getLevel() >= 50 then
            if player:removeMoney(5000) then
                player:setStorageValue(40400, 1)
                player:sendTextMessage(MESSAGE_INFO_DESCR, "Welcome to the Thieves Guild!")
            else
                player:sendCancelMessage("You need 5000 gold pieces.")
            end
        else
            player:sendCancelMessage("You need level 50.")
        end
    end
    return true
end
