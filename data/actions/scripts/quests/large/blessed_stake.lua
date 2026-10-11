-- Blessed Stake Quest (7.8) - Essential mechanics
-- Blessed wooden stake for vampires

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if player:getStorageValue(40900) == 1 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You already have the blessed stake.")
    else
        -- Requires wooden stake + holy water ritual (simplified)
        player:addItem(5942, 1) -- Blessed wooden stake
        player:setStorageValue(40900, 1)
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You receive a blessed wooden stake.")
    end
    return true
end
