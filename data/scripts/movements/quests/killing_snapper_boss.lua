-- Killing in the Name of: boss teleports, 28 bosses (storages 34100-34127
-- set by task rewards in lib/functions/killing_in_the_name_of.lua).
-- Positions: canary movements_boss.lua == orts2 killing_in_the_name_of.lua
-- (player/boss/center/range agree 28/28; playerPos differs 2 minor:
-- shardhead/fazzrah, canary taken). Special bosses (demodras/tiquanda/
-- necropharus/horned fox) held: separate mission storages, not this table.
local bosses = {
	{ name = "the snapper", storage = 34100, teleport = Position(32608, 32714, 8), player = Position(32610, 32723, 8), boss = Position(32617, 32732, 8), center = Position(32613, 32727, 8), rangeX = 5, rangeY = 5 },
	{ name = "hide", storage = 34101, teleport = Position(32822, 32693, 8), player = Position(32815, 32703, 8), boss = Position(32816, 32712, 8), center = Position(32816, 32707, 8), rangeX = 6, rangeY = 5 },
	{ name = "deathbine", storage = 34102, teleport = Position(32722, 32762, 8), player = Position(32715, 32736, 8), boss = Position(32714, 32713, 8), center = Position(32716, 32724, 8), rangeX = 9, rangeY = 13 },
	{ name = "the bloodtusk", storage = 34103, teleport = Position(32104, 31116, 2), player = Position(32102, 31124, 2), boss = Position(32102, 31134, 2), center = Position(32101, 31129, 2), rangeX = 5, rangeY = 6 },
	{ name = "shardhead", storage = 34104, teleport = Position(32141, 31144, 3), player = Position(32152, 31137, 3), boss = Position(32159, 31132, 3), center = Position(32155, 31136, 3), rangeX = 5, rangeY = 7 },
	{ name = "esmeralda", storage = 34105, teleport = Position(32758, 31245, 9), player = Position(32759, 31252, 9), boss = Position(32759, 31258, 9), center = Position(32759, 31254, 9), rangeX = 4, rangeY = 4 },
	{ name = "fleshcrawler", storage = 34106, teleport = Position(33044, 32794, 11), player = Position(33100, 32785, 11), boss = Position(33121, 32797, 11), center = Position(33112, 32789, 11), rangeX = 15, rangeY = 13 },
	{ name = "ribstride", storage = 34107, teleport = Position(33109, 32803, 13), player = Position(33012, 32813, 13), boss = Position(33013, 32801, 13), center = Position(33012, 32805, 13), rangeX = 10, rangeY = 9 },
	{ name = "the bloodweb", storage = 34108, teleport = Position(32122, 31188, 4), player = Position(32019, 31037, 8), boss = Position(32032, 31033, 8), center = Position(32023, 31033, 8), rangeX = 11, rangeY = 11 },
	{ name = "thul", storage = 34109, teleport = Position(32085, 32782, 12), player = Position(32078, 32780, 13), boss = Position(32088, 32780, 13), center = Position(32083, 32781, 13), rangeX = 6, rangeY = 6 },
	{ name = "the old widow", storage = 34110, teleport = Position(32814, 32280, 8), player = Position(32805, 32280, 8), boss = Position(32797, 32281, 8), center = Position(32801, 32276, 8), rangeX = 5, rangeY = 5 },
	{ name = "hemming", storage = 34111, teleport = Position(32992, 31443, 7), player = Position(32999, 31452, 8), boss = Position(33013, 31441, 8), center = Position(33006, 31445, 8), rangeX = 9, rangeY = 7 },
	{ name = "tormentor", storage = 34112, teleport = Position(32072, 31283, 10), player = Position(32043, 31258, 11), boss = Position(32058, 31267, 11), center = Position(32051, 31264, 11), rangeX = 11, rangeY = 14 },
	{ name = "flameborn", storage = 34113, teleport = Position(32816, 31026, 7), player = Position(32940, 31064, 8), boss = Position(32947, 31058, 8), center = Position(32944, 31060, 8), rangeX = 11, rangeY = 10 },
	{ name = "fazzrah", storage = 34114, teleport = Position(33310, 31183, 7), player = Position(32993, 31175, 7), boss = Position(33005, 31174, 7), center = Position(33003, 31177, 7), rangeX = 14, rangeY = 6 },
	{ name = "tromphonyte", storage = 34115, teleport = Position(33136, 31186, 8), player = Position(33111, 31184, 8), boss = Position(33120, 31195, 8), center = Position(33113, 31188, 8), rangeX = 11, rangeY = 18 },
	{ name = "sulphur scuttler", storage = 34116, teleport = Position(33286, 31112, 8), player = Position(33269, 31046, 9), boss = Position(33274, 31037, 9), center = Position(33088, 31012, 8), rangeX = 11, rangeY = 11 },
	{ name = "bruise payne", storage = 34117, teleport = Position(32679, 31114, 3), player = Position(33237, 31006, 2), boss = Position(33266, 31016, 2), center = Position(33251, 31016, 2), rangeX = 22, rangeY = 11 },
	{ name = "the many", storage = 34118, teleport = Position(32920, 32883, 8), player = Position(32921, 32893, 8), boss = Position(32926, 32903, 8), center = Position(32921, 32898, 8), rangeX = 5, rangeY = 6 },
	{ name = "the noxious spawn", storage = 34119, teleport = Position(32842, 32660, 11), player = Position(32842, 32667, 11), boss = Position(32843, 32675, 11), center = Position(32843, 32670, 11), rangeX = 5, rangeY = 5 },
	{ name = "gorgo", storage = 34120, teleport = Position(32799, 32501, 11), player = Position(32759, 32447, 11), boss = Position(32763, 32435, 11), center = Position(32759, 32440, 11), rangeX = 9, rangeY = 10 },
	{ name = "stonecracker", storage = 34121, teleport = Position(33251, 31719, 14), player = Position(33259, 31694, 15), boss = Position(33257, 31705, 15), center = Position(33259, 31670, 15), rangeX = 5, rangeY = 7 },
	{ name = "leviathan", storage = 34122, teleport = Position(31926, 31071, 10), player = Position(31915, 31071, 10), boss = Position(31903, 31072, 10), center = Position(31909, 31072, 10), rangeX = 8, rangeY = 7 },
	{ name = "kerberos", storage = 34123, teleport = Position(32044, 32547, 14), player = Position(32048, 32581, 15), boss = Position(32032, 32565, 15), center = Position(32041, 32569, 15), rangeX = 11, rangeY = 13 },
	{ name = "ethershreck", storage = 34124, teleport = Position(33115, 31004, 8), player = Position(33089, 31021, 8), boss = Position(33085, 31004, 8), center = Position(33088, 31012, 8), rangeX = 11, rangeY = 11 },
	{ name = "paiz the pauperizer", storage = 34125, teleport = Position(33066, 31104, 2), player = Position(33069, 31110, 1), boss = Position(33082, 31105, 1), center = Position(33076, 31110, 1), rangeX = 8, rangeY = 6 },
	{ name = "bretzecutioner", storage = 34126, teleport = Position(32003, 31189, 10), player = Position(31973, 31184, 10), boss = Position(31979, 31176, 10), center = Position(31973, 31177, 10), rangeX = 15, rangeY = 10 },
	{ name = "zanakeph", storage = 34127, teleport = Position(33095, 31075, 12), player = Position(33077, 31040, 12), boss = Position(33082, 31056, 12), center = Position(33077, 31050, 12), rangeX = 13, rangeY = 10 },
}
local function roomOccupied(b, excludeId)
	for x = b.center.x - b.rangeX, b.center.x + b.rangeX do
		for y = b.center.y - b.rangeY, b.center.y + b.rangeY do
			local tile = Tile(Position(x, y, b.center.z))
			if tile then
				local c = tile:getTopCreature()
				if c and c:isPlayer() and c:getId() ~= excludeId then return true end
			end
		end
	end
	return false
end
local function kick(cid, b)
	local player = Player(cid)
	if player and player:getPosition():isInRange(b.center, b.rangeX, b.rangeY) then
		player:teleportTo(b.teleport)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your time is up.")
	end
end
for _, b in ipairs(bosses) do
	local ev = MoveEvent()
	function ev.onStepIn(creature, item, position, fromPosition)
		local player = creature:getPlayer()
		if not player then return true end
		if player:getStorageValue(b.storage) ~= 1 or roomOccupied(b, player:getId()) then
			player:teleportTo(fromPosition)
			fromPosition:sendMagicEffect(CONST_ME_TELEPORT)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You don't have access to this area.")
			return true
		end
		player:setStorageValue(b.storage, 2)
		player:teleportTo(b.player)
		b.player:sendMagicEffect(CONST_ME_TELEPORT)
		Game.createMonster(b.name, b.boss)
		addEvent(kick, 10 * 60 * 1000, player:getId(), b)
		player:say("You have ten minutes to kill and loot this boss. Otherwise you will lose that chance and will be kicked out.", TALKTYPE_MONSTER_SAY)
		return true
	end
	ev:type("stepin")
	ev:position(b.teleport)
	ev:register()
end
