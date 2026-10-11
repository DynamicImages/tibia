-- Shadows of Yalahar Quest (8.5) - Essential mechanics

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local progress = math.max(0, player:getStorageValue(40600))
    if progress >= 5 then
        if player:getStorageValue(40610) ~= 1 then
            player:addItem(8905, 1) -- Yalahari armor piece (simplified)
            player:setStorageValue(40610, 1)
            player:sendTextMessage(MESSAGE_INFO_DESCR, "Shadows of Yalahar reward claimed.")
        else
            player:sendTextMessage(MESSAGE_INFO_DESCR, "Already claimed.")
        end
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Shadows progress: " .. progress .. "/5")
    end
    return true
end
