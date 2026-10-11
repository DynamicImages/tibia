-- Ape City Quest (7.6) - Essential mechanics
-- Banuta access

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if player:getStorageValue(40800) == 1 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You have access to Banuta.")
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Complete the Ape City missions to access Banuta.")
    end
    return true
end
