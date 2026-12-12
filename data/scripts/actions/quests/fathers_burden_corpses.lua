-- A Father's Burden Quest: the four components (Tereban, Edron)
-- Use each quest corpse/object once to collect its component:
--   dead Heoni (11590)        -> Strong Sinew (11548)
--   sarcophagus (aid 2000, at 33235,32803,12 in Mahrdis Tomb) -> Magic Crystal (11552)
--   Spider Victim = container 11591 (aid 2000, uid 3504, at 33215,31413,10) -> Exquisite Silk (11545)
--   dead Glitterscale (11589) -> Flexible Dragon Scale (11550)
--
-- 2026-11-13 (run 89): the corpse ids are 11589/11590, NOT the pack ids
-- 12545/12546. Ground truth: the serving items.otb carries 11589/11590 as
-- structural server-id entries (attr 0x10 + 0x11, client id == server id)
-- and 12545-12547 appear only as stray bytes, never as item nodes; the
-- serving monster files agree (heoni.lua corpse = 11590, glitterscale.lua
-- corpse = 11589); the full items.xml (items.xml.bak, 3.7 MB) also lists
-- 11589 "dead Glitterscale" / 11590 "dead Heoni" with duration 500 +
-- decayTo 0, which is what was restored into the serving items.xml this
-- run. OTG/Angelion items.xml list 12545-12547 by name only -- those ids
-- are NOT in the 8.6 client OTB, so the old registration could never fire.
-- PROVEN run 89 (probe_fathers_corpses.py 21/21): kill Heoni -> use
-- corpse 11590 -> sinew 11548 (600534=1, repeat refused); kill
-- Glitterscale -> use corpse 11589 -> scale 11550 (600532=1, repeat
-- refused); both turned in to Tereban (42954=2, 42961=2, Progress=2).
-- The Spider Victim is the 11591 container (aid 2000, uid 3504, holds
-- the silk 11545) at (33215,31413,10) -- proven run 89 via the generic
-- aid-2000 chest fallthrough below (uid 3504=1, 600533 stays -1 by
-- design). Id 12547 is dead (not in the OTB) and is no longer
-- registered. Item 11591 has no name in any pack's items.xml, so it
-- stays unnamed; the OTB type is all the handler needs.
-- The other box/chest legs live in the same aid-2000 uid sequence on
-- the map (wood 2469 uid 3500, iron 2469 uid 3501, root 2469 uid 3502,
-- cloth 1983 uid 3505) and are served by the same fallthrough; wood
-- proven run 89, cloth/iron/root by probe_fathers_containers.py.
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
-- STILL OWED (run 89): Heoni + Glitterscale have NO spawn on the serving
-- map (world-spawn.xml 0 hits; the run-89 proof used /testsummon). Real
-- rooms per the wiki spoiler: Heoni in the sealed room at Edron Wyvern
-- Hill far east; Glitterscale in the Greenshore dragon lair sealed room
-- (west corridor). Spawn positions still need a map survey -- not
-- invented here. The sealed doors + the Isle of the Kings pick-hole for
-- the cloth leg are likewise unproven in-world.
--
-- NOTE on actionid 2000: it was already registered to the generic
-- quests/quests.lua chest handler. This script intentionally overrides it
-- (registered later in actions.xml) and preserves that generic chest
-- behaviour as a fallback for every other aid-2000 object, so nothing
-- that worked before breaks.
-- Registered on itemids 11589/11590 and actionid 2000.

local HEONI_ID = 11590
local GLITTERSCALE_ID = 11589

local SINEW_ID = 11548
local MAGIC_CRYSTAL_ID = 11552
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
    -- Flag-gated (config.lua rookgaardTutorialEnabled): OFF means the
    -- chest is a plain quest chest — no tutorial popup, no storage advance.
    -- This MUST live here, not only in quests/quests.lua: this file's
    -- aid-2000 registration wins (Actions::registerLuaEvent emplace is
    -- first-wins; boot logs "Duplicate registered item with aid: 2000"),
    -- so this copy is the handler that actually serves aid-2000 chests.
    -- The chest is already stamped in World.otbm at (32032, 32276, 5):
    -- id 7757, aid 2000, uid 50080, contains coat 3562. Keep in sync
    -- with the same block in quests/quests.lua.
    -- Formorgar Mines paper trigger (CANDIDATE angelion map uid3058
    -- (32027,31104,11) paper; ABSENT-DIG 2026-12-12): opening at
    -- Questline 35 advances to 36 so Hjaern 'tylaf' can fire.
    if questId == 3058 and player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline) == 35 then
        player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline, 36)
        player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.Mission09, 2)
    end
    if questId == 50080 and configManager.getBoolean(configKeys.ROOKGAARD_TUTORIAL_ENABLED) then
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

action:id(11589, 11590)
action:aid(2000)
action:register()
