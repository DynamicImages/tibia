-- Killing in the Name of: Snapper boss teleport (CANDIDATE single
-- table: crystalserver movements_boss.lua snapper row; era lib has
-- no boss table, ABSENT-DIG 2026-12-12). Other 36 bosses held.
-- Storage 34100 set by task reward (killing_in_the_name_of.lua).
local setting = {
	teleportPosition = Position(32608, 32714, 8),
	playerPosition = Position(32610, 32723, 8),
	bossPosition = Position(32617, 32732, 8),
	centerPosition = Position(32613, 32727, 8),
	storage = 34100,
}
local function roomIsOccupied(centerPosition, onlyPlayers, rangeX, rangeY, excludeId)
	-- Tile scan (annihilator pattern): getSpectators range args are
	-- min/max ring, not a box, and false-positived on this fork.
	for x = centerPosition.x - rangeX, centerPosition.x + rangeX do
		for y = centerPosition.y - rangeY, centerPosition.y + rangeY do
			local tile = Tile(Position(x, y, centerPosition.z))
			if tile then
				local creature = tile:getTopCreature()
				if creature and creature:isPlayer() and creature:getId() ~= excludeId then
					return true
				end
			end
		end
	end
	return false
end
local function kickPlayer(cid)
	local player = Player(cid)
	if player and player:getPosition():isInRange(setting.centerPosition, 5, 5) then
		player:teleportTo(setting.playerPosition)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your time is up.")
	end
end
local snapperBoss = MoveEvent()
function snapperBoss.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return false
	end
	if player:getStorageValue(setting.storage) ~= 1 or roomIsOccupied(setting.centerPosition, true, 5, 5, player:getId()) then
		player:teleportTo(fromPosition)
		fromPosition:sendMagicEffect(CONST_ME_TELEPORT)
		return player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You don't have access to this area.")
	end
	player:setStorageValue(setting.storage, 2)
	player:teleportTo(setting.playerPosition)
	setting.playerPosition:sendMagicEffect(CONST_ME_TELEPORT)
	Game.createMonster("the snapper", setting.bossPosition)
	addEvent(kickPlayer, 10 * 60 * 1000, player:getId())
	return true
end
snapperBoss:type("stepin")
snapperBoss:position(setting.teleportPosition)
snapperBoss:register()
