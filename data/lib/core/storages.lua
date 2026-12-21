--[[
Reserved storage ranges:
- 300000 to 301000+ reserved for achievements
- 20000 to 21000+ reserved for achievement progress
- 10000000 to 20000000 reserved for outfits and mounts on source
- 40000 to 45000+ reserved for house protection system
]] --
PlayerStorageKeys = {
    annihilatorReward = 30015,
    promotion = 30018,
    delayLargeSeaShell = 30019,
    firstRod = 30020,
    delayWallMirror = 30021,
    madSheepSummon = 30023,
    crateUsable = 30024,
    houseProtectionBase = 40000,
    houseGuestListBase = 41000, 
    achievementsBase = 300000,
    achievementsCounter = 20000,
    ExerciseDummyExhaust = 30029,
    isCasting = 30030,
    isCastingPassword = 30031,
    rewardExercise = 90705,
    guildBroadcastCooldown = 50000,
    guildLeaderChatCooldown = 50001,
    expColor = 50100,
    healthDisplay = 50101,
    emoteSpells = 50102,
    taskBoardBountyKillBoostUntil = 50200,
    taskBoardWeeklyKillBoostUntil = 50201,
    taskBoardWeeklyReducedItemsUntil = 50202,
    dailyRewardLastDay = 90720,
    dailyRewardIndex = 90721,
    dailyRewardStreak = 90722,
    dailyRewardJokerTokens = 90723,
    dailyRewardInstantTokens = 90724,
    dailyRewardJokerMonth = 90725,

    -- Battle Pass
    -- The detailed state is persisted in player KV under the "battlepass" scope.
    -- This numeric storage is reserved for the active reward timer.
    battlePassDoubleSkillUntil = 90731,

    -- Forge system
    forgeDust = 10000,
    forgeDustLimit = 10001,

    -- Influenced creatures
    influencedSpawnTime = 10050,

    -- House Construction
    constructionCooldown = 45001,

    -- The Oracle NPC
    oracleVisits = 90001,
    oracleTrialWisdom = 90002,
    oracleTrialCourage = 90003,
    oracleTrialPatience = 90004,
    oracleRiddleId = 90005,
    oracleRewardGiven = 90006,
}

STORAGE_EXP_COLOR = PlayerStorageKeys.expColor
STORAGE_HEALTH_DISPLAY = PlayerStorageKeys.healthDisplay
STORAGE_EMOTE_SPELLS = PlayerStorageKeys.emoteSpells

GlobalStorageKeys = {
    workbench = 30050,
    workbenchOwner = 30051,
    boostedCreatureIndex = 90001,
    boostedCreatureDay = 90002,
    battlePassSeasonEpoch = 90500,
    battlePassSeasonStartedAt = 90501,
    isleOfDestinyEnabled = 30062,
}

AccountStorageKeys = {}

-- Check duplicates player storage keys
do
    local duplicates = {}
    for name, id in pairs(PlayerStorageKeys) do
        if duplicates[id] then error("Duplicate keyStorage: " .. id) end
        duplicates[id] = name
    end

    local __index = function(self, key)
        local keyStorage = rawget(PlayerStorageKeys, key)
        if not keyStorage then debugPrint("Invalid keyStorage: " .. key) end
        return keyStorage
    end

    setmetatable(PlayerStorageKeys, {__index = __index})
end

-- Check duplicates global storage keys
do
    local duplicates = {}
    for name, id in pairs(GlobalStorageKeys) do
        if duplicates[id] then error("Duplicate keyStorage: " .. id) end
        duplicates[id] = name
    end


    local __index = function(self, key)
        local keyStorage = rawget(GlobalStorageKeys, key)
        if not keyStorage then debugPrint("Invalid keyStorage: " .. key) end
        return keyStorage
    end

    setmetatable(GlobalStorageKeys, {__index = __index})
end

