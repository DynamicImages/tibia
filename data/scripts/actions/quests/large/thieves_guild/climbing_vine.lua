-- The Thieves Guild Quest (8.2) - Climbing vine teleports
-- AIDs 12501/12502: vine teleports to/from the secret room

local config = {
	[12501] = { x = 32336, y = 31813, z = 6 }, -- to the room
	[12502] = { x = 32337, y = 31815, z = 7 }, -- outside the room
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local targetPosition = config[item:getActionId()]
	if not targetPosition then
		return true
	end
	if player:isPzLocked() then
		player:sendTextMessage(MESSAGE_FAILURE, "You can not enter a protection zone after attacking another player.")
		player:getPosition():sendMagicEffect(CONST_ME_POFF)
		return true
	end
	player:teleportTo(Position(targetPosition.x, targetPosition.y, targetPosition.z))
	return true
end

action:aid(12501, 12502)
action:register()
