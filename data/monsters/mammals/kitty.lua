-- Kitty (What a Foolish Quest cat basket spawn).
-- CANDIDATE single-family values: angelion-86 kitty.xml hp75 speed210
-- look125 corpse6051 hostile melee max-120 armor10 defense10.
-- CONFLICT: s3kk kitty.xml hp1 speed240 armor5 defense15. Angelion
-- chosen, reversible. No Bestiary/raceId (no witness datum).
local mType = Game.createMonsterType("Kitty")
local monster = {}
monster.name = "Kitty"
monster.description = "a kitty"
monster.experience = 0
monster.outfit = { lookType = 125, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0, lookMount = 0 }
monster.health = 75
monster.maxHealth = 75
monster.race = "blood"
monster.corpse = 6051
monster.speed = 210
monster.changeTarget = { interval = 4000, chance = 0 }
monster.strategiesTarget = { nearest = 100 }
monster.flags = {
	summonable = false, attackable = true, hostile = true,
	convinceable = false, pushable = false, rewardBoss = false,
	illusionable = false, canPushItems = true, canPushCreatures = false,
	staticAttackChance = 70, targetDistance = 1, runHealth = 0,
	healthHidden = false, isBlockable = true, canWalkOnEnergy = false,
	canWalkOnFire = false, canWalkOnPoison = false,
}
monster.light = { level = 0, color = 0 }
monster.loot = {}
monster.attacks = {
	{ name = "melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -120 },
}
monster.defenses = { defense = 10, armor = 10, mitigation = 0.05 }
monster.elements = {
	{ type = COMBAT_PHYSICALDAMAGE, percent = 0 },
	{ type = COMBAT_ENERGYDAMAGE, percent = 0 },
	{ type = COMBAT_EARTHDAMAGE, percent = 0 },
	{ type = COMBAT_FIREDAMAGE, percent = 0 },
	{ type = COMBAT_LIFEDRAIN, percent = 0 },
	{ type = COMBAT_MANADRAIN, percent = 0 },
	{ type = COMBAT_DROWNDAMAGE, percent = 0 },
	{ type = COMBAT_ICEDAMAGE, percent = 0 },
	{ type = COMBAT_HOLYDAMAGE, percent = 0 },
	{ type = COMBAT_DEATHDAMAGE, percent = 0 },
}
monster.immunities = {
	{ type = "paralyze", condition = false },
	{ type = "outfit", condition = false },
	{ type = "invisible", condition = false },
	{ type = "bleed", condition = false },
}
mType:register(monster)
