-- In Service of Yalahar Quest (8.4) - Essential mechanics
-- Multi-mission quest for Yalahar access and rewards

local missions = {
    [1] = {storage = 40101, name = "Mission 1: Searoutes"},
    [2] = {storage = 40102, name = "Mission 2: Tiquandas"},
    [3] = {storage = 40103, name = "Mission 3: Vampires"},
}

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    -- Yalahar gate lever - requires mission progress
    local questProgress = math.max(0, player:getStorageValue(40100))

    if questProgress >= 3 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You have full access to Yalahar.")
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You need to complete more missions for Yalahar.")
        player:sendCancelMessage("Complete In Service of Yalahar missions first.")
    end
    return true
end
