-- Koshei the Rotten Quest (8.2) - Essential mechanics
-- Undead jester quest

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if player:getStorageValue(41100) == 2 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You have defeated Koshei the Rotten.")
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Koshei the Rotten awaits in the depths.")
    end
    return true
end