-- =====================================================================
-- READINESS PATCH 2026-10-21: storage registrations.
-- (1) `Storage` table ported verbatim from canary otservbr-global
--     lib/core/storages.lua (the table the ported NPC/quest scripts
--     were written against; it was never ported to this datapack).
-- (2) Generated registrations for every Storage.* / PlayerStorageKeys.*
--     / GlobalStorageKeys.* reference still unsatisfied, allocated
--     uniquely from 600000+ (demon-helmet keys use their documented
--     2212/2213/2214). Generator: readiness/scripts/gen_storage_patch.py.
-- =====================================================================
Storage = {
	-- General storages
	Dragonfetish = 30003,
	EdronRopeQuest = 30004,
	OrcKingGreeting = 30006,
	MarkwinGreeting = 30007,
	-- EmoteSpells Storage cannot be changed, it is set in source code
	EmoteSpells = 30008,
	WagonTicket = 30009,
	FirstMageWeapon = 30011,
	KawillBlessing = 30014,
	FountainOfLife = 30016,
	-- Promotion Storage cannot be changed, it is set in source code
	Promotion = 30018,
	RookgaardHints = 30019,
	RookgaardDestiny = 30020,
	EruaranGreeting = 30021,
	MaryzaCookbook = 30022,
	-- unused TrainerRoom = 30027,
	-- unused NpcSpawn = 30028,
	-- unused ExerciseDummyExhaust = 30029,
	ChayenneReward = 30033,
	SwampDiggingTimeout = 30034,
	Atrad = 30036,
	WayfarerOutfit = 30041,
	DreamOutfit = 30042,
	Percht1 = 30043,
	Percht2 = 30044,
	Percht3 = 30045,
	Irmana1 = 30046,
	Irmana2 = 30047,
	Navigator = 30048,
	DwarvenLegs = 30049,
	PrinceDrazzakTime = 30050,
	-- Reserved in Global.Storage.FamiliarSummonEvent10 = 30054
	-- Reserved in Global.Storage.FamiliarSummonEvent60 = 30055
	ChayenneKeyTime = 30056,
	FreeQuests = 30057,
	ShrineEntrance = 30060,
	PlayerWeaponReward = 30061,
	--[[
	Old storages
	Over time, this will be dropped and replaced by the table above
	]]
	DeeplingsWorldChange = {
		-- Reserved storage from 50000 - 50009
		Questline = 50000,
		FirstStage = 50001,
		SecondStage = 50002,
		ThirdStage = 50003,
		Crystal = 50004,
	},
	DeeplingBosses = {
		-- Reserved storage from 50075 - 50079
		Jaul = 50075,
		Tanjis = 50076,
		Obujos = 50077,
		DeeplingStatus = 50078,
	},
	HeroRathleton = {
		-- Reserved storage from 50400 - 50419
		QuestLine = 50400,
		VotesCasted = 50401,
		Rank = 50402,
		AccessDoor = 50403,
		AccessTeleport1 = 50404,
		AccessTeleport2 = 50405,
		AccessTeleport3 = 50406,
	},
	SweetyCyclops = {
		-- Reserved storage from 50520 - 50529
		AmuletTimer = 50520,
		AmuletStatus = 50521,
	},
	OutfitQuest = {
		-- Reserved storage from 50960 - 51039
		-- Until all outfit quests are completed
		DefaultStart = 50960,
		Ref = 50961,
		RoyalCostumeOutfit = 51026,
	},
	TheHuntForTheSeaSerpent = {
		-- Reserved storage from 51410 - 51419
	},
	BanutaSecretTunnel = {
		-- Reserved storage from 51680 - 51689
		DeeperBanutaShortcut = 51680,
	},
	HorestisTomb = {
		-- Reserved storage from 52020 - 52029
		JarFloor1 = 52020,
		JarFloor2 = 52021,
		JarFloor3 = 52022,
		JarFloor4 = 52023,
		JarFloor5 = 52024,
	},
	Diapason = {
		-- Reserved storage from 52120 - 52129
		Lyre = 52120,
		LyreTimer = 52121,
		Edala = 52122,
		EdalaTimer = 52123,
	},
	HallsOfHope = {
		-- Reserved storage from 52200 - 52219
		Questline = 52200,
		Reward1 = 52201,
		Reward2 = 52202,
		Reward3 = 52203,
		Reward4 = 52204,
		Reward5 = 52205,
	},
	InsectoidCell = {
		-- Reserved storage from 52220 - 52249
		Questline = 52220,
		Reward1 = 52221,
		Reward2 = 52222,
		Reward3 = 52223,
		Reward4 = 52224,
		Reward5 = 52225,
		Reward6 = 52226,
		Reward7 = 52227,
		Reward8 = 52228,
		Reward9 = 52229,
		Reward10 = 52230,
		Reward11 = 52231,
		Reward12 = 52232,
		Reward13 = 52233,
		Reward14 = 52234,
		Reward15 = 52235,
		Reward16 = 52236,
	},
	Dawnport = {
		-- Reserved storage from 52250 - 52289
		-- Reward items storages
		SorcererHealthPotion = 52251,
		SorcererManaPotion = 52252,
		SorcererLightestMissile = 52253,
		SorcererLightStoneShower = 52254,
		SorcererMeat = 52255,
		DruidHealthPotion = 52256,
		DruidManaPotion = 52257,
		DruidLightestMissile = 52258,
		DruidLightStoneShower = 52259,
		DruidMeat = 52260,
		PaladinHealthPotion = 52261,
		PaladinManaPotion = 52262,
		PaladinLightestMissile = 52263,
		PaladinLightStoneShower = 52264,
		PaladinMeat = 52265,
		KnightHealthPotion = 52266,
		KnightManaPotion = 52267,
		KnightMeat = 52268,
		Sorcerer = 52269,
		Druid = 52270,
		Paladin = 52271,
		Knight = 52272,
		DoorVocation = 52273,
		DoorVocationFinish = 52274,
		ChestRoomFinish = 52275,
		Tutorial = 52276,
		MessageStair = 52277,
		Lever = 52278,
		Mainland = 52279,
		MonkHealthPotion = 52280,
		MonkManaPotion = 52281,
		MonkLightestMissile = 52282,
		MonkLightStoneShower = 52283,
		MonkMeat = 52284,
		Monk = 52285,
	},
	TheMummysCurse = {
		-- Reserved storage from 52350 - 52359
		Time1 = 52351,
		Time2 = 52352,
		Time3 = 52353,
		Time4 = 52354,
	},
	TheOrderOfTheLion = {
		-- Reserved storage 52360-52395 (TheRookieGuard)
		-- Reserved storage 52396-52410 (TheOrderOfTheLion)
		Drume = {
			Commander = 52396, -- Global
		},
	},
	-- News quest development
	-- These new structure will reserve ranges for each version. Please use accordingly.
	-- New storages
	Quest = {
		Key = {
			ID0010 = 103,
			ID0808 = 808,
			ID0909 = 909,
			ID3001 = 3001,
			ID3002 = 3002,
			ID3003 = 3003,
			ID3004 = 3004,
			ID3005 = 3005,
			ID3006 = 3006,
			ID3007 = 3007,
			ID3008 = 3008,
			ID3012 = 3012,
			ID3142 = 3142,
			ID3301 = 3301,
			ID3302 = 3302,
			ID3303 = 3303,
			ID3304 = 3304,
			ID3520 = 3520,
			ID3600 = 3600,
			ID3610 = 3610,
			ID3620 = 3620,
			ID3666 = 3666,
			ID3667 = 3667,
			ID3700 = 3700,
			ID3702 = 3702,
			ID3800 = 3800,
			ID3801 = 3801,
			ID3802 = 3802,
			ID3899 = 3899,
			ID3940 = 3940,
			ID3980 = 3980,
			ID4055 = 4055,
			ID4502 = 4502,
			ID4601 = 4601,
			ID4603 = 4603,
			ID5010 = 5010,
			ID6010 = 6010,
		},
		-- Start of quests per version
		-- Use the reserved storage keys accordingly
		KeysUpdate = 39999,
		U5_0 = { -- update 5.0 - Reserved Storages 40000
			DeeperFibulaKey = 40000,
		},
		PreU6_0 = { -- update pre-6.0 - Reserved Storages 40001 - 40020
			OrnamentedShield = {
				Rewards = {
					OrnamentedShield = 40006,
				},
			},
		},
		U6_1 = { -- update 6.1 - Reserved Storages 40031 - 40050
			EmperorsCookies = {
				Rewards = {
					Cookies = 40031,
				},
			},
			OrcFortress = {
				Rewards = {
					KnightAxe = 40033,
					KnightArmor = 40034,
					FireSword = 40035,
				},
			},
			Panpipe = {
				Rewards = {
					Panpipe = 40036,
				},
			},
		},
		U6_2 = { -- update 6.2 - Reserved Storages 40051 - 40070
			Draconia = {
				Rewards = {
					BagWithWeapons = 40051,
					BagWithAmulets = 40052,
				},
			},
		},
		U6_4 = { -- update 6.4 - Reserved Storages 40071 - 40110
			BerserkerTreasure = {
				Rewards = {
					WhitePearls = 40074,
				},
			},
			DemonHelmet = {
				Rewards = {
					SteelBoots = 40076,
					DemonHelmet = 40077,
					DemonShield = 40078,
				},
			},
			OutlawCampQuest = 40079,
		},
		U7_1 = { -- update 7.1 - Reserved Storages 40121 - 40140
			DragonTower = {
				Rewards = {
					Backpack1 = 40123,
					Backpack2 = 40124,
				},
			},
		},
		U7_2 = { -- update 7.2 - Reserved Storages 40141 - 40200
			Behemoth = {
				Bag = 10061,
				GuardianHalberd = 10062,
				DemonShield = 10063,
				GoldenArmor = 10064,
			},
			ParchmentRoom = {
				Bag = 10065,
			},
			TheQueenOfTheBanshees = {
				Reward = {
					StoneSkinAmulet = 10066,
					StealthRing = 10067,
					TowerShield = 10068,
					GiantSword = 10069,
					BootsOfHaste = 10070,
					PlatinumCoin = 10071,
				},
				QuestLine = 10072,
				FirstSeal = 10073,
				FirstSealDoor = 10074,
				SecondSeal = 10075,
				SecondSealDoor = 10076,
				ThirdSeal = 10077,
				ThirdSealDoor = 10078,
				ThirdSealWarlocks = 10079,
				FourthSeal = 10080,
				FourthSealDoor = 10081,
				FifthSeal = 10082,
				FifthSealDoor = 10083,
				FifthSealTile = 10084,
				SixthSeal = 10085,
				SixthSealDoor = 10086,
				LastSeal = 10087,
				LastSealDoor = 10088,
				BansheeDoor = 10089,
				FinalBattle = 10090,
				-- Port-queue 2026-10-30 (Questlog seal6lever chain + dbody +
				-- costellodoor). 10095/10096 are MadMageRoom; skipped, not reused.
				SixthSealLever1 = 10091,
				SixthSealLever2 = 10092,
				SixthSealLever3 = 10093,
				SixthSealLever4 = 10094,
				DeadBody = 10097,
				CostelloDoor = 10098,
			},
		},
		U7_24 = { -- update 7.24 - Reserved Storages 40201 - 40350
			FamilyBrooch = {
				Brooch = 9000,
			},
			MadMageRoom = {
				QuestLine = 10095,
				APrisoner = 10096,
			},
			TheAnnihilator = {
				Reward = 10102,
			},
			TheParadoxTower = {
				QuestLine = 10103,
				TheFearedHugo = 10104,
				FirstParadoxAcess = 10105,
				FavoriteColour = 10106,
				Mathemagics = 10107,
				Reward = {
					Egg = 10108,
					Gold = 10109,
					Talon = 10110,
					Wand = 10111,
				},
			},
			ThePostmanMissions = {
				Mission01 = 10112,
				Mission02 = 10113,
				Mission03 = 10114,
				Mission04 = 10115,
				Mission05 = 10116,
				Mission06 = 10117,
				Mission07 = 10118,
				Mission08 = 10119,
				Mission09 = 10120,
				Mission10 = 10121,
				Rank = 10122,
				Door = 10123,
				TravelCarlin = 10124,
				TravelEdron = 10125,
				TravelVenore = 10126,
				TravelCormaya = 10127,
				MeasurementsBenjamin = 10128,
				MeasurementsKroox = 10129,
				MeasurementsDove = 10130,
				MeasurementsLiane = 10131,
				MeasurementsChrystal = 10132,
				MeasurementsOlrik = 10133,
			},
			TheWhiteRavenMonastery = {
				QuestLog = 10134,
				Passage = 10135,
				Diary = 10136,
				Door = 10137,
				-- Abbot's permission (leak-flat key 62, cf. the
				-- FamilyBrooch.Brooch = 9000 precedent): set by
				-- Costello's "passage" grant, read by Captain Jack.
				AbbotPermission = 62,
			},
			VoodooDoll = {},
		},
		U7_3 = { -- update 7.3 - Reserved Storages 40351 - 40400
			TheMedusaQuest = 40351,
			SerpentineTower = {
				WhitePearl = 40352,
			},
		},
		U7_4 = { -- update 7.4 - Reserved Storages 40401 - 40600
			TheAncientTombs = {
				DefaultStart = 40401,
				VashresamunInstruments = 40402,
				VashresamunsDoor = 40403,
				MorguthisBlueFlameStorage1 = 40404,
				MorguthisBlueFlameStorage2 = 40405,
				MorguthisBlueFlameStorage3 = 40406,
				MorguthisBlueFlameStorage4 = 40407,
				MorguthisBlueFlameStorage5 = 40408,
				MorguthisBlueFlameStorage6 = 40409,
				MorguthisBlueFlameStorage7 = 40410,
				OmrucsTreasure = 40411,
				ThalasTreasure = 40412,
				DiphtrahsTreasure = 40413,
				MahrdisTreasure = 40414,
				VashresamunsTreasure = 40415,
				MorguthisTreasure = 40416,
				RahemosTreasure = 40417,
				ThalasSwitchesGlobalStorage = 40418,
				DiprathSwitchesGlobalStorage = 40419,
				AshmunrahSwitchesGlobalStorage = 40420,
				Diprath_sign1 = 40421,
				Diprath_sign2 = 40422,
				Diprath_sign3 = 40423,
				Diprath_sign4 = 40424,
				Diprath_sign5 = 40425,
				Diprath_sign6 = 40426,
				Diprath_sign7 = 40427,
				Diprath_sign8 = 40428,
			},
			DjinnWar = {
				Factions = 40429,
				-- Reserved storage from 50620 - 50649
				Faction = {
					Greeting = 40430,
					MaridDoor = 40431,
					EfreetDoor = 40432,
				},
				RecievedLamp = 40433,
				-- Blue djinn
				MaridFaction = {
					Start = 40434,
					Mission01 = 40435,
					Mission02 = 40436,
					RataMari = 40437,
					Mission03 = 40438,
					DoorToLamp = 40439,
					DoorToEfreetTerritory = 40440,
				},
				-- Green djinn
				EfreetFaction = {
					Start = 40441,
					Mission01 = 40442,
					Mission02 = 40443,
					Mission03 = 40444,
					DoorToLamp = 40445,
					DoorToMaridTerritory = 40446,
				},
			},
		},
		U7_5 = { -- update 7.5 - Reserved Storages 40601 - 40610
			ElephantTusk = 40601,
			SamsOldBackpack = {
				SamsOldBackpackNpc = 40602,
				SamsOldBackpackDoor = 40603,
			},
		},
		U7_6 = { -- update 7.6 - Reserved Storages 40611 - 40760
			HydraEggQuest = 40611,
			TheApeCity = {
				Started = 40612,
				Questline = 40613,
				DworcDoor = 40614,
				ChorDoor = 40615,
				ParchmentDecyphering = 40616,
				FibulaDoor = 40617,
				WitchesCapSpot = 40618,
				CasksDoor = 40619,
				Casks = 40620,
				HolyApeHair = 40621,
				SnakeDestroyer = 40622,
				ShamanOufit = 40623,
				TheLargeAmphoras1 = 40624,
				TheLargeAmphoras2 = 40625,
				TheLargeAmphoras3 = 40626,
				TheLargeAmphoras4 = 40627,
				TheLargeAmphorasCooldown = 40628,
			},
			ExplorerSociety = {
				QuestLine = 40629,
				SpectralStone = 40630,
				JoiningTheExplorers = 40631,
				TheIceDelivery = 40632,
				TheButterflyHunt = 40633,
				ThePlantCollection = 40634,
				TheLizardUrn = 40635,
				TheBonelordSecret = 40636,
				TheOrcPowder = 40637,
				CalassaQuest = 40638,
				TheMemoryStone = 40639,
				TheRuneWritings = 40640,
				TheEctoplasm = 40641,
				TheSpectralDress = 40642,
				TheSpectralStone = 40643,
				TheAstralPortals = 40644,
				TheIslandofDragons = 40645,
				TheIceMusic = 40646,
				BansheeDoor = 40647,
				BonelordsDoor = 40648,
				CalassaDoor = 40649,
				MemoryStoneDoor = 40650,
				ElvenDoor = 40651,
				OrcDoor = 40652,
				ChorurnDoor = 40653,
				DwacatraDoor = 40654,
				FamilyBroochDoor = 40655,
				TheElvenPoetry = 40656,
				SpectralStoneDoor = 40657,
				IceMusicDoor = 40658,
				ExplorerBrooch = 40659,
				SkullOfRatha = {
					Bag1 = 40660,
					Bag2 = 40661,
				},
				GiantSmithHammer = {
					Talon = 40662,
					Hammer = 40663,
					GoldCoin = 40664,
				},
				Books = {
					Cyclops = 40665,
					Hengis = 40666,
				},
			},
			OldParchment = 40667,
			WhisperMoss = 40668,
		},
		U7_8 = { -- update 7.8 - Reserved Storages 40761 - 41000
			AssassinOutfits = {
				AssassinBaseOutfit = 40761,
				AssassinFirstAddon = 40762,
				AssassinSecondAddon = 40763,
			},
			BarbarianOutfits = {
				BarbarianAddon = 40764,
				BarbarianAddonWaitTimer = 40765,
			},
			BeggarOutfits = {
				BeggarOutfit = 40766,
				BeggarOutfitTimer = 40767,
				BeggarFirstAddonDoor = 40768,
				BeggarSecondAddon = 40769,
				BeggarOutfitTimerAddon = 40770,
			},
			CitizenOutfitsRook = {
				MissionHatRook = 40771,
				AddonHatRook = 40772,
				MissionBackpackRook = 40773,
				AddonBackpackRook = 40774,
				AddonBackpackRookTimer = 40775,
			},
			CitizenOutfits = {
				MissionHat = 40776,
				AddonHat = 40777,
				MissionBackpack = 40778,
				AddonBackpack = 40779,
				AddonBackpackTimer = 40780,
			},
			DruidOutfitsRook = {
				DruidBodyAddonRook = 40781,
			},
			DruidOutfits = {
				DruidHatAddon = 40782,
				DruidBodyAddon = 40783,
				DruidAmuletDoor = 40784,
				GriffinclawFlower = 40785,
				CeironsWaterskin = 40786,
				WolfToothChain = 40787,
			},
			HunterOutfits = {
				HunterMusicSheet01 = 40788,
				HunterMusicSheet02 = 40789,
				HunterMusicSheet03 = 40790,
				HunterMusicSheet04 = 40791,
				HunterBodyAddon = 40792,
				HunterHatAddon = 40793,
				Hunter = {
					AddonGlove = 40794,
					AddonHat = 40795,
				},
				ElaneCrossbow = 40796,
			},
			KnightOutfits = {
				AddonSword = 40797,
				MissionHelmet = 40798,
				AddonHelmet = 40799,
				AddonHelmetTimer = 40800,
				RamsaysHelmetDoor = 40801,
				RamsaysHelmetChest = 40802,
			},
			MageAndSummonerOutfits = {
				AddonWand = 40803,
				AddonBelt = 40804,
				MissionHatCloak = 40805,
				AddonHatCloak = 40806,
				AddonWandTimer = 40807,
			},
			MarlinTrophy = 40808,
			NoblemanOutfits = {
				NoblemanFirstAddon = 40809,
				NoblemanSecondAddon = 40810,
			},
			ObsidianKnife = 40811,
			OrientalOutfits = {
				FirstOrientalAddon = 40812,
				SecondOrientalAddon = 40813,
				OrientalDoor = 40814,
				CoralComb = 40815,
			},
			PirateOutfits = {
				PirateBaseOutfit = 40816,
				PirateSabreAddon = 40817,
				PirateHatAddon = 40818,
			},
			ShamanOutfits = {
				AddonStaffMask = 40819,
				MissionStaff = 40820,
				MissionMask = 40821,
			},
			FriendsAndTraders = {
				DefaultStart = 40822,
				TheSweatyCyclops = 40823,
				TheMermaidMarina = 40824,
				TheBlessedStake = 40825,
				TheBlessedStakeWaitTime = 40826,
			},
			TheShatteredIsles = {
				DefaultStart = 40827,
				TheGovernorDaughter = 40828,
				TheErrand = 40829,
				AccessToMeriana = 40830,
				APoemForTheMermaid = 40831,
				ADjinnInLove = 40832,
				AccessToLagunaIsland = 40833,
				AccessToGoroma = 40834,
				Shipwrecked = 40835,
				DragahsSpellbook = 40836,
				TheCounterspell = 40837,
				ReputationInSabrehaven = 40838,
				RaysMission1 = 40839,
				RaysMission2 = 40840,
				RaysMission3 = 40841,
				RaysMission4 = 40842,
				AccessToNargor = 40843,
				TortoiseEggNargorDoor = 40844,
				TortoiseEggNargorTime = 40845,
				YavernDoor = 40846,
				TavernMap1 = 40847,
				TavernMap2 = 40848,
				TavernMap3 = 40849,
			},
			WarriorOutfits = {
				WarriorShoulderAddon = 40850,
				WarriorSwordAddon = 40851,
				WarriorShoulderTimer = 40852,
			},
			WizardOutfits = 40853,
		},
		U7_9 = { -- update 7.9 - Reserved Storages 41001 - 41150
			DreamersChallenge = {
				LeverNightmare1 = 41001,
				LeverNightmare2 = 41002,
				LeverNightmare3 = 41003,
				LeverBrotherhood1 = 41004,
				LeverBrotherhood2 = 41005,
				LeverBrotherhood3 = 41006,
				TicTac = 41007,
				BPLongSword = 41008,
				ChestBook = 41009,
				ChestsWine = 41010,
				Chests3SmallDiamond = 41011,
			},
			NightmareOutfits = {
				Outfits = 41012,
				Door = 41013,
				KnightwatchTowerDoor = 41014,
			},
			BrotherhoodOutfits = {
				Outfits = 41015,
				Door = 41016,
			},
			ThePitsOfInferno = {
				ShortcutHubDoor = 41017,
				ShortcutLeverDoor = 41018,
				Pumin = 41019,
				ThroneInfernatil = 41020,
				ThroneTafariel = 41021,
				ThroneVerminor = 41022,
				ThroneApocalypse = 41023,
				ThroneBazir = 41024,
				ThroneAshfalor = 41025,
				ThronePumin = 41026,
				ChestTible = 41027,
				CorpseBook = 41028,
				CorpsePirateBP = 41029,
				RewardChestBP = 41030,
				RewardChestPlatinumCoins = 41031,
				RewardChestFrozenStarlight = 41032,
				RewardChestStuffed = 41033,
				RewardChestSoftBoots = 41034,
				RewardChestStaffAvengerArbalest = 41035,
			},
		},
		U8_0 = { -- update 8.0 - Reserved Storages 41151 - 41350
			BarbarianArena = {
				Arena = 41151,
				PitDoor = 41152,
				QuestLogGreenhorn = 41153,
				QuestLogScrapper = 41154,
				QuestLogWarlord = 41155,
				RewardGreenhorn = 41156,
				RewardGreenhornWeapons = 41157,
				RewardGreenhornBP = 41158,
				RewardGreenhornPresent = 41159,
				RewardScrapper = 41160,
				RewardScrapperWeapons = 41161,
				RewardScrapperBP = 41162,
				RewardScrapperPresent = 41163,
				RewardWarlord = 41164,
				RewardWarlordWeapons = 41165,
				RewardWarlordBP = 41166,
				RewardWarlordPresent = 41167,
				TrophyGreenhorn = 41168,
				TrophyScrapper = 41169,
				TrophyWarlord = 41170,
				GreenhornDoor = 41171,
				ScrapperDoor = 41172,
				WarlordDoor = 41173,
			},
			BarbarianTest = {
				Questline = 41174,
				Mission01 = 41175,
				Mission02 = 41176,
				Mission03 = 41177,
				MeadTotalSips = 41178,
				MeadSuccessSips = 41179,
			},
			FishingBox = 41180,
			BerserkPotion = 41181,
			FrostDragon = 41182,
			LionTrophy = 41183,
			MastermindPotion = {
				Chest = 41184,
				Box = 41185,
			},
			SkeletonDecoration = 41186,
			ShardsofAncientWinters = {
				Inukaya = 41271,
				Tyrsung = 41272,
				Okolnir = 41273,
				Helheim = 41274,
				FormorgarMines = 41275,
			},
			TheIceIslands = {
				Questline = 41276,
				Mission01 = 41277, -- Befriending the Musher
				Mission02 = 41278, -- Nibelor 1: Breaking the Ice
				Mission03 = 41279, -- Nibelor 2: Ecological Terrorism
				Mission04 = 41280, -- Nibelor 3: Artful Sabotage
				Mission05 = 41281, -- Nibelor 4: Berserk Brewery
				Mission06 = 41282, -- Nibelor 5: Cure the Dogs
				Mission07 = 41283, -- The Secret of Helheim
				Mission08 = 41284, -- The Contact
				Mission09 = 41285, -- Formorgar Mines 1: The Mission
				Mission10 = 41286, -- Formorgar Mines 2: Ghostwhisperer
				Mission11 = 41287, -- Formorgar Mines 3: The Secret
				Mission12 = 41288, -- Formorgar Mines 4: Retaliation
				PaintSeal = 41289,
				SulphurLava = 41290,
				SporesMushroom = 41291,
				FrostbiteHerb = 41292,
				FlowerCactus = 41293,
				FlowerBush = 41294,
				MemoryCrystal = 41295,
				Obelisk01 = 41296,
				Obelisk02 = 41297,
				Obelisk03 = 41298,
				Obelisk04 = 41299,
				yakchalDoor = 41300,
				HuskyKill = 41301,
				HuskyKillStatus = 41302,
				FormorgarMinesDoor = 41303,
				FormorgarGlacierSkeleton = 41304,
				FormorgarGlacierChest = 41305,
				NorsemanOutfit = 41306,
				NoblemanFirstAddon = 41307,
				NoblemanSecondAddon = 41308,
				FormorgarMinesHoistSkeleton = 41309,
				FormorgarMinesHoistChest = 41310,
				PickAmount = 41311,
			},
		},
		U8_1 = { -- update 8.1 - Reserved Storages 41351 - 41650
			NomadsLand = {
				Reward = 41359,
				CasketObtained = 41360,
			},
			KissingAPig = {
				Caramellia = 41361,
				Elvith = 41362,
				Lynda = 41363,
				Zebron = 41364,
				DwarvenGhost = 41365,
				ToothlessTim = 41366,
				PigCompleted = 41367,
				GardenAccepted = 41368,
				GardenDone = 41369,
				GrothmokAccess = 41370,
				ElvithAsked = 41371,
				PoemReady = 41372,
				BeardBurnt = 41373,
				RewardChest = 41374,
				PoemUses = 41375,
			},
			KosheiTheDeathless = {
				RewardDoor = 41351,
				KosheiTheDeathlessLegs = 41352,
				KosheiTheDeathlessGold = 41353,
				KosheiTheDeathlessPlatinum = 41354,
				KosheiAmuletPart1 = 41355,
				KosheiAmuletPart2 = 41356,
				KosheiAmuletPart3 = 41357,
				KosheiAmuletPart4 = 41358,
			},
			RestInHallowedGround = {
				Questline = 41400,
				HolyWater = 41401,
				Graves = {
					Grave1 = 41402,
					Grave2 = 41403,
					Grave3 = 41404,
					Grave4 = 41405,
					Grave5 = 41406,
					Grave6 = 41407,
					Grave7 = 41408,
					Grave8 = 41409,
					Grave9 = 41410,
					Grave10 = 41411,
					Grave11 = 41412,
					Grave12 = 41413,
					Grave13 = 41414,
					Grave14 = 41415,
					Grave15 = 41416,
					Grave16 = 41417,
				},
			},
			SecretService = {
				Quest = 41440,
				TBIMission01 = 41441,
				AVINMission01 = 41442,
				CGBMission01 = 41443,
				TBIMission02 = 41444,
				AVINMission02 = 41445,
				CGBMission02 = 41446,
				TBIMission03 = 41447,
				AVINMission03 = 41448,
				CGBMission03 = 41449,
				TBIMission04 = 41450,
				AVINMission04 = 41451,
				CGBMission04 = 41452,
				TBIMission05 = 41453,
				AVINMission05 = 41454,
				CGBMission05 = 41455,
				TBIMission06 = 41456,
				AVINMission06 = 41457,
				CGBMission06 = 41458,
				Mission07 = 41459,
				RottenTree = 41460,
				AHX17L89 = 41461,
				FamilySignetRing = 41462,
				MagicSpellbook = 41463,
				BuildingPlans = 41464,
				SuspiciousDocuments = 41465,
				Book = 41466,
				RottenHeartOfTree = 41467,
				LotteryTicket = 41468,
				PoemScroll = 41469,
				IntelligenceReports = 41470,
			},
			StrongPotions = {
				Reward = 41471,
			},
			TibiaTales = {
				DefaultStart = 41472,
				UltimateBoozeQuest = 41473,
				AgainstTheSpiderCult = 41474,
				AritosTask = 41475,
				ToAppeaseTheMightyQuest = 41476,
				IntoTheBonePit = 41477,
				TheExterminator = 41478,
				AritosTaskDoor = 41479,
			},
			TheTravellingTrader = {
				Mission01 = 41480,
				Mission02 = 41481,
				Mission03 = 41482,
				Mission04 = 41483,
				Mission05 = 41484,
				Mission06 = 41485,
				Mission07 = 41486,
			},
			ToBlindTheEnemy = {
				Questline = 41487,
				DwarvenShield = 41488,
				MorningStar = 41489,
				BP1 = 41490,
				BP2 = 41491,
			},
			ToOutfoxAFoxQuest = {
				Questline = 41492,
				MiningHelmet = 41493,
			},
			TowerDefenceQuest = {
				Questline = 41494,
				Door = 41495,
			},
			WaterfallQuest = 41496,
			WhatAFoolishQuest = {
				Questline = 41500,
				Mission1 = 41501,
				Mission2 = 41502,
				Mission3 = 41503,
				Mission4 = 41504,
				Mission5 = 41505,
				Mission6 = 41506,
				Mission7 = 41507,
				Mission8 = 41508,
				Mission9 = 41509,
				Mission10 = 41510,
				Mission11 = 41511,
				PieBuying = 41512,
				PieBoxTimer = 41513,
				TriangleTowerDoor = 41514,
				EmperorBeardShave = 41515,
				JesterOutfit = 41516,
				WhoopeeCushion = 41517,
				QueenEloiseCatDoor = 41518,
				CatBasket = 41519,
				ScaredCarina = 41520,
				InflammableSulphur = 41521,
				SpecialLeaves = 41522,
				Cigar = 41523,
				Contract = 41524,
				CookieDelivery = {
					SimonTheBeggar = 41525,
					Markwin = 41526,
					Ariella = 41527,
					Hairycles = 41528,
					Djinn = 41529,
					AvarTar = 41530,
					OrcKing = 41531,
					Lorbas = 41532,
					Wyda = 41533,
					Hjaern = 41534,
				},
				OldWornCloth = 41535,
				LostDisguise = 41536,
				ScaredKazzan = 41537,
				MagicalWatch = 41538,
				BagBookKnife = 41539,
			},
		},
		U8_2 = { -- update 8.2 - Reserved Storages 41651 - 41900
			ElementalSpheres = {
				QuestLine = 41651,
				BossStorage = 41652,
				MachineGemCount = 41653,
				BossRoom = 41654,
				KnightBoss = 41655,
				SorcererBoss = 41656,
				PaladinBoss = 41657,
				DruidBoss = 41658,
				Machine1 = 41659,
				Machine2 = 41660,
				Machine3 = 41661,
				Machine4 = 41662,
				SoilKnight = 41663,
				SoilPaladin = 41664,
				SoilDruid = 41665,
				SoilSorcerer = 41666,
			},
			MachineryOfWar = {
				WarPoints = 41667,
				Rank = 41668,
				BurnPending = 41669,
				BurnTotal = 41734,
				RepairTotal = 41735,
				WarPlansState = 41736,
				WarPlansCooldownUntil = 41737,
			},
			TheBeginningQuest = {
				TutorialHintsStorage = 50085,
				SantiagoNpcGreetStorage = 50086,
				SantiagoQuestLog = 50087,
				ZirellaNpcGreetStorage = 50091,
				ZirellaQuestLog = 50092,
				CarlosNpcTradeStorage = 50096,
				CarlosNpcGreetStorage = 50097,
				CarlosQuestLog = 50098,
			},
			TheDemonOak = {
				Done = 41678,
				Progress = 41679,
				Squares = 41680,
				AxeBlowsBird = 41681,
				AxeBlowsLeft = 41682,
				AxeBlowsRight = 41683,
				AxeBlowsFace = 41684,
			},
			TheHuntForTheSeaSerpent = {
				QuestLine = 41685,
				SuccessSwitch = 41686,
				Bait = 41687,
				Direction = 41688,
				Access = 41689,
				FishForASerpent = 41690,
			},
			TheInquisitionQuest = {
				Questline = 41691,
				Mission01 = 41692,
				Mission02 = 41693,
				Mission03 = 41694,
				Mission04 = 41695,
				Mission05 = 41696,
				Mission06 = 41697,
				Mission07 = 41698,
				RewardDoor = 41699,
				GrofGuard = 41700,
				KulagGuard = 41701,
				MilesGuard = 41702,
				TimGuard = 41703,
				WalterGuard = 41704,
				StorkusVampiredust = 41705,
				EnterTeleport = 41706,
				Reward = 41707,
				RewardRoomText = 41708,
				WitchesGrimoire = 41709,
			},
			TheThievesGuildQuest = {
				Questline = 41710,
				Mission01 = 41711,
				Mission02 = 41712,
				Mission03 = 41713,
				Mission04 = 41714,
				Mission05 = 41715,
				Mission06 = 41716,
				Mission07 = 41717,
				Mission08 = 41718,
				Door = 41719,
				Reward = 41720,
				TheatreScript = 41721,
				RewardOasis = 41722,
				RewardBook = 41723,
				GoldenGoblet = 41724,
				CompromisingLetter = 41725,
				RewardEnd = 41726,
				StealFromThieves = 41727,
			},
			TrollSabotageQuest = {
				Questline = 41728,
				JumpTimer = 41729,
			},
			VampireHunterQuest = {
				Rank = 41730,
				Door = 41731,
				BloodSkull = 41732,
			},
			TheMutatedPumpkin = {
				Skinned = 41733,
			},
		},
		U8_4 = { -- update 8.4 - Reserved Storages 41901 - 42145
			BloodBrothers = {
				QuestLine = 41901,
				Mission01 = 41902,
				-- unused GarlicBread = 41903,
				Mission02 = 41904,
				Cookies = {
					Serafin = 41905,
					Lisander = 41906,
					Ortheus = 41907,
					Maris = 41908,
					Armenius = 41909,
				},
				Mission03 = 41910,
				Mission04 = 41911,
				VengothAccess = 41912,
			},
			InServiceOfYalahar = {
				TheWayToYalahar = 41950,
				Questline = 41951,
				Mission01 = 41952,
				Mission02 = 41953,
				Mission03 = 41954,
				Mission04 = 41955,
				Mission05 = 41956,
				Mission06 = 41957,
				Mission07 = 41958,
				Mission08 = 41959,
				Mission09 = 41960,
				Mission10 = 41961,
				SewerPipe01 = 41962,
				SewerPipe02 = 41963,
				SewerPipe03 = 41964,
				SewerPipe04 = 41965,
				DiseasedDan = 41966,
				DiseasedBill = 41967,
				DiseasedFred = 41968,
				AlchemistFormula = 41969,
				BadSide = 41970,
				GoodSide = 41971,
				MrWestDoor = 41972,
				MrWestStatus = 41973,
				TamerinStatus = 41974,
				MorikSummon = 41975,
				QuaraState = 41976,
				QuaraSplasher = 41977,
				QuaraSharptooth = 41978,
				QuaraInky = 41979,
				MatrixState = 41980,
				SideDecision = 41981,
				MatrixReward = 41982,
				NotesPalimuth = 41983,
				NotesAzerus = 41984,
				DoorToAzerus = 41985,
				DoorToBog = 41986,
				DoorToLastFight = 41987,
				DoorToMatrix = 41988,
				DoorToQuara = 41989,
				DoorToReward = 41990,
				LastFight = 41991,
				WarGolemsMachine1 = 41992,
				WarGolemsMachine2 = 41993,
				SearoutesAroundYalahar = {
					TownsCounter = 41994,
					AbDendriel = 41995,
					Darashia = 41996,
					Venore = 41997,
					Ankrahmun = 41998,
					PortHope = 41999,
					Thais = 42000,
					LibertyBay = 42001,
					Carlin = 42002,
				},
			},
			TheHiddenCityOfBeregar = {
				DefaultStart = 42003,
				WayToBeregar = 42004,
				OreWagon = 42005,
				GoingDown = 42006,
				JusticeForAll = 42007,
				GearWheel = 42008,
				SweetAsChocolateCake = 42009,
				RoyalRescue = 42010,
				TheGoodGuard = 42011,
				PythiusTheRotten = 42012,
				DoorNorthMine = 42013,
				DoorWestMine = 42014,
				DoorSouthMine = 42015,
				BrownMushrooms = 42016,
				TunnellingGuide = 42017,
				CorpseGoldIngot = 42018,
				CorpseSmallTopazes = 42019,
				CorpseRustedArmor = 42020,
				PrisonCellKey = 42021,
				BPTheUndeathStare = 42022,
				FirewalkerBoots = 42023,
			},
			TopOfTheCity = {
				JimmyMission = 41913,
			},
		},
		U8_5 = { -- update 8.5 - Reserved Storages 42146 - 42550
			DarashiaDragon = 42146,
			Braindeath = 42231,
			HotCuisineQuest = {
				QuestStart = 42147,
				CurrentDish = 42148,
				QuestLog = 42149,
				CookbookDoor = 42150,
				LastInteractionDate2 = 42151,
				LastInteractionDate3 = 42152,
				LastInteractionDate4 = 42153,
				LastInteractionDate5 = 42154,
				LastInteractionDate6 = 42155,
				LastInteractionDate7 = 42156,
				LastInteractionDate8 = 42157,
				LastInteractionDate9 = 42158,
				LastInteractionDate10 = 42159,
				LastInteractionDate11 = 42160,
				LastInteractionDate12 = 42161,
				LastInteractionDate13 = 42162,
				LastInteractionDate14 = 42163,
				LastInteractionDate15 = 42164,
			},
			KillingInTheNameOf = {
				LugriNecromancers = 42165,
				BudrikMinos = 42166,
				MissionTiquandasRevenge = 42167,
				MissionDemodras = 42168,
				BossPoints = 42169,
				QuestLogEntry = 42170,
				PawAndFurRank = 42171,
				GreenDjinnTask = 42172,
				BlueDjinnTask = 42173,
				PirateTask = 42174,
				TrollTask = 42175,
				GoblinTask = 42176,
				RotwormTask = 42177,
				CyclopsTask = 42178,
				MonsterKillCount = {
					KillCount = 42179,
					-- Grizzly Adams
					CrocodileCount = 42180,
					BadgerCount = 42181,
					TarantulaCount = 42182,
					CarniphilasCount = 42183,
					StoneGolemCount = 42184,
					MammothCount = 42185,
					GnarlhoundCount = 42186,
					TerramiteCount = 42187,
					ApesCount = 42188,
					ThornbackTortoiseCount = 42189,
					GargoyleCount = 42190,
					IceGolemCount = 42191,
					QuaraScoutsCount = 42192,
					MutatedRatCount = 42193,
					AncientScarabCount = 42194,
					WyvernCount = 42195,
					LancerBeetleCount = 42196,
					WailingWidowCount = 42197,
					KillerCaimanCount = 42198,
					BonebeastCount = 42199,
					CrystalSpiderCount = 42200,
					MutatedTigerCount = 42201,
					UnderwaterQuarasCount = 42202,
					GiantSpiderCount = 42203,
					WerewolveCount = 42204,
					NightmareCount = 42205,
					HellspawnCount = 42206,
					HighClassLizardCount = 42207,
					StamporCount = 42208,
					BrimstoneBugCount = 42209,
					MutatedBatCount = 42210,
					HydraCount = 42211,
					SerpentSpawnCount = 42212,
					MedusaCount = 42213,
					BehemothCount = 42214,
					SeaSerpentsCount = 42215,
					HellhoundCount = 42216,
					GhastlyDragonCount = 42217,
					DrakenCount = 42218,
					DestroyerCount = 42219,
					UndeadDragonCount = 42220,
					DemonCount = 42221,
					-- Others
					GreenDjinnCount = 42222,
					BlueDjinnCount = 42223,
					PirateCount = 42224,
					MinotaurCount = 42225,
					NecromancerCount = 42226,
					TrollCount = 42227,
					GoblinCount = 42228,
					RotwormCount = 42229,
					CyclopsCount = 42230,
				},
				BossKillCount = {
					-- Grizzly Adams
					SnapperCount = 42350,
					HideCount = 42351,
					DeathbineCount = 42352,
					BloodtuskCount = 42353,
					ShardheadCount = 42354,
					EsmeraldaCount = 42355,
					FleshcrawlerCount = 42356,
					RibstrideCount = 42357,
					BloodwebCount = 42358,
					ThulCount = 42359,
					WidowCount = 42360,
					HemmingCount = 42361,
					TormentorCount = 42362,
					FlamebornCount = 42363,
					FazzrahCount = 42364,
					TromphonyteCount = 42365,
					ScuttlerCount = 42366,
					PayneCount = 42367,
					ManyCount = 42368,
					NoxiousCount = 42369,
					GorgoCount = 42370,
					StonecrackerCount = 42371,
					LeviathanCount = 42372,
					KerberosCount = 42373,
					EthershreckCount = 42374,
					PauperizerCount = 42375,
					BretzecutionerCount = 42376,
					ZanakephCount = 42377,
					TiquandasCount = 42378,
					DemodrasCount = 42379,
					-- Others
					NecropharusCount = 42380,
					FoxCount = 42381,
					PiratesCount = 42382,
					MerikhCount = 42383,
					FahimCount = 42384,
				},
				AltKillCount = {
					-- Grizzly Adams
					-- Apes
					KongraCount = 42450,
					MerlkinCount = 42451,
					SibangCount = 42452,
					-- Quara Scouts
					QuaraConstrictorScoutCount = 42453,
					QuaraHydromancerScoutCount = 42454,
					QuaramMntassinScoutCount = 42455,
					QuaraPincherScoutCount = 42456,
					QuaraPredatorScoutCount = 42457,
					-- Underwater Quara
					QuaraConstrictorCount = 42458,
					QuaraHydromancerCount = 42459,
					QuaraMantassinCount = 42460,
					QuaraPincherCount = 42461,
					QuaraPredatorCount = 42462,
					-- Nightmares
					NightmareCount = 42463,
					NightmareScionCount = 42464,
					-- High Class Lizards
					LizardChosenCount = 42465,
					LizardDragonPriestCount = 42466,
					LizardHighGuardCount = 42467,
					LizardLegionnaireCount = 42468,
					LizardZaogunCount = 42469,
					-- Sea Serpents
					SeaSerpentCount = 42470,
					YoungSeaSerpentCount = 42471,
					-- Drakens
					DrakenAbominationCount = 42472,
					DrakenEliteCount = 42473,
					DrakenSpellweaverCount = 42474,
					DrakenWarmasterCount = 42475,
					-- Others
					-- Minotaurs
					MinotaurCount = 42476,
					MinotaurGuardCount = 42477,
					MinotaurMageCount = 42478,
					MinotaurArcherCount = 42479,
					-- Necromancers and Priestesses
					NecromancerCount = 42480,
					PriestessCount = 42481,
					BloodPriestCount = 42482,
					BloodHandCount = 42483,
					ShadowPupilCount = 42484,
					-- Green Djinns or Efreets
					GreenDjinnCount = 42485,
					EfreetCount = 42486,
					-- Blue Djinns or Marids
					BlueDjinnCount = 42487,
					MaridCount = 42488,
					-- Pirates
					PirateMarauderCount = 42489,
					PirateCutthroadCount = 42490,
					PirateBuccaneerCount = 42491,
					PirateCorsairCount = 42492,
					-- Trolls
					TrollCount = 42493,
					TrollChampionCount = 42494,
					-- Goblins
					GoblinCount = 42495,
					GoblinScavengerCount = 42496,
					GoblinAssassinCount = 42497,
					-- Rotworms
					RotwormCount = 42498,
					CarrionWormnCount = 42499,
					-- Cyclops
					CyclopsCount = 42500,
					CyclopsDroneCount = 42501,
					CyclopsSmithCount = 42502,
				},
			},
			LoneMedusa = 42503,
			PilgrimageOfAshes = {
				-- Pilgrimage of Ashes (8.50): 0 = not on pilgrimage,
				-- 1 = on pilgrimage (started at a city guide).
				Questline = 42511,
			},
			ShadowsOfYalahar = {
				-- Hourly driver 2026-11-13 (RECEIPT 73): minted so the
				-- crystalserver Scutty dialogue's availability gate can
				-- evaluate; no other file consumes these yet. Free range
				-- 42512-42550 (42511 is PilgrimageOfAshes.Questline).
				Mission01 = 42516,
				ResearchScutty = 42517,
			},
			TheIsleOfEvil = {
				-- Port-queue 2026-10-30 (Questlog pack structure, OUR numbers).
				-- Mirrors Questlog keys 1:1: Questline<-100000, NoteFlag<-100001,
				-- WrongWorm<-100002, RightWorm<-100003, CorpseChain<-100005,
				-- PunishFee<-100006 (set nowhere in the Questlog files either),
				-- QuestCounter<-100063 (write-only quest-log counter).
				-- Questlog numbers are NEVER imported (100xxx space is foreign).
				Questline = 42504,
				NoteFlag = 42505,
				WrongWorm = 42506,
				RightWorm = 42507,
				CorpseChain = 42508,
				PunishFee = 42509,
				QuestCounter = 42510,
				-- Hourly driver 2026-11-13 (RECEIPT 73): Scutty dialogue
				-- keys (crystalserver/services/scutty.lua gates on all
				-- four; none are set anywhere in the Questlog pack --
				-- the Mission04=1 setter itself is still owed, see the
				-- Scutty transcript task). Minted in the free 42512+ range.
				Mission04 = 42512,
				Mission04MustPay = 42513,
				Mission04WormCount = 42514,
				Door_04 = 42515,
				-- Hourly driver 2026-11-13 (RECEIPT 76): Rapanaio's
				-- mission chain (TibiaWiki The Isle of Evil Quest
				-- transcript, retrieved this run). -1 unstarted; 1-3
				-- missions 1-3 underway; 4 machine briefing pending;
				-- 5 machine fetch underway (Mission04=1 set); 6 crate
				-- delivered, mission 5 briefing pending; 7 map fetch
				-- underway (hand-in owed, mission 6 port). Next free 42519.
				RapanaioMission = 42518,
			},
			TheLightbearer = {},
			TheScatterbrainedSorcerer = {},
			-- TreasureHunt minted run944 under U8_6 free range
			-- (42971-42972); this U8_5 shell held no keys.
		},
		U8_54 = { -- update 8.54 - Reserved Storages 42551 - 42950
			AnUneasyAlliance = {
				Questline = 42551,
				QuestDoor = 42552,
			}, -- 42551 - 42600
			ChildrenOfTheRevolution = {
				Questline = 42601,
				Mission00 = 42602, -- Prove Your Worzz!
				Mission01 = 42603,
				Mission02 = 42604,
				Mission03 = 42605,
				Mission04 = 42606,
				Mission05 = 42607,
				SpyBuilding01 = 42608,
				SpyBuilding02 = 42609,
				SpyBuilding03 = 42610,
				StrangeSymbols = 42611,
				teleportAccess = 42612,
				ChestTomeOfKnowledge1 = 42613,
				FlaskOfExtraGreasyOil = 42614,
				ChestTomeOfKnowledge2 = 42615,
			},
			SeaOfLight = {
				Questline = 42616,
				Mission1 = 42617,
				Mission2 = 42618,
				Mission3 = 42619,
				StudyTimer = 42620,
				LostMinesCrystal = 42621,
			},
			TheNewFrontier = { -- 42701 - 42750
				Questline = 42701,
				FarmineFirstTravel = 42702,
				Mission01 = 42703,
				Mission02 = {
					42704,
					Beaver1 = 42705,
					Beaver2 = 42706,
					Beaver3 = 42707,
				},
				Mission03 = 42708,
				Mission04 = 42709,
				Mission05 = {
					42710,
					KingTibianus = 42711,
					Leeland = 42712,
					Angus = 42713,
					Wyrdin = 42714,
					Telas = 42715,
					Humgolf = 42716,
					LeelandKeyword = 42841,
					AngusKeyword = 42842,
					WyrdinKeyword = 42843,
					TelasKeyword = 42844,
					HumgolfKeyword = 42845,
				},
				Mission06 = 42717,
				Mission07 = {
					42718,
					HiddenNote = 42719,
				},
				Mission08 = 42720,
				Mission09 = {
					42721,
					ArenaDoor = 42722,
					RewardDoor = 42723,
				},
				Mission10 = {
					42724,
					MagicCarpetDoor = 42725,
				},
				Reward = {
					Potions = 42726,
					GoldIngot = 42727,
					PigBank = 42728,
				},
				TomeofKnowledge = 42729,
			-- CANDIDATE-ID serving assignment (census_partial_c 2026-12-14):
			-- Cael 1 tome / 24h era gate (wiki+BR agree); no era storage known.
			TomeofKnowledgeWaitTimer = 42767,
				ZaoPalaceDoors = 42730, -- 10th Tome: Zao Palace
				SnakeHeadTeleport = 42731, -- 7th Tome: Snake Head Teleport
				CorruptionHole = 42732, -- 8th Tome: Corruption Hole
				ChestTomeOfKnowledge1 = 42733,
				ChestTomeOfKnowledge2 = 42734,
			},
			TomesOfKnowledge = {
				OrcCamp = 42751,
				TheNewFrontier = 42752,
				UneasyAlliance = 42753,
				LizardCamp = 42754,
				TopTower = 42755,
				MortalCombat = 42756,
				Hills = 42757,
				ChildrenoftheRevolution = 42758,
				Arena = 42759,
				CobraHead = 42760,
				OrcRaid = 42761,
				ZaoPalace = 42762,
				ChestTomeOfKnowledge1 = 42763,
				ChestTomeOfKnowledge2 = 42764,
				ChestTomeOfKnowledge3 = 42765,
				ChestTomeOfKnowledge4 = 42766,
			},
			UnnaturalSelection = {
				Questline = 42781,
				Mission01 = 42782,
				Mission02 = 42783,
				Mission03 = 42784,
				Mission04 = 42785,
				Mission05 = 42786,
				Mission06 = 42787,
				DanceStatus = 42788,
			}, -- 42781 - 42830
		},
		U8_6 = { -- update 8.6 - Reserved Storages 42951 - 43200
			AFathersBurden = {
				QuestLog = 42951,
				Progress = 42952,
				Status = 42953,
				Sinew = 42954,
				Wood = 42955,
				Cloth = 42956,
				Silk = 42957,
				Crystal = 42958,
				Root = 42959,
				Iron = 42960,
				Scale = 42961,
				-- 2026-11-14 (hourly run 92): RL door key. All 8 sealed doors on
				-- the RL map carry aid 50203 (Angelion quests.xml startstorageid
				-- 50203); doors.lua questDoor opens iff storage[50203] != -1.
				-- Outside the 42951-43200 reservation on purpose: it is the
				-- map's key, not a serving-flow key. Set on Tereban accept.
				DoorKey = 50203,
				Corpse = {
					Scale = 42962,
					Sinew = 42963,
				},
			},
			AnInterestInBotany = {
				Questline = 42964,
				ChestDoor = 42965,
				BotanyAlmanach = 42966,
			},
			TheSpiritWillGetYou = {
				-- Minted run943 in the free U8_6 range (42967-42999
				-- unused, verified): 1 = mission accepted, 2 = done.
				Questline = 42967,
				Chest01 = 42968,
				Chest02 = 42969,
				Chest03 = 42970,
			},
			TreasureHunt = {
				-- Minted run944 (42971-42999 free, verified):
				-- Questline 1 = encrypted text handed to Wyrdin,
				-- 2 = decryption ready (poem chest), 3 = poem taken.
				-- Later missions extend past 3; quests.xml endvalue
				-- stays ahead so Mission 1 alone never reads complete.
				Questline = 42971,
				DecipherReadyAt = 42972, -- os.time() + 3600 on hand-in
				-- Mission 2 minted run946 (same free range):
				DiceCode = 42973, -- 3613 or 5261 once ritual done
				DiceDigits = 42974, -- packed d1d2d3d4, starts 1111
				MapPartTopRight = 42975, -- 1 = remains looted (9181)
				-- Mission 3 minted run947 (same free range):
				-- Questline 4 = Klaus part bought, 5 = map stitched.
				MapPartTopLeft = 42976, -- 1 = bought from Klaus (9182)
				MapPartLowerLeft = 42977, -- 1 = boat part looted (9184)
				MapPartLowerRight = 42978, -- 1 = Mac Noodles part (9183)
				Logbook = 42979, -- 1 = Klaus logbook chest opened
				-- Mission 4 minted run948 (same free range):
				-- Questline 6 = Waverider agreed to sail to Treasure
				-- Hunt Island, 7 = both rewards claimed (complete).
				SnakeSealReadyAt = 42980, -- os.time() + 25 on rum basin
				PollyStep = 42981, -- parrot sequence progress, -1 idle
				SkipStep = 42982, -- parrot sequence progress, -1 idle
				GuardPassed = 42983, -- 1 = Skeleton Guard told 47
				RewardIngots = 42984, -- 1 = 3x gold ingot claimed
				RewardTelescope = 42985, -- 1 = telescope claimed
			},
			WayfarerOutfits = {},
			WrathOfTheEmperor = {
				Questline = 43000,
				Mission01 = 43001,
				Mission02 = 43002,
				Mission03 = 43003,
				Mission04 = 43004,
				Mission05 = 43005,
				Mission06 = 43006,
				Mission07 = 43007,
				Mission08 = 43008,
				Mission09 = 43009,
				Mission10 = 43010,
				Mission11 = 43011,
				Mission12 = 43012,
				Message = 43013, --1068
				GuardcaughtYou = 43014, --1062
				ZumtahStatus = 43015, --1066
				PrisonReleaseStatus = 43017, --1067
				GhostOfAPriest01 = 43018, --1070
				GhostOfAPriest02 = 43019, --1071
				GhostOfAPriest03 = 43020, --1072
				InterdimensionalPotion = 43021, --1084
				BossStatus = 43022, --1090
				-- unused platinumReward = 43023,
				-- unused backpackReward = 43024,
				-- unused MainReward = 43025,
				TeleportAccess = {
					Rebel = 43026,
					Zlak = 43027,
					Zizzle = 43028,
					SleepingDragon = 43029,
					InnerSanctum = 43030,
					AwarnessEmperor = 43031,
					Wote10 = 43032,
					BossRoom = 43033,
				},
				Chest100PlatinumCoins = 43034,
				ChestBag = 43035,
				ChestItems = 43036,
				Light01 = 43037,
				Light02 = 43038,
				Light03 = 43039,
				Light04 = 43040,
				Bosses = {
					Fury = 43041,
					Wrath = 43042,
					Scorn = 43043,
					Spite = 43044,
				},
			},
		},
		U8_61 = { -- update 8.61 - Reserved Storages 43201 - 43230
			RiseOfDevovorga = {},
		},
		U8_7 = { -- update 8.7 - Reserved Storages 43231 - 43350
			APieceOfCake = {},
			APiratesDeathToMe = {},
			AnnualAutumnVintage = {},
			Bewitched = {},
			DemonsLullaby = {},
			JackFutureQuest = {
				QuestLine = 43300,
				Furniture01 = 43301,
				Furniture02 = 43302,
				Furniture03 = 43303,
				Furniture04 = 43304,
				Furniture05 = 43305,
				Mother = 43306,
				Sister = 43307,
				Statue = 43308,
				LastMissionState = 43309,
			},
			LastCreepStanding = {},
			ResearchAndDevelopment = {},
			RottinWoodAndTheMarriedMen = {
				Questline = 43310,
				RottinStart = 43311,
				Trap = 43312,
				Corpse = 43313,
				Time = 43314,
				Mission03 = 43315,
				FirstTime = 43316,
			},
			SpiritHunters = {
				Mission01 = 43317,
				TombUse = 43318,
				CharmUse = 43319,
				NightstalkerUse = 43320,
				SouleaterUse = 43321,
				GhostUse = 43322,
			},
			TheColoursOfMagic = {},
		},
		U9_1 = { --update 9.1 - Reserved Storages 43351 - 43550
			AwashWorldChange = {},
			DemonWarsWorldChange = {},
			ElementalistOutfits = {
				Questline = 43351,
				Outfit = 43352,
				Addon1 = 43353,
				Addon2 = 43354,
			},
			HorseStationWorldChange = {
				Timer = 43355,
			},
			LooseEnds = {},
			OverhuntingWorldChange = {},
			SteamshipWorldChange = {},
			SwampFeverWorldChange = {},
			TheMagesTowerWorldChange = {},
			TheMummysCurseWorldChange = {},
			TheRookieGuard = {
				Questline = 43356,
				Mission01 = 43357,
				Mission02 = 43358,
				Mission03 = 43359,
				Mission04 = 43360,
				Mission05 = 43361,
				Mission06 = 43362,
				Mission07 = 43363,
				Mission08 = 43364,
				Mission09 = 43365,
				Mission10 = 43366,
				Mission11 = 43367,
				Mission12 = 43368,
				StonePileTimer = 43369,
				Catapults = 43370,
				RatKills = 43371,
				PoacherCorpse = 43372,
				LibraryChest = 43373,
				TrollChests = 43374,
				TunnelPillars = 43375,
				Sarcophagus = 43376,
				AcademyChest = 43377,
				KraknaknorkChests = 43378,
				TutorialDelay = 43379,
				LibraryDoor = 43380,
				UnholyCryptDoor = 43381,
				AcademyDoor = 43382,
				AcademyChestTimer = 43383,
				WarWolfDenChest = 43384,
				UnholyCryptChests = 43385,
				OrcFortressChests = 43386,
				Level8Warning = 43387,
				-- Mission 1 death flow (Asralius port): 52360-52395 is the
				-- documented "Reserved storage (TheRookieGuard)" range.
				Mission01DeathExp = 52360, -- saved pre-loss experience; -1 = none/consumed
				Mission01Chest = 52361, -- RESERVED ONLY (blue chest HELD); nothing sets it yet
			},
			TheirMastersVoiceWorldChange = {
				CurrentServantWave = 43388,
				ServantsKilled = 43389,
				SlimeGobblerTimeout = 43390,
				SlimeGobblerReceived = 43391,
			},
			ThornfireWorldChange = {},
			TwistedWatersWorldChange = {},
		},
		U9_4 = { -- update 9.4 - Reserved Storages 43551 - 43750
			BankRobberyMiniWorldChange = {},
			BoredMiniWorldChange = {},
			DeeplingsWorldChange = {},
			DownTheDrainMiniWorldChange = {},
			FireFromTheEarthMiniWorldChange = {},
			HiveBornWorldChange = {},
			InsectoidOutfits = {},
			KingsdayMiniWorldChange = {},
			LiquidBlackQuest = {
				Questline = 50010,
				Visitor = 50011,
			},
			LumberjackMiniWorldChange = {},
			NomadsMiniWorldChange = {},
			NoodlesIsGoneMiniWorldChange = {},
			OrientalTraderMiniWorldChange = {},
			RiverRunsDeepMiniWorldChange = {},
			StampedeMiniWorldChange = {},
			ThawingMiniWorldChange = {},
			WarAgainstTheHive = {},
		},
		U9_5 = { -- update 9.5 - Reserved Storages 43751 - 43850
			SpringIntoLife = {},
		},
		U9_60 = { -- update 9.60 - Reserved Storages 43851 - 44000
			BigfootsBurden = {
				QuestLine = 43851,
				Test = 43852,
				Shooting = 43853,
				QuestLineComplete = 43854,
				MelodyTone1 = 43855,
				MelodyTone2 = 43856,
				MelodyTone3 = 43857,
				MelodyTone4 = 43858,
				MelodyTone5 = 43859,
				MelodyTone6 = 43860,
				MelodyTone7 = 43861,
				MelodyStatus = 43862,
				Rank = 43863,
				MissionCrystalKeeper = 43864,
				CrystalKeeperTimout = 43865,
				RepairedCrystalCount = 43866,
				MissionRaidersOfTheLostSpark = 43867,
				ExtractedCount = 43868,
				RaidersOfTheLostSparkTimeout = 43869,
				MissionExterminators = 43870,
				ExterminatedCount = 43871,
				ExterminatorsTimeout = 43872,
				MissionMushroomDigger = 43873,
				MushroomCount = 43874,
				MushroomDiggerTimeout = 43875,
				MissionMatchmaker = 43876,
				MatchmakerStatus = 43877,
				MatchmakerIdNeeded = 43878,
				MatchmakerTimeout = 43879,
				MissionTinkersBell = 43880,
				GolemCount = 43881,
				TinkerBellTimeout = 43882,
				MissionSporeGathering = 43883,
				SporeCount = 43884,
				SporeGatheringTimeout = 43885,
				MissionGrindstoneHunt = 43886,
				GrindstoneStatus = 43887,
				GrindstoneTimeout = 43888,
				WarzoneStatus = 43889,
				Warzone1Access = 43890,
				Warzone2Access = 43891,
				Warzone3Access = 43892,
				Warzone1Reward = 43893,
				Warzone2Reward = 43894,
				Warzone3Reward = 43895,
				BossKills = 43896,
				DoorGoldenFruits = 43897,
				GnomedixMsg = 43898,
				Warzones = 43899,
				Weeper = 43900,
				Versperoth = {
					Battle = 43901,
					Health = 43902,
				},
				Mouthpiece = 43903,
			},
			DevovorgasEssenceMiniWorldChange = {},
			SpiderNestMiniWorldChange = {},
			WarpathMiniWorldChange = {},
		},
		U9_80 = { -- update 9.80 - Reserved Storages 44001 - 44100
			AdventurersGuild = {
				Stone = 52130,
				MagicDoor = 52131,
				CharosTrav = 52132,
				FreeStone = {
					Alia = 52133,
					Amanda = 52134,
					Brewster = 52135,
					Isimov = 52136,
					Kasmir = 52137,
					Kjesse = 52138,
					Lorietta = 52139,
					Maealil = 52140,
					Quentin = 52141,
					RockWithASoftSpot = 52142,
					Tyrias = 52143,
					Yberius = 52144,
					Rahkem = 52145,
				},
				QuestLine = 52148,
			},
			ChildOfDestiny = {},
			GoblinMerchant = {},
			VenoreDailyTasks = {},
		},
		U10_10 = { -- update 10.10 - Reserved Storages 44101 - 44300
			FuryGatesMiniWorldChange = {},
			HuntingForTokens = {},
			OpticordingSphere = {},
			SmallSapphire = {},
			TheGravediggerOfDrefia = {
				QuestStart = 44200,
				Mission01 = 44201,
				Mission02 = 44203,
				Mission03 = 44204,
				Mission04 = 44205,
				Mission05 = 44206,
				Mission06 = 44207,
				Mission07 = 44208,
				Mission08 = 44209,
				Mission09 = 44210,
				Mission10 = 44211,
				Mission11 = 44212,
				Mission12 = 44213,
				Mission13 = 44214,
				Mission14 = 44215,
				Mission15 = 44216,
				Mission16 = 44217,
				Mission17 = 44218,
				Mission18 = 44219,
				Mission19 = 44220,
				Mission20 = 44221,
				Mission21 = 44222,
				Mission22 = 44223,
				Mission23 = 44224,
				Mission24 = 44225,
				Mission25 = 44226,
				Mission26 = 44227,
				Mission27 = 44228,
				Mission28 = 44229,
				Mission29 = 44230,
				Mission30 = 44231,
				Mission31 = 44232,
				Mission32 = 44233,
				Mission32a = 44234,
				Mission32b = 44235,
				Mission33 = 44236,
				Mission34 = 44237,
				Mission35 = 44238,
				Mission36 = 44239,
				Mission36a = 44240,
				Mission37 = 44241,
				Mission38 = 44242,
				Mission38a = 44243,
				Mission38b = 44244,
				Mission38c = 44245,
				Mission39 = 44246,
				Mission40 = 44247,
				Mission41 = 44248,
				Mission42 = 44249,
				Mission43 = 44250,
				Mission44 = 44251,
				Mission45 = 44252,
				Mission46 = 44253,
				Mission47 = 44254,
				Mission48 = 44255,
				Mission49 = 44256,
				Mission50 = 44257,
				Mission51 = 44258,
				Mission52 = 44259,
				Mission53 = 44260,
				Mission54 = 44261,
				Mission55 = 44262,
				Mission56 = 44263,
				Mission57 = 44264,
				Mission58 = 44265,
				Mission59 = 44266,
				Mission60 = 44267,
				Mission61 = 44268,
				Mission62 = 44269,
				Mission63 = 44270,
				Mission64 = 44271,
				Mission65 = 44272,
				Mission66 = 44273,
				Mission67 = 44274,
				Mission68 = 44275,
				Mission69 = 44276,
				Mission70 = 44277,
				Mission71 = 44278,
				Mission72 = 44279,
				Mission73 = 44280,
				Mission74 = 44281,
				Mission75 = 44282,
				Mission76 = 44283,
				Bookcase = 44285,
				SmallDragonTears1 = 44286,
				SmallDragonTears2 = 44287,
				SmallDragonTears3 = 44288,
			},
			TheRepenters = {},
		},
		U10_20 = { -- update 10.20 - Reserved Storages 44301 - 44400
			SpikeTaskQuest = {
				QuestLine = 44301,
				Gnomilly = 44302,
				Gnombold = {
					Points = 44303,
					Nests = 44304,
					Fertilise = 44305,
					Kill = 44306,
					Charges = 44307,
				},
				Gnomargery = {
					Points = 44308,
					Deliver = 44309,
					Undercover = 44310,
					Temperature = 44311,
					Kill = 44312,
				},
				Spike_Fame_Points = 44313,
				Spike_Upper_Pacifier_Main = 44314,
				Spike_Upper_Pacifier_Daily = 44315,
				Spike_Upper_Mound_Main = 44316,
				Spike_Upper_Mound_Daily = 44317,
				Spike_Upper_Track_Main = 44318,
				Spike_Upper_Track_Daily = 44319,
				Spike_Upper_Kill_Main = 44320,
				Spike_Upper_Kill_Daily = 44321,
				Spike_Middle_Charge_Main = 44322,
				Spike_Middle_Charge_Daily = 44323,
				Spike_Middle_Mushroom_Main = 44324,
				Spike_Middle_Mushroom_Daily = 44325,
				Spike_Middle_Nest_Main = 44326,
				Spike_Middle_Nest_Daily = 44327,
				Spike_Middle_Kill_Main = 44328,
				Spike_Middle_Kill_Daily = 44329,
				Spike_Lower_Parcel_Main = 44330,
				Spike_Lower_Parcel_Daily = 44331,
				Spike_Lower_Undercover_Main = 44332,
				Spike_Lower_Undercover_Daily = 44333,
				Spike_Lower_Lava_Main = 44334,
				Spike_Lower_Lava_Daily = 44335,
				Spike_Lower_Kill_Main = 44336,
				Spike_Lower_Kill_Daily = 44337,
			},
			SpiritGroundsMiniWorldChange = {},
		},
		U10_30 = { -- update 10.30 - Reserved Storages 44401 - 44500
			DreamWardenOutfits = {},
			RoshamuulQuest = {
				Roshamuul_Mortar_Thrown = 44401,
				Roshamuul_Killed_Frazzlemaws = 44402,
				Roshamuul_Killed_Silencers = 44403,
				Roshamuul_Gold_Record = 44404,
			},
		},
		U10_37 = { -- update 10.37 - Reserved Storages 44501 - 44550
			TinderBoxQuestChyllfroest = {
				Reward = 44501,
				Obedience = 44502,
			},
			ChyllfroestMiniWorldChange = {},
		},
		U10_50 = { -- update 10.50 - Reserved Storages 44551 - 44750
			DarkTrails = {
				Mission01 = 44551,
				Mission02 = 44552,
				Mission03 = 44553,
				Mission04 = 44554,
				Mission05 = 44555,
				Mission06 = 44556,
				Mission07 = 44557,
				Mission08 = 44558,
				Mission09 = 44559,
				Mission10 = 44560,
				Mission11 = 44561,
				Mission12 = 44562,
				Mission13 = 44563,
				Mission14 = 44564,
				Mission15 = 44565,
				Mission16 = 44567,
				Mission17 = 44568,
				Mission18 = 44569,
				Outfit = 44570,
				DoorQuandon = 44571,
				DoorHideout = 44572,
				RewardSmallNotebook = 44573,
				Reward05GlothAndBelongings = 44574,
				Reward10GlothAndBelongings = 44575,
				OramondTaskProbing = 44576,
			},
			GloothEngineerOutfits = {
				Addon1 = 44577,
				Addon2 = 44578,
			},
			OramondQuest = {
				QuestLine = 44579,
				VotingPoints = 44580,
				ToTakeRoots = {
					Mission = 44581,
					Count = 44582,
					Door = 44583,
				},
				Probing = {
					Mission = 44584,
					MonoDetector = 44585,
				},
				TheAncientSewers = {
					Mission = 44586,
					Door = 44587,
				},
				ThePowderOfTheStars = {
					Mission = 44588,
				},
			},
			Rathleton = {},
		},
		U10_55 = { -- update 10.55 - Reserved Storages 44751 - 44800
			Dawnport = {
				VocationReward = 44751,
				Questline = 44752,
				GoMain = 44753,
				TheLostAmulet = 44754,
				TheStolenLogBook = 44755,
				TheRareHerb = 44756,
				TheDormKey = 44757,
				StrangeAmulet = 44758,
				TornLogBook = 44759,
				HerbFlower = 44760,
				MorriskTroll = 44761,
				MorrisTrollCount = 44762,
				MorrisGoblin = 44763,
				MorrisGoblinCount = 44764,
				MorrisMinos = 44765,
				MorrisMinosCount = 44766,
			},
			SanctuaryOfTheLizardGod = {
				LegionHelmet = 44767,
				LizardGodTeleport = 44768,
			},
		},
		U10_70 = { -- update 10.70 - Reserved Storages 44801 - 44950
			HeroOfRathleton = {},
			LionsRock = {
				Questline = 44801,
				OuterSanctum = {
					Skeleton = 44802,
					LionsStrength = 44803,
					LionsBeauty = 44804,
					LionsTears = 44805,
				},
				InnerSanctum = {
					SnakeSign = 44806,
					LizardSign = 44807,
					ScorpionSign = 44808,
					HyenaSign = 44809,
					Message = 44810,
				},
				Time = 44811,
				LionsRockFields = 44812,
			},
			TheCursedCrystal = {
				Questline = 44813,
				Oneeyedjoe = 44814,
				MedusaOil = 44815,
				Time = 44816,
				SheetOfPaper = 44817,
				SmallCrystalBell = 44818,
			},
			TheFireFeatheredSerpentWorldChange = {},
			TwentyMilesBeneathTheSea = {},
		},
		U10_80 = { -- update 10.80 - Reserved Storages 44951 - 45200
			AsuraPalace = {},
			Cartography101 = {},
			ChakoyaIcebergMiniWorldChange = {},
			GrimvaleMineWorldChange = {},
			GrimvaleQuest = {
				AncientFeudDoors = 45150,
				AncientFeudShortcut = 45151,
				SilverVein = 45152,
				WereHelmetEnchant = 45153,
			},
			HiveOutpostMiniWorldChange = {},
			JungleCampMiniWorldChange = {},
			NightmareIslesMiniWorldChange = {},
			PoacherCavesMiniWorldChange = {},
			TheGreatDragonHunt = {
				WarriorSkeleton = 45180,
				DragonCounter = 45181,
				Achievement = 45182,
			},
			TheLostBrotherQuest = 45183,
			TheTaintedSouls = {},
		},
		U10_90 = { -- update 10.90 - Reserved Storages 45201 - 45350
			FerumbrasAscension = {
				RiftRunner = 45201, -- Scroll
				Tarbaz = 45202,
				Razzagorn = 45203,
				Ragiaz = 45204,
				Zamulosh = 45205,
				Shulgrax = 45206,
				Mazoran = 45207,
				Plagirath = 45208,
				Access = 45209,
				TheShatterer = 45210,
				ZamuloshTeleports = 45211,
				BasinCounter = 45212,
				TheLordOfTheLiceAccess = 45213,
				FirstDoor = 45214,
				MonsterDoor = 45215,
				TarbazDoor = 45216,
				HabitatsAccess = 45217,
				HabitatsTimer = 45218,
				TarbazNotes = 45219,
				ColorLever = 45220,
				BoneFluteWall = 45221,
				BoneFlute = 45222,
				Ring = 45223,
				Statue = 45224,
				Fount = 45225,
				Vampire = 45226,
				Flower = 45227,
				Ring2 = 45228,
				Bone = 45229,
				Reward = 45230,
				TheShattererLever = 45231,
				TheShattererTimer = 45232,
				TheLordOfTheLiceTimer = 45233,
				TarbazTimer = 45234,
				RagiazTimer = 45235,
				PlagirathTimer = 45236,
				RazzagornTimer = 45237,
				ZamuloshTimer = 45238,
				MazoranTimer = 45239,
				ShulgraxTimer = 45240,
				FerumbrasMortalShellTimer = 45241,
				ZamuloshSummon = 45242,
				FerumbrasEssence = 45243,
				DesperateSoul = 45244,
				FlowerPuzzleTimer = 45245,
				Crystals = {
					Crystal1 = 45246,
					Crystal2 = 45247,
					Crystal3 = 45248,
					Crystal4 = 45249,
					Crystal5 = 45250,
					Crystal6 = 45251,
					Crystal7 = 45252,
					Crystal8 = 45253,
					AllCrystals = 45254,
				},
				Habitats = {
					Roshamuul = 45255,
					Grass = 45256,
					Mushroom = 45257,
					Desert = 45258,
					Venom = 45259,
					Ice = 45260,
					Corrupted = 45261,
					Dimension = 45262,
					AllHabitats = 45263,
				},
				Elements = {
					First = 45264,
					Second = 45265,
					Third = 45266,
					Four = 45267,
					Active = 45268,
					Done = 45269,
				},
				TheRiteOfEternalNight = 45270,
				StoneCoffinsBones = 45271,
				VampireTeeth = 45272,
			},
			Krailos = {},
		},
		U10_94 = { -- update 10.94 - Reserved Storages 45351 - 45450
			HeartOfDestruction = {},
		},
		U11_02 = { -- update 11.02 - Reserved Storages 45451 - 45650
			FestiveOutfits = {
				Addon1 = 45451,
				Addon2 = 45452,
			},
			TheFirstDragon = {
				Questline = 45453,
				DragonCounter = 45454,
				ChestCounter = 45455,
				SecretsCounter = 45456,
				GelidrazahAccess = 45457,
				DesertTile = 45458,
				StoneSculptureTile = 45459,
				SuntowerTile = 45460,
				Horn = 45461,
				Scale = 45462,
				Bones = 45463,
				Tooth = 45464,
				AccessCave = 45465,
				SomewhatBeatable = 45466,
				FirstDragonTimer = 45467,
				RewardFeather = 45468,
				RewardMask = 45469,
				RewardBackpack = 45470,
				Feathers = 45471,
			},
			ForgottenKnowledge = {
				AccessDeath = 45472,
				AccessViolet = 45473,
				AccessEarth = 45474,
				AccessFire = 45475,
				AccessIce = 45476,
				AccessGolden = 45477,
				AccessLast = 45478,
				OldDesk = 45479,
				GirlPicture = 45480,
				SilverKey = 45481,
				Phial = 45482,
				BirdCounter = 45483,
				PlantCounter = 45484,
				GoldenServantCounter = 45485,
				DiamondServantCounter = 45486,
				AccessPortals = 45487,
				AccessMachine = 45488,
				LadyTenebrisKilled = 45489,
				LloydKilled = 45490,
				ThornKnightKilled = 45491,
				DragonkingKilled = 45492,
				HorrorKilled = 45493,
				TimeGuardianKilled = 45494,
				LastLoreKilled = 45495,
				BirdCage = 45496,
				AccessLavaTeleport = 45497,
				Ivalisse = 45498,
				Chalice = 45499,
				Tomes = 45500,
				BabyDragon = 45501,
				SpiderWeb = 45502,
				LloydEvent = 45503,
				ActiveTree = 45504,
				MechanismGolden = 45505,
				MechanismDiamond = 45506,
				GoldenServant = 45507,
				DiamondServant = 45508,
				AstralPowerCounter = 45509,
				AstralGlyph = 45510,
			},
		},
		U11_40 = { -- update 11.40 - Reserved Storages 45651 - 45850
			CultsOfTibia = { -- 45651 - 45750
				Questline = 45651,
				Minotaurs = {
					BossAccessDoor = 45652,
					JamesfrancisTask = 45653,
					Mission = 45654,
					BossTimer = 45655,
					AccessDoor = 45656,
				},
				MotA = {
					Mission = 45657,
					Stone1 = 45658,
					Stone2 = 45659,
					Stone3 = 45660,
					Answer = 45661,
					QuestionId = 45662,
					AccessDoorInvestigation = 45663,
					AccessDoorGareth = 45664,
					AccessDoorDenominator = 45665,
				},
				Barkless = {
					Mission = 45666,
					Sulphur = 45667,
					Tar = 45668,
					Ice = 45669,
					Death = 45670,
					Objects = 45671,
					Temp = 45672,
					BossTimer = 45673,
					TrialAccessDoor = 45674,
					TarAccessDoor = 45675,
					AccessDoor = 45676,
					BossAccessDoor = 45677,
					SulphurAccessDoor = 45678,
				},
				Orcs = {
					Mission = 45679,
					LookType = 45680,
					BossTimer = 45681,
				},
				Life = {
					Mission = 45682,
					BossTimer = 45683,
					AccessDoor = 45684,
				},
				Humans = {
					Mission = 45685,
					Vaporized = 45686,
					Decaying = 45687,
					BossTimer = 45688,
					WallDecaying = 45689,
				},
				Misguided = {
					Mission = 45690,
					Monsters = 45691,
					Exorcisms = 45692,
					Time = 45693,
					BossTimer = 45694,
					AccessDoor = 45695,
				},
				FinalBoss = {
					Mission = 45696,
					BossTimer = 45697,
					AccessDoor = 45698,
				},
			},
			ThreatenedDreams = { -- 45751 - 45850
				QuestLine = 45751,
				Mission01 = {
					45752, -- Troubled Animals
					PoacherChest = 45753,
					PoacherNotes = 45754,
					FeathersCount = 45755,
					Feathers1 = 45756,
					Feathers2 = 45757,
					Feathers3 = 45758,
					Feathers4 = 45759,
					Feathers5 = 45760,
				},
				Mission02 = {
					45761, -- Nightmare Intruders
					FrazzlemawsCount = 45762,
					EnfeebledCount = 45763,
					KroazurAccess = 45764,
					KroazurTimer = 45765,
					KroazurKill = 45766,
					DarkMoonMirror = 45767,
					FairiesCounter = 45768,
					Fairy01 = 45769,
					Fairy02 = 45770,
					Fairy03 = 45771,
					Fairy04 = 45772,
					Fairy05 = 45773,
					ChargedMoonMirror = 45774,
					MoonMirrorPos01 = 45775,
					MoonMirrorPos02 = 45776,
					MoonMirrorPos03 = 45777,
					MoonMirrorPos04 = 45778,
					MoonMirrorPos05 = 45779,
					ChargedSunCatcher = 45780,
					SunCatcherPos01 = 45781,
					SunCatcherPos02 = 45782,
					SunCatcherPos03 = 45783,
					SunCatcherPos04 = 45784,
					SunCatcherPos05 = 45785,
					ChargedStarlightVial = 45786,
					StarlightPos01 = 45787,
					StarlightPos02 = 45788,
					StarlightPos03 = 45789,
					StarlightPos04 = 45790,
					StarlightPos05 = 45791,
				},
				Mission03 = {
					45792, -- An Unlikely Couple
					UnlikelyCouple = 45793,
					PanpipesTimer = 45794,
					RavenHerbTimer = 45795,
					DarkSunCatcher = 45796,
					EmptyStarlightVial = 45797,
				},
				Mission04 = {
					45798,
				},
				Mission05 = 45799,
			},
		},
		U11_50 = { -- update 11.50 - Reserved Storages 45851 - 46000
			DangerousDepths = {
				Questline = 45851,
				Dwarves = {
					Points = 45852,
					Home = 45853,
					Subterranean = 45854,
					LostExiles = 45855,
					Prisoners = 45856,
					Organisms = 45857,
					TimeTaskHome = 45858,
					TimeTaskSubterranean = 45859,
				},
				Scouts = {
					Points = 45860,
					Diremaw = 45861,
					Growth = 45862,
					DiremawsCount = 45863,
					GnomishChest = 45864,
					BarrelCount = 45865,
					FirstBarrel = 45866,
					SecondBarrel = 45867,
					ThirdBarrel = 45868,
					FourthBarrel = 45869,
					FifthBarrel = 45870,
					TimeTaskDiremaws = 45871,
					TimeTaskGrowth = 45872,
					Barrel = 45873,
					BarrelTimer = 45874,
				},
				Gnomes = {
					Points = 45875,
					Ordnance = 45876,
					Measurements = 45877,
					Charting = 45878,
					GnomeChartChest = 45879,
					GnomeChartPaper = 45880,
					GnomesCount = 45881,
					CrawlersCount = 45882,
					LocationA = 45883,
					LocationB = 45884,
					LocationC = 45885,
					LocationD = 45886,
					LocationE = 45887,
					LocationCount = 45888,
					OldGate = 45889,
					TheGaze = 45890,
					LostRuin = 45891,
					Outpost = 45892,
					Bastion = 45893,
					BrokenTower = 45894,
					ChartingCount = 45895,
					TimeTaskOrdnance = 45896,
					TimeTaskMeasurements = 45897,
					TimeTaskCharting = 45898,
				},
				Access = {
					LavaPumpWarzoneVI = 45899,
					TimerWarzoneVI = 45900,
					LavaPumpWarzoneV = 45901,
					TimerWarzoneV = 45902,
					LavaPumpWarzoneIV = 45903,
					TimerWarzoneIV = 45904,
				},
				Crystals = {
					WarzoneVI = {
						BigCrystal1 = 45905,
						BigCrystal2 = 45906,
						MediumCrystal1 = 45907,
						MediumCrystal2 = 45908,
						SmallCrystal1 = 45909,
						SmallCrystal2 = 45910,
					},
					WarzoneV = {
						BigCrystal1 = 45911,
						BigCrystal2 = 45912,
						MediumCrystal1 = 45913,
						MediumCrystal2 = 45914,
						SmallCrystal1 = 45915,
						SmallCrystal2 = 45916,
					},
					WarzoneIV = {
						BigCrystal1 = 45917,
						BigCrystal2 = 45918,
						MediumCrystal1 = 45919,
						MediumCrystal2 = 45920,
						SmallCrystal1 = 45921,
						SmallCrystal2 = 45922,
					},
				},
				Bosses = {
					TheCountOfTheCore = 45923,
					TheDukeOfTheDepths = 45924,
					TheBaronFromBelow = 45925,
					TheCountOfTheCoreAchiev = 45926,
					TheDukeOfTheDepthsAchiev = 45927,
					TheBaronFromBelowAchiev = 45928,
					LastAchievement = 45929,
				},
				Geodes = {
					WarzoneVI = 45930,
					WarzoneV = 45931,
					WarzoneIV = 45932,
				},
			},
			HiddenThreats = {
				QuestLine = 45971,
				RatterDoor = 45972,
				ServantDoor = 45973,
				CorymWorksDoor01 = 45974,
				CorymWorksDoor02 = 45975,
				CorymWorksDoor03 = 45976,
				Rewards = {
					metalFile = 45977,
					keyFragment01 = 45978,
					keyFragment02 = 45979,
				},
				CorymRescued01 = 45980,
				CorymRescued02 = 45981,
				CorymRescued03 = 45982,
				CorymRescued04 = 45983,
				CorymRescued05 = 45984,
				CorymRescued06 = 45985,
				CorymRescued07 = 45986,
				CorymRescued08 = 45987,
				CorymRescueMission = 45988,
			},
		},
		U11_80 = { -- update 11.80 - Reserved Storages 46001 - 46300
			TheSecretLibrary = {
				Questlog = 46001,
				Asuras = {
					Questline = 46002,
					FlammingOrchid = 46003,
					SkeletonNotes = 46004,
					StrandHair = 46005,
					LotusKey = 46006,
					EyeKey = 46007,
					ScribbledNotes = 46008,
					EbonyPiece = 46009,
					PeacockBallad = 46010,
					BlackSkull = 46011,
					SilverChimes = 46012,
					DiamondTimer = 46013,
					BlazingTimer = 46014,
					DarkTimer = 46015,
					Fragrance = 46016,
				},
				FalconBastion = {
					Questline = 46017,
					KillingBosses = 46018,
					OberonTimer = 46019,
					OberonHeal = 46020,
					LastBossMsgInterval = 46021,
					OberonSay = 46022,
					ChestsTimer = {
						Coast = 46023,
						Island = 46024,
						ThroneHall = 46025,
						Shortcut = 46026,
						LowerBastion = 46027,
						UndergroundBastion = 46028,
						Key0909 = 46029,
					},
					FalconBastionAccess = 46030,
				},
				Darashia = {
					Questline = 46031,
					PuzzleSqm = 46032,
					FirstChest = 46033,
					SecondChest = 46034,
					ThirdChest = 46035,
					FourthChest = 46036,
					RedColor = 46037,
					GreenColor = 46038,
					BlueColor = 46039,
					ColorPuzzle = 46040,
					EatenFood = 46041,
					FirstTotem = 46042,
					SecondTotem = 46043,
					ThirdTotem = 46044,
					FourthTotem = 46045,
					FifthChest = 46046,
					ScorpionTimer = 46047,
				},
				LiquidDeath = {
					Questline = 46048,
					Statue1 = 46049,
					Statue2 = 46050,
					Statue3 = 46051,
					Statue4 = 46052,
					Statue5 = 46053,
					Statue6 = 46054,
					Statue7 = 46055,
					Statue8 = 46056,
					Statue9 = 46057,
					StatueCount = 46058,
					BrokulTimer = 46059,
					BrokulTimerGlobal = 46060,
				},
				MoTA = {
					Questline = 46061,
					LeverPermission = 46062,
					SampleBlood = 46063,
					BonyRod = 46064,
					BrokenCompass = 46065,
					Crystal1 = 46066,
					Crystal2 = 46067,
					Crystal3 = 46068,
					Crystal4 = 46069,
					Crystal5 = 46070,
					Crystal6 = 46071,
					Crystal7 = 46072,
					Crystal8 = 46073,
					YellowGem = 46074,
					GreenGem = 46075,
					RedGem = 46076,
					FinalBasin = 46077,
					SkullSample = 46078,
					TakenRod = 46079,
					TrialTimer = 46080,
					MuseumTimer = 46081,
				},
				SmallIslands = {
					Questline = 46082,
					Parchment = 46083,
					Sapphire = 46084,
					Shovel = 46085,
					Fishing = 46086,
					RaxiasTimer = 46087,
					BoatStages = 46088,
					Hawser = 46089,
					Turtle = 46090,
				},
				LibraryPermission = 46091,
				Library = {
					Questline = 46092,
					MazzinorTimer = 46093,
					LokathmorTimer = 46094,
					GhuloshTimer = 46095,
					GorzindelTimer = 46096,
					Ghulosh = 46097,
				},
			},
			BattleMageOutfits = {
				Addon1 = 46098,
				Addon2 = 46099,
			},
			DiscovererOutfits = {},
			MeasuringTibia = {},
		},
		U12_00 = { -- update 12.00 - Reserved Storages 46301 - 46600
			TheDreamCourts = {
				Main = {
					Questline = 46301,
					CourtChest = 46302,
					TheSummerCourt = 46303,
					TheWinterCourt = 46304,
				},
				WardStones = {
					Questline = 46305,
					Count = 46306,
					OkolnirStone = 46307,
					FoldaStone = 46308,
					CalassaStone = 46309,
					FeyristStone = 46310,
					MerianaStone = 46311,
					CormayaStone = 46312,
					PortHopeStone = 46313,
					CatedralStone = 46314,
				},
				UnsafeRelease = {
					Questline = 46315,
					GotAxe = 46316,
					HasBait = 46317,
				},
				HauntedHouse = {
					Questline = 46318,
					SkeletonContainer = 46319,
					Cellar = 46320,
					Temple = 46321,
					Tomb = 46322,
					IdolCount = 46323,
				},
				BurriedCatedral = {
					FishingRod = 46324,
					EstatueWord = 46325,
					BarrelWord = 46326,
					BedWord = 46327,
					LakeWord = 46328,
					WordCount = 46329,
					SequenceBooks = 46330,
					FacelessTimer = 46331,
					FacelessLifes = 46332,
				},
				TheSevenKeys = {
					Questline = 46333,
					RoseBush = 46334,
					MushRoom = 46335,
					Book = 46336,
					OrcSkull = 46337,
					Recipe = 46338,
					MinotaurSkull = 46339,
					TrollSkull = 46340,
					Lock = 46341,
					DoorMedusa = 46342,
					DoorInvisible = 46343,
					Painting = 46344,
					SequenceSkulls = 46345,
					Count = 46346,
				},
				DreamScar = {
					Permission = 46347,
					BossCount = 46348,
					MaxxeniusTimer = 46349,
					AlptramunTimer = 46350,
					PlagueRootTimer = 46351,
					IzcandarTimer = 46352,
					MalofurTimer = 46353,
					NightmareTimer = 46354,
					LastBossCurse = 46355,
				},
				BurriedCatedralGlobal = {
					FacelessTiles = 46356,
					FacelessTimer = 46357,
				},
				DreamScarGlobal = {
					MaxxeniusTimer = 46358,
					AlptramunTimer = 46359,
					PlagueRootTimer = 46360,
					IzcandarTimer = 46361,
					MalofurTimer = 46362,
					AlptramunSummonsKilled = 46363,
					IzcandarOutfit = 46364,
					NightmareTimer = 46365,
					LastBossCurse = 46366,
				},
				NightmareCurse = 46367,
				Malofur = 46368,
			},
		},
		U12_02 = { -- update 12.02 - Reserved Storages 46601 - 46800
			TibiaAnniversary = {},
			WinterlightSolstice = {},
		},
		U12_15 = { -- update 12.15.8659 - Reserved Storages 46801 - 46850
			GoldenOutfits = 46801,
		},
		U12_20 = { -- update 12.20 - Reserved Storages 46851 - 47000
			GraveDanger = {
				Questline = 46851,
				Stage = 46852,
				Cobra = 46853,
				GaffirKilled = 46854,
				CustodianKilled = 46855,
				QuaidKilled = 46856,
				ScarlettKilled = 46857,
				FireWall = 46858,
				Graves = {
					Progress = 46859,
					Edron = 46860,
					DarkCathedral = 46861,
					Ghostlands = 46862,
					Cormaya = 46863,
					FemorHills = 46864,
					Ankrahmun = 46865,
					Kilmaresh = 46866,
					Vengoth = 46867,
					Darashia = 46868,
					Thais = 46869,
					Orclands = 46870,
					IceIslands = 46871,
				},
				Bosses = {
					LordAzaram = {
						Killed = 46872,
						Timer = 46873,
						Room = 46874,
					},
					CountVlarkorth = {
						Killed = 46875,
						Timer = 46876,
						Room = 46877,
					},
					EarlOsam = {
						Killed = 46878,
						Timer = 46879,
						Room = 46880,
					},
					BaelocNictros = {
						Timer = 46881,
						Room = 46882,
						Killed = 46883,
					},
					DukeKrule = {
						Timer = 46884,
						Room = 46885,
						TransformCD = 46886,
						Killed = 46887,
					},
					KingZelos = {
						Killed = 46888,
						Timer = 46889,
						Room = 46890,
					},
				},
				CobraBastion = {
					Questline = 46891,
				},
			},
			HandOfTheInquisitionOutfits = {
				Outfits = 46892,
				Addon1 = 46893,
				Addon2 = 46894,
			},
			KilmareshQuest = {
				Questline = 46895,
				First = {
					Title = 46896,
				},
				Second = {
					Investigating = 46897,
				},
				Third = {
					Recovering = 46898,
				},
				Fourth = {
					Moe = 46899,
					MoeTimer = 46900,
				},
				Fifth = {
					Memories = 46901,
					MemoriesShards = 46902,
				},
				Sixth = {
					Favor = 46903,
					FourMasks = 46904,
					BlessedStatues = 46905,
					IvoryMask = 46906,
					MirrorMask = 46907,
					SilverMask = 46908,
					GryphonMask = 46909,
				},
				Set = {
					Ritual = 46910,
				},
				Eighth = {
					Yonan = 46911,
					Narsai = 46912,
					Shimun = 46913,
					Tefrit = 46914,
				},
				Nine = {
					Owl = 46915,
				},
				Tem = {
					Bleeds = 46916,
				},
				Eleven = {
					Basin = 46917,
				},
				Twelve = {
					Boss = 46918,
					Bragrumol = 46919,
					Mozradek = 46920,
					Xogixath = 46921,
				},
				Thirteen = {
					Fafnar = 46922,
					Lyre = 46923,
					Presente = 46924,
				},
				Fourteen = {
					Remains = 46925,
				},
				AccessDoor = 46926,
			},
			Orcsoberfest = {},
		},
		U12_30 = { -- update 12.30 - Reserved Storages 47001 - 47200
			FalconerOutfits = {},
			FeasterOfSouls = {
				UnazKilled = 47008,
				VokKilled = 47010,
				FearFeasterKilled = 47012,
				DreadMaidenKilled = 47014,
				UnwelcomeKilled = 47016,
				PaleWormEntrance = 47017,
				PaleWormKilled = 47019,
			},
			PoltergeistOutfits = {
				Received = 47020,
			},
		},
		U12_40 = { -- update 12.40 - Reserved Storages 47201 - 47500
			RevenantOutfits = {},
			TheOrderOfTheLion = {
				QuestLine = 47401,
				AccessEastSide = 47402,
				AccessSouthernSide = 47403,
			},
			SoulWar = {
				GoshnarMaliceKilled = 47211,
				GoshnarHatredKilled = 47213,
				GoshnarSpiteKilled = 47215,
				GoshnarCrueltyKilled = 47217,
				GoshnarGreedKilled = 47219,
				GoshnarMegalomaniaAccess = 47220,
				GoshnarMegalomaniaKilled = 47222,
				QuestReward = 47223,
				OutfitReward = 47224,
				MountReward = 47225,
			},
		},
		U12_60 = { -- update 12.60 - Reserved Storages 47501 - 47600
			APiratesTail = {
				QuestLine = 47501,
				RascacoonShortcut = 47512,
				TentuglyKilled = 47513,
				TentuglyDoor = 47514,
			},
			RascoohanOutfits = {},
		},
		U12_70 = { -- update 12.70 - Reserved Storages 47601 - 47800
			AdventuresOfGalthen = {
				AccessDoor = 47601,
			},
			CitizenOfIssaviOutfits = {},
			RoyalBounaceanAdvisorOutfits = {},
		},
		U12_80 = { -- update 12.80 - Reserved Storages 47801 - 47850
			RoyalCostumeOutfits = {},
		},
		U12_90 = { -- update 12.90 - Reserved Storages 47851 - 47900
			PrimalOrdeal = {
				QuestLine = 47851,
				Bosses = {
					MagmaBubbleKilled = 47853,
					ThePrimalMenaceKilled = 47855,
				},
			},
		},
		U13_10 = { -- update 13.10 - Reserved Storages 47901 - 47951
			CradleOfMonsters = {
				QuestLine = 47901,
				Access = {
					Ingol = 47902,
					LowerIngol = 47903,
					Monster = 47904,
					MutatedAbomination = 47905,
				},
			},
		},
		U13_20 = { -- update 13.20 - Reserved Storages 47952 - 47970
			RottenBlood = {
				AccessDoor = 47952,
			},
		},
		U14_15 = { -- update 14.15 - Reserved Storages 49101 - 49150
			TheWayOfTheMonk = {
				QuestLine = 49101,
				ShrinesCount = 49102,
				DawnportFirstShrine = 49103,
				DawnportSecondShrine = 49104,
				DawnportThirdShrine = 49105,
				DawnportFourthShrine = 49106,
				Missions = {
					TreeFoldPath = 49107,
				},
			},
		},
	},
	-- Reserved storage from 63951 - 63999
	ThaisExhibition = {
		FriendshipAmulet = 63951,
		HandPuppets = 63952,
		EpaminondasDoll = 63953,
		NorsemanDoll = 63954,
		BookwormDoll = 63955,
		GoldenNewspaper = 63956,
		TibiacityEncyclopedia = 63957,
		GoldenFalcon = 63958,
		DragonGoblet = 63959,
		FerumbrasDoll = 63960,
		FrozenHeart = 63961,
		DrakenDoll = 63962,
		MusicBox = 63963,
		DurinTheAlmighty = 63964,
		DragonEye = 63965,
		MemoryBox = 63966,
		NobleSword = 63967,
		MedusaSkull = 63968,
		MathmasterShield = 63969,
		Imortus = 63970,
		OldRadio = 63971,
		EpicWisdom = 63972,
		DreadDoll = 63973,
		PhoenixStatue = 63974,
		OrcsJawShredder = 63975,
		BagOfOrientalSpices = 63976,
		TibiorasBox = 63977,
	},

	VipSystem = {
		OnlineCoinsGain = 150002,
		OnlineTokensGain = 150003,
	},
}

