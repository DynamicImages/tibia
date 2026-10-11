-- Ancient Tombs Quest (7.4) - Essential mechanics
-- Ankrahmun tombs

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    -- Scarab coin sacrifice mechanic (simplified)
    if item:getId() == 2159 then -- Scarab coin
        item:remove(1)
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You sacrifice a scarab coin.")
        player:setStorageValue(40700, math.max(0, player:getStorageValue(40700)) + 1)
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Ancient Tombs progress: " .. math.max(0, player:getStorageValue(40700)))
    end
    return true
end
