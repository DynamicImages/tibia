-- Spirit Will Get You Quest - Essential mechanics

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "Spirit Will Get You.")
    return true
end
