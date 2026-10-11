-- Sea of Light Quest (8.0) - Essential mechanics

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local progress = math.max(0, player:getStorageValue(41000))
    player:sendTextMessage(MESSAGE_INFO_DESCR, "Sea of Light progress: " .. progress)
    return true
end
