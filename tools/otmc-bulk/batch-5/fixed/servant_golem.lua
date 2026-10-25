local mType = Game.createMonsterType("Servant Golem")
local monster = {}

monster.name = "Servant Golem"
monster.description = "a servant golem"
monster.experience = 5
monster.outfit = {
	lookType = 304,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
	lookMount = 0
}

monster.health = 1400
monster.maxHealth = 1400
monster.race = "venom"
monster.corpse = 8887
monster.speed = 160
monster.manaCost = 0

monster.changeTarget = {
	interval = 4000,
	chance = 10
}

monster.flags = {
	runHealth = 0,
	attackable = false,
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
	{text = "Mommy?", yell = false},
	{text = "How are you, Sir or Ma'am?", yell = false},
	{text = "Do you think I might become a real boy one day?", yell = false},
	{text = "How may I serve you, Sir or Ma'am?", yell = false},
	{text = "Praise the Yalahari!", yell = false},
	{text = "Everything is working as intended!", yell = false},
	{text = "I hope I am not annoying, Sir or Ma'am?", yell = false},
	{text = "Washing procedure initiated!", yell = false},
	{text = "Do you want to taste a sample of the newest dish?", yell = false},
	{text = "Is that love or do you have a magnet in your pocket?", yell = false},
	{text = "Can I help you?", yell = false},
	{text = "Where are we going, Sir or Ma'am?", yell = false},
	{text = "Rrrtttarrrttarrrtta", yell = false},
	{text = "I am listening!", yell = false},
	{text = "Move on! There's nothing to see!", yell = false},
	{text = "Warning: This human is extremely handsome!", yell = false},
	{text = "Scan result: dusty human! Cleansing initiated!", yell = false},
	{text = "WARNING: BAD HAIRCUT DETECTED! Initializing haircut procedure!", yell = false},
	{text = "Awaiting orders!", yell = false}
}

monster.immunities = {
	{type = "paralyze", condition = true},
	{type = "outfit", condition = false},
	{type = "invisible", condition = true},
	{type = "drunk", condition = true},
	{type = "bleed", condition = false}
}

monster.elements = {
	{type = COMBAT_PHYSICALDAMAGE, percent = 100},
	{type = COMBAT_ENERGYDAMAGE, percent = 100},
	{type = COMBAT_EARTHDAMAGE, percent = 100},
	{type = COMBAT_FIREDAMAGE, percent = 100},
	{type = COMBAT_LIFEDRAIN, percent = 0},
	{type = COMBAT_MANADRAIN, percent = 0},
	{type = COMBAT_DROWNDAMAGE, percent = 0},
	{type = COMBAT_ICEDAMAGE, percent = 100},
	{type = COMBAT_HOLYDAMAGE , percent = 100},
	{type = COMBAT_DEATHDAMAGE , percent = 100}
}

monster.attacks = {
	{name ="speed", interval = 2000, chance = 8, speed = {min = 350, max = 350}, duration = 1000, length = 4, spread = 0, effect = CONST_ME_POFF}
}

monster.defenses = {
	defense = 35,
	armor = 35,
	{name ="speed", interval = 2000, chance = 8, speed = {min = 350, max = 350}, duration = 9000, effect = CONST_ME_MAGIC_RED},
	{name ="combat", interval = 2000, chance = 10, type = COMBAT_HEALING, minDamage = 5, maxDamage = 5, effect = CONST_ME_MAGIC_BLUE}
}

monster.loot = {
}

mType:register(monster)
