-- Wrath of the Emperor Quest (8.6) - Mission 08: Doors
-- Simple teleport doors (item 11141)

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not player then
		return true
	end
	local pos = player:getPosition()
	local tpos = target:getPosition()
	if pos.y == 31112 then
		player:teleportTo(Position(tpos.x, tpos.y - 1, 12))
		pos:sendMagicEffect(CONST_ME_POFF)
	else
		player:teleportTo(Position(tpos.x, tpos.y + 1, 12))
		pos:sendMagicEffect(CONST_ME_POFF)
	end
	return true
end

action:id(11141)
action:register()
