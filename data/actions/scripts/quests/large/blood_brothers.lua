-- Blood Brothers Quest (8.2) - Essential mechanics
-- Vampire quest

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local progress = math.max(0, player:getStorageValue(41900))
    player:sendTextMessage(MESSAGE_INFO_DESCR, "Blood Brothers progress: " .. progress)
    return true
end
