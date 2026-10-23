-- Rookgaard Golden Key Quest (AID 3109)
-- Player must place 8 specific items on designated tiles, then pull the switch.
-- Requires Rook stayer vocation and storage 7034 unset.
-- Rewards golden key (item 2091, AID 2009, "Key: 1037").
-- Ported from 7.4 "switch/rook/golden key.lua" to TFS 1.8.

local STORAGE_KEY = 7034
local GOLDEN_KEY_ID = 2091
local GOLDEN_KEY_AID = 2009
local SWITCH_OFF = 1945
local SWITCH_ON = 1946

-- {position, expectedItemId, missingMessage}
local requiredItems = {
    {pos = Position(32160, 32163, 8),  itemId = 3374, msg = "Legion helmet is missing."},   -- legion helmet
    {pos = Position(32154, 32222, 8),  itemId = 3358, msg = "Chain armor is missing."},     -- chain armor
    {pos = Position(32052, 32233, 8),  itemId = 3362, msg = "Studded legs is missing."},    -- studded legs
    {pos = Position(31984, 32213, 8),  itemId = 3552, msg = "Leather boots is missing."},   -- leather boots
    {pos = Position(32015, 32202, 8),  itemId = 2874, msg = "Vial is missing."},            -- vial
    {pos = Position(32168, 32139, 9),  itemId = 3283, msg = "Carlin sword is missing."},    -- carlin sword
    {pos = Position(32002, 32116, 8),  itemId = 3054, msg = "Silver amulet is missing."},   -- silver amulet
    {pos = Position(32127, 32070, 11), itemId = 3430, msg = "Copper shield is missing."},   -- copper shield
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if item:getId() == SWITCH_ON then
        item:transform(SWITCH_OFF)
        return true
    end

    if item:getId() ~= SWITCH_OFF then
        player:sendCancelMessage("Sorry not possible.")
        return false
    end

    -- Only Rook stayers (vocation 9 in 7.4 scheme)
    if player:getVocation():getId() ~= 9 then
        player:sendCancelMessage("Only Rook stayers may pull this switch!")
        return false
    end

    if player:getStorageValue(STORAGE_KEY) > 0 then
        player:sendCancelMessage("You have already done this part!")
        return false
    end

    -- Verify all 8 items are on their tiles
    local toRemove = {}
    for _, req in ipairs(requiredItems) do
        local tile = Tile(req.pos)
        if not tile then
            player:sendCancelMessage(req.msg)
            return false
        end
        local found = tile:getItemById(req.itemId)
        if not found then
            player:sendCancelMessage(req.msg)
            return false
        end
        table.insert(toRemove, found)
    end

    -- All present: consume items, give golden key
    for _, it in ipairs(toRemove) do
        it:remove()
    end

    local key = player:addItem(GOLDEN_KEY_ID, 1)
    if key then
        key:setActionId(GOLDEN_KEY_AID)
        key:setSpecialDescription("(Key: 1037)")
    end
    player:sendTextMessage(MESSAGE_INFO_DESCR, "You have found a golden key.")
    player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
    player:setStorageValue(STORAGE_KEY, 1)
    item:transform(SWITCH_ON)

    return true
end

action:aid(3109)
action:register()
