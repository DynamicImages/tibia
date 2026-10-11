-- Kissing a Pig Quest (8.2) - Essential mechanics
-- Fun quest in Thais

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if player:getStorageValue(41200) == 1 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You already kissed the pig.")
    else
        player:setStorageValue(41200, 1)
        player:addAchievement("Kissed a Pig")
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Smooch! Achievement unlocked.")
    end
    return true
end
