-- Poisonthrower - completes this datapack's thrower turret set
-- (Deaththrower, Flamethrower, Magicthrower, Plaguethrower already live
-- in this folder; Fleshslicer/Deathslicer are the creature-look kin).
--
-- Ported 2026-10-23 from otserv-archive
-- (data/monster/Traps/poisonthrower.xml; the Avesta copy agrees on the
-- combat profile), converted to this fork's revscript monster format
-- using plaguethrower.lua as the template. Two translations to note:
-- (1) the shelf's look typeex 1560 is that pack's turret item - in this
-- fork's item space 1560 is "window", and every thrower turret here
-- uses lookTypeEx 2190, so the family look is used; (2) health,
-- experience and the no-loot shell follow the fork's living turret set
-- (100 HP, exp 18, hidden health, full element resistance), while the
-- attack profile is the shelf's own: poison combat every 1 second,
-- -50 to -100, range 7.

local mType = Game.createMonsterType("Poisonthrower")
local monster = {}

monster.name = "Poisonthrower"
monster.description = "a poisonthrower"
monster.experience = 18
monster.outfit = {
	lookTypeEx = 2190,
}

monster.health = 100
monster.maxHealth = 100
monster.race = "undead"
monster.corpse = 0
monster.speed = 0
monster.manaCost = 0

monster.changeTarget = {
	interval = 5000,
	chance = 20,
}

monster.strategiesTarget = {
	nearest = 100,
}

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	convinceable = false,
	pushable = false,
	rewardBoss = false,
	illusionable = false,
	canPushItems = false,
	canPushCreatures = true,
	staticAttackChance = 90,
	targetDistance = 1,
	runHealth = 100,
	healthHidden = true,
	isBlockable = false,
	canWalkOnEnergy = false,
	canWalkOnFire = false,
	canWalkOnPoison = false,
}

monster.light = {
	level = 0,
	color = 0,
}

monster.voices = {
	interval = 5000,
	chance = 10,
}

monster.loot = {}

monster.attacks = {
	{ name = "combat", interval = 1000, chance = 100, type = COMBAT_EARTHDAMAGE, minDamage = -50, maxDamage = -100, range = 7, shootEffect = CONST_ANI_POISON, target = true },
}

monster.defenses = {
	defense = 1,
	armor = 1,
	mitigation = 0.41,
}

monster.elements = {
	{ type = COMBAT_PHYSICALDAMAGE, percent = 100 },
	{ type = COMBAT_ENERGYDAMAGE, percent = 100 },
	{ type = COMBAT_EARTHDAMAGE, percent = 100 },
	{ type = COMBAT_FIREDAMAGE, percent = 100 },
	{ type = COMBAT_LIFEDRAIN, percent = 100 },
	{ type = COMBAT_MANADRAIN, percent = 0 },
	{ type = COMBAT_DROWNDAMAGE, percent = 100 },
	{ type = COMBAT_ICEDAMAGE, percent = 100 },
	{ type = COMBAT_HOLYDAMAGE, percent = 100 },
	{ type = COMBAT_DEATHDAMAGE, percent = 100 },
}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "invisible", condition = true },
	{ type = "drunk", condition = true },
	{ type = "bleed", condition = false },
}

mType:register(monster)
