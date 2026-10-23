-- The Exterminator Quest: Padreia's special flask (8205)
-- Padreia gives you a Special Flask with highly intensified poison against
-- vermin. Use it on the slime pool water in the Carlin sewers to poison it;
-- per the wiki this updates the quest log. Return to Padreia afterwards.
-- (Note: this datapack's item for the flask is 8205; older lists cite 4828,
-- which is shallow water here.)
-- Registered on itemid 8205 in data/actions/actions.xml.

local FLASK_ID = 8205

-- water tiles the poison can be poured on (shallow water range + water)
local function isWater(id)
    return (id >= 4828 and id <= 4831) or id == 493
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if item:getId() ~= FLASK_ID then
        return false
    end

    if not target or not target:isItem() or not isWater(target:getId()) then
        player:sendCancelMessage("Pour the poison into the slime pool water in the sewers.")
        return true
    end

    if player:getStorageValue(PlayerStorageKeys.exterminator) >= 1 then
        player:sendCancelMessage("The water is already poisoned.")
        return true
    end

    item:remove(1)
    player:setStorageValue(PlayerStorageKeys.exterminator, 1)
    toPosition:sendMagicEffect(CONST_ME_GREEN_RINGS)
    player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
        "You pour the poison into the water. The slimes will die off. Report back to Padreia.")
    return true
end

action:id(8205)
action:register()
