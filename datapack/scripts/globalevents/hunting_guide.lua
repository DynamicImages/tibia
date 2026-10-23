-- Hunting Guide (opcode 135) -- finished port of RekzaiSharp game_huntHelper.
-- Spot data GENERATED from this server's own spawn file + monster data by
-- client-test/mods-rekzai/gen_hunting_spots.py (verified spawns, no copied
-- wiki spots). Regenerate there, never hand-edit the table below.
local OPCODE = 135

local globalEvent = GlobalEvent("HuntingGuideStartup")
local creatureEvent = CreatureEvent("HuntingGuideLogin")

local spots = {
	AlDeeRats = {
		name = "Al Dee Rat Cave",
		recommended = {
			["None"] = {level = 1, skill = 10, shielding = 10},
		},
		location = {x = 32339, y = 32266, z = 8},
		creatures = {
			{name = "Rat", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 1, loot = 1},
		loot = {
		},
	},
	RookBearCave = {
		name = "Rookgaard Bear Cave",
		recommended = {
			["None"] = {level = 5, skill = 10, shielding = 10},
		},
		location = {x = 32321, y = 32080, z = 7},
		creatures = {
			{name = "Bear", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 1, loot = 2},
		loot = {
			{name = "honeycomb", cid = 0},
			{name = "bear paw", cid = 0},
		},
	},
	RookMinoHell = {
		name = "Rookgaard Minotaur Hell",
		recommended = {
			["None"] = {level = 6, skill = 10, shielding = 10},
		},
		location = {x = 32261, y = 32425, z = 10},
		creatures = {
			{name = "Minotaur", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 2, loot = 4},
		loot = {
			{name = "bronze amulet", cid = 0},
			{name = "minotaur leather", cid = 0},
			{name = "minotaur horn", cid = 0},
			{name = "axe", cid = 0},
			{name = "brass helmet", cid = 0},
			{name = "chain armor", cid = 0},
		},
	},
	RookOrcFortress = {
		name = "Rookgaard Orc Fortress",
		recommended = {
			["None"] = {level = 7, skill = 10, shielding = 10},
		},
		location = {x = 32310, y = 32136, z = 10},
		creatures = {
			{name = "Orc", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Snake", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 1, loot = 4},
		loot = {
			{name = "orc tooth", cid = 0},
			{name = "orc leather", cid = 0},
			{name = "studded helmet", cid = 0},
			{name = "axe", cid = 0},
			{name = "sabre", cid = 0},
			{name = "studded shield", cid = 0},
		},
	},
	AncientTemple = {
		name = "Ancient Temple",
		recommended = {
			["Knight"] = {level = 8, skill = 30, shielding = 25},
			["Paladin"] = {level = 8, skill = 30, shielding = 15},
			["Druid"] = {level = 8, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 8, skill = 0, shielding = 0},
		},
		location = {x = 32377, y = 32134, z = 10},
		creatures = {
			{name = "Rotworm", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Skeleton", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Poison Spider", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Ghoul", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 2, loot = 5},
		loot = {
			{name = "pile of grave earth", cid = 0},
			{name = "viking helmet", cid = 0},
			{name = "scale armor", cid = 0},
			{name = "brown piece of cloth", cid = 0},
			{name = "poison spider shell", cid = 0},
			{name = "brass shield", cid = 0},
		},
	},
	ThaisTrollCave = {
		name = "Thais Troll Cave",
		recommended = {
			["Knight"] = {level = 8, skill = 25, shielding = 20},
			["Paladin"] = {level = 8, skill = 25, shielding = 10},
			["Druid"] = {level = 8, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 8, skill = 0, shielding = 0},
		},
		location = {x = 32359, y = 32129, z = 8},
		creatures = {
			{name = "Troll", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 1, loot = 4},
		loot = {
			{name = "silver amulet", cid = 0},
			{name = "bunch of troll hair", cid = 0},
			{name = "studded club", cid = 0},
			{name = "leather boots", cid = 0},
			{name = "leather helmet", cid = 0},
			{name = "spear", cid = 0},
		},
	},
	Mintwallin = {
		name = "Mintwallin",
		recommended = {
			["Knight"] = {level = 15, skill = 45, shielding = 40},
			["Paladin"] = {level = 15, skill = 45, shielding = 30},
			["Druid"] = {level = 15, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 15, skill = 0, shielding = 0},
		},
		location = {x = 32418, y = 32116, z = 15},
		creatures = {
			{name = "Minotaur", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Minotaur Archer", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Minotaur Guard", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Minotaur Mage", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 2, loot = 5},
		loot = {
			{name = "bronze amulet", cid = 0},
			{name = "double axe", cid = 0},
			{name = "health potion", cid = 0},
			{name = "fishing rod", cid = 0},
			{name = "mana potion", cid = 0},
			{name = "brass armor", cid = 0},
		},
	},
	ThaisCyclopsCamp = {
		name = "Thais Cyclops Camp",
		recommended = {
			["Knight"] = {level = 25, skill = 55, shielding = 50},
			["Paladin"] = {level = 25, skill = 55, shielding = 40},
			["Druid"] = {level = 25, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 25, skill = 0, shielding = 0},
		},
		location = {x = 32479, y = 32067, z = 8},
		creatures = {
			{name = "Cyclops", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Cyclops Drone", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Cyclops Smith", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 3, loot = 5},
		loot = {
			{name = "spiked squelcher", cid = 0},
			{name = "dark helmet", cid = 0},
			{name = "health potion", cid = 0},
			{name = "strong health potion", cid = 0},
			{name = "halberd", cid = 0},
			{name = "double axe", cid = 0},
		},
	},
	VenoreSwampTrolls = {
		name = "Venore Swamp Trolls",
		recommended = {
			["Knight"] = {level = 8, skill = 25, shielding = 20},
			["Paladin"] = {level = 8, skill = 25, shielding = 10},
			["Druid"] = {level = 8, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 8, skill = 0, shielding = 0},
		},
		location = {x = 32926, y = 32196, z = 8},
		creatures = {
			{name = "Swamp Troll", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 1, loot = 4},
		loot = {
			{name = "fishing rod", cid = 0},
			{name = "troll green", cid = 0},
			{name = "medicine pouch", cid = 0},
			{name = "swamp grass", cid = 0},
			{name = "leather boots", cid = 0},
			{name = "mouldy cheese", cid = 0},
		},
	},
	VenoreAmazonCamp = {
		name = "Venore Amazon Camp",
		recommended = {
			["Knight"] = {level = 20, skill = 50, shielding = 45},
			["Paladin"] = {level = 20, skill = 55, shielding = 40},
			["Druid"] = {level = 20, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 20, skill = 0, shielding = 0},
		},
		location = {x = 32849, y = 31932, z = 7},
		creatures = {
			{name = "Amazon", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Valkyrie", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 2, loot = 5},
		loot = {
			{name = "small ruby", cid = 0},
			{name = "small diamond", cid = 0},
			{name = "crystal necklace", cid = 0},
			{name = "double axe", cid = 0},
			{name = "health potion", cid = 0},
			{name = "plate armor", cid = 0},
		},
	},
	OrcFortress = {
		name = "Orc Fortress",
		recommended = {
			["Knight"] = {level = 30, skill = 60, shielding = 55},
			["Paladin"] = {level = 30, skill = 60, shielding = 45},
			["Druid"] = {level = 30, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 30, skill = 0, shielding = 0},
		},
		location = {x = 32910, y = 31762, z = 7},
		creatures = {
			{name = "Orc", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Orc Spearman", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Orc Warrior", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Orc Berserker", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Orc Warlord", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 3, loot = 5},
		loot = {
			{name = "gold ring", cid = 0},
			{name = "poison dagger", cid = 0},
			{name = "orc tooth", cid = 0},
			{name = "crusader helmet", cid = 0},
			{name = "magma boots", cid = 0},
			{name = "dragon hammer", cid = 0},
		},
	},
	VenoreDragonLair = {
		name = "Venore Dragon Lair",
		recommended = {
			["Knight"] = {level = 40, skill = 65, shielding = 60},
			["Paladin"] = {level = 40, skill = 65, shielding = 50},
			["Druid"] = {level = 40, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 40, skill = 0, shielding = 0},
		},
		location = {x = 33222, y = 32249, z = 10},
		creatures = {
			{name = "Dragon", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Dragon Hatchling", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 4, loot = 5},
		loot = {
			{name = "dragon shield", cid = 0},
			{name = "dragonbone staff", cid = 0},
			{name = "life crystal", cid = 0},
			{name = "serpent sword", cid = 0},
			{name = "dragon hammer", cid = 0},
			{name = "small diamond", cid = 0},
		},
	},
	CarlinGraveyard = {
		name = "Carlin Graveyard",
		recommended = {
			["Knight"] = {level = 12, skill = 40, shielding = 35},
			["Paladin"] = {level = 12, skill = 40, shielding = 25},
			["Druid"] = {level = 12, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 12, skill = 0, shielding = 0},
		},
		location = {x = 32423, y = 32017, z = 9},
		creatures = {
			{name = "Skeleton", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Ghoul", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Demon Skeleton", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 3, loot = 5},
		loot = {
			{name = "guardian shield", cid = 0},
			{name = "mind stone", cid = 0},
			{name = "mysterious fetish", cid = 0},
			{name = "pile of grave earth", cid = 0},
			{name = "viking helmet", cid = 0},
			{name = "scale armor", cid = 0},
		},
	},
	CarlinSewers = {
		name = "Carlin Sewers",
		recommended = {
			["Knight"] = {level = 8, skill = 25, shielding = 20},
			["Paladin"] = {level = 8, skill = 25, shielding = 10},
			["Druid"] = {level = 8, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 8, skill = 0, shielding = 0},
		},
		location = {x = 32503, y = 31891, z = 9},
		creatures = {
			{name = "Rotworm", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Bug", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Spider", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 1, loot = 3},
		loot = {
			{name = "spider fangs", cid = 0},
			{name = "cherry", cid = 0},
			{name = "mace", cid = 0},
			{name = "lump of dirt", cid = 0},
		},
	},
	ElfCave = {
		name = "Ab'Dendriel Elf Cave",
		recommended = {
			["Knight"] = {level = 20, skill = 50, shielding = 45},
			["Paladin"] = {level = 20, skill = 50, shielding = 35},
			["Druid"] = {level = 20, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 20, skill = 0, shielding = 0},
		},
		location = {x = 32648, y = 31608, z = 8},
		creatures = {
			{name = "Elf", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Elf Scout", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Elf Arcanist", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 2, loot = 5},
		loot = {
			{name = "yellow gem", cid = 0},
			{name = "elvish bow", cid = 0},
			{name = "grave flower", cid = 0},
			{name = "sandals", cid = 0},
			{name = "life crystal", cid = 0},
			{name = "wand of cosmic energy", cid = 0},
		},
	},
	EdronRotworm = {
		name = "Edron Rotworm Cave",
		recommended = {
			["Knight"] = {level = 8, skill = 30, shielding = 25},
			["Paladin"] = {level = 8, skill = 30, shielding = 15},
			["Druid"] = {level = 8, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 8, skill = 0, shielding = 0},
		},
		location = {x = 33262, y = 31894, z = 9},
		creatures = {
			{name = "Rotworm", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Carrion Worm", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 2, loot = 2},
		loot = {
			{name = "mace", cid = 0},
			{name = "lump of dirt", cid = 0},
			{name = "carrion worm fang", cid = 0},
		},
	},
	EdronOrcCave = {
		name = "Edron Orc Cave",
		recommended = {
			["Knight"] = {level = 20, skill = 50, shielding = 45},
			["Paladin"] = {level = 20, skill = 50, shielding = 35},
			["Druid"] = {level = 20, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 20, skill = 0, shielding = 0},
		},
		location = {x = 33157, y = 31905, z = 8},
		creatures = {
			{name = "Orc", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Orc Spearman", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Orc Warrior", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 1, loot = 5},
		loot = {
			{name = "poison dagger", cid = 0},
			{name = "orc tooth", cid = 0},
			{name = "copper shield", cid = 0},
			{name = "light bandana", cid = 0},
			{name = "orc leather", cid = 0},
			{name = "skull belt", cid = 0},
		},
	},
	Cyclopolis = {
		name = "Cyclopolis",
		recommended = {
			["Knight"] = {level = 30, skill = 60, shielding = 55},
			["Paladin"] = {level = 30, skill = 60, shielding = 45},
			["Druid"] = {level = 30, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 30, skill = 0, shielding = 0},
		},
		location = {x = 33269, y = 31701, z = 8},
		creatures = {
			{name = "Cyclops", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Cyclops Drone", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Cyclops Smith", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 3, loot = 5},
		loot = {
			{name = "spiked squelcher", cid = 0},
			{name = "dark helmet", cid = 0},
			{name = "health potion", cid = 0},
			{name = "strong health potion", cid = 0},
			{name = "halberd", cid = 0},
			{name = "double axe", cid = 0},
		},
	},
	EdronHeroCave = {
		name = "Edron Hero Cave",
		recommended = {
			["Knight"] = {level = 60, skill = 75, shielding = 70},
			["Paladin"] = {level = 60, skill = 75, shielding = 60},
			["Druid"] = {level = 60, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 60, skill = 0, shielding = 0},
		},
		location = {x = 33148, y = 31624, z = 15},
		creatures = {
			{name = "Hero", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Priestess", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Demon Skeleton", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Hunter", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 4, loot = 5},
		loot = {
			{name = "piggy bank", cid = 0},
			{name = "guardian shield", cid = 0},
			{name = "slingshot", cid = 0},
			{name = "small ruby", cid = 0},
			{name = "black shield", cid = 0},
			{name = "crown shield", cid = 0},
		},
	},
	DarashiaRotworm = {
		name = "Darashia Rotworm",
		recommended = {
			["Knight"] = {level = 8, skill = 30, shielding = 25},
			["Paladin"] = {level = 8, skill = 30, shielding = 15},
			["Druid"] = {level = 8, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 8, skill = 0, shielding = 0},
		},
		location = {x = 33142, y = 32432, z = 8},
		creatures = {
			{name = "Rotworm", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 2, loot = 2},
		loot = {
			{name = "mace", cid = 0},
			{name = "lump of dirt", cid = 0},
		},
	},
	DarkPyramid = {
		name = "Dark Pyramid",
		recommended = {
			["Knight"] = {level = 8, skill = 20, shielding = 15},
			["Paladin"] = {level = 8, skill = 20, shielding = 5},
			["Druid"] = {level = 8, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 8, skill = 0, shielding = 0},
		},
		location = {x = 33308, y = 32287, z = 7},
		creatures = {
			{name = "Minotaur", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 2, loot = 4},
		loot = {
			{name = "bronze amulet", cid = 0},
			{name = "minotaur leather", cid = 0},
			{name = "minotaur horn", cid = 0},
			{name = "axe", cid = 0},
			{name = "brass helmet", cid = 0},
			{name = "chain armor", cid = 0},
		},
	},
	DeeperDarkPyramid = {
		name = "Deeper Dark Pyramid",
		recommended = {
			["Knight"] = {level = 20, skill = 50, shielding = 45},
			["Paladin"] = {level = 20, skill = 50, shielding = 35},
			["Druid"] = {level = 20, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 20, skill = 0, shielding = 0},
		},
		location = {x = 33308, y = 32287, z = 7},
		creatures = {
			{name = "Minotaur", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Minotaur Archer", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Minotaur Guard", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Minotaur Mage", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Mummy", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 3, loot = 5},
		loot = {
			{name = "mini mummy", cid = 0},
			{name = "silver amulet", cid = 0},
			{name = "bronze amulet", cid = 0},
			{name = "black shield", cid = 0},
			{name = "double axe", cid = 0},
			{name = "health potion", cid = 0},
		},
	},
	DarashiaDragonLair = {
		name = "Darashia Dragon Lair",
		recommended = {
			["Knight"] = {level = 40, skill = 65, shielding = 60},
			["Paladin"] = {level = 40, skill = 65, shielding = 50},
			["Druid"] = {level = 40, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 40, skill = 0, shielding = 0},
		},
		location = {x = 33222, y = 32249, z = 10},
		creatures = {
			{name = "Dragon", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 5, loot = 5},
		loot = {
			{name = "dragon shield", cid = 0},
			{name = "dragonbone staff", cid = 0},
			{name = "life crystal", cid = 0},
			{name = "serpent sword", cid = 0},
			{name = "dragon hammer", cid = 0},
			{name = "small diamond", cid = 0},
		},
	},
	AnkrahmunLarva = {
		name = "Ankrahmun Larva Cave",
		recommended = {
			["Knight"] = {level = 20, skill = 50, shielding = 45},
			["Paladin"] = {level = 20, skill = 55, shielding = 40},
			["Druid"] = {level = 20, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 20, skill = 0, shielding = 0},
		},
		location = {x = 33266, y = 32732, z = 8},
		creatures = {
			{name = "Larva", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Scarab", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 2, loot = 3},
		loot = {
			{name = "daramian mace", cid = 0},
			{name = "small emerald", cid = 0},
			{name = "small amethyst", cid = 0},
			{name = "scarab coin", cid = 0},
			{name = "piece of scarab shell", cid = 0},
		},
	},
	AnkrahmunNomads = {
		name = "Ankrahmun Nomad Cave",
		recommended = {
			["Knight"] = {level = 15, skill = 45, shielding = 40},
			["Paladin"] = {level = 15, skill = 45, shielding = 30},
			["Druid"] = {level = 15, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 15, skill = 0, shielding = 0},
		},
		location = {x = 33132, y = 32661, z = 7},
		creatures = {
			{name = "Nomad", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 2, loot = 4},
		loot = {
			{name = "nomad parchment", cid = 0},
			{name = "iron helmet", cid = 0},
			{name = "steel shield", cid = 0},
			{name = "mace", cid = 0},
			{name = "dirty turban", cid = 0},
			{name = "brass armor", cid = 0},
		},
	},
	AnkrahmunScarabs = {
		name = "Ankrahmun Scarab Cave",
		recommended = {
			["Knight"] = {level = 50, skill = 70, shielding = 65},
			["Paladin"] = {level = 50, skill = 70, shielding = 55},
			["Druid"] = {level = 50, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 50, skill = 0, shielding = 0},
		},
		location = {x = 33079, y = 32667, z = 11},
		creatures = {
			{name = "Ancient Scarab", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Scarab", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 4, loot = 5},
		loot = {
			{name = "daramian mace", cid = 0},
			{name = "daramian waraxe", cid = 0},
			{name = "small emerald", cid = 0},
			{name = "scarab shield", cid = 0},
			{name = "terra hood", cid = 0},
			{name = "small amethyst", cid = 0},
		},
	},
	PortHopeTarantulas = {
		name = "Port Hope Tarantula Cave",
		recommended = {
			["Knight"] = {level = 14, skill = 45, shielding = 40},
			["Paladin"] = {level = 14, skill = 45, shielding = 30},
			["Druid"] = {level = 14, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 14, skill = 0, shielding = 0},
		},
		location = {x = 32669, y = 32851, z = 12},
		creatures = {
			{name = "Tarantula", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 3, loot = 3},
		loot = {
			{name = "monk robe", cid = 0},
			{name = "steel helmet", cid = 0},
			{name = "plate shield", cid = 0},
			{name = "brass legs", cid = 0},
			{name = "spider fangs", cid = 0},
			{name = "tarantula egg", cid = 0},
		},
	},
	BanutaApes = {
		name = "Banuta Ape Cave",
		recommended = {
			["Knight"] = {level = 35, skill = 60, shielding = 55},
			["Paladin"] = {level = 35, skill = 60, shielding = 45},
			["Druid"] = {level = 35, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 35, skill = 0, shielding = 0},
		},
		location = {x = 32789, y = 32551, z = 7},
		creatures = {
			{name = "Kongra", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Sibang", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Merlkin", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 3, loot = 5},
		loot = {
			{name = "banana staff", cid = 0},
			{name = "small amethyst", cid = 0},
			{name = "health potion", cid = 0},
			{name = "mana potion", cid = 0},
			{name = "plate armor", cid = 0},
			{name = "ape fur", cid = 0},
		},
	},
	PortHopeGiantSpiders = {
		name = "Port Hope Giant Spider Cave",
		recommended = {
			["Knight"] = {level = 50, skill = 70, shielding = 65},
			["Paladin"] = {level = 50, skill = 70, shielding = 55},
			["Druid"] = {level = 50, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 50, skill = 0, shielding = 0},
		},
		location = {x = 32788, y = 32629, z = 12},
		creatures = {
			{name = "Giant Spider", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 5, loot = 5},
		loot = {
			{name = "lightning headband", cid = 0},
			{name = "platinum amulet", cid = 0},
			{name = "knight armor", cid = 0},
			{name = "knight legs", cid = 0},
			{name = "spider silk", cid = 0},
			{name = "strong health potion", cid = 0},
		},
	},
	KazordoonDwarves = {
		name = "Kazordoon Dwarf Mines",
		recommended = {
			["Knight"] = {level = 25, skill = 55, shielding = 50},
			["Paladin"] = {level = 25, skill = 55, shielding = 40},
			["Druid"] = {level = 25, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 25, skill = 0, shielding = 0},
		},
		location = {x = 32496, y = 31894, z = 9},
		creatures = {
			{name = "Dwarf", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Dwarf Soldier", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Dwarf Guard", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 2, loot = 5},
		loot = {
			{name = "small amethyst", cid = 0},
			{name = "iron ore", cid = 0},
			{name = "health potion", cid = 0},
			{name = "double axe", cid = 0},
			{name = "steel helmet", cid = 0},
			{name = "battle axe", cid = 0},
		},
	},
	SvargrondBarbarians = {
		name = "Svargrond Barbarian Camp",
		recommended = {
			["Knight"] = {level = 30, skill = 60, shielding = 55},
			["Paladin"] = {level = 30, skill = 60, shielding = 45},
			["Druid"] = {level = 30, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 30, skill = 0, shielding = 0},
		},
		location = {x = 32006, y = 31230, z = 7},
		creatures = {
			{name = "Barbarian Headsplitter", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Barbarian Bloodwalker", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Barbarian Skullhunter", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 3, loot = 5},
		loot = {
			{name = "fur boots", cid = 0},
			{name = "health potion", cid = 0},
			{name = "crystal sword", cid = 0},
			{name = "ragnir helmet", cid = 0},
			{name = "krimhorn helmet", cid = 0},
			{name = "shard", cid = 0},
		},
	},
	LagunaTortoises = {
		name = "Laguna Island Tortoises",
		recommended = {
			["Knight"] = {level = 25, skill = 55, shielding = 50},
			["Paladin"] = {level = 25, skill = 55, shielding = 40},
			["Druid"] = {level = 25, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 25, skill = 0, shielding = 0},
		},
		location = {x = 32491, y = 32969, z = 9},
		creatures = {
			{name = "Tortoise", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Thornback Tortoise", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 3, loot = 4},
		loot = {
			{name = "tortoise shield", cid = 0},
			{name = "war hammer", cid = 0},
			{name = "battle hammer", cid = 0},
			{name = "tortoise egg", cid = 0},
			{name = "black pearl", cid = 0},
			{name = "white pearl", cid = 0},
		},
	},
	LibertyBayWyrms = {
		name = "Liberty Bay Wyrms",
		recommended = {
			["Knight"] = {level = 65, skill = 80, shielding = 75},
			["Paladin"] = {level = 65, skill = 80, shielding = 65},
			["Druid"] = {level = 65, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 65, skill = 0, shielding = 0},
		},
		location = {x = 32415, y = 32747, z = 3},
		creatures = {
			{name = "Wyrm", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 5, loot = 5},
		loot = {
			{name = "dragonbone staff", cid = 0},
			{name = "lightning pendant", cid = 0},
			{name = "shockwave amulet", cid = 0},
			{name = "hibiscus dress", cid = 0},
			{name = "composite hornbow", cid = 0},
			{name = "small diamond", cid = 0},
		},
	},
	YalaharCemetery = {
		name = "Yalahar Cemetery Quarter",
		recommended = {
			["Knight"] = {level = 15, skill = 45, shielding = 40},
			["Paladin"] = {level = 15, skill = 45, shielding = 30},
			["Druid"] = {level = 15, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 15, skill = 0, shielding = 0},
		},
		location = {x = 32744, y = 31104, z = 9},
		creatures = {
			{name = "Ghoul", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Zombie", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Skeleton", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 3, loot = 5},
		loot = {
			{name = "simple dress", cid = 0},
			{name = "mana potion", cid = 0},
			{name = "pile of grave earth", cid = 0},
			{name = "viking helmet", cid = 0},
			{name = "scale armor", cid = 0},
			{name = "brown piece of cloth", cid = 0},
		},
	},
	YalaharMistrock = {
		name = "Mistrock Cyclops",
		recommended = {
			["Knight"] = {level = 25, skill = 55, shielding = 50},
			["Paladin"] = {level = 25, skill = 55, shielding = 40},
			["Druid"] = {level = 25, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 25, skill = 0, shielding = 0},
		},
		location = {x = 32547, y = 31466, z = 4},
		creatures = {
			{name = "Cyclops", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Cyclops Drone", lookType = {type = 0, lookTypeEx = 0}},
			{name = "Cyclops Smith", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 3, loot = 5},
		loot = {
			{name = "spiked squelcher", cid = 0},
			{name = "dark helmet", cid = 0},
			{name = "health potion", cid = 0},
			{name = "strong health potion", cid = 0},
			{name = "halberd", cid = 0},
			{name = "double axe", cid = 0},
		},
	},
	YalaharBogRaiders = {
		name = "Yalahar Bog Raiders",
		recommended = {
			["Knight"] = {level = 70, skill = 80, shielding = 75},
			["Paladin"] = {level = 70, skill = 80, shielding = 65},
			["Druid"] = {level = 70, skill = 0, shielding = 0},
			["Sorcerer"] = {level = 70, skill = 0, shielding = 0},
		},
		location = {x = 32672, y = 31114, z = 7},
		creatures = {
			{name = "Bog Raider", lookType = {type = 0, lookTypeEx = 0}},
		},
		rank = {exp = 5, loot = 4},
		loot = {
			{name = "paladin armor", cid = 0},
			{name = "plate legs", cid = 0},
			{name = "belted cape", cid = 0},
			{name = "ultimate health potion", cid = 0},
			{name = "springsprout rod", cid = 0},
			{name = "great spirit potion", cid = 0},
		},
	},
}

local function insertLookTypes()
	local removed = 0
	for _, data in pairs(spots) do
		for i = #data.creatures, 1, -1 do
			local creature = MonsterType(data.creatures[i].name)
			if not creature then
				print("[Hunting Guide] WARNING: creature not found, dropped: " .. data.creatures[i].name)
				table.remove(data.creatures, i)
				removed = removed + 1
			else
				data.creatures[i].lookType.type = creature:getOutfit().lookType
				data.creatures[i].lookType.lookTypeEx = creature:getOutfit().lookTypeEx
			end
		end
	end
	print("[Hunting Guide] LookTypes loaded (" .. removed .. " dropped).")
end

local function insertLoot()
	local dropped = 0
	for _, data in pairs(spots) do
		for i = #data.loot, 1, -1 do
			local ok, item = pcall(ItemType, data.loot[i].name)
			if not ok or not item or item:getClientId() == 0 then
				print("[Hunting Guide] WARNING: loot item not resolvable, dropped: " .. data.loot[i].name)
				table.remove(data.loot, i)
				dropped = dropped + 1
			else
				data.loot[i].cid = item:getClientId()
			end
		end
	end
	print("[Hunting Guide] Loot loaded (" .. dropped .. " dropped).")
end

-- Player.sendExtendedOpcode (data/lib/core/player.lua) silently refuses
-- buffers over 8192 bytes, so big payloads go out in chunks using the
-- client's JSON-opcode reassembly protocol: first chunk prefixed 'S',
-- middle chunks 'P', last chunk 'E'; a payload that fits goes as-is.
local CHUNK_SIZE = 8000
local function sendPayload(player, payload)
	if #payload <= CHUNK_SIZE then
		player:sendExtendedOpcode(OPCODE, payload)
		return
	end
	local chunks = {}
	for i = 1, #payload, CHUNK_SIZE do
		chunks[#chunks + 1] = payload:sub(i, i + CHUNK_SIZE - 1)
	end
	for i, chunk in ipairs(chunks) do
		local prefix = i == 1 and "S" or (i == #chunks and "E" or "P")
		player:sendExtendedOpcode(OPCODE, prefix .. chunk)
	end
end

function globalEvent.onStartup()
	insertLoot()
	insertLookTypes()
	return true
end

function creatureEvent.onLogin(player)
	-- "skill" must mean the thing the guide compares against: melee for
	-- knights, distance for paladins, magic level for mages (their
	-- recommendations use skill 0, so any value passes).
	local voc = player:getVocation():getBase():getId()
	local skill
	if voc == 3 then -- paladin (server vocation ids: 1=S,2=D,3=P,4=K)
		skill = player:getSkillLevel(SKILL_DISTANCE)
	elseif voc == 4 then -- knight
		skill = math.max(player:getSkillLevel(SKILL_SWORD), player:getSkillLevel(SKILL_AXE), player:getSkillLevel(SKILL_CLUB))
	else
		skill = player:getSkillLevel(SKILL_MAGLEVEL)
	end
	local pInfo = {
		level = player:getLevel(),
		vocation = player:getVocation():getClientId(),
		skill = skill,
		mlvl = player:getSkillLevel(SKILL_MAGLEVEL),
		shielding = player:getSkillLevel(SKILL_SHIELD)
	}
	sendPayload(player, json.encode({player = pInfo, info = spots}))
	return true
end

globalEvent:register()
creatureEvent:register()
