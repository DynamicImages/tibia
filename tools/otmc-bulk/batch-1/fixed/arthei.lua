local mType = Game.createMonsterType("Arthei")
local monster = {}

monster.name = "Arthei"
monster.description = "Arthei"
monster.experience = 4000
monster.outfit = {
	lookType = 287,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
	lookMount = 0
}

monster.health = 4200
monster.maxHealth = 4200
monster.race = "undead"
monster.corpse = 8109
monster.speed = 270
monster.manaCost = 0

monster.changeTarget = {
	interval = 5000,
	chance = 10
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
	canPushItems = false,
	canPushCreatures = false,
	staticAttackChance = 60,
	targetDistance = 1,
	healthHidden = false,
	canWalkOnEnergy = true,
	canWalkOnFire = true,
	canWalkOnPoison = true
}

monster.light = {
	level = 0,
	color = 0
}

monster.voices = {
	interval = 5000,
	chance = 10,
	{text = "I will revenge my brothers!", yell = false},
	{text = "Marziel! Lersatio! Boreth! Come join me in this fight!", yell = false},
	{text = "I don't regret anything.", yell = false},
	{text = "You have no idea who you're messing with.", yell = false},
	{text = "Stupid little human - I'm glad I'm past that pitiful stadium of my life.", yell = false},
	{text = "Now that you're here, you'll stay forever.", yell = false}
}

monster.immunities = {
	{type = "paralyze", condition = true},
	{type = "outfit", condition = false},
	{type = "invisible", condition = true},
	{type = "drunk", condition = true},
	{type = "bleed", condition = false}
}

monster.elements = {
	{type = COMBAT_PHYSICALDAMAGE, percent = 50},
	{type = COMBAT_ENERGYDAMAGE, percent = 0},
	{type = COMBAT_EARTHDAMAGE, percent = 100},
	{type = COMBAT_FIREDAMAGE, percent = 20},
	{type = COMBAT_LIFEDRAIN, percent = 0},
	{type = COMBAT_MANADRAIN, percent = 0},
	{type = COMBAT_DROWNDAMAGE, percent = 0},
	{type = COMBAT_ICEDAMAGE, percent = 10},
	{type = COMBAT_HOLYDAMAGE , percent = -5},
	{type = COMBAT_DEATHDAMAGE , percent = 100}
}

monster.attacks = {
	{name ="melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -560},
	{name ="combat", interval = 1000, chance = 12, type = COMBAT_LIFEDRAIN, minDamage = -80, maxDamage = -160, range = 7, radius = 1, target = true, effect = CONST_ME_MAGIC_RED},
	{name ="combat", interval = 1000, chance = 12, type = COMBAT_PHYSICALDAMAGE, minDamage = 0, maxDamage = -120, range = 7, radius = 1, target = true, shootEffect = CONST_ANI_SNIPERARROW},
	{name ="speed", interval = 2000, chance = 15, speed = {min = -700, max = -700}, duration = 10000, range = 7, radius = 1, target = true, effect = CONST_ME_MAGIC_RED}
}

monster.defenses = {
	defense = 30,
	armor = 30,
	{name ="combat", interval = 2000, chance = 15, type = COMBAT_HEALING, minDamage = 100, maxDamage = 200, effect = CONST_ME_MAGIC_BLUE},
	{name ="invisible", interval = 3000, chance = 25, duration = 6000, effect = CONST_ME_MAGIC_BLUE}
}

monster.maxSummons = 6
monster.summons = {
	{name = "Vampire", chance = 10, interval = 2000, count = 3},
	{name = "Shadow of Boreth", chance = 10, interval = 2000, count = 1},
	{name = "Shadow of Lersatio", chance = 10, interval = 2000, count = 1},
	{name = "Shadow of Marziel", chance = 10, interval = 2000, count = 1}
}

monster.loot = {
	{id = 3031, chance = 100000, maxCount = 100},
	{id = 11449, chance = 88520},
	{id = 236, chance = 19260},
	{id = 3098, chance = 10250},
	{id = 3035, chance = 9430, maxCount = 5},
	{id = 3434, chance = 410},
	{id = 7419, chance = 260}
}

mType:register(monster)
