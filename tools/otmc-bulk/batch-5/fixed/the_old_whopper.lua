local mType = Game.createMonsterType("The Old Whopper")
local monster = {}

monster.name = "The Old Whopper"
monster.description = "The Old Whopper"
monster.experience = 750
monster.outfit = {
	lookType = 277,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
	lookMount = 0
}

monster.health = 785
monster.maxHealth = 785
monster.race = "blood"
monster.corpse = 5962
monster.speed = 420
monster.manaCost = 0

monster.changeTarget = {
	interval = 4000,
	chance = 10
}

monster.flags = {
	runHealth = 0,
	attackable = true,
	hostile = true,
	summonable = false,
	convinceable = false,
	illusionable = false,
	boss = true,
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
	interval = 1000,
	chance = 2,
	{text = "Cyclops methron!", yell = false},
	{text = "Gnothi se authon!", yell = false},
	{text = "Han oydar hot auden oydar", yell = false},
	{text = "Other humy, other taste", yell = false}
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
	{type = COMBAT_FIREDAMAGE, percent = 0},
	{type = COMBAT_LIFEDRAIN, percent = 0},
	{type = COMBAT_MANADRAIN, percent = 0},
	{type = COMBAT_DROWNDAMAGE, percent = 0},
	{type = COMBAT_ICEDAMAGE, percent = 0},
	{type = COMBAT_HOLYDAMAGE , percent = 0},
	{type = COMBAT_DEATHDAMAGE , percent = 0}
}

monster.attacks = {
	{name ="melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -175},
	{name ="drunk", interval = 2000, chance = 50, drunkenness = 25, duration = 34000, shootEffect = CONST_ANI_WHIRLWINDCLUB, effect = CONST_ME_STUN}
}

monster.defenses = {
	defense = 25,
	armor = 25
}

monster.loot = {
	{id = 9657, chance = 100000},
	{id = 3031, chance = 100000, maxCount = 100},
	{id = 3031, chance = 100000, maxCount = 13},
	{id = 3577, chance = 53850},
	{id = 7398, chance = 38460},
	{id = 3410, chance = 7690}
}

mType:register(monster)
