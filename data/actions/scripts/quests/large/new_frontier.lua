-- New Frontier Quest (8.54) - Essential mechanics
-- Farmine/Zao access quest

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local progress = math.max(0, player:getStorageValue(40500))

    if progress >= 8 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You have full access to Farmine and Zao.")
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "New Frontier progress: " .. progress .. "/8 missions.")
    end
    return true
end
