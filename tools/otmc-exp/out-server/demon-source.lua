local mType = Game.createMonsterType("demon-source")
local monster = {}

monster.name = "Demon"
monster.description = "a demon"
monster.experience = 6000
monster.outfit = {
	lookType = 35,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
	lookMount = 0
}

monster.health = 8200
monster.maxHealth = 8200
monster.runHealth = 0
monster.race = "fire"
monster.corpse = 5995
monster.speed = 280
monster.summonCost = 0

monster.changeTarget = {
	interval = 5000,
	chance = 8
}

monster.flags = {
	attackable = true,
	hostile = true,
	summonable = false,
	convinceable = false,
	illusionable = false,
	boss = false,
	ignoreSpawnBlock = false,
	pushable = false,
	canPushItems = true,
	canPushCreatures = true,
	staticAttackChance = 40,
	targetDistance = 1,
	healthHidden = false,
	canWalkOnEnergy = false,
	canWalkOnFire = false,
	canWalkOnPoison = false
}

monster.light = {
	level = 0,
	color = 0
}

monster.voices = {
	interval = 5000,
	chance = 10,
	{text = "MUHAHAHAHA!", yell = true},
	{text = "I SMELL FEEEEEAAAR!", yell = true},
	{text = "CHAMEK ATH UTHUL ARAK!", yell = true},
	{text = "Your resistance is futile!", yell = false},
	{text = "Your soul will be mine!", yell = false}
}

monster.immunities = {
	{type = "paralyze", condition = true},
	{type = "outfit", condition = false},
	{type = "invisible", condition = true},
	{type = "drunk", condition = true},
	{type = "bleed", condition = false}
}

monster.elements = {
	{type = COMBAT_PHYSICALDAMAGE, percent = 25},
	{type = COMBAT_ENERGYDAMAGE, percent = 20},
	{type = COMBAT_EARTHDAMAGE, percent = 0},
	{type = COMBAT_FIREDAMAGE, percent = 100},
	{type = COMBAT_LIFEDRAIN, percent = 100},
	{type = COMBAT_MANADRAIN, percent = 0},
	{type = COMBAT_DROWNDAMAGE, percent = 0},
	{type = COMBAT_ICEDAMAGE, percent = -25},
	{type = COMBAT_HOLYDAMAGE , percent = -10},
	{type = COMBAT_DEATHDAMAGE , percent = 20}
}

monster.attacks = {
	{name ="melee", interval = 2000, chance = 100, minDamage = -60, maxDamage = -500},
	{name ="combat", interval = 3000, chance = 13, type = COMBAT_MANADRAIN, minDamage = -80, maxDamage = -300, range = 7, radius = 1, target = true},
	{name ="combat", interval = 2000, chance = 14, type = COMBAT_FIREDAMAGE, minDamage = -160, maxDamage = -350, range = 7, radius = 7, target = true, shootEffect = CONST_ANI_FIRE, effect = CONST_ME_FIREAREA},
	{name ="firefield", interval = 1000, chance = 15, range = 7, radius = 1, target = true, shootEffect = CONST_ANI_FIRE},
	{name ="combat", interval = 3000, chance = 30, type = COMBAT_ENERGYDAMAGE, minDamage = -220, maxDamage = -460, length = 8, spread = 0, effect = CONST_ME_ENERGYHIT}
}

monster.defenses = {
	defense = 55,
	armor = 50,
	{name ="combat", interval = 1000, chance = 15, type = COMBAT_HEALING, minDamage = 90, maxDamage = 200, effect = CONST_ME_MAGIC_BLUE},
	{name ="speed", interval = 1000, chance = 15, speed = {min = 200, max = 200}, duration = 20000, effect = CONST_ME_MAGIC_RED}
}

monster.maxSummons = 2
monster.summons = {
	{name = "fire elemental", chance = 10, interval = 2000, max = 2}
}

monster.loot = {
	{id = 2148, chance = 100000, maxCount = 100, description2 = "gold coin"},
	{id = 2148, chance = 100000, maxCount = 25, description2 = "gold coin"},
	{id = 2393, chance = 1428, description2 = "giant sword"},
	{id = 2514, chance = 500, description2 = "mastermind shield"},
	{id = 2432, chance = 1200, description2 = "fire axe"},
	{id = 2472, chance = 130, description2 = "magic plate armor"},
	{id = 5906, chance = 1000, description2 = "demon dust"},
	{id = 5954, chance = 1000, description2 = "demon horn"},
	{id = 2164, chance = 200, description2 = "might ring"},
	{id = 2176, chance = 3000, description2 = "orb"},
	{id = 1982, chance = 1300, description2 = "purple tome"},
	{id = 7368, chance = 1200, maxCount = 4, description2 = "assassin star"},
	{id = 2165, chance = 1400, description2 = "stealth ring"},
	{id = 1987, chance = 100000, description2 = "bag", child = {
			{id = 2214, chance = 500, description2 = "ring of healing"},
			{id = 2396, chance = 600, description2 = "ice rapier"},
			{id = 2179, chance = 1100, description2 = "gold ring"},
			{id = 2795, chance = 20000, maxCount = 6, description2 = "fire mushroom"},
			{id = 2678, chance = 10000, maxCount = 3, description2 = "coconut"},
			{id = 2148, chance = 100000, maxCount = 100, description2 = "gold coin"},
			{id = 2151, chance = 4000, maxCount = 4, description2 = "talon"},
			{id = 2462, chance = 1200, description2 = "devil helmet"},
			{id = 2149, chance = 11000, maxCount = 3, description2 = "small emerald"},
			{id = 2171, chance = 800, description2 = "platinum amulet"},
			{id = 2387, chance = 20000, description2 = "double axe"},
			{id = 2470, chance = 400, description2 = "golden legs"},
			{id = 2520, chance = 700, description2 = "demon shield"},
			{id = 2418, chance = 1500, description2 = "golden sickle"},
			{id = 7382, chance = 4100, description2 = "demonrage sword"},
			{id = 2377, chance = 3333, description2 = "two handed sword"}
		}
	}
}

mType:register(monster)
