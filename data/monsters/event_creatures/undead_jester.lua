-- Undead Jester: era witness stats otservme+s3kk identical
-- (hp415 exp5 look273 corpse era6080->serving dead human, armor17
-- defense15, drunk/speed/invisible/healing, cave rat summons).
-- Loot: witness era ids converted by name (candy cane, party cake);
-- doll parts + suspicious surprise bag from catalog, candidate-flagged.
local mType = Game.createMonsterType("Undead Jester")
local monster = {}

monster.name = "Undead Jester"
monster.description = "an undead jester"
monster.experience = 5
monster.outfit = {
	lookType = 273,
	lookHead = 114,
	lookBody = 0,
	lookLegs = 114,
	lookFeet = 0,
	lookAddons = 3,
	lookMount = 0,
}

monster.health = 415
monster.maxHealth = 415
monster.race = "blood"
monster.corpse = 3204
monster.speed = 220
monster.manaCost = 0

monster.changeTarget = {
	interval = 2000,
	chance = 5,
}

monster.strategiesTarget = {
	nearest = 70,
	health = 10,
	damage = 10,
	random = 10,
}

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	convinceable = false,
	pushable = false,
	rewardBoss = false,
	illusionable = false,
	canPushItems = true,
	canPushCreatures = true,
	staticAttackChance = 90,
	targetDistance = 3,
	runHealth = 0,
	healthHidden = false,
	isBlockable = false,
	canWalkOnEnergy = true,
	canWalkOnFire = true,
	canWalkOnPoison = true,
}

monster.voices = {
	interval = 5000,
	chance = 10,
	{ text = "AHUHAUHAUHUA", yell = false },
	{ text = "Fun for cry!!", yell = false },
	{ text = "What a why?", yell = false },
}

monster.summon = {
	maxSummons = 4,
	summons = {
		{ name = "Cave Rat", chance = 50, interval = 2000, count = 4 },
	},
}

monster.loot = {
	{ id = 3599, chance = 1900, maxCount = 7 }, -- candy cane (era 2688)
	{ id = 6279, chance = 2500 }, -- party cake (era 6280)
	{ id = 8779, chance = 2000 }, -- head of a jester doll (candidate)
	{ id = 8780, chance = 2000 }, -- torso of a jester doll (candidate)
	{ id = 8781, chance = 2000 }, -- part of a jester doll (candidate)
	{ id = 8782, chance = 2000 }, -- part of a jester doll (candidate)
	{ id = 8783, chance = 2000 }, -- part of a jester doll (candidate)
	{ id = 8784, chance = 2000 }, -- part of a jester doll (candidate)
}

monster.attacks = {
	{ name = "melee", interval = 2000, chance = 100, skill = 3, attack = 10 },
	{ name = "undead jester paralyze", interval = 2000, chance = 22 },
	{ name = "drunk", interval = 2000, chance = 20, range = 7, target = true, duration = 20000 },
}

monster.defenses = {
	defense = 15,
	armor = 17,
	{ name = "combat", interval = 2000, chance = 25, type = COMBAT_HEALING, minDamage = 37, maxDamage = 47, effect = CONST_ME_MAGIC_BLUE, target = false },
	{ name = "invisible", interval = 2000, chance = 25, duration = 5000 },
}

monster.immunities = {
	{ type = "paralyze", condition = false },
	{ type = "outfit", condition = true },
	{ type = "invisible", condition = true },
	{ type = "drunk", condition = true },
}

mType:register(monster)
