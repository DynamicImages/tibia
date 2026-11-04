-- Wrath of the Emperor Quest (8.6) - Mission 02: Sacred earth purification
-- Multi-step: clay + earth -> bowl + clay -> water -> coal -> purify pool

local waterpos = {
	Position(33282, 31036, 10),
	Position(33282, 31037, 10),
	Position(33283, 31037, 10),
	Position(33283, 31036, 10),
	Position(33283, 31038, 10),
	Position(33283, 31035, 10),
}

local function revertWater(position)
	local waterTile = Tile(position):getItemById(10113)
	if waterTile then
		waterTile:transform(10494)
	end
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local itemId = item:getId()
	local targetId = target:getId()
	if (itemId == 11329 and targetId == 11341) or (itemId == 11341 and targetId == 11329) then
		player:say("You carefully mix the clay with the sacred earth.", TALKTYPE_MONSTER_SAY)
		item:remove(1)
		target:remove(1)
		player:addItem(11344, 1)
	elseif itemId == 11344 and targetId == 11331 then
		player:say("You carefully coat the inside of the wooden bowl with the sacred clay.", TALKTYPE_MONSTER_SAY)
		target:remove(1)
		item:transform(11347)
	elseif itemId == 11347 and targetId == 10494 then
		player:say("Filling the corrupted water into the sacred bowl completly purifies the fluid.", TALKTYPE_MONSTER_SAY)
		item:transform(11333)
	elseif itemId == 11333 and targetId == 11345 then
		item:transform(11334)
		toPosition:sendMagicEffect(CONST_ME_POFF)
	elseif itemId == 11334 and target:getActionId() == 8025 then
		player:say("As you give the coal into the pool the corrupted fluid begins to dissolve, leaving purified, refreshing water.", TALKTYPE_MONSTER_SAY)
		item:remove(1)
		if player:getStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Questline) == 4 then
			player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Questline, 5)
			player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Mission02, 2)
		end
		for i = 1, 4 do
			waterpos[i]:sendMagicEffect(CONST_ME_GREEN_RINGS)
		end
		for i = 1, 6 do
			local tileItem = Tile(waterpos[i]):getItemById(10494)
			if tileItem then
				tileItem:transform(10113)
			end
			addEvent(revertWater, 60 * 1000, waterpos[i])
		end
	end
	return true
end

action:id(11329, 11333, 11334, 11341, 11344, 11347)
action:register()
