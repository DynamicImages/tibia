local mType = Game.createMonsterType("Gamemaster")
local monster = {}

monster.name = "Gamemaster"
monster.description = "a Gamemaster"
monster.experience = 0
monster.outfit = {
	lookType = 75,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
	lookMount = 0
}

monster.health = 8200
monster.maxHealth = 8200
monster.race = "blood"
monster.corpse = 4240
monster.speed = 199
monster.manaCost = 0

monster.changeTarget = {
	interval = 1000,
	chance = 0
}

monster.flags = {
	runHealth = 20,
	attackable = true,
	hostile = false,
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
	{text = "Watch the rules!", yell = false},
	{text = "Hey, you! I've seen that!", yell = false},
	{text = "Are you AFK or what?", yell = false},
	{text = "Does your mother know what you are doing?", yell = false}
}

monster.immunities = {
	{type = "paralyze", condition = true},
	{type = "outfit", condition = true},
	{type = "invisible", condition = true},
	{type = "drunk", condition = true},
	{type = "bleed", condition = false}
}

monster.elements = {
	{type = COMBAT_PHYSICALDAMAGE, percent = 100},
	{type = COMBAT_ENERGYDAMAGE, percent = 100},
	{type = COMBAT_EARTHDAMAGE, percent = 100},
	{type = COMBAT_FIREDAMAGE, percent = 100},
	{type = COMBAT_LIFEDRAIN, percent = 100},
	{type = COMBAT_MANADRAIN, percent = 0},
	{type = COMBAT_DROWNDAMAGE, percent = 0},
	{type = COMBAT_ICEDAMAGE, percent = 0},
	{type = COMBAT_HOLYDAMAGE , percent = 0},
	{type = COMBAT_DEATHDAMAGE , percent = 0}
}

monster.attacks = {
	{name ="combat", interval = 2000, chance = 3, type = COMBAT_LIFEDRAIN, minDamage = -1850, maxDamage = -2150, range = 1, radius = 1, target = true},
	{name ="combat", interval = 2000, chance = 4, type = COMBAT_MANADRAIN, minDamage = -969, maxDamage = -1029, range = 7, radius = 1, target = true},
	{name ="combat", interval = 2000, chance = 5, type = COMBAT_ENERGYDAMAGE, minDamage = -1750, maxDamage = -2250, length = 1, spread = 0, effect = CONST_ME_ENERGYHIT}
}

monster.defenses = {
	defense = 199,
	armor = 199,
	{name ="combat", interval = 2000, chance = 2, type = COMBAT_HEALING, minDamage = 4500, maxDamage = 7500, effect = CONST_ME_MAGIC_BLUE}
}

monster.loot = {
}

mType:register(monster)
