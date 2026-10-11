-- Treasure Hunt Quest - Essential mechanics

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "Treasure Hunt.")
    return true
end
