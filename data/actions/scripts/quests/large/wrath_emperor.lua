-- Wrath of the Emperor Quest (8.6) - Essential mechanics
-- Zao island quest chain

local config = {
    storageMain = 40200,
    storageMissions = 40201, -- Bitmask for completed missions
}

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local progress = math.max(0, player:getStorageValue(config.storageMain))

    -- Reward chest for completing the questline
    if progress >= 10 then
        if player:getStorageValue(40210) ~= 1 then
            player:addItem(12423, 1) -- Zaoan armor piece (simplified reward)
            player:setStorageValue(40210, 1)
            player:sendTextMessage(MESSAGE_INFO_DESCR, "You receive your reward for the Wrath of the Emperor.")
        else
            player:sendTextMessage(MESSAGE_INFO_DESCR, "You have already claimed this reward.")
        end
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You must progress further in the Wrath of the Emperor quest.")
    end
    return true
end
