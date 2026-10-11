-- Demon Oak Quest (8.2) - Essential mechanics
-- Player uses hallowed axe on Demon Oak to trigger waves
-- Simplified: tracks wave progress via storage

local config = {
    treePos = Position(32721, 32345, 7), -- Demon Oak position (PoI area)
    axeId = 8293, -- Hallowed Axe
    storageProgress = 40001,
    storageDone = 40002,
}

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if item:getId() ~= config.axeId then
        return false
    end

    if not target or target:getId() ~= 5157 then -- Demon Oak tree ID
        return false
    end

    if player:getStorageValue(config.storageDone) == 1 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "The Demon Oak has already been defeated.")
        return true
    end

    local progress = math.max(0, player:getStorageValue(config.storageProgress))

    -- Simplified wave system: each use advances progress
    -- Real quest has demon waves; here we track chops
    if progress < 10 then
        player:setStorageValue(config.storageProgress, progress + 1)
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You strike the Demon Oak. (" .. (progress + 1) .. "/10)")
        fromPosition:sendMagicEffect(CONST_ME_DRAWBLOOD)
    else
        player:setStorageValue(config.storageDone, 1)
        player:addItem(8294, 1) -- Demon Oak leaves (reward)
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You have defeated the Demon Oak!")
    end
    return true
end
