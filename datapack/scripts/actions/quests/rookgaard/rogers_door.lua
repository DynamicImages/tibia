-- Rookgaard Roger's Door (UID 25062)
-- Teleports player through the door if they have storage 25062 set
-- (granted by talking to Roger). Otherwise blocks with a message.
-- Ported from 7.4 "other/rogers door.lua" to TFS 1.8.

local STORAGE_KEY = 25062

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if item:getUniqueId() ~= STORAGE_KEY then
        return false
    end

    if player:getStorageValue(STORAGE_KEY) == 1 then
        local pos = player:getPosition()

        -- Must stand in front of the door (aligned on x or y)
        local destPos = Position(pos.x, pos.y, pos.z)
        if pos.x == toPosition.x then
            if pos.y < toPosition.y then
                destPos.y = toPosition.y + 1
            else
                destPos.y = toPosition.y - 1
            end
        elseif pos.y == toPosition.y then
            if pos.x < toPosition.x then
                destPos.x = toPosition.x + 1
            else
                destPos.x = toPosition.x - 1
            end
        else
            player:sendTextMessage(MESSAGE_INFO_DESCR, "Please stand in front of the door.")
            return true
        end

        player:teleportTo(destPos)
        toPosition:sendMagicEffect(CONST_ME_TELEPORT)
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "This door is sealed! Please talk with Roger to access this door!")
    end

    return true
end

action:uid(25062)
action:register()
