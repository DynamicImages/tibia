local action = Action()
function action.onUse(player, chest, fromPosition, target, toPosition, isHotkey)
    local questId = chest:getUniqueId()
    if questId == nil then
        return false
    end

    if not chest:getType():isContainer() then
        error(string.format("[Error - LittleQuestChests::%d] Item %d is not a container.", questId, chest:getId()))
    end

    if player:getStorageValue(questId) ~= -1 then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
        return true
    end

    local items = chest:getItems()
    if #items == 0 then
        error(string.format("[Error - LittleQuestChests::%d] No items found for quest %d", questId, questId))
    end

    local totalWeight = 0
    for _, item in pairs(items) do
        totalWeight = totalWeight + item:getWeight()
    end

    if player:getFreeCapacity() < totalWeight then
        player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
        return true
    end

    player:setStorageValue(questId, 1)
    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format("You have found %s.", chest:getContentDescription()))
    for _, item in pairs(items) do
        player:addItemEx(item:clone(), true)
    end
    -- Rookgaard tutorial: Santiago's chest (uid 50080) advances the
    -- tutorial (Canary quest_system1.lua: tutorialIds[50080] = 5).
    -- Flag-gated (config.lua rookgaardTutorialEnabled): OFF means the
    -- chest is a plain quest chest — no tutorial popup, no storage advance.
    -- The chest itself is already stamped in World.otbm at
    -- (32032, 32276, 5): id 7757, aid 2000, uid 50080, contains coat 3562.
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

-- Generic once-only quest chests (aid 2000). Also the 15 Barbarian
-- Arena reward chests (run 155): aids 26300 (Greenhorn) / 27300
-- (Scrapper) / 28300 (Warlord), uids 4028-4042, contents already on
-- the map. Full-map scan: those aids appear nowhere else, so they
-- ride this grant (storage = uid). The Reward* storages (41156-41167)
-- are NOT set — nothing on the fork reads them.
action:aid(2000, 26300, 27300, 28300)
action:register()