-- generated registrations (unique ids, see readiness report)
Storage.BarbarianTest = Storage.BarbarianTest or {}
Storage.ChildrenoftheRevolution = Storage.ChildrenoftheRevolution or {}
Storage.CultsOfTibia = Storage.CultsOfTibia or {}
Storage.CultsOfTibia.Barkless = Storage.CultsOfTibia.Barkless or {}
Storage.CultsOfTibia.Humans = Storage.CultsOfTibia.Humans or {}
Storage.CultsOfTibia.Life = Storage.CultsOfTibia.Life or {}
Storage.CultsOfTibia.Minotaurs = Storage.CultsOfTibia.Minotaurs or {}
Storage.CultsOfTibia.Misguided = Storage.CultsOfTibia.Misguided or {}
Storage.CultsOfTibia.MotA = Storage.CultsOfTibia.MotA or {}
Storage.CultsOfTibia.Orcs = Storage.CultsOfTibia.Orcs or {}
Storage.CultsOfTibia.finalBoss = Storage.CultsOfTibia.finalBoss or {}
Storage.DangerousDepths = Storage.DangerousDepths or {}
Storage.DangerousDepths.Dwarves = Storage.DangerousDepths.Dwarves or {}
Storage.DangerousDepths.Gnomes = Storage.DangerousDepths.Gnomes or {}
Storage.DangerousDepths.Scouts = Storage.DangerousDepths.Scouts or {}
Storage.DarkTrails = Storage.DarkTrails or {}
Storage.DemonOak = Storage.DemonOak or {}
Storage.DjinnWar = Storage.DjinnWar or {}
Storage.DjinnWar.EfreetFaction = Storage.DjinnWar.EfreetFaction or {}
Storage.DjinnWar.Faction = Storage.DjinnWar.Faction or {}
Storage.DjinnWar.MaridFaction = Storage.DjinnWar.MaridFaction or {}
Storage.ElementalSphere = Storage.ElementalSphere or {}
Storage.ExplorerSociety = Storage.ExplorerSociety or {}
Storage.FathersBurdenQuest = Storage.FathersBurdenQuest or {}
Storage.FirstDragon = Storage.FirstDragon or {}
Storage.ForgottenKnowledge = Storage.ForgottenKnowledge or {}
Storage.HeartOfDestruction = Storage.HeartOfDestruction or {}
Storage.HotCuisineQuest = Storage.HotCuisineQuest or {}
Storage.InServiceofYalahar = Storage.InServiceofYalahar or {}
Storage.KillingInTheNameOf = Storage.KillingInTheNameOf or {}
Storage.Kilmaresh = Storage.Kilmaresh or {}
Storage.Kilmaresh.Eighth = Storage.Kilmaresh.Eighth or {}
Storage.Kilmaresh.Eleven = Storage.Kilmaresh.Eleven or {}
Storage.Kilmaresh.Fifth = Storage.Kilmaresh.Fifth or {}
Storage.Kilmaresh.First = Storage.Kilmaresh.First or {}
Storage.Kilmaresh.Fourteen = Storage.Kilmaresh.Fourteen or {}
Storage.Kilmaresh.Fourth = Storage.Kilmaresh.Fourth or {}
Storage.Kilmaresh.Nine = Storage.Kilmaresh.Nine or {}
Storage.Kilmaresh.Second = Storage.Kilmaresh.Second or {}
Storage.Kilmaresh.Set = Storage.Kilmaresh.Set or {}
Storage.Kilmaresh.Sixth = Storage.Kilmaresh.Sixth or {}
Storage.Kilmaresh.Third = Storage.Kilmaresh.Third or {}
Storage.Kilmaresh.Thirteen = Storage.Kilmaresh.Thirteen or {}
Storage.Kilmaresh.Twelve = Storage.Kilmaresh.Twelve or {}
Storage.Oramond = Storage.Oramond or {}
Storage.OutfitQuest.Hunter = Storage.OutfitQuest.Hunter or {}
Storage.OutfitQuest.Knight = Storage.OutfitQuest.Knight or {}
Storage.OutfitQuest.MageSummoner = Storage.OutfitQuest.MageSummoner or {}
Storage.OutfitQuest.Shaman = Storage.OutfitQuest.Shaman or {}
Storage.Quest.U14_10 = Storage.Quest.U14_10 or {}
Storage.Quest.U14_10.NoRestForTheWicked = Storage.Quest.U14_10.NoRestForTheWicked or {}
Storage.Quest.U14_10.NoRestForTheWicked.ForgeMaster = Storage.Quest.U14_10.NoRestForTheWicked.ForgeMaster or {}
Storage.Quest.U14_10.NoRestForTheWicked.ForgemasterDoor = Storage.Quest.U14_10.NoRestForTheWicked.ForgemasterDoor or {}
Storage.Quest.U15_00 = Storage.Quest.U15_00 or {}
Storage.Quest.U15_00.TheWayOfTheMonk = Storage.Quest.U15_00.TheWayOfTheMonk or {}
Storage.Quest.U15_10 = Storage.Quest.U15_10 or {}
Storage.Quest.U15_10.BloodyTusks = Storage.Quest.U15_10.BloodyTusks or {}
Storage.QuestChests = Storage.QuestChests or {}
Storage.RookgaardTutorialIsland = Storage.RookgaardTutorialIsland or {}
Storage.SeaOfLightQuest = Storage.SeaOfLightQuest or {}
Storage.SearoutesAroundYalahar = Storage.SearoutesAroundYalahar or {}
Storage.SvargrondArena = Storage.SvargrondArena or {}
Storage.SweatyCyclops = Storage.SweatyCyclops or {}
Storage.TheIceIslands = Storage.TheIceIslands or {}
Storage.TheNewFrontier = Storage.TheNewFrontier or {}
Storage.TheShatteredIsles = Storage.TheShatteredIsles or {}
Storage.TheWayToYalahar = Storage.TheWayToYalahar or {}
Storage.TibiaTales = Storage.TibiaTales or {}
Storage.TibiaTales.RestInHallowedGround = Storage.TibiaTales.RestInHallowedGround or {}
Storage.TravellingTrader = Storage.TravellingTrader or {}
Storage.UnnaturalSelection = Storage.UnnaturalSelection or {}
Storage.WhatAFoolishQuest = Storage.WhatAFoolishQuest or {}
Storage.WhatAFoolishQuest.CookieDelivery = Storage.WhatAFoolishQuest.CookieDelivery or {}
Storage.WhiteRavenMonasteryQuest = Storage.WhiteRavenMonasteryQuest or {}
Storage.WorldBoard = Storage.WorldBoard or {}
Storage.WorldBoard.NightmareIsle = Storage.WorldBoard.NightmareIsle or {}
Storage.WrathoftheEmperor = Storage.WrathoftheEmperor or {}
Storage.hiddenCityOfBeregar = Storage.hiddenCityOfBeregar or {}
Storage.postman = Storage.postman or {}
Storage.secretService = Storage.secretService or {}
Storage.spiritHuntersQuest = Storage.spiritHuntersQuest or {}
Storage.thievesGuild = Storage.thievesGuild or {}
Storage.AnnihilatorDone = 600000
Storage.BOUNTY_KILL_BOOST_UNTIL = 600001
Storage.BarbarianTest.MeadTotalSips = 600002
Storage.BarbarianTest.Mission01 = 600003
Storage.BarbarianTest.Mission02 = 600004
Storage.BarbarianTest.Mission03 = 600005
Storage.BarbarianTest.Questline = 600006
Storage.BloodHerbQuest = 600007
Storage.CaptainHaba = 600008
Storage.ChildrenoftheRevolution.Mission00 = 600009
Storage.ChildrenoftheRevolution.Mission01 = 600010
Storage.ChildrenoftheRevolution.Mission02 = 600011
Storage.ChildrenoftheRevolution.Mission03 = 600012
Storage.ChildrenoftheRevolution.Mission04 = 600013
Storage.ChildrenoftheRevolution.Mission05 = 600014
Storage.ChildrenoftheRevolution.Questline = 600015
Storage.ChildrenoftheRevolution.SpyBuilding01 = 600016
Storage.ChildrenoftheRevolution.SpyBuilding02 = 600017
Storage.ChildrenoftheRevolution.SpyBuilding03 = 600018
Storage.ChildrenoftheRevolution.StrangeSymbols = 600019
Storage.CultsOfTibia.Barkless.Mission = 600020
Storage.CultsOfTibia.Humans.Mission = 600021
Storage.CultsOfTibia.Life.Mission = 600022
Storage.CultsOfTibia.Minotaurs.Mission = 600023
Storage.CultsOfTibia.Misguided.Mission = 600024
Storage.CultsOfTibia.MotA.Mission = 600025
Storage.CultsOfTibia.Orcs.Mission = 600026
Storage.CultsOfTibia.Questline = 600027
Storage.CultsOfTibia.finalBoss.Mission = 600028
Storage.DangerousDepths.Dwarves.Home = 600029
Storage.DangerousDepths.Dwarves.LostExiles = 600030
Storage.DangerousDepths.Dwarves.Organisms = 600031
Storage.DangerousDepths.Dwarves.Prisoners = 600032
Storage.DangerousDepths.Dwarves.Status = 600033
Storage.DangerousDepths.Dwarves.Subterranean = 600034
Storage.DangerousDepths.Dwarves.timeTaskDiremaws = 600035
Storage.DangerousDepths.Dwarves.timeTaskGrowth = 600036
Storage.DangerousDepths.Dwarves.timeTaskHome = 600037
Storage.DangerousDepths.Dwarves.timeTaskSubterranean = 600038
Storage.DangerousDepths.Gnomes.Status = 600039
Storage.DangerousDepths.Questline = 600040
Storage.DangerousDepths.Scouts.BarrelCount = 600041
Storage.DangerousDepths.Scouts.Diremaw = 600042
Storage.DangerousDepths.Scouts.DiremawsCount = 600043
Storage.DangerousDepths.Scouts.GnomishChest = 600044
Storage.DangerousDepths.Scouts.Growth = 600045
Storage.DangerousDepths.Scouts.Status = 600046
Storage.DangerousDepths.Scouts.fifthBarrel = 600047
Storage.DangerousDepths.Scouts.firstBarrel = 600048
Storage.DangerousDepths.Scouts.fourthBarrel = 600049
Storage.DangerousDepths.Scouts.secondBarrel = 600050
Storage.DangerousDepths.Scouts.thirdBarrel = 600051
Storage.DangerousDepths.Scouts.timeTaskDiremaws = 600052
Storage.DangerousDepths.Scouts.timeTaskGrowth = 600053
Storage.DarkTrails.DoorQuandon = 600054
Storage.DemonOak.Done = 600055
Storage.DjinnWar.EfreetFaction.DoorToLamp = 600056
Storage.DjinnWar.EfreetFaction.Mission01 = 600057
Storage.DjinnWar.EfreetFaction.Mission03 = 600058
Storage.DjinnWar.EfreetFaction.Start = 600059
Storage.DjinnWar.Faction.Efreet = 600060
Storage.DjinnWar.Faction.Greeting = 600061
Storage.DjinnWar.Faction.Marid = 600062
Storage.DjinnWar.MaridFaction.DoorToEfreetTerritory = 600063
Storage.DjinnWar.MaridFaction.DoorToLamp = 600064
Storage.DjinnWar.MaridFaction.Mission01 = 600065
Storage.DjinnWar.MaridFaction.Mission02 = 600066
Storage.DjinnWar.MaridFaction.Mission03 = 600067
Storage.DjinnWar.MaridFaction.RataMari = 600068
Storage.DjinnWar.ReceivedLamp = 600069
Storage.ElementalSphere.QuestLine = 600070
Storage.ExplorerSociety.CalassaQuest = 600071
Storage.ExplorerSociety.JoiningtheExplorers = 600072
Storage.ExplorerSociety.QuestLine = 600073
Storage.ExplorerSociety.TheAstralPortals = 600074
Storage.ExplorerSociety.TheIceMusic = 600075
Storage.ExplorerSociety.TheIslandofDragons = 600076
Storage.ExplorerSociety.TheOrcPowder = 600077
Storage.Factions = 600078
Storage.FathersBurdenQuest.Cloth = 600079
Storage.FathersBurdenQuest.Crystal = 600080
Storage.FathersBurdenQuest.Iron = 600081
Storage.FathersBurdenQuest.Progress = 600082
Storage.FathersBurdenQuest.QuestLog = 600083
Storage.FathersBurdenQuest.Root = 600084
Storage.FathersBurdenQuest.Scale = 600085
Storage.FathersBurdenQuest.Silk = 600086
Storage.FathersBurdenQuest.Sinew = 600087
Storage.FathersBurdenQuest.Status = 600088
Storage.FathersBurdenQuest.Wood = 600089
Storage.FirstDragon.GelidrazahAccess = 600090
Storage.FirstDragon.Start = 600091
Storage.ForgottenKnowledge.AccessLavaTeleport = 600092
Storage.ForgottenKnowledge.AccessMachine = 600093
Storage.ForgottenKnowledge.BabyDragon = 600094
Storage.ForgottenKnowledge.BirdCage = 600095
Storage.ForgottenKnowledge.Chalice = 600096
Storage.ForgottenKnowledge.HorrorKilled = 600097
Storage.FuryGates = 600098
Storage.HeartOfDestruction.OutburstChargingKilled = 600099
Storage.HeartOfDestruction.OutburstHealth = 600100
Storage.HotCuisineQuest.CookbookDoor = 600101
Storage.HotCuisineQuest.CurrentDish = 600102
Storage.HotCuisineQuest.QuestLog = 600103
Storage.HotCuisineQuest.QuestStart = 600104
Storage.InServiceofYalahar.AlchemistFormula = 600105
Storage.InServiceofYalahar.BadSide = 600106
Storage.InServiceofYalahar.DoorToAzerus = 600107
Storage.InServiceofYalahar.DoorToBog = 600108
Storage.InServiceofYalahar.DoorToLastFight = 600109
Storage.InServiceofYalahar.DoorToMatrix = 600110
Storage.InServiceofYalahar.DoorToQuara = 600111
Storage.InServiceofYalahar.DoorToReward = 600112
Storage.InServiceofYalahar.GoodSide = 600113
Storage.InServiceofYalahar.MatrixState = 600114
Storage.InServiceofYalahar.Mission01 = 600115
Storage.InServiceofYalahar.Mission02 = 600116
Storage.InServiceofYalahar.Mission03 = 600117
Storage.InServiceofYalahar.Mission04 = 600118
Storage.InServiceofYalahar.Mission05 = 600119
Storage.InServiceofYalahar.Mission06 = 600120
Storage.InServiceofYalahar.Mission07 = 600121
Storage.InServiceofYalahar.Mission08 = 600122
Storage.InServiceofYalahar.Mission09 = 600123
Storage.InServiceofYalahar.Mission10 = 600124
Storage.InServiceofYalahar.MorikSummon = 600125
Storage.InServiceofYalahar.MrWestDoor = 600126
Storage.InServiceofYalahar.MrWestStatus = 600127
Storage.InServiceofYalahar.NotesAzerus = 600128
Storage.InServiceofYalahar.NotesPalimuth = 600129
Storage.InServiceofYalahar.QuaraInky = 600130
Storage.InServiceofYalahar.QuaraSharptooth = 600131
Storage.InServiceofYalahar.QuaraSplasher = 600132
Storage.InServiceofYalahar.QuaraState = 600133
Storage.InServiceofYalahar.Questline = 600134
Storage.InServiceofYalahar.SewerPipe01 = 600135
Storage.InServiceofYalahar.SewerPipe02 = 600136
Storage.InServiceofYalahar.SewerPipe03 = 600137
Storage.InServiceofYalahar.SewerPipe04 = 600138
Storage.InServiceofYalahar.SideDecision = 600139
Storage.InServiceofYalahar.TamerinStatus = 600140
Storage.KillingInTheNameOf.BudrikMinos = 600141
Storage.KillingInTheNameOf.BudrikMinosCount = 600142
Storage.KillingInTheNameOf.DemodrasTeleport = 600143
Storage.KillingInTheNameOf.LugriNecromancerCount = 600144
Storage.KillingInTheNameOf.LugriNecromancers = 600145
Storage.KillingInTheNameOf.MissionDemodras = 600146
Storage.KillingInTheNameOf.MissionTiquandasRevenge = 600147
Storage.KillingInTheNameOf.TiquandasRevengeTeleport = 600148
Storage.Kilmaresh.Eighth.Narsai = 600149
Storage.Kilmaresh.Eighth.Shimun = 600150
Storage.Kilmaresh.Eighth.Tefrit = 600151
Storage.Kilmaresh.Eighth.Yonan = 600152
Storage.Kilmaresh.Eleven.Basin = 600153
Storage.Kilmaresh.Fifth.Memories = 600154
Storage.Kilmaresh.Fifth.MemoriesShards = 600155
Storage.Kilmaresh.First.Access = 600156
Storage.Kilmaresh.First.JamesfrancisTask = 600157
Storage.Kilmaresh.First.Mission = 600158
Storage.Kilmaresh.First.Title = 600159
Storage.Kilmaresh.Fourteen.Remains = 600160
Storage.Kilmaresh.Fourth.Moe = 600161
Storage.Kilmaresh.Fourth.MoeTimer = 600162
Storage.Kilmaresh.Nine.Owl = 600163
Storage.Kilmaresh.Second.Investigating = 600164
Storage.Kilmaresh.Set.Narsai = 600165
Storage.Kilmaresh.Set.Ritual = 600166
Storage.Kilmaresh.Set.Shimun = 600167
Storage.Kilmaresh.Set.Tefrit = 600168
Storage.Kilmaresh.Set.Yonan = 600169
Storage.Kilmaresh.Sixth.BlessedStatues = 600170
Storage.Kilmaresh.Sixth.Favor = 600171
Storage.Kilmaresh.Sixth.FourMasks = 600172
Storage.Kilmaresh.Third.Recovering = 600173
Storage.Kilmaresh.Thirteen.Fafnar = 600174
Storage.Kilmaresh.Thirteen.Lyre = 600175
Storage.Kilmaresh.Thirteen.Presente = 600176
Storage.Kilmaresh.Twelve.Boss = 600177
Storage.Kilmaresh.Twelve.Bragrumol = 600178
Storage.Kilmaresh.Twelve.Mozradek = 600179
Storage.Kilmaresh.Twelve.Xogixath = 600180
Storage.KnightwatchTowerDoor = 600181
Storage.Oramond.DoorAbandonedSewer = 600182
Storage.Oramond.DoorBeggarKing = 600183
Storage.Oramond.HarvestedRootCount = 600184
Storage.Oramond.MissionToTakeRoots = 600185
Storage.Oramond.QuestLine = 600186
Storage.Oramond.VotingPoints = 600187
Storage.OutfitQuest.AssassinBaseOutfit = 600188
Storage.OutfitQuest.AssassinFirstAddon = 600189
Storage.OutfitQuest.BarbarianAddon = 600190
Storage.OutfitQuest.BarbarianAddonWaitTimer = 600191
Storage.OutfitQuest.BrotherhoodDoor = 600192
Storage.OutfitQuest.BrotherhoodOutfit = 600193
Storage.OutfitQuest.DruidAmuletDoor = 600194
Storage.OutfitQuest.DruidBodyAddon = 600195
Storage.OutfitQuest.DruidHatAddon = 600196
Storage.OutfitQuest.GoldenBaseOutfit = 600197
Storage.OutfitQuest.GoldenFirstAddon = 600198
Storage.OutfitQuest.GoldenOutfit = 600199
Storage.OutfitQuest.GoldenSecondAddon = 600200
Storage.OutfitQuest.Hunter.AddonGlove = 600201
Storage.OutfitQuest.HunterHatAddon = 600202
Storage.OutfitQuest.Knight.AddonHelmet = 600203
Storage.OutfitQuest.Knight.AddonSword = 600204
Storage.OutfitQuest.Knight.MissionHelmet = 600205
Storage.OutfitQuest.Knight.RamsaysHelmetDoor = 600206
Storage.OutfitQuest.MageSummoner.AddonHatCloak = 600207
Storage.OutfitQuest.MageSummoner.AddonWand = 600208
Storage.OutfitQuest.MageSummoner.AddonWandTimer = 600209
Storage.OutfitQuest.MageSummoner.MissionHatCloak = 600210
Storage.OutfitQuest.NightmareDoor = 600211
Storage.OutfitQuest.NightmareOutfit = 600212
Storage.OutfitQuest.NorsemanAddon = 600213
Storage.OutfitQuest.PirateBaseOutfit = 600214
Storage.OutfitQuest.PirateHatAddon = 600215
Storage.OutfitQuest.PirateSabreAddon = 600216
Storage.OutfitQuest.Shaman.AddonStaffMask = 600217
Storage.OutfitQuest.Shaman.MissionMask = 600218
Storage.OutfitQuest.Shaman.MissionStaff = 600219
Storage.OutfitQuest.WarriorShoulderAddon = 600220
Storage.OutfitQuest.WarriorSwordAddon = 600221
Storage.OutfitQuest.WizardAddon = 600222
Storage.OutfitQuest.secondOrientalAddon = 600223
Storage.Quest.U11_50.DangerousDepths.Dwarves.TimeTaskDiremaws = 600224
Storage.Quest.U11_50.DangerousDepths.Dwarves.TimeTaskGrowth = 600225
Storage.Quest.U12_00.TheDreamCourts.AndrewDoor = 600226
Storage.Quest.U12_00.TheDreamCourts.NightmareBeastKilled = 600227
Storage.Quest.U12_40.TheOrderOfTheLion.BounacTrust = 600228
Storage.Quest.U12_40.TheOrderOfTheLion.OnfroiKills = 600229
Storage.Quest.U12_40.TheOrderOfTheLion.OnfroiTask = 600230
Storage.Quest.U14_10.NoRestForTheWicked.ForgeMaster.AccessDoor = 600231
Storage.Quest.U14_10.NoRestForTheWicked.ForgemasterDoor.Questline = 600232
Storage.Quest.U15_00.TheWayOfTheMonk.Questline = 600233
Storage.Quest.U15_00.TheWayOfTheMonk.Questlog = 600234
Storage.Quest.U15_10.BloodyTusks.Bloodbath = 600235
Storage.Quest.U15_10.BloodyTusks.DanceOfDeath = 600236
Storage.Quest.U15_10.BloodyTusks.IntoTheGrave = 600237
Storage.Quest.U15_10.BloodyTusks.Questline = 600238
Storage.Quest.U15_10.BloodyTusks.TheNextStep = 600239
Storage.Quest.U15_10.BloodyTusks.TheWrathOfTheAncestorst = 600240
Storage.Quest.U15_10.BloodyTusks.ThroughTheMist = 600241
Storage.Quest.U7_6.ExplorerSociety.GiantSmithHammer.Hamer = 600242
Storage.Quest.U7_6.TheApeCity.ShamanOutfit = 600243
Storage.Quest.U7_8.CitizenOutfitsRook.MissionHatRookRook = 600244
Storage.Quest.U7_8.DruidOutfits.DefaultStart = 600245
Storage.Quest.U8_1.TibiaTales.ScatterbrainedSorcerer = 600246
Storage.Quest.U8_1.WhatAFoolishQuest.Questlog = 600247
Storage.Quest.U8_4.BloodBrothers.ArtheiDead = 600248
Storage.Quest.U8_4.BloodBrothers.ArtheiDoor = 600249
Storage.Quest.U8_4.BloodBrothers.Arthei_Marziel_Door = 600250
Storage.Quest.U8_4.BloodBrothers.BloodCrystalDoor = 600251
Storage.Quest.U8_4.BloodBrothers.BorethDead = 600252
Storage.Quest.U8_4.BloodBrothers.BorethDoor = 600253
Storage.Quest.U8_4.BloodBrothers.CastleBook = 600254
Storage.Quest.U8_4.BloodBrothers.CastleEntranceSTG = 600255
Storage.Quest.U8_4.BloodBrothers.CastleHiddenEntrance = 600256
Storage.Quest.U8_4.BloodBrothers.DiarySTG = 600257
Storage.Quest.U8_4.BloodBrothers.LersatioDead = 600258
Storage.Quest.U8_4.BloodBrothers.LersatioDoor = 600259
Storage.Quest.U8_4.BloodBrothers.LibraryDoor = 600260
Storage.Quest.U8_4.BloodBrothers.MapMarks = 600261
Storage.Quest.U8_4.BloodBrothers.MapMarks_CastleEntrance = 600262
Storage.Quest.U8_4.BloodBrothers.MapMarksMask = 600274 -- CANDIDATE-ID serving assignment 2026-12-15 (per-spot bitmask, census push2 partial-a)
Storage.Quest.U8_4.BloodBrothers.MarzielDead = 600263
Storage.Quest.U8_4.BloodBrothers.Mission05 = 600264
Storage.Quest.U8_4.BloodBrothers.Mission06 = 600265
Storage.Quest.U8_4.BloodBrothers.Mission07 = 600266
Storage.Quest.U8_4.BloodBrothers.Mission08 = 600267
Storage.Quest.U8_4.BloodBrothers.Mission09 = 600268
Storage.Quest.U8_4.BloodBrothers.Mission10 = 600269
Storage.Quest.U8_5.KillingInTheNameOf.Points = 600270
Storage.Quest.U8_54.TheTopOfTheCity = 600271
Storage.Quest.U9_60.BigfootsBurden.NeedsBeer = 600272
Storage.QuestChests.DemonHelmetQuestDemonHelmet = 600273
Storage.RookgaardTutorialIsland.CarlosNpcGreetStorage = 50097
Storage.RookgaardTutorialIsland.CarlosQuestLog = 50098
Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage = 50086
Storage.RookgaardTutorialIsland.SantiagoQuestLog = 50087
Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage = 50091
Storage.RookgaardTutorialIsland.ZirellaQuestLog = 50092
Storage.SeaOfLightQuest.Mission1 = 600280
Storage.SeaOfLightQuest.Mission2 = 600281
Storage.SeaOfLightQuest.Mission3 = 600282
Storage.SeaOfLightQuest.Questline = 600283
Storage.SeaOfLightQuest.StudyTimer = 600284
Storage.SearoutesAroundYalahar.AbDendriel = 600285
Storage.SearoutesAroundYalahar.Ankrahmun = 600286
Storage.SearoutesAroundYalahar.Carlin = 600287
Storage.SearoutesAroundYalahar.Darashia = 600288
Storage.SearoutesAroundYalahar.LibertyBay = 600289
Storage.SearoutesAroundYalahar.PortHope = 600290
Storage.SearoutesAroundYalahar.Thais = 600291
Storage.SearoutesAroundYalahar.TownsCounter = 600292
Storage.SearoutesAroundYalahar.Venore = 600293
Storage.SvargrondArena.Arena = 600294
Storage.SvargrondArena.Pit = 600295
Storage.SweatyCyclops.AmuletStatus = 600296
Storage.SweatyCyclops.AmuletTimer = 600297
Storage.TheIceIslands.MemoryCrystal = 600298
Storage.TheIceIslands.Mission01 = 600299
Storage.TheIceIslands.Mission02 = 600300
Storage.TheIceIslands.Mission03 = 600301
Storage.TheIceIslands.Mission04 = 600302
Storage.TheIceIslands.Mission05 = 600303
Storage.TheIceIslands.Mission06 = 600304
Storage.TheIceIslands.Mission07 = 600305
Storage.TheIceIslands.Mission08 = 600306
Storage.TheIceIslands.Mission09 = 600307
Storage.TheIceIslands.Mission10 = 600308
Storage.TheIceIslands.Mission11 = 600309
Storage.TheIceIslands.Mission12 = 600310
Storage.TheIceIslands.Obelisk01 = 600311
Storage.TheIceIslands.Obelisk02 = 600312
Storage.TheIceIslands.Obelisk03 = 600313
Storage.TheIceIslands.Obelisk04 = 600314
Storage.TheIceIslands.Questline = 600315
Storage.TheIceIslands.yakchalDoor = 600316
Storage.TheNewFrontier.BribeExplorerSociety = 600317
Storage.TheNewFrontier.BribeHumgolf = 600318
Storage.TheNewFrontier.BribeKing = 600319
Storage.TheNewFrontier.BribeLeeland = 600320
Storage.TheNewFrontier.BribeTelas = 600321
Storage.TheNewFrontier.BribeWydrin = 600322
Storage.TheNewFrontier.Mission01 = 600323
Storage.TheNewFrontier.Mission02 = 600324
Storage.TheNewFrontier.Mission03 = 600325
Storage.TheNewFrontier.Mission04 = 600326
Storage.TheNewFrontier.Mission05 = 600327
Storage.TheNewFrontier.Mission06 = 600328
Storage.TheNewFrontier.Mission07 = 600329
Storage.TheNewFrontier.Mission08 = 600330
Storage.TheNewFrontier.Mission09 = 600331
Storage.TheNewFrontier.Mission10 = 600332
Storage.TheNewFrontier.Questline = 600333
Storage.TheNewFrontier.TomeofKnowledge = 600334
Storage.TheShatteredIsles.ADjinnInLove = 600335
Storage.TheShatteredIsles.APoemForTheMermaid = 600336
Storage.TheShatteredIsles.AccessToGoroma = 600337
Storage.TheShatteredIsles.AccessToLagunaIsland = 600338
Storage.TheShatteredIsles.AccessToMeriana = 600339
Storage.TheShatteredIsles.DefaultStart = 600340
Storage.TheShatteredIsles.DragahsSpellbook = 600341
Storage.TheShatteredIsles.Shipwrecked = 600342
Storage.TheShatteredIsles.TheCounterspell = 600343
Storage.TheShatteredIsles.TheErrand = 600344
Storage.TheShatteredIsles.TheGovernorDaughter = 600345
Storage.TheWayToYalahar.QuestLine = 600346
Storage.TibiaTales.AgainstTheSpiderCult = 600347
Storage.TibiaTales.AnInterestInBotany = 600348
Storage.TibiaTales.AnInterestInBotanyChest = 600349
Storage.TibiaTales.AritosTask = 600350
Storage.TibiaTales.DefaultStart = 600351
Storage.TibiaTales.IntoTheBonePit = 600352
Storage.TibiaTales.RestInHallowedGround.Questline = 600353
Storage.TibiaTales.TheExterminator = 600354
Storage.TibiaTales.ToAppeaseTheMightyQuest = 600355
Storage.TravellingTrader.Mission01 = 600356
Storage.TravellingTrader.Mission02 = 600357
Storage.TravellingTrader.Mission03 = 600358
Storage.TravellingTrader.Mission04 = 600359
Storage.TravellingTrader.Mission05 = 600360
Storage.TravellingTrader.Mission06 = 600361
Storage.TravellingTrader.Mission07 = 600362
Storage.Tutorial = 600363
Storage.UnnaturalSelection.DanceStatus = 600364
Storage.UnnaturalSelection.Mission01 = 600365
Storage.UnnaturalSelection.Mission02 = 600366
Storage.UnnaturalSelection.Mission03 = 600367
Storage.UnnaturalSelection.Mission04 = 600368
Storage.UnnaturalSelection.Mission05 = 600369
Storage.UnnaturalSelection.Mission06 = 600370
Storage.UnnaturalSelection.Questline = 600371
Storage.WEEKLY_KILL_BOOST_UNTIL = 600372
Storage.WEEKLY_REDUCED_ITEMS_UNTIL = 600373
Storage.WhatAFoolishQuest.Cigar = 600374
Storage.WhatAFoolishQuest.CookieDelivery.Ariella = 600375
Storage.WhatAFoolishQuest.CookieDelivery.AvarTar = 600376
Storage.WhatAFoolishQuest.CookieDelivery.Hjaern = 600377
Storage.WhatAFoolishQuest.CookieDelivery.Lorbas = 600378
Storage.WhatAFoolishQuest.CookieDelivery.Markwin = 600379
Storage.WhatAFoolishQuest.CookieDelivery.OrcKing = 600380
Storage.WhatAFoolishQuest.CookieDelivery.Wyda = 600381
Storage.WhatAFoolishQuest.Questline = 600382
Storage.WhatAFoolishQuest.ScaredKazzan = 600383
Storage.WhiteRavenMonasteryQuest.Passage = 600384
Storage.WhiteRavenMonasteryQuest.QuestLog = 600385
Storage.WorldBoard.NightmareIsle.AnkrahmunNorth = 600386
Storage.WorldBoard.NightmareIsle.DarashiaNorth = 600387
Storage.WorldBoard.NightmareIsle.DarashiaWest = 600388
Storage.WrathoftheEmperor.BossStatus = 600389
Storage.WrathoftheEmperor.CrateStatus = 600390
Storage.WrathoftheEmperor.GhostOfAPriest01 = 600391
Storage.WrathoftheEmperor.GhostOfAPriest02 = 600392
Storage.WrathoftheEmperor.GhostOfAPriest03 = 600393
Storage.WrathoftheEmperor.GuardcaughtYou = 600394
Storage.WrathoftheEmperor.InterdimensionalPotion = 600395
Storage.WrathoftheEmperor.Mission01 = 600396
Storage.WrathoftheEmperor.Mission02 = 600397
Storage.WrathoftheEmperor.Mission03 = 600398
Storage.WrathoftheEmperor.Mission04 = 600399
Storage.WrathoftheEmperor.Mission05 = 600400
Storage.WrathoftheEmperor.Mission06 = 600401
Storage.WrathoftheEmperor.Mission07 = 600402
Storage.WrathoftheEmperor.Mission08 = 600403
Storage.WrathoftheEmperor.Mission09 = 600404
Storage.WrathoftheEmperor.Mission10 = 600405
Storage.WrathoftheEmperor.Mission11 = 600406
Storage.WrathoftheEmperor.Mission12 = 600407
Storage.WrathoftheEmperor.PrisonReleaseStatus = 600408
Storage.WrathoftheEmperor.Questline = 600409
Storage.WrathoftheEmperor.ZumtahStatus = 600410
Storage.Yasir = 600411
Storage.hiddenCityOfBeregar.DefaultStart = 600412
Storage.hiddenCityOfBeregar.DoorNorthMine = 600413
Storage.hiddenCityOfBeregar.DoorSouthMine = 600414
Storage.hiddenCityOfBeregar.DoorWestMine = 600415
Storage.hiddenCityOfBeregar.GearWheel = 600416
Storage.hiddenCityOfBeregar.GoingDown = 600417
Storage.hiddenCityOfBeregar.JusticeForAll = 600418
Storage.hiddenCityOfBeregar.PythiusTheRotten = 600419
Storage.hiddenCityOfBeregar.RoyalRescue = 600420
Storage.hiddenCityOfBeregar.SweetAsChocolateCake = 600421
Storage.hiddenCityOfBeregar.TheGoodGuard = 600422
Storage.hiddenCityOfBeregar.WayToBeregar = 600423
Storage.isCasting = 600424
Storage.isCastingPassword = 600425
Storage.madMageQuest = 600426
Storage.postman.Door = 600427
Storage.postman.MeasurementsBenjamin = 600428
Storage.postman.MeasurementsChrystal = 600429
Storage.postman.MeasurementsDove = 600430
Storage.postman.MeasurementsLiane = 600431
Storage.postman.MeasurementsOlrik = 600432
Storage.postman.Mission01 = 600433
Storage.postman.Mission02 = 600434
Storage.postman.Mission03 = 600435
Storage.postman.Mission04 = 600436
Storage.postman.Mission05 = 600437
Storage.postman.Mission06 = 600438
Storage.postman.Mission07 = 600439
Storage.postman.Mission08 = 600440
Storage.postman.Mission09 = 600441
Storage.postman.Mission10 = 600442
Storage.postman.Rank = 600443
Storage.secretService.AVINMission01 = 600444
Storage.secretService.AVINMission02 = 600445
Storage.secretService.AVINMission03 = 600446
Storage.secretService.AVINMission04 = 600447
Storage.secretService.AVINMission05 = 600448
Storage.secretService.AVINMission06 = 600449
Storage.secretService.CGBMission01 = 600450
Storage.secretService.CGBMission02 = 600451
Storage.secretService.CGBMission03 = 600452
Storage.secretService.CGBMission04 = 600453
Storage.secretService.CGBMission05 = 600454
Storage.secretService.CGBMission06 = 600455
Storage.secretService.Mission07 = 600456
Storage.secretService.Quest = 600457
Storage.secretService.TBIMission01 = 600458
Storage.secretService.TBIMission02 = 600459
Storage.secretService.TBIMission03 = 600460
Storage.secretService.TBIMission04 = 600461
Storage.secretService.TBIMission05 = 600462
Storage.secretService.TBIMission06 = 600463
Storage.spiritHuntersQuest.missionUm = 600464
Storage.spiritHuntersQuest.tombsUse = 600465
Storage.thievesGuild.Door = 600466
Storage.thievesGuild.Mission01 = 600467
Storage.thievesGuild.Mission02 = 600468
Storage.thievesGuild.Mission03 = 600469
Storage.thievesGuild.Mission04 = 600470
Storage.thievesGuild.Mission05 = 600471
Storage.thievesGuild.Mission06 = 600472
Storage.thievesGuild.Mission07 = 600473
Storage.thievesGuild.Mission08 = 600474
Storage.thievesGuild.Quest = 600475
Storage.thievesGuild.TheatreScript = 600476
Storage.toOutfoxAFoxQuest = 600477
Storage.wagonTicket = 600478
PlayerStorageKeys.DemonOak = rawget(PlayerStorageKeys, "DemonOak") or {}
PlayerStorageKeys.InServiceofYalahar = rawget(PlayerStorageKeys, "InServiceofYalahar") or {}
PlayerStorageKeys.TheIceIslands = rawget(PlayerStorageKeys, "TheIceIslands") or {}
PlayerStorageKeys.WrathoftheEmperor = rawget(PlayerStorageKeys, "WrathoftheEmperor") or {}
PlayerStorageKeys.thievesGuild = rawget(PlayerStorageKeys, "thievesGuild") or {}
PlayerStorageKeys.DemonOak.AxeBlowsBird = 600479
PlayerStorageKeys.DemonOak.AxeBlowsFace = 600480
PlayerStorageKeys.DemonOak.AxeBlowsLeft = 600481
PlayerStorageKeys.DemonOak.AxeBlowsRight = 600482
PlayerStorageKeys.DemonOak.Done = 600483
PlayerStorageKeys.DemonOak.Progress = 600484
PlayerStorageKeys.DemonOak.Reward = 600485
PlayerStorageKeys.DemonOak.Squares = 600594 -- added 2026-10-23 (tier-1 ports): first value free in both storage namespaces; angelion-86 uses 1014 in its own numbering
PlayerStorageKeys.InServiceofYalahar.GoodSide = 600486
PlayerStorageKeys.InServiceofYalahar.MatrixState = 600487
PlayerStorageKeys.InServiceofYalahar.Mission06 = 600488
PlayerStorageKeys.InServiceofYalahar.Mission08 = 600489
PlayerStorageKeys.InServiceofYalahar.Mission10 = 600490
PlayerStorageKeys.InServiceofYalahar.MorikSummon = 600491
PlayerStorageKeys.InServiceofYalahar.MrWestDoor = 600492
PlayerStorageKeys.InServiceofYalahar.Questline = 600493
PlayerStorageKeys.TheIceIslands.Mission03 = 600494
PlayerStorageKeys.TheIceIslands.Mission04 = 600495
PlayerStorageKeys.TheIceIslands.Mission12 = 600496
PlayerStorageKeys.TheIceIslands.PaintSeal = 600497
PlayerStorageKeys.TheIceIslands.Questline = 600498
PlayerStorageKeys.TheIceIslands.Obelisk01 = 600597
PlayerStorageKeys.TheIceIslands.Obelisk02 = 600598
PlayerStorageKeys.TheIceIslands.Obelisk03 = 600599
PlayerStorageKeys.TheIceIslands.Obelisk04 = 600600
PlayerStorageKeys.WrathoftheEmperor.BossStatus = 600499
PlayerStorageKeys.WrathoftheEmperor.Mission02 = 600500
PlayerStorageKeys.WrathoftheEmperor.Mission03 = 600501
PlayerStorageKeys.WrathoftheEmperor.Mission04 = 600502
PlayerStorageKeys.WrathoftheEmperor.Mission09 = 600503
PlayerStorageKeys.WrathoftheEmperor.Mission10 = 600504
PlayerStorageKeys.WrathoftheEmperor.Mission11 = 600505
PlayerStorageKeys.WrathoftheEmperor.Mission12 = 600506
PlayerStorageKeys.WrathoftheEmperor.Questline = 600507
PlayerStorageKeys.bansheeQuest = 600508
PlayerStorageKeys.bansheeQuestDemonrageSeal = 600509
PlayerStorageKeys.bansheeQuestHiddenSeal = 600510
PlayerStorageKeys.bansheeQuestKiss = 600511
PlayerStorageKeys.bansheeQuestKissDoor = 600512
PlayerStorageKeys.bansheeQuestLogicSeal = 600513
PlayerStorageKeys.bansheeQuestPlagueSeal = 600514
PlayerStorageKeys.bansheeQuestReward = 600515
PlayerStorageKeys.bansheeQuestSacrificeSeal = 600516
PlayerStorageKeys.bansheeQuestSpectralDress = 600517
PlayerStorageKeys.bansheeQuestTruePathSeal = 600518
PlayerStorageKeys.barbarianTestBear = 600519
PlayerStorageKeys.barbarianTestBooze = 600520
PlayerStorageKeys.barbarianTestMammoth = 600521
PlayerStorageKeys.behemothQuest = 600522
PlayerStorageKeys.blackKnightQuest = 600523
PlayerStorageKeys.bonePitEctoplasm = 600524
PlayerStorageKeys.botanySamples = 600525
PlayerStorageKeys.demonHelmetQuestBoots = 2214
PlayerStorageKeys.demonHelmetQuestHelmet = 2213
PlayerStorageKeys.demonHelmetQuestShield = 2212
PlayerStorageKeys.elvenbaneDwarvenShield = 600526
PlayerStorageKeys.elvenbaneManaFluid = 600527
PlayerStorageKeys.elvenbaneMorningStar = 600528
PlayerStorageKeys.elvenbaneTreasureBag = 600529
PlayerStorageKeys.exterminator = 600530
PlayerStorageKeys.fathersBurdenCrystal = 600531
PlayerStorageKeys.fathersBurdenScale = 600532
PlayerStorageKeys.fathersBurdenSilk = 600533
PlayerStorageKeys.fathersBurdenSinew = 600534
PlayerStorageKeys.fireAxeBones = 600535
PlayerStorageKeys.fireAxeQuest = 600536
PlayerStorageKeys.formorgarHoist = 600537
PlayerStorageKeys.friendsAndTradersBlessedStake = 600538
PlayerStorageKeys.friendsAndTradersBlessedStakeWaitTime = 600539
PlayerStorageKeys.friendsAndTradersDefaultStart = 600540
PlayerStorageKeys.friendsAndTradersMermaidMarina = 600541
PlayerStorageKeys.friendsAndTradersSweatyCyclops = 600542
PlayerStorageKeys.hallowedGroundGraves = 600543
PlayerStorageKeys.hellgateQuest = 600544
PlayerStorageKeys.hydraEggQuest = 600545
PlayerStorageKeys.inquisitionGrofGuard = 600546
PlayerStorageKeys.inquisitionKulagGuard = 600547
PlayerStorageKeys.inquisitionMilesGuard = 600548
PlayerStorageKeys.inquisitionMission01 = 600549
PlayerStorageKeys.inquisitionMission02 = 600550
PlayerStorageKeys.inquisitionMission03 = 600551
PlayerStorageKeys.inquisitionMission04 = 600552
PlayerStorageKeys.inquisitionMission05 = 600553
PlayerStorageKeys.inquisitionMission06 = 600554
PlayerStorageKeys.inquisitionMission07 = 600555
PlayerStorageKeys.inquisitionQuestline = 600556
PlayerStorageKeys.inquisitionRewardDoor = 600557
PlayerStorageKeys.inquisitionStorkusVampiredust = 600558
PlayerStorageKeys.inquisitionTimGuard = 600559
PlayerStorageKeys.inquisitionWalterGuard = 600560
PlayerStorageKeys.paradoxTowerFavoriteColour = 600561
PlayerStorageKeys.paradoxTowerFearedHugo = 600562
PlayerStorageKeys.paradoxTowerMathemagics = 600563
PlayerStorageKeys.paradoxTowerQuestLine = 600564
PlayerStorageKeys.paradoxTowerReward = 600565
PlayerStorageKeys.paradoxTowerRewardEgg = 600566
PlayerStorageKeys.paradoxTowerRewardGold = 600567
PlayerStorageKeys.paradoxTowerRewardTalons = 600568
PlayerStorageKeys.paradoxTowerRewardWand = 600569
PlayerStorageKeys.paradoxTowerMathemagicsAnswer = 600595
PlayerStorageKeys.paradoxTowerFavoriteColourIndex = 600596
PlayerStorageKeys.pitsOfInfernoComplete = 600570
PlayerStorageKeys.pitsOfInfernoPuminBureaucrats = 600571
PlayerStorageKeys.pitsOfInfernoRewardBackpack = 600572
PlayerStorageKeys.pitsOfInfernoRewardFrozenStarlight = 600573
PlayerStorageKeys.pitsOfInfernoRewardHolyTible = 600574
PlayerStorageKeys.pitsOfInfernoRewardOrnamentedAnkh = 600575
PlayerStorageKeys.pitsOfInfernoRewardPandaTeddy = 600576
PlayerStorageKeys.pitsOfInfernoRewardSoftBoots = 600577
PlayerStorageKeys.pitsOfInfernoRewardWeaponChoice = 600578
PlayerStorageKeys.spiderCultEggs = 600579
PlayerStorageKeys.thievesGuild.Mission06 = 600580
PlayerStorageKeys.thievesGuild.Mission08 = 600581
PlayerStorageKeys.vampireHunterRank = 600582
PlayerStorageKeys.whitePearlQuest = 600583
PlayerStorageKeys.wizardOutfitsQuest = 600584
GlobalStorageKeys.InServiceOfYalahar = rawget(GlobalStorageKeys, "InServiceOfYalahar") or {}
GlobalStorageKeys.WrathOfTheEmperor = rawget(GlobalStorageKeys, "WrathOfTheEmperor") or {}
GlobalStorageKeys.InServiceOfYalahar.LastFight = 600585
GlobalStorageKeys.InServiceOfYalahar.WarGolemsMachine1 = 600586
GlobalStorageKeys.InServiceOfYalahar.WarGolemsMachine2 = 600587
GlobalStorageKeys.WrathOfTheEmperor.Light01 = 600588
GlobalStorageKeys.WrathOfTheEmperor.Light02 = 600589
GlobalStorageKeys.WrathOfTheEmperor.Light03 = 600590
GlobalStorageKeys.WrathOfTheEmperor.Light04 = 600591
GlobalStorageKeys.WrathOfTheEmperor.Mission03 = 600592
GlobalStorageKeys.Yakchal = 600593
-- Choose-one reward groups (2026-12-12, quest-grounding/ORPHAN-ID.md):
-- orts2 storages 9050/12374/12513 in that numbering; serving namespace
-- allocates fresh keys (600601+ verified free). POI weapon choice
-- reuses pitsOfInfernoRewardWeaponChoice (600578), Annihilator reuses
-- annihilatorReward (30015).
PlayerStorageKeys.dreamersChallengeReward = 600601
PlayerStorageKeys.wrathMainReward = 600602
PlayerStorageKeys.thievesGuildReward = 600603
