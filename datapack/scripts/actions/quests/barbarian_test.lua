-- Barbarian Test Quest (Svargrond): the three tests
-- Test 1 (Barbarian Booze): sweeten the mead bucket (7142) with a honeycomb
--   (5902) and drink from it.
-- Test 2 (Bear Hugging): fill the empty mead horn (7140) at the mead bucket,
--   pour it for the bear (7174/7175), then hug the bear (use it).
-- Test 3 (Mammoth Pushing): drink 3 mugs of mead from Dankwart (handled by
--   the generic fluids script, which makes you drunk), then use the mammoth
--   (5666-5668, 6074) while drunk to push it.
-- Registered on itemids 7142/7140/7141/7174/7175/5902/5666/5667/5668/6074.

local BUCKET_ID = 7142          -- bucket filled with mead
local HORN_EMPTY_ID = 7140
local HORN_FULL_ID = 7141
local HONEYCOMB_ID = 5902
local BEAR_IDS = { [7174] = true, [7175] = true }
local MAMMOTH_IDS = { [5666] = true, [5667] = true, [5668] = true, [6074] = true }

local function isBear(id) return BEAR_IDS[id] == true end
local function isMammoth(id) return MAMMOTH_IDS[id] == true end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local id = item:getId()

    -- Test 1: drink from the mead bucket (needs honeycomb to sweeten it)
    if id == BUCKET_ID then
        if player:getStorageValue(PlayerStorageKeys.barbarianTestBooze) >= 1 then
            player:sendCancelMessage("You have already passed the booze test.")
            return true
        end
        if player:getItemCount(HONEYCOMB_ID) == 0 then
            player:sendCancelMessage("The mead is far too bland. You need a honeycomb to sweeten it.")
            return true
        end
        player:removeItem(HONEYCOMB_ID, 1)
        player:setStorageValue(PlayerStorageKeys.barbarianTestBooze, 1)
        player:say("Aaaah...", TALKTYPE_MONSTER_SAY)
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            "You mix the honeycomb into the mead and drink deeply. Test 1 passed!")
        return true
    end

    -- Test 1 alt: use honeycomb on the bucket
    if id == HONEYCOMB_ID and target and target:isItem() and target:getId() == BUCKET_ID then
        if player:getStorageValue(PlayerStorageKeys.barbarianTestBooze) >= 1 then
            player:sendCancelMessage("You have already passed the booze test.")
            return true
        end
        item:remove(1)
        player:setStorageValue(PlayerStorageKeys.barbarianTestBooze, 1)
        player:say("Aaaah...", TALKTYPE_MONSTER_SAY)
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            "You sweeten the mead with honeycomb and drink deeply. Test 1 passed!")
        return true
    end

    -- Test 2: fill the empty mead horn at the mead bucket
    if id == HORN_EMPTY_ID then
        if not target or not target:isItem() or target:getId() ~= BUCKET_ID then
            player:sendCancelMessage("Fill the mead horn at the bucket of mead.")
            return true
        end
        item:transform(HORN_FULL_ID)
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "You fill the mead horn to the rim.")
        return true
    end

    -- Test 2: pour the filled horn for the bear
    if id == HORN_FULL_ID then
        if not target or not target:isItem() or not isBear(target:getId()) then
            player:sendCancelMessage("Pour the mead for the bear.")
            return true
        end
        item:transform(HORN_EMPTY_ID)
        player:setStorageValue(PlayerStorageKeys.barbarianTestBear, 1)
        toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            "The bear laps up the mead and looks at you with newfound friendship. Now hug it!")
        return true
    end

    -- Test 2: hug the bear
    if isBear(id) then
        if player:getStorageValue(PlayerStorageKeys.barbarianTestBear) >= 2 then
            player:sendCancelMessage("The bear is already your friend.")
            return true
        end
        if player:getStorageValue(PlayerStorageKeys.barbarianTestBear) < 1 then
            player:sendCancelMessage("The bear growls at you. Maybe it wants some mead first.")
            return true
        end
        player:setStorageValue(PlayerStorageKeys.barbarianTestBear, 2)
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            "You hug the bear! It seems to enjoy it. Test 2 passed!")
        return true
    end

    -- Test 3: push the mammoth (must be drunk from 3 mugs of mead)
    if isMammoth(id) then
        if player:getStorageValue(PlayerStorageKeys.barbarianTestMammoth) >= 1 then
            player:sendCancelMessage("You have already pushed the mammoth.")
            return true
        end
        if not player:getCondition(CONDITION_DRUNK, CONDITIONID_DEFAULT) then
            player:sendCancelMessage(
                "You are far too sober for this. Drink 3 mugs of mead from Dankwart first!")
            return true
        end
        player:setStorageValue(PlayerStorageKeys.barbarianTestMammoth, 1)
        toPosition:sendMagicEffect(CONST_ME_POFF)
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            "With mead-fuelled strength you shove the mammoth aside. Test 3 passed!")
        return true
    end

    return false
end

action:id(7142, 7140, 7141, 7174, 7175, 5902, 5666, 5667, 5668, 6074)
action:register()
