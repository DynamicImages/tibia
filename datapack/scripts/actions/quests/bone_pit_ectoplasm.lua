-- Into The Bone Pit Quest: ectoplasm container (4863)
-- Muriel gives you an empty Ectoplasm Container. Use it on a well-preserved
-- human body in the Cursed Bone Pit north of Thais to fill it with a
-- desecrated bone (4864). Per the wiki this advances the quest log.
-- Registered on itemid 4863 in data/actions/actions.xml.

local EMPTY_CONTAINER = 4863
local FILLED_CONTAINER = 4864  -- "It is filled with a desecrated bone."

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if item:getId() ~= EMPTY_CONTAINER then
        return false
    end

    if not target or not target:isItem() then
        player:sendCancelMessage("Use the ectoplasm container on a well-preserved corpse.")
        return true
    end

    if player:getStorageValue(PlayerStorageKeys.bonePitEctoplasm) >= 1 then
        player:sendCancelMessage("You have already collected the ectoplasm sample.")
        return true
    end

    item:remove(1)
    player:addItem(FILLED_CONTAINER, 1)
    player:setStorageValue(PlayerStorageKeys.bonePitEctoplasm, 1)
    toPosition:sendMagicEffect(CONST_ME_MAGIC_GREEN)
    player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
        "You collect ectoplasm from the corpse. Bring the container back to Muriel.")
    return true
end

action:id(4863)
action:register()
