-- Children of the Revolution Quest (8.6) - Essential mechanics
-- Zao rebellion

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local progress = math.max(0, player:getStorageValue(42000))
    player:sendTextMessage(MESSAGE_INFO_DESCR, "Revolution progress: " .. progress)
    return true
end
