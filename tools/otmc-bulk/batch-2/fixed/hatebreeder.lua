local mType = Game.createMonsterType("Hatebreeder")
local monster = {}

monster.name = "Hatebreeder"
monster.description = "Hatebreeder"
monster.experience = 10000
monster.outfit = {
	lookType = 351,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
	lookMount = 0
}

monster.health = 18000
monster.maxHealth = 18000
monster.race = "undead"
monster.corpse = 10445
monster.speed = 0
monster.manaCost = 0

monster.changeTarget = {
	interval = 4000,
	chance = 5
}

monster.flags = {
	runHealth = 5399,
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
	staticAttackChance = 70,
	targetDistance = 1,
	healthHidden = false,
	canWalkOnEnergy = false,
	canWalkOnFire = true,
	canWalkOnPoison = true
}

monster.light = {
	level = 4,
	color = 109
}

monster.voices = {
	interval = 5000,
	chance = 10,
	{text = "YOU'RE DESECRATING OUR PALACE!", yell = true},
	{text = "YOU ARE NOT WELCOME HERE!", yell = true},
	{text = "SCRAM, YOU FOOLS!", yell = true}
}

monster.immunities = {
	{type = "paralyze", condition = true},
	{type = "outfit", condition = false},
	{type = "invisible", condition = true},
	{type = "drunk", condition = true},
	{type = "bleed", condition = false}
}

monster.elements = {
	{type = COMBAT_PHYSICALDAMAGE, percent = 10},
	{type = COMBAT_ENERGYDAMAGE, percent = 10},
	{type = COMBAT_EARTHDAMAGE, percent = 100},
	{type = COMBAT_FIREDAMAGE, percent = 30},
	{type = COMBAT_LIFEDRAIN, percent = 0},
	{type = COMBAT_MANADRAIN, percent = 0},
	{type = COMBAT_DROWNDAMAGE, percent = 0},
	{type = COMBAT_ICEDAMAGE, percent = 100},
	{type = COMBAT_HOLYDAMAGE , percent = 0},
	{type = COMBAT_DEATHDAMAGE , percent = 100}
}

monster.attacks = {
	{name ="melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -850},
	{name ="condition", interval = 2000, chance = 10, type = CONDITION_POISON, startDamage = 0, tick = 4000, minDamage = -1100, maxDamage = -2200, range = 5, radius = 1, target = true, effect = CONST_ME_SMALLCLOUDS},
	{name ="combat", interval = 2000, chance = 15, type = COMBAT_LIFEDRAIN, minDamage = -200, maxDamage = -315, range = 7, radius = 1, target = true, effect = CONST_ME_MAGIC_RED},
	{name ="combat", interval = 2000, chance = 10, type = COMBAT_DEATHDAMAGE, minDamage = -220, maxDamage = -450, length = 8, spread = 3, effect = CONST_ME_LOSEENERGY},
	{name ="ghastly dragon curse", interval = 2000, chance = 5, range = 5, radius = 1, target = true},
	{name ="combat", interval = 2000, chance = 15, type = COMBAT_DEATHDAMAGE, minDamage = -350, maxDamage = -505, radius = 4, target = false, effect = CONST_ME_MORTAREA},
	{name ="speed", interval = 2000, chance = 20, speed = {min = -800, max = -800}, duration = 30000, range = 7, radius = 1, target = true, effect = CONST_ME_SMALLCLOUDS}
}

monster.defenses = {
	defense = 35,
	armor = 35,
	{name ="combat", interval = 1000, chance = 33, type = COMBAT_HEALING, minDamage = 2450, maxDamage = 2535, effect = CONST_ME_MAGIC_BLUE}
}

monster.loot = {
	{id = 3031, chance = 100000, maxCount = 100},
	{id = 3031, chance = 100000, maxCount = 100},
	{id = 3031, chance = 100000, maxCount = 62},
	{id = 10450, chance = 100000},
	{id = 10451, chance = 95830},
	{id = 6499, chance = 87500},
	{id = 10438, chance = 75000},
	{id = 10386, chance = 70830},
	{id = 10449, chance = 62500},
	{id = 7643, chance = 62500, maxCount = 5},
	{id = 10387, chance = 58330},
	{id = 10390, chance = 37500},
	{id = 10388, chance = 33330},
	{id = 7642, chance = 33330, maxCount = 5},
	{id = 10392, chance = 29170},
	{id = 3035, chance = 25000, maxCount = 2},
	{id = 10323, chance = 20830},
	{id = 10406, chance = 20830},
	{id = 10384, chance = 16670},
	{id = 11674, chance = 8330},
	{id = 239, chance = 4170, maxCount = 5},
	{id = "Snake God's Sceptre", chance = 4170},
	{id = 10385, chance = 4170}
}

mType:register(monster)
