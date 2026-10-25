local mType = Game.createMonsterType("The Black Knight")
local monster = {}

monster.name = "The Black Knight"
monster.description = "the black knight"
monster.experience = 1600
monster.outfit = {
	lookType = 131,
	lookHead = 95,
	lookBody = 95,
	lookLegs = 95,
	lookFeet = 95,
	lookAddons = 0,
	lookMount = 0
}

monster.health = 1800
monster.maxHealth = 1800
monster.race = "blood"
monster.corpse = 18074
monster.speed = 390
monster.manaCost = 0

monster.changeTarget = {
	interval = 2000,
	chance = 3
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
	staticAttackChance = 90,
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
	{text = "MINE!", yell = true},
	{text = "NO PRISONERS!", yell = true},
	{text = "NO MERCY!", yell = true},
	{text = "By Bolg's Blood!", yell = false},
	{text = "You're no match for me!", yell = false}
}

monster.immunities = {
	{type = "paralyze", condition = true},
	{type = "outfit", condition = true},
	{type = "invisible", condition = true},
	{type = "drunk", condition = true},
	{type = "bleed", condition = false}
}

monster.elements = {
	{type = COMBAT_PHYSICALDAMAGE, percent = 0},
	{type = COMBAT_ENERGYDAMAGE, percent = 100},
	{type = COMBAT_EARTHDAMAGE, percent = 100},
	{type = COMBAT_FIREDAMAGE, percent = 100},
	{type = COMBAT_LIFEDRAIN, percent = 0},
	{type = COMBAT_MANADRAIN, percent = 0},
	{type = COMBAT_DROWNDAMAGE, percent = 0},
	{type = COMBAT_ICEDAMAGE, percent = 0},
	{type = COMBAT_HOLYDAMAGE , percent = 0},
	{type = COMBAT_DEATHDAMAGE , percent = 0}
}

monster.attacks = {
	{name ="melee", interval = 2000, chance = 100, skill = 88, attack = 60},
	{name ="combat", interval = 2000, chance = 15, type = COMBAT_PHYSICALDAMAGE, minDamage = -1, maxDamage = -185, range = 7, radius = 1, target = true, shootEffect = CONST_ANI_SPEAR}
}

monster.defenses = {
	defense = 60,
	armor = 42
}

monster.loot = {
	{id = 2853, chance = 100000, child = {
			{id = 3602, chance = 14775, maxCount = 2},
			{id = 3372, chance = 14075},
			{id = 3003, chance = 14800},
			{id = 3357, chance = 11975},
			{id = 3302, chance = 1450},
			{id = 3371, chance = 2375},
			{id = 3370, chance = 975},
			{id = 3016, chance = 1450},
			{id = 3079, chance = 200}
		}
	},
	{id = 3277, chance = 20650, maxCount = 3},
	{id = 3351, chance = 12675},
	{id = 3265, chance = 10575},
	{id = 3369, chance = 5425},
	{id = 3269, chance = 12900},
	{id = 3384, chance = 2900},
	{id = 7589, chance = 250},
	{id = 3305, chance = 6825},
	{id = 2430, chance = 2900},
	{id = 3383, chance = 2375},
	{id = 3031, chance = 37175, maxCount = 99},
	{id = 3031, chance = 17175, maxCount = 28}
}

mType:register(monster)
