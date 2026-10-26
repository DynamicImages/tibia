local mType = Game.createMonsterType("Demon")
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
monster.race = "fire"
monster.corpse = 5995
monster.speed = 280
monster.manaCost = 0

monster.changeTarget = {
	interval = 5000,
	chance = 8
}

monster.flags = {
	runHealth = 0,
	attackable = true,
	hostile = true,
	summonable = false,
	convinceable = false,
	illusionable = false,
	boss = false,
	rewardBoss = false,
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
	{name = "fire elemental", chance = 10, interval = 2000, count = 2}
}

monster.loot = {
	{id = 3031, chance = 100000, maxCount = 100},
	{id = 3031, chance = 100000, maxCount = 25},
	{id = 3281, chance = 1428},
	{id = 3414, chance = 500},
	{id = 3320, chance = 1200},
	{id = 3366, chance = 130},
	{id = 5906, chance = 1000},
	{id = 5954, chance = 1000},
	{id = 3048, chance = 200},
	{id = 3060, chance = 3000},
	{id = 2848, chance = 1300},
	{id = 7368, chance = 1200, maxCount = 4},
	{id = 3049, chance = 1400},
	{id = 2853, chance = 100000, child = {
			{id = 3098, chance = 500},
			{id = 3284, chance = 600},
			{id = 3063, chance = 1100},
			{id = 3731, chance = 20000, maxCount = 6},
			{id = 3589, chance = 10000, maxCount = 3},
			{id = 3031, chance = 100000, maxCount = 100},
			{id = 3034, chance = 4000, maxCount = 4},
			{id = 3356, chance = 1200},
			{id = 3032, chance = 11000, maxCount = 3},
			{id = 3055, chance = 800},
			{id = 3275, chance = 20000},
			{id = 3364, chance = 400},
			{id = 3420, chance = 700},
			{id = 3306, chance = 1500},
			{id = 7382, chance = 4100},
			{id = 3265, chance = 3333}
		}
	}
}

mType:register(monster)
