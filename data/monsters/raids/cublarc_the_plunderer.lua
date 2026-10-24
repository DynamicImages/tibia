-- Cublarc the Plunderer — AUTHORED RESKIN (decision §1c)
--
-- Cublarc is absent from every shelf pack (ours, angelion, rl860, legacy)
-- and TibiaWiki's Cublarc_the_Plunderer page carries NO hit points, NO
-- experience, NO abilities, and NO lookType — its stat block is blank.
-- His stats are therefore unattested even on the wiki, and this file does
-- NOT present invented stats as real ones.
--
-- What the wiki DOES attest: behaviour "the same way as an Orc Marauder",
-- "attacks from a distance", spawns "near the gate" during the Zzaion orc
-- invasion; loot (171 samples): gold coins, meat, shaggy tail, disgusting
-- trophy, bow, silkweaver bow, orcish axe, orc tooth, crossbow, orc
-- leather; shout "Orc arga Huummmak!".
--
-- Fallback (AUTHORED, reason: a raid-leader reskin at Marauder strength is
-- the honest fallback, and inventing higher boss stats would be invented
-- content): this file is the serving Orc Marauder
-- (data/monsters/humanoids/orc_marauder.lua) verbatim — lookType 342,
-- HP 235, exp 205, speed 195, same attacks/elements/immunities, same
-- corpse — renamed "Cublarc the Plunderer", with the wiki-attested loot
-- list and shout above. Loot chances for the nine items shared with the
-- Marauder are the Marauder's verbatim; the disgusting-trophy chance
-- (500) is AUTHORED (no chance is attested anywhere) and is the only
-- number in this file not copied from the Marauder. The Marauder's
-- obsidian lance and broken crossbow are NOT carried over (not
-- wiki-attested for Cublarc). RaceId 614 is shared with the Marauder
-- (reskin consequence; bestiary kills conflate until real stats surface).
-- If real stats ever surface, they replace this block.
-- Spawn: exactly angelion's single (33307, 31540, 7) at the raid's
-- 30-minute mark (see data/scripts/globalevents/zzaion_raid.lua).

local mType = Game.createMonsterType("Cublarc the Plunderer")
local monster = {}

monster.name = "Cublarc the Plunderer"
monster.description = "cublarc the plunderer"
monster.experience = 205
monster.outfit = {
	lookType = 342,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
	lookMount = 0,
}

monster.raceId = 614
monster.Bestiary = {
	class = "Humanoid",
	race = BESTY_RACE_HUMANOID,
	toKill = 1000,
	FirstUnlock = 50,
	SecondUnlock = 500,
	CharmsPoints = 25,
	Stars = 3,
	Occurrence = 0,
	Locations = "Zao Orc Land.",
}

monster.health = 235
monster.maxHealth = 235
monster.race = "blood"
monster.corpse = 10334
monster.speed = 195
monster.manaCost = 490

monster.changeTarget = {
	interval = 4000,
	chance = 10,
}

monster.strategiesTarget = {
	nearest = 100,
}

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	convinceable = true,
	pushable = false,
	rewardBoss = false,
	illusionable = false,
	canPushItems = true,
	canPushCreatures = true,
	staticAttackChance = 90,
	targetDistance = 4,
	runHealth = 0,
	healthHidden = false,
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
	{ text = "Grrrrrr", yell = false },
	{ text = "Orc arga Huummmak!", yell = true },
}

monster.loot = {
	{ name = "gold coin", chance = 55000, maxCount = 90 },
	{ name = "meat", chance = 24600 },
	{ name = "shaggy tail", chance = 10090 },
	{ name = "disgusting trophy", chance = 500 },
	{ name = "bow", chance = 5210 },
	{ name = "silkweaver bow", chance = 70 },
	{ name = "orcish axe", chance = 1320 },
	{ name = "orc tooth", chance = 3890 },
	{ name = "crossbow", chance = 440 },
	{ name = "orc leather", chance = 3800 },
}

monster.attacks = {
	{ name = "melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -100 },
	{ name = "combat", interval = 2000, chance = 50, type = COMBAT_PHYSICALDAMAGE, minDamage = 0, maxDamage = -100, range = 7, shootEffect = CONST_ANI_ONYXARROW, target = true },
}

monster.defenses = {
	defense = 25,
	armor = 16,
	mitigation = 0.83,
	{ name = "speed", interval = 2000, chance = 15, speedChange = 350, effect = CONST_ME_MAGIC_RED, target = false, duration = 5000 },
}

monster.elements = {
	{ type = COMBAT_PHYSICALDAMAGE, percent = 0 },
	{ type = COMBAT_ENERGYDAMAGE, percent = 20 },
	{ type = COMBAT_EARTHDAMAGE, percent = -10 },
	{ type = COMBAT_FIREDAMAGE, percent = 0 },
	{ type = COMBAT_LIFEDRAIN, percent = 0 },
	{ type = COMBAT_MANADRAIN, percent = 0 },
	{ type = COMBAT_DROWNDAMAGE, percent = 0 },
	{ type = COMBAT_ICEDAMAGE, percent = 0 },
	{ type = COMBAT_HOLYDAMAGE, percent = 10 },
	{ type = COMBAT_DEATHDAMAGE, percent = -10 },
}

monster.immunities = {
	{ type = "paralyze", condition = false },
	{ type = "outfit", condition = false },
	{ type = "invisible", condition = true },
	{ type = "bleed", condition = false },
}

mType:register(monster)
