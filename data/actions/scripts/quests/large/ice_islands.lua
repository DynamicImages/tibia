-- Ice Islands Quest (8.0) - Essential mechanics
-- Nibelor/Yakchal quest chain

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local progress = math.max(0, player:getStorageValue(40300))

    -- Ice Islands reward chest
    if progress >= 5 then
        if player:getStorageValue(40310) ~= 1 then
            player:addItem(8912, 1) -- Frostheart (simplified)
            player:setStorageValue(40310, 1)
            player:sendTextMessage(MESSAGE_INFO_DESCR, "You claim your Ice Islands reward.")
        else
            player:sendTextMessage(MESSAGE_INFO_DESCR, "Already claimed.")
        end
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Complete more Ice Islands missions.")
    end
    return true
end
