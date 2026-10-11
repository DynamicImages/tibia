-- Killing in the Name of... Quest (8.1) - Essential mechanics
-- Paw and Fur Society hunting tasks

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local tasks = math.max(0, player:getStorageValue(41300))
    player:sendTextMessage(MESSAGE_INFO_DESCR, "Hunting tasks completed: " .. tasks)
    return true
end
