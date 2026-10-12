-- In Service of Yalahar Quest (8.4) - War golem machine activation
-- AIDs 23700/23701: insert 4 gear wheels (8775) to activate teleporter machines

local config = {
	[23700] = {
		storage = GlobalStorageKeys.InServiceOfYalahar.WarGolemsMachine1,
		machines = {
			{ x = 32882, y = 31323, z = 10 },
			{ x = 32882, y = 31320, z = 10 },
			{ x = 32882, y = 31318, z = 10 },
			{ x = 32882, y = 31316, z = 10 },
		},
	},
	[23701] = {
		storage = GlobalStorageKeys.InServiceOfYalahar.WarGolemsMachine2,
		machines = {
			{ x = 32869, y = 31322, z = 10 },
			{ x = 32869, y = 31320, z = 10 },
			{ x = 32869, y = 31318, z = 10 },
			{ x = 32869, y = 31316, z = 10 },
		},
	},
}

local function disableMachine(storage)
	setGlobalStorageValue(storage, -1)
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local machineGroup = config[item:getActionId()]
	if not machineGroup then
		return true
	end

	if getGlobalStorageValue(machineGroup.storage) == 1 then
		return true
	end

	if player:getItemCount(8775) < 4 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You don't have enough gear wheels to activate the machine.")
		return true
	end

	setGlobalStorageValue(machineGroup.storage, 1)
	addEvent(disableMachine, 60 * 60 * 1000, machineGroup.storage)
	player:removeItem(8775, 4)
	for i = 1, #machineGroup.machines do
		local mpos = machineGroup.machines[i]
		player:say("*CLICK*", TALKTYPE_MONSTER_YELL, false, player, Position(mpos.x, mpos.y, mpos.z))
	end

	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You insert all 4 gear wheels, them adjusting the teleporter to transport you to the deeper floor")
	return true
end

action:aid(23700, 23701)
action:register()
