-- Queen of the Banshees seals 2, 3 and 5 (aids 50014, 50015, 50016, 50017).
-- Fork keys: Storage.Quest.U7_2.TheQueenOfTheBanshees.
-- Item translation by name from data/items/items.xml: the pack's white
-- pearl 2143 / black pearl 2144 are white pearl 3026 / black pearl 3027
-- on this fork (2143 is unnamed and 2144 is lava here).

local BANSHEE = Storage.Quest.U7_2.TheQueenOfTheBanshees
local WHITE_PEARL = 3026
local BLACK_PEARL = 3027

-- Fifth-seal path: aid 50014 tiles pass with a green effect, aid 50015
-- tiles bounce the player to (32185, 31939, 14). No storage gate on
-- the path itself. Registered as two MoveEvents sharing one local
-- step function (canonical `function X.onStepIn` definitions: the
-- assignment form `X.onStepIn = fn` proved to not fire on this fork
-- in the prover, and a single aid(50014, 50015) registration fired
-- for 50014 only).
local function fifthSealStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if item:getActionId() == 50014 then
		position:sendMagicEffect(CONST_ME_MAGIC_GREEN)
	else
		player:teleportTo(Position(32185, 31939, 14), false)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	end
	return true
end

local fifthSealPass = MoveEvent()
function fifthSealPass.onStepIn(creature, item, position, fromPosition)
	return fifthSealStepIn(creature, item, position, fromPosition)
end
fifthSealPass:type("stepin")
fifthSealPass:aid(50014)
fifthSealPass:register()

local fifthSealBounce = MoveEvent()
function fifthSealBounce.onStepIn(creature, item, position, fromPosition)
	return fifthSealStepIn(creature, item, position, fromPosition)
end
fifthSealBounce:type("stepin")
fifthSealBounce:aid(50015)
fifthSealBounce:register()

-- Third-seal warlock tile: first step sets the warlocks flag, shows a
-- red effect and spawns two Warlocks. Later steps are inert.
local warlockTile = MoveEvent()
function warlockTile.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(BANSHEE.ThirdSealWarlocks) < 1 then
		player:setStorageValue(BANSHEE.ThirdSealWarlocks, 1)
		position:sendMagicEffect(CONST_ME_MAGIC_RED)
		Game.createMonster("Warlock", Position(32215, 31835, 15))
		Game.createMonster("Warlock", Position(32215, 31840, 15))
	end
	return true
end
warlockTile:type("stepin")
warlockTile:aid(50016)
warlockTile:register()

-- Second-seal pearl gate: a player who already holds the seal bounces
-- back; otherwise both pearls must be present on their tiles
-- (white at (32173, 31871, 15), black at (32180, 31871, 15)) and are
-- consumed exactly once, teleporting the player 6 tiles north.
local pearlGate = MoveEvent()
function pearlGate.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local function bounce()
		player:teleportTo(fromPosition, true)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	end
	if player:getStorageValue(BANSHEE.SecondSeal) >= 1 then
		bounce()
		return true
	end
	local whiteTile = Tile(Position(32173, 31871, 15))
	local blackTile = Tile(Position(32180, 31871, 15))
	local whitePearl = whiteTile and whiteTile:getItemById(WHITE_PEARL)
	local blackPearl = blackTile and blackTile:getItemById(BLACK_PEARL)
	if not whitePearl or not blackPearl then
		bounce()
		return true
	end
	whitePearl:remove(1)
	blackPearl:remove(1)
	player:teleportTo(Position(position.x, position.y - 6, position.z))
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
pearlGate:type("stepin")
pearlGate:aid(50017)
pearlGate:register()
