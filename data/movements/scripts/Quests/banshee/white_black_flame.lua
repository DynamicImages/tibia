-- Banshee Quest: white/black flame shortcut (aid 692).
-- Plain teleport used inside the seal chambers; no storage is set here.
-- Ported from realots 7.7 movements/scripts/The Queen of the Banshees Quest/white_black_flame.lua
local destination = Position(32273, 31856, 15)

function onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end
	if item.actionid ~= 692 then
		return true
	end

	creature:teleportTo(destination, false)
	creature:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
