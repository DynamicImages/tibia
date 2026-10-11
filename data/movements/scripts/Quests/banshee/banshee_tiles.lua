-- Banshee Quest: 5th seal (true path), invisible-path tile maze.
-- Correct tiles (aid 889): green shimmer. Wrong tiles (aid 888): teleported
-- back to the maze entrance with a red flash. The blue flame (aid 890):
-- teleports onward and sets bansheeQuestTruePathSeal.
-- Ported from realots 7.7 movements/scripts/The Queen of the Banshees Quest/banshee_tiles.lua
local config = {
	failPos = Position(32184, 31940, 14),
	flamePos = Position(32268, 31856, 15),
	actionFail = 888,
	actionPass = 889,
	actionFlame = 890,
}

function onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end

	if item.actionid == config.actionFail then
		creature:teleportTo(config.failPos, false)
		creature:getPosition():sendMagicEffect(CONST_ME_MAGIC_RED)
	elseif item.actionid == config.actionPass then
		creature:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
	elseif item.actionid == config.actionFlame then
		creature:teleportTo(config.flamePos, false)
		creature:setStorageValue(PlayerStorageKeys.bansheeQuestTruePathSeal, 1)
		creature:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	end
	return true
end
