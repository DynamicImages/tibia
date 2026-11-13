-- A Father's Burden Quest: the four components (Tereban, Edron)
-- Use each quest corpse/object once to collect its component:
--   dead Heoni (12546)        -> Strong Sinew (11548)
--   sarcophagus (aid 2000, at 33235,32803,12 in Mahrdis Tomb) -> Magic Crystal (11552)
--   Spider Victim (12547)     -> Exquisite Silk (11545)
--   dead Glitterscale (12545) -> Flexible Dragon Scale (11550)
--
-- The sarcophagus position was verified against the wiki (Mahrdis Tomb,
-- floor -5) and the RL 8.6 map (aid 2000, uid 3503 -- the "no uid" note
-- in the old header was wrong; OTBM dump 2026-11-13).
--
-- 2026-11-13 (run 71): the 1250x ids this file used are NOT in the serving
-- items.xml at all (grade-table run 4/5 PROVEN FAIL: reward 12508 absent).
-- Real 8.6 ids, verified against mateuzkl-86/data/items/items.xml names:
-- sinew 11548, silk 11545, scale 11550, crystal 11552. The sarcophagus on
-- the map is item 1994 (OTBM dump 2026-11-13: id 1994, aid 2000, uid 3503
-- at (33235,32803,12), containing 11552) -- NOT 1417-1420, which is why the
-- crystal branch never fired and storage 600531 stayed -1 while the
-- generic chest handler gave the crystal anyway. 1994 added below.
-- STILL OWED: the corpse trigger ids (12545/12546/12547) are also absent
-- from items.xml and no corpse object exists anywhere on the map (OTBM
-- scan 0 hits for 11589/11590/12545-12547); Canary's 11589/11590 are not
-- in our item set either. The three corpse branches stay dead until real
-- corpse ids + map stamps are sourced.
--
-- NOTE on actionid 2000: it was already registered to the generic
-- quests/quests.lua chest handler. This script intentionally overrides it
-- (registered later in actions.xml) and preserves that generic chest
-- behaviour as a fallback for every other aid-2000 object, so nothing
-- that worked before breaks.
-- Registered on itemids 12545/12546/12547 and actionid 2000.

local HEONI_ID = 12546
local SPIDER_VICTIM_ID = 12547
local GLITTERSCALE_ID = 12545

local SINEW_ID = 11548
local MAGIC_CRYSTAL_ID = 11552
local SILK_ID = 11545
local DRAGON_SCALE_ID = 11550

-- 1417-1420/34030: sarcophagus variants from other packs. 1994 is the
-- sarcophagus actually on the serving map at the crystal position
-- (OTBM dump 2026-11-13: id 1994, aid 2000, uid 3503, contains 11552).
local SARCOPHAGUS_IDS = { [1417] = true, [1418] = true, [1419] = true, [1420] = true, [34030] = true, [1994] = true }
local CRYSTAL_SARCOPHAGUS_POS = { x = 33235, y = 32803, z = 12 }

local function giveOnce(player, storageKey, itemId, message)
    if player:getStorageValue(storageKey) >= 1 then
        player:sendCancelMessage("There is nothing of value left here.")
        return true
    end
    player:addItem(itemId, 1)
    player:setStorageValue(storageKey, 1)
    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, message)
    return true
end

-- Generic quest-chest behaviour, preserved from quests/quests.lua for all
-- other aid-2000 objects (uid-keyed one-time loot chests).
local function genericQuestChest(player, chest)
    local questId = chest:getUniqueId()
    if questId == nil then
        return false
    end
    if not chest:getType():isContainer() then
        return false
    end
    if player:getStorageValue(questId) ~= -1 then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
        return true
    end
    local items = chest:getItems()
    if #items == 0 then
        return false
    end
    local totalWeight = 0
    for _, it in pairs(items) do
        totalWeight = totalWeight + it:getWeight()
    end
    if player:getFreeCapacity() < totalWeight then
        player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
        return true
    end
    player:setStorageValue(questId, 1)
    player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
        string.format("You have found %s.", chest:getContentDescription()))
    for _, it in pairs(items) do
        player:addItemEx(it:clone(), true)
    end
    -- Rookgaard tutorial: Santiago's chest (uid 50080) advances the
    -- tutorial (Canary quest_system1.lua: tutorialIds[50080] = 5).
    -- This MUST live here, not only in quests/quests.lua: this file's
    -- aid-2000 registration wins (Actions::registerLuaEvent emplace is
    -- first-wins; boot logs "Duplicate registered item with aid: 2000"),
    -- so this copy is the handler that actually serves aid-2000 chests.
    -- The chest is already stamped in World.otbm at (32032, 32276, 5):
    -- id 7757, aid 2000, uid 50080, contains coat 3562. Keep in sync
    -- with the same block in quests/quests.lua.
    if questId == 50080 then
        player:sendTutorial(5)
        player:setStorageValue(Storage.Quest.U8_2.TheBeginningQuest.SantiagoNpcGreetStorage, 3)
    end
    return true
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local id = item:getId()

    if id == HEONI_ID then
        return giveOnce(player, PlayerStorageKeys.fathersBurdenSinew, SINEW_ID,
            "You cut a strong sinew from Heoni's corpse.")
    end

    if id == SPIDER_VICTIM_ID then
        return giveOnce(player, PlayerStorageKeys.fathersBurdenSilk, SILK_ID,
            "You carefully extract exquisite silk from the spider victim.")
    end

    if id == GLITTERSCALE_ID then
        return giveOnce(player, PlayerStorageKeys.fathersBurdenScale, DRAGON_SCALE_ID,
            "You pry a flexible dragon scale from the glitterscale's corpse.")
    end

    -- aid-2000 branch (sarcophagi and generic quest chests)
    if SARCOPHAGUS_IDS[id] then
        if toPosition.x == CRYSTAL_SARCOPHAGUS_POS.x
                and toPosition.y == CRYSTAL_SARCOPHAGUS_POS.y
                and toPosition.z == CRYSTAL_SARCOPHAGUS_POS.z then
            return giveOnce(player, PlayerStorageKeys.fathersBurdenCrystal, MAGIC_CRYSTAL_ID,
                "You find a magic crystal inside the sarcophagus.")
        end
        return false
    end

    return genericQuestChest(player, item)
end

action:id(12545, 12546, 12547)
action:aid(2000)
action:register()
