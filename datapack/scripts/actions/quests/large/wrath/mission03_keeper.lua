-- Wrath of the Emperor Quest (8.6) - Mission 03: The Keeper
-- Use snake plant (11364) on plant (aid 8026) 5x, then keeper spawns
-- Use empty vial (11360) to get keeper's essence

local function revertKeeperstorage()
	setGlobalStorageValue(GlobalStorageKeys.WrathOfTheEmperor.Mission03 or 0, 0)
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local itemId = item:getId()
	-- Note: Mission03 uses a global counter in the reference; using player storage here
	local keeperStorage = Storage.Quest.U8_6.WrathOfTheEmperor.Mission03
	if itemId == 11364 and target:getActionId() == 8026 then
		local count = math.max(0, player:getStorageValue(keeperStorage))
		if count < 5 then
			player:setStorageValue(keeperStorage, count + 1)
			player:say("The plant twines and twiggles even more than before, it almost looks as it would scream great pain.", TALKTYPE_MONSTER_SAY)
		elseif count == 5 then
			player:removeItem(11364, 1)
			player:setStorageValue(keeperStorage, 6)
			toPosition:sendMagicEffect(CONST_ME_YELLOW_RINGS)
			Game.createMonster("The Keeper", Position(33171, 31058, 11), false, true)
			Position(33171, 31058, 11):sendMagicEffect(CONST_ME_TELEPORT)
		end
	elseif itemId == 11360 then
		if player:getStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Questline) == 7 then
			player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Questline, 8)
			player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Mission03, 2)
			player:addItem(11367, 1)
		end
	end
	return true
end

action:id(11360, 11364)
action:register()
