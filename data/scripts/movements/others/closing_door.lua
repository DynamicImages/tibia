-- Level and quests closing door (onStepIn).
-- This prevents a player who has not yet done the quest, from crossing the player who has already done so, skipping the entire quest and going straight to the final reward.
local closingDoor = MoveEvent()

local doorIds = {}
for index, value in ipairs(QuestDoorTable) do
    if not table.contains(doorIds, value.openDoor) then
        table.insert(doorIds, value.openDoor)
    end
end
for index, value in ipairs(LevelDoorTable) do
    if not table.contains(doorIds, value.openDoor) then
        table.insert(doorIds, value.openDoor)
    end
end

function closingDoor.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return
	end

    for index, value in ipairs(QuestDoorTable) do
		 if value.openDoor == item.itemid then
			-- 2026-11-15 (hourly run 134): align with questDoor.onUse
			-- (doors.lua), which opens for storage != -1 OR group
			-- access. Without the access exemption here, a god
			-- without the storage was opened onto the door tile by
			-- onUse and then bounced to their login tile by this
			-- handler with the "sealed" message (run 133 diags +
			-- instrumented TFS log: access=true, OPEN branch,
			-- stepIn from=login pos). Staff pass both handlers now;
			-- the anti-carry guard still binds group-1 players.
			-- aid 100 = free sentinel (quest_lint 2026-12-13): align with questDoor.onUse
			if item.actionid == 100 or player:getStorageValue(item.actionid) ~= -1 or player:getGroup():getAccess() then
				return true
			else
				player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The door seems to be sealed against unwanted intruders.")
				player:teleportTo(fromPosition, true, CONST_ME_NONE)
			return false
			end
		end
	end
	if item.actionid >= 150001 and item.actionid <= 150999 then
		local requiredResets = item.actionid - 150000
		if player:getResetCount() >= requiredResets then
			return true
		else
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
				string.format("You need %d reset(s) to pass here.", requiredResets))
			player:teleportTo(fromPosition, true)
			return false
		end
	end

	for index, value in ipairs(LevelDoorTable) do
		 if value.openDoor == item.itemid then
			-- 2026-11-15 (hourly run 134): same alignment as the quest
			-- branch above — levelDoor.onUse also opens for group
			-- access, so this handler must admit staff too, or a god
			-- is opened onto the tile and bounced with "Only the
			-- worthy may pass."
			if item.actionid > 0 and (player:getLevel() >= item.actionid - 1000 or player:getGroup():getAccess()) then
				return true
			else
				player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Only the worthy may pass.")
				player:teleportTo(fromPosition, true, CONST_ME_NONE)
				return false
			end
		end
	end
	return true
end

for index, value in ipairs(doorIds) do
    closingDoor:id(value)
end

closingDoor:register()

-- Level and quests closing door (onStepOut).
-- This closes the door after the player passes through it.
local closingDoor = MoveEvent()

local doorIds = {}
for index, value in ipairs(QuestDoorTable) do
    if not table.contains(doorIds, value.openDoor) then
        table.insert(doorIds, value.openDoor)
    end
end
for index, value in ipairs(LevelDoorTable) do
    if not table.contains(doorIds, value.openDoor) then
        table.insert(doorIds, value.openDoor)
    end
end

function closingDoor.onStepOut(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return
	end

	local tile = Tile(position)
	if tile:getCreatureCount() > 0 then
		return true
	end

	local newPosition = {x = position.x + 1, y = position.y, z = position.z}
	local query = Tile(newPosition):queryAdd(creature)
	if query ~= RETURNVALUE_NOERROR or query == RETURNVALUE_NOTENOUGHROOM then
		newPosition.x = newPosition.x - 1
		newPosition.y = newPosition.y + 1
		query = Tile(newPosition):queryAdd(creature)
	end

	if query == RETURNVALUE_NOERROR or query ~= RETURNVALUE_NOTENOUGHROOM then
		doRelocate(position, newPosition)
	end

	local i, tileItem, tileCount = 1, true, tile:getThingCount()
	while tileItem and i < tileCount do
		tileItem = tile:getThing(i)
		if tileItem and tileItem:getUniqueId() ~= item.uid and tileItem:getType():isMovable() then
			doRelocate(position, creature:getPosition())
		else
			i = i + 1
		end
	end

	for index, value in ipairs(LevelDoorTable) do
		if value.openDoor == item.itemid then
			item:transform(value.closedDoor)
		end
	end
	for index, value in ipairs(QuestDoorTable) do
		if value.openDoor == item.itemid then
			item:transform(value.closedDoor)
		end
	end
	return true
end

for index, value in ipairs(doorIds) do
    closingDoor:id(value)
end

closingDoor:register()
