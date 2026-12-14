local quests = {
    [50032] = { {count = 1, id = 3734} }, -- Bloord Herb Quest Dead Tree -- Reward: Blood Herb
	[55000] = { {count = 1, id = 2969, aid = 5010} }, -- Black Knight Dead Tree 1 -- Reward: Black Knight Villa Key (Silver Key 5010)
	[55001] = { {count = 1, id = 2969, aid = 5010} }, -- Black Knight Dead Tree 2 -- Reward: Black Knight Villa Key (Silver Key 5010)
	[55002] = { {count = 1, id = 3381} }, -- Black Knight Quest -- Reward: Crown Armor
	[55003] = { {count = 1, id = 3419} }, -- Black Knight Quest -- Reward: Crown Shield
    [56000] = { {count = 1, id = 3587} }, -- Rookgaard Premium Side Palm Tree -- Reward: Banana
	[56001] = { {count = 1, id = 3587} }, -- Rookgaard Free Side Palm Tree -- Reward: Banana
	[56002] = { {count = 1, id = 3379} }, -- Rookgaard Doublet Quest -- Reward: Doublet
    [64131] = { {count = 1, id = 2984} }, -- Rookgaard Wasp Tower -- Reward: Honeyflower
    [65201] = { {count = 1, id = 2972, aid = 3980} }, -- Deeper Fibula Small Hole -- Reward: Deeper Fibula Key (Golden Key 3980)
	[20003] = { {count = 1, id = 2822, text = "The map shows the original floor plan of this mine. You recognise your position and that the shaft to the south actually would reach much further. (In the lower right corner someone scribbled a note how to use the hoist on the first mine floor.)"} }, -- Formorgar Mines Hoist Quest Pile of Bones -- Reward: Map (2822)
	[20004] = { {count = 1, id = 2820, text = ".... the lever points to the left, the hoist will bring you one level higher. If it points to the right you will go one level deeper. These are the construction plans of the hoist. You now understand the mechanism and can use it according to your wishes."} }, -- Formorgar Mines Hoist Quest Box -- Reward: Instructions (2820)
	[3062] = { {count = 1, id = 7528} }, -- Koshei the Deathless Quest Loose Board -- Reward: Piece of Broken Amulet (7528)
	[3064] = { {count = 1, id = 7530} }, -- Koshei the Deathless Quest Kha'labal Sand -- Reward: Piece of Broken Amulet (7530)
}

-- Quest-log stage (PlayerStorageKeys.blackKnightQuest) reached when the chest is looted.
-- Stage 1 = villa key found (dead trees 55000/55001), stage 3 = reward claimed (chests 55002/55003).
-- Stage 2 (Black Knight slain) is set by the BlackKnightQuestKill creaturescript.
local blackKnightQuestStages = {
	[55000] = 1,
	[55001] = 1,
	[55002] = 3,
	[55003] = 3,
}

-- Formorgar Mines Hoist Quest progression: the hoist movement gates on
-- BOTH storages (Canary movements_hoist.lua). The generic handler sets
-- storage[uid]=1; these are the quest storages the hoist checks.
local formorgarHoistStorages = {
	[20003] = Storage.Quest.U8_0.TheIceIslands.FormorgarMinesHoistSkeleton,
	[20004] = Storage.Quest.U8_0.TheIceIslands.FormorgarMinesHoistChest,
}

-- Held-legs 2026-12-12: Djinn lamp exchange + Beregar Justice ring.
-- Djinn datum >=2 era families (otservme-fam + otx2): counter static lamp
-- uid2285 Gabel (33094,32524,1) / uid3024 Malor (33048,32630,1), exchange
-- Fa'hradin lamp for sleeping lamp, Mission03 1->2 (serving completion gate).
-- Carried sleeping lamp 3243 by elimination (static counter is 3263).
-- Justice: crystal uid50125 (32613,31386,14) + ring 8777 + values grounded;
-- setter script absent all witnesses, mechanism from questlog state 4.
local djinnCounters = {
	[2285] = Storage.Quest.U7_4.DjinnWar.EfreetFaction.Mission03,
	[3024] = Storage.Quest.U7_4.DjinnWar.MaridFaction.Mission03,
}

local action = Action()
function action.onUse(player, nonContainer, fromPosition, target, toPosition, isHotkey)
    local questId = nonContainer:getUniqueId()
    if questId == nil then
        return false
    end

	local djinnMission = djinnCounters[questId]
	if djinnMission then
		if player:getStorageValue(djinnMission) ~= 1 then
			return false
		end
		if not player:removeItem(3231, 1) then -- Fa'hradin lamp
			player:sendCancelMessage("You need Fa'hradin's lamp.")
			return true
		end
		player:addItem(3243, 1) -- sleeping gemmed lamp
		player:setStorageValue(djinnMission, 2)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_GREEN)
		return true
	end

	if questId == 3162 then -- Children of the Revolution tactical map shelf
		-- Datum: serving tile (33281,31219,7) uid3162 aid2001; angelion/orts2
		-- same uid/aid, orts2 grants tactical map 11101 Questline 1->2;
		-- era otservme/s3kk bookcase aid39550 same documents message.
		local children = Storage.Quest.U8_54.ChildrenOfTheRevolution
		if player:getStorageValue(children.Questline) ~= 1 then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The bookcase is empty.")
			return true
		end
		if not player:addItem(637, 1) then -- document (canary chain; 11101 addItem does not persist)
			player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
			return true
		end
		player:setStorageValue(children.Questline, 2)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "A batch of documents has been stashed in the shelf. These might be of interest to Zalamon.")
		toPosition:sendMagicEffect(CONST_ME_POFF)
		return true
	end

	if questId == 50125 then -- Beregar large crystal, Rerun's ring
		local justice = Storage.Quest.U8_4.TheHiddenCityOfBeregar.JusticeForAll
		if player:getStorageValue(justice) ~= 3 then
			return false
		end
		if player:getFreeCapacity() < ItemType(8777):getWeight() then
			player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
			return true
		end
		player:addItem(8777, 1)
		player:setStorageValue(justice, 4)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a ring.")
		return true
	end

    local reward = quests[questId]
	if not reward then
		return false
	end

    if player:getStorageValue(questId) ~= -1 then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
        return true
    end

    if #reward == 0 then
        error(string.format("[Error - NonContainerQuest::%d] No items found for quest %d", questId, questId))
    end

    local totalWeight = 0
    for _, item in pairs(reward) do
        totalWeight = totalWeight + ItemType(item.id):getWeight()
    end

    if player:getFreeCapacity() < totalWeight then
        player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
        return true
    end

    local contentDescription = ""
    for _, item in pairs(reward) do
		local key = player:addItem(item.id, item.count)
		if item.aid then
			key:setActionId(item.aid)
		end
		if item.text then
			key:setText(item.text)
		end

        if contentDescription == "" then
            contentDescription = ItemType(item.id):getName()
        else
            contentDescription = contentDescription .. ", " .. ItemType(item.id):getName()
        end
    end

    player:setStorageValue(questId, 1)
    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format("You have found a %s.", contentDescription))

    -- Formorgar Mines Hoist Quest progression
    local hoistStorage = formorgarHoistStorages[questId]
    if hoistStorage then
        player:setStorageValue(hoistStorage, 1)
    end

    -- Black Knight Quest log progression
    local questLogStage = blackKnightQuestStages[questId]
    if questLogStage then
        local questStorage = PlayerStorageKeys.blackKnightQuest
        if player:getStorageValue(questStorage) < questLogStage then
            player:setStorageValue(questStorage, questLogStage)
        end
    end

    return true
end

action:aid(2001)
action:register()
