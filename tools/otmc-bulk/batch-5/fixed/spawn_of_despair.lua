local mType = Game.createMonsterType("Spawn of Despair")
local monster = {}

monster.name = "Spawn of Despair"
monster.description = "a spawn of despair"
monster.experience = 2550
monster.outfit = {
	lookType = 322,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
	lookMount = 0
}

monster.health = 35000
monster.maxHealth = 35000
monster.race = "undead"
monster.corpse = 9009
monster.speed = 344
monster.manaCost = 0

monster.changeTarget = {
	interval = 4000,
	chance = 15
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
	staticAttackChance = 90,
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
	{text = "The world will end today", yell = false},
	{text = "Give it up. You fragile beings cannot have hope to defeat us demons.", yell = false},
	{text = "YOU CALLED US! HERE WE ARE!", yell = true},
	{text = "Times of darkness are at hand", yell = false},
	{text = "OUR DAY HAS COME!", yell = true},
	{text = "HRAAAAAAAAAAH", yell = true},
	{text = "The light weakens! The darkness grows stronger!", yell = false},
	{text = "Tibia will suffer and writhe today!", yell = false},
	{text = "HIDE YOU WEAKLINGS!", yell = true}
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
	{type = COMBAT_EARTHDAMAGE, percent = 0},
	{type = COMBAT_FIREDAMAGE, percent = 40},
	{type = COMBAT_LIFEDRAIN, percent = 0},
	{type = COMBAT_MANADRAIN, percent = 0},
	{type = COMBAT_DROWNDAMAGE, percent = 0},
	{type = COMBAT_ICEDAMAGE, percent = 0},
	{type = COMBAT_HOLYDAMAGE , percent = 0},
	{type = COMBAT_DEATHDAMAGE , percent = 0}
}

monster.attacks = {
	{name ="melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -600},
	{name ="combat", interval = 2000, chance = 15, type = COMBAT_DEATHDAMAGE, minDamage = -90, maxDamage = -650, radius = 7, target = false, effect = CONST_ME_SMALLCLOUDS}
}

monster.defenses = {
	defense = 44,
	armor = 44
}

monster.loot = {
	{id = 9615, chance = 2000}
}

mType:register(monster)
