local mType = Game.createMonsterType("Oodok Witchmaster")
local monster = {}

monster.name = "Oodok Witchmaster"
monster.description = "Oodok Witchmaster"
monster.experience = 550
monster.outfit = {
	lookType = 214,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
	lookMount = 0
}

monster.health = 450
monster.maxHealth = 450
monster.race = "blood"
monster.corpse = 6055
monster.speed = 150
monster.manaCost = 0

monster.changeTarget = {
	interval = 2000,
	chance = 5
}

monster.flags = {
	runHealth = 0,
	attackable = true,
	hostile = true,
	summonable = false,
	convinceable = false,
	illusionable = true,
	boss = true,
	ignoreSpawnBlock = false,
	pushable = false,
	canPushItems = false,
	canPushCreatures = false,
	staticAttackChance = 90,
	targetDistance = 1,
	healthHidden = false,
	canWalkOnEnergy = false,
	canWalkOnFire = false,
	canWalkOnPoison = true
}

monster.light = {
	level = 0,
	color = 0
}

monster.voices = {
	interval = 5000,
	chance = 10,
}

monster.immunities = {
	{type = "paralyze", condition = true},
	{type = "outfit", condition = false},
	{type = "invisible", condition = true},
	{type = "drunk", condition = true},
	{type = "bleed", condition = false}
}

monster.elements = {
	{type = COMBAT_PHYSICALDAMAGE, percent = 0},
	{type = COMBAT_ENERGYDAMAGE, percent = 0},
	{type = COMBAT_EARTHDAMAGE, percent = 100},
	{type = COMBAT_FIREDAMAGE, percent = -5},
	{type = COMBAT_LIFEDRAIN, percent = 0},
	{type = COMBAT_MANADRAIN, percent = 0},
	{type = COMBAT_DROWNDAMAGE, percent = 0},
	{type = COMBAT_ICEDAMAGE, percent = 20},
	{type = COMBAT_HOLYDAMAGE , percent = 35},
	{type = COMBAT_DEATHDAMAGE , percent = 0}
}

monster.attacks = {
	{name ="melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -20},
	{name ="combat", interval = 2000, chance = 10, type = COMBAT_LIFEDRAIN, minDamage = 0, maxDamage = -40, range = 1, radius = 1, target = true, effect = CONST_ME_MAGIC_RED},
	{name ="speed", interval = 2000, chance = 10, speed = {min = -800, max = -800}, duration = 5000, range = 7, radius = 1, target = true, effect = CONST_ME_MAGIC_RED},
	{name ="drunk", interval = 2000, chance = 10, drunkenness = 25, duration = 10000, range = 7, radius = 1, target = true, shootEffect = CONST_ANI_ENERGY, effect = CONST_ME_TELEPORT},
	{name ="outfit", interval = 2000, chance = 10, monster = "chicken", duration = 5000, range = 7, radius = 1, target = true, effect = CONST_ME_MAGIC_BLUE},
	{name ="combat", interval = 2000, chance = 10, type = COMBAT_EARTHDAMAGE, minDamage = -6, maxDamage = -18, radius = 6, target = false, effect = CONST_ME_GREEN_RINGS},
	{name ="poisonfield", interval = 2000, chance = 10, range = 7, radius = 1, target = true, shootEffect = CONST_ANI_POISON}
}

monster.defenses = {
	defense = 10,
	armor = 10,
	{name ="combat", interval = 2000, chance = 20, type = COMBAT_HEALING, minDamage = 3, maxDamage = 9, effect = CONST_ME_MAGIC_BLUE},
	{name ="speed", interval = 2000, chance = 15, speed = {min = 200, max = 200}, duration = 4000, effect = CONST_ME_MAGIC_RED},
	{name ="invisible", interval = 2000, chance = 15, duration = 7000, effect = CONST_ME_MAGIC_BLUE}
}

monster.loot = {
	{id = 3031, chance = 100000, maxCount = 98},
	{id = 3035, chance = 90909, maxCount = 2},
	{id = 266, chance = 52273, maxCount = 3},
	{id = 268, chance = 47727, maxCount = 3},
	{id = 3027, chance = 13636, maxCount = 2},
	{id = 5910, chance = 11364},
	{id = 3058, chance = 6818},
	{id = 3361, chance = 4545},
	{id = 3299, chance = 4545},
	{id = 3065, chance = 4545},
	{id = 3116, chance = 2273},
	{id = 3115, chance = 2273},
	{id = 7440, chance = 2273},
	{id = 3403, chance = 2273}
}

mType:register(monster)
