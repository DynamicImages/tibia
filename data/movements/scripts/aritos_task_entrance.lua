-- Arito's Task Quest: nomad cave entrance (MOVEMENT script)
-- Step-in tile in front of the cave in the Kha'Zeel mountains. Per the
-- wiki, Arito tells you to place a scimitar left of the rock and pour water
-- to its right, and you must talk to him (and bring the nomad parchment)
-- before attempting entry - otherwise you lose your scimitar and water.
--
-- Simplified: stepping on the tile requires having talked to Arito
-- (storage) and carrying a scimitar (2419) plus a waterskin (2031).
-- Otherwise the player is bounced back.
-- Map note: stamp AID 15105 on the cave entrance tile.
-- Registered in data/movements/movements.xml.

local SCIMITAR_ID = 2419
local WATERSKIN_ID = 2031

function onStepIn(creature, item, position, fromPosition)
    if not creature:isPlayer() or creature:isInGhostMode() then
        return true
    end
    local player = creature

    if player:getStorageValue(PlayerStorageKeys.aritosTask) < 1 then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            "A strange force pushes you back. You should talk to Arito in Ankrahmun first.")
        player:teleportTo(fromPosition, true)
        return false
    end

    if player:getItemCount(SCIMITAR_ID) == 0 or player:getItemCount(WATERSKIN_ID) == 0 then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            "The sealed entrance does not budge. Arito spoke of a scimitar and an offering of water.")
        player:teleportTo(fromPosition, true)
        return false
    end

    return true
end
