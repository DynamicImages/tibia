-- Wrath of the Emperor Quest (8.6) - Mission 08: Uninvited guests lever
-- UIDs 3184/3185: levers that teleport players in the rebel hideout

local config = {
	[3184] = Position(33082, 31110, 2),
	[3185] = Position(33078, 31080, 13),
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local targetPosition = config[item:getUniqueId()]
	if not targetPosition then
		return true
	end

	item:transform(item:getId() == 2772 and 2773 or 2772)

	local checkPos = Position(toPosition.x, toPosition.y + 1, toPosition.z)
	local creature = Tile(checkPos):getTopCreature()
	if not creature or not creature:isPlayer() then
		return true
	end

	if item:getId() ~= 2772 then
		return true
	end

	creature:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	creature:teleportTo(targetPosition)
	targetPosition:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

action:uid(3184, 3185)
action:register()
