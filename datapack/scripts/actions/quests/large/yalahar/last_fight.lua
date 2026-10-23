-- In Service of Yalahar Quest (8.4) - Final battle globe (UID 3086)
-- Starts the Azerus boss fight with timed waves

local waves = {
	{x = 32779, y = 31166, z = 10},
	{x = 32787, y = 31166, z = 10},
	{x = 32782, y = 31162, z = 10},
	{x = 32784, y = 31162, z = 10},
	{x = 32782, y = 31170, z = 10},
	{x = 32784, y = 31170, z = 10},
}

local creatureNames = {
	[1] = "Rift Worm",
	[2] = "Rift Scythe",
	[3] = "Rift Brood",
	[4] = "War Golem",
}

local effectPositions = {
	{x = 32779, y = 31161, z = 10},
	{x = 32787, y = 31171, z = 10},
}

local arenaCenter = Position(32783, 31166, 10)

local function doClearAreaAzerus()
	if getGlobalStorageValue(GlobalStorageKeys.InServiceOfYalahar.LastFight) == 1 then
		local spectators = Game.getSpectators(arenaCenter, false, false, 10, 10, 10, 10)
		for i = 1, #spectators do
			local spectator = spectators[i]
			if spectator:isMonster() then
				spectator:getPosition():sendMagicEffect(CONST_ME_POFF)
				spectator:remove()
			end
		end
		setGlobalStorageValue(GlobalStorageKeys.InServiceOfYalahar.LastFight, 0)
	end
	return true
end

local function doChangeAzerus()
	local spectators = Game.getSpectators(arenaCenter, false, false, 10, 10, 10, 10)
	for i = 1, #spectators do
		local spectator = spectators[i]
		if spectator:isMonster() and spectator:getName():lower() == "azerus" then
			spectator:say("No! I am losing my energy!", TALKTYPE_MONSTER_SAY)
			Game.createMonster("Azerus", spectator:getPosition(), false, true)
			spectator:remove()
			return true
		end
	end
	return false
end

local function summonMonster(name, position)
	Game.createMonster(name, position, false, true)
	position:sendMagicEffect(CONST_ME_TELEPORT)
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if getGlobalStorageValue(GlobalStorageKeys.InServiceOfYalahar.LastFight) == 1 then
		player:say("You have to wait some time before this globe charges.", TALKTYPE_MONSTER_SAY)
		return true
	end

	local spectators = Game.getSpectators(arenaCenter, false, true, 10, 10, 10, 10)
	if #spectators < 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need at least 1 player inside the quest room.")
		return true
	end

	setGlobalStorageValue(GlobalStorageKeys.InServiceOfYalahar.LastFight, 1)
	addEvent(Game.createMonster, 18 * 1000, "Azerus2", Position(32783, 31167, 10), false, true)

	for i = 1, #creatureNames do
		for k = 1, #waves do
			local wpos = waves[k]
			addEvent(summonMonster, (i - 1) * 60 * 1000, creatureNames[i], Position(wpos.x, wpos.y, wpos.z))
		end
	end

	for i = 1, #effectPositions do
		local epos = effectPositions[i]
		Position(epos.x, epos.y, epos.z):sendMagicEffect(CONST_ME_HOLYAREA)
	end

	addEvent(doChangeAzerus, 3 * 60 * 1000)
	addEvent(doClearAreaAzerus, 5 * 60 * 1000)
	return true
end

action:uid(3086)
action:register()
