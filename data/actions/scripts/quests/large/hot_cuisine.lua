-- Hot Cuisine Quest (8.0) - Essential mechanics
-- Cooking quest

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local dishes = math.max(0, player:getStorageValue(41700))
    player:sendTextMessage(MESSAGE_INFO_DESCR, "Dishes cooked: " .. dishes .. "/14")
    return true
end
