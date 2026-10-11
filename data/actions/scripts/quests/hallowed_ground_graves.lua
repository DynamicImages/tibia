-- Rest in Hallowed Ground Quest: blessing the graves (HELPER MODULE)
-- Amanda (Edron temple) sends you to put holy water on every grave in the
-- Unholy Cemetery north of Edron. Using the vial of holy water (item 133)
-- on a grave blesses it and counts toward the 15 required.
--
-- NOTE: this file defines NO onUse. Item 133 is already registered to
-- quests/inquisition_haunted_ruin.lua, so that script dofiles this module
-- and delegates here when the target is a grave. Do NOT register this
-- file in actions.xml.

local VIAL_ID = 133
local GRAVES_REQUIRED = 15

local GRAVE_IDS = {
    [1406] = true,   -- grave
    [32663] = true,  -- grave
    [21456] = true,  -- grave stone
    [21457] = true,  -- grave stone
}

function isHallowedGrave(target)
    return target and target:isItem() and GRAVE_IDS[target:getId()] == true
end

-- Called from inquisition_haunted_ruin.lua. Returns true when handled.
function hallowedGroundGraveUse(player, item, target, toPosition)
    if item:getId() ~= VIAL_ID or not isHallowedGrave(target) then
        return false
    end

    local blessed = math.max(0, player:getStorageValue(PlayerStorageKeys.hallowedGroundGraves))
    if blessed >= GRAVES_REQUIRED then
        player:sendCancelMessage("Every grave here is already blessed.")
        return true
    end

    blessed = blessed + 1
    player:setStorageValue(PlayerStorageKeys.hallowedGroundGraves, blessed)
    toPosition:sendMagicEffect(CONST_ME_HOLYAREA)

    if blessed >= GRAVES_REQUIRED then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            "You bless the last grave. The cemetery finally rests in hallowed ground - report back to Amanda.")
    else
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            string.format("You sprinkle holy water on the grave. (%d/%d blessed)", blessed, GRAVES_REQUIRED))
    end
    return true
end
