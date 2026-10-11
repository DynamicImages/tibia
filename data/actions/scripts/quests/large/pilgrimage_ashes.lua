-- Pilgrimage of Ashes Quest (8.1) - Essential mechanics

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local progress = math.max(0, player:getStorageValue(41400))
    player:sendTextMessage(MESSAGE_INFO_DESCR, "Pilgrimage progress: " .. progress .. "/10")
    return true
end
