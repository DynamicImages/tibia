-- An Interest In Botany Quest: plant sampling (obsidian knife 5908)
-- Use the Obsidian Knife on one of Rabaz' two rare plants in the Zao
-- Wailing Widow cave. Per the wiki you get NO item from sampling; it only
-- advances the quest. The player must carry the Botany Almanach (12655).
--
-- Map note: the RL 8.6 map carries no AIDs on the plants. Stamp AIDs
-- 15103/15104 on the two quest plants in the map editor, or extend
-- PLANT_AIDS below.
-- Registered on itemid 5908; returns false for non-plant targets so normal
-- knife behaviour is preserved.

local KNIFE_ID = 5908
local ALMANACH_ID = 12655
local PLANTS_REQUIRED = 2

local PLANT_AIDS = {
    [15103] = true,
    [15104] = true,
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if item:getId() ~= KNIFE_ID then
        return false
    end

    if not target or not target:isItem() or not PLANT_AIDS[target:getActionId()] then
        return false
    end

    if player:getItemCount(ALMANACH_ID) == 0 then
        player:sendCancelMessage("You need Rabaz' Botany Almanach to take a proper sample.")
        return true
    end

    local sampled = math.max(0, player:getStorageValue(PlayerStorageKeys.botanySamples))
    if sampled >= PLANTS_REQUIRED then
        player:sendCancelMessage("You have already sampled all the plants Rabaz asked for.")
        return true
    end

    sampled = sampled + 1
    player:setStorageValue(PlayerStorageKeys.botanySamples, sampled)
    toPosition:sendMagicEffect(CONST_ME_MAGIC_GREEN)

    if sampled >= PLANTS_REQUIRED then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            "You carefully cut a sample of the rare plant. That was the last one - report back to Rabaz in Farmine.")
    else
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            string.format("You carefully cut a sample of the rare plant. (%d/%d)", sampled, PLANTS_REQUIRED))
    end
    return true
end

action:id(5908)
action:register()
