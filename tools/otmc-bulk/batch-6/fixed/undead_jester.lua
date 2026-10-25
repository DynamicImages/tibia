local mType = Game.createMonsterType("Undead Jester")
local monster = {}

monster.name = "Undead Jester"
monster.description = "an undead jester"
monster.experience = 5
monster.outfit = {
	lookType = 273,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 114,
	lookFeet = 0,
	lookAddons = 2,
	lookMount = 0
}

monster.health = 355
monster.maxHealth = 355
monster.race = "blood"
monster.corpse = 6081
monster.speed = 224
monster.manaCost = 0

monster.changeTarget = {
	interval = 5000,
	chance = 8
}

monster.flags = {
	runHealth = 212,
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
	targetDistance = 4,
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
	{text = "And now for something completely different!", yell = false},
	{text = "Resistance is futile! You will be amused!", yell = false},
	{text = "Doh!", yell = false},
	{text = "Why did the chicken cross the road? TO KILL YOU!!!", yell = false},
	{text = "Ha Ha!", yell = false},
	{text = "Zathroth made me do it!", yell = false},
	{text = "Pull my finger!", yell = false},
	{text = "Th-Th-Th-That's all, folks!", yell = false},
	{text = "A zathroth priest, a druid and a paladin walk into a bar ...", yell = false},
	{text = "You think this is funny now?", yell = false},
	{text = "Did I do that?", yell = false},
	{text = "He who laughs last, Laughs best!", yell = false},
	{text = "Are we having fun yet?", yell = false},
	{text = "I have a cunning plan!", yell = false},
	{text = "Who's bad?", yell = false},
	{text = "I will teach you all to mock me!", yell = false}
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
	{type = COMBAT_ENERGYDAMAGE, percent = 10},
	{type = COMBAT_EARTHDAMAGE, percent = 100},
	{type = COMBAT_FIREDAMAGE, percent = 20},
	{type = COMBAT_LIFEDRAIN, percent = 0},
	{type = COMBAT_MANADRAIN, percent = 0},
	{type = COMBAT_DROWNDAMAGE, percent = 0},
	{type = COMBAT_ICEDAMAGE, percent = 30},
	{type = COMBAT_HOLYDAMAGE , percent = -20},
	{type = COMBAT_DEATHDAMAGE , percent = 100}
}

monster.attacks = {
	{name ="melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -3},
	{name ="drunk", interval = 1000, chance = 20, drunkenness = 100, duration = 10000, range = 7, radius = 1, target = true, shootEffect = CONST_ANI_CAKE, effect = CONST_ME_CAKE},
	{name ="speed", interval = 1000, chance = 20, speed = {min = -400, max = -400}, duration = 15000, length = 5, spread = 3, effect = CONST_ME_GIFT_WRAPS}
}

monster.defenses = {
	defense = 3,
	armor = 3,
	{name ="invisible", interval = 4000, chance = 30, duration = 2000, effect = CONST_ME_MORTAREA}
}

monster.maxSummons = 4
monster.summons = {
	{name = "cave rat", chance = 10, interval = 2000, count = 4}
}

monster.loot = {
	{id = 3578, chance = 59330},
	{id = 8853, chance = 39750},
	{id = 9696, chance = 3800},
	{id = 9697, chance = 3800},
	{id = 9698, chance = 3800},
	{id = 9699, chance = 3800},
	{id = 5909, chance = 1170},
	{id = 5913, chance = 1090},
	{id = 7158, chance = 1090},
	{id = 5910, chance = 1000},
	{id = 8780, chance = 1000},
	{id = 7159, chance = 920},
	{id = 5912, chance = 840},
	{id = 5914, chance = 710},
	{id = 5911, chance = 380},
	{id = 8779, chance = 380},
	{id = 901, chance = 170}
}

mType:register(monster)
