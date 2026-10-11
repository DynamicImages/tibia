-- Hidden City of Beregar Quest (8.4) - Essential mechanics

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "Beregar - hidden dwarven city.")
    return true
end
