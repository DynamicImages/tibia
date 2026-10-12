-- Inquisition Quest Reward Room
-- Choose 1 of 9 rewards. Sets storage 41707 when claimed.
-- Based on wiki: Emerald Sword, Hellforged Axe, Obsidian Truncheon, Warsinger Bow,
-- Royal Crossbow, Spellbook of Dark Mysteries, Master Archer's Armor,
-- Fireborn Giant Armor, Robe of the Underworld

local rewards = {
    [41710] = 8930, -- Emerald Sword
    [41711] = 8924, -- Hellforged Axe
    [41712] = 8928, -- Obsidian Truncheon
    [41713] = 8854, -- Warsinger Bow
    [41714] = 8851, -- Royal Crossbow
    [41715] = 8918, -- Spellbook of Dark Mysteries
    [41716] = 8888, -- Master Archer's Armor
    [41717] = 8881, -- Fireborn Giant Armor
    [41718] = 8890, -- Robe of the Underworld
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    -- Check if player has completed the quest (questline == 25)
    if player:getStorageValue(41691) < 25 then
        player:sendCancelMessage("You have not completed the Inquisition Quest.")
        return true
    end

    -- Check if already claimed a reward
    if player:getStorageValue(41707) == 1 then
        player:sendCancelMessage("You have already claimed your reward.")
        return true
    end

    local rewardId = rewards[item:getUniqueId()]
    if not rewardId then
        return false
    end

    -- Give the reward
    local rewardItem = player:addItem(rewardId, 1)
    if rewardItem then
        player:setStorageValue(41707, 1)
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have claimed your reward from the Inquisition.")
        -- Achievement: Master of the Nexus (handled by creaturescript if implemented)
    else
        player:sendCancelMessage("You need more capacity or room.")
    end
    return true
end

action:uid(41710, 41711, 41712, 41713, 41714, 41715, 41716, 41717, 41718)
action:register()
