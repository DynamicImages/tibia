--[[
Reserved storage ranges:
- 300000 to 301000+ reserved for achievements
- 20000 to 21000+ reserved for achievement progress
- 10000000 to 20000000 reserved for outfits and mounts on source
- 40000 to 45000+ reserved for house protection system
]] --
PlayerStorageKeys = {
    annihilatorReward = 30015,
    fireAxeQuest = 15091,
    fireAxeBones = 15092,
    hydraEggQuest = 15089,
    whitePearlQuest = 15040,
    -- Friends and Traders Quest (RL storage range 26000-26004)
    friendsAndTradersDefaultStart = 26000,
    friendsAndTradersBlessedStake = 26001,
    friendsAndTradersBlessedStakeWaitTime = 26002,
    friendsAndTradersMermaidMarina = 26003,
    friendsAndTradersSweatyCyclops = 26004,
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

    -- Black Knight Quest (Green Claw Swamp): 1 = villa key found, 2 = Black Knight slain, 3 = reward claimed
    blackKnightQuest = 30032,
    wizardOutfitsQuest = 30033, -- Wizard Outfits addon quest (NOT ported yet; queen branch dormant)

    -- Hellgate Quest (Ab'Dendriel Hellgate): 1 = bought the Hellgate key from Elathriel, 2 = raised the bridge lever
    hellgateQuest = 30034,

    -- Banshee Quest (The Queen of the Banshee, Ghostlands, seven seals)
    -- NOTE: 20001-20007 sit inside the documented 20000-21000 achievement-progress
    -- reservation, but only 20000 (achievementsCounter) is actually used there.
    -- These IDs match the reference implementations (realots 7.7).
    bansheeQuestHiddenSeal = 20001,    -- 1st seal: step tile (aid 689)
    bansheeQuestPlagueSeal = 20002,    -- 2nd seal: white/black pearls (aids 1335/1336)
    bansheeQuestDemonrageSeal = 20003, -- 3rd seal: five levers (aid 691)
    bansheeQuestSacrificeSeal = 20004, -- 4th seal: blood splash (aid 1337)
    bansheeQuestTruePathSeal = 20005,  -- 5th seal: tile maze flame (aid 890)
    bansheeQuestLogicSeal = 20006,     -- 6th seal: six levers (aid 987)
    bansheeQuestKiss = 20007,          -- 7th seal: the queen's kiss
    bansheeQuestReward = 15043,        -- reward chest (uid 15043)
    bansheeQuestSpectralDress = 327,   -- permission to take the spectral dress
    bansheeQuestWarlockTrap = 63636,  -- one-time warlock ambush guard (3rd seal, aid 690)

    -- Demon Helmet Quest (Edron demon cave: three reward chests, aid 2000)
    demonHelmetQuestShield = 2212,  -- reward chest: demon shield
    demonHelmetQuestHelmet = 2213,  -- reward chest: demon helmet
    demonHelmetQuestBoots = 2214,   -- reward chest: steel boots

    -- Behemoth Quest (Edron behemoth area: reward chest uid 25278, gate switch uid 25281)
    behemothQuest = 25278,  -- reward chest: giant sword + golden armor + demon shield + platinum amulet

    -- Elvenbane Quest (Ab'Dendriel: four reward chests, uids 8058-8061)
    elvenbaneMorningStar = 8058,   -- reward chest: morning star
    elvenbaneDwarvenShield = 8059, -- reward chest: dwarven shield
    elvenbaneManaFluid = 8060,     -- reward chest: vial of mana fluid
    elvenbaneTreasureBag = 8061,   -- reward chest: bag (100 gp, 2 small diamonds, spellbook, blank rune)

    -- Paradox Tower Quest (Edron paradox tower: riddles, levers, reward room)
    -- These replace the canary `Storage.Quest.U7_24.TheParadoxTower.*` table, which
    -- does not exist in this engine (the tower NPC scripts now use these keys).
    paradoxTowerQuestLine = 30101,     -- 1 = Oldrak told you about the feared Hugo (quest log start)
    paradoxTowerFearedHugo = 30102,    -- 1..4: Oldrak -> Zoltan -> Padreia -> Lubo (riddle answer chain)
    paradoxTowerFavoriteColour = 30103, -- 1 = answered "green" to the Riddler, 2 = seal completed
    paradoxTowerMathemagics = 30104,   -- 1 = learned from A Prisoner, 2 = used on the Riddler's final question
    paradoxTowerReward = 30105,        -- 1 = claimed one of the four rewards in the tower (quest log anchor)
    -- Reward-room chest storages. Numeric IDs match the realots 7.7 reference
    -- (STORAGE_PARADOX1-4 = 20061-20064). NOTE: 20061-20064 sit inside the
    -- documented 20000-21000 achievement-progress reservation, but only 20000
    -- (achievementsCounter) is actually used there (same dispensation as the
    -- banshee seal keys 20001-20007).
    paradoxTowerRewardEgg = 20061,     -- phoenix egg chest
    paradoxTowerRewardGold = 20062,    -- 100 platinum coins chest
    paradoxTowerRewardTalons = 20063,  -- 32 talons chest
    paradoxTowerRewardWand = 20064,    -- wand of cosmic energy chest

    -- Pits of Inferno Quest (Plains of Havoc: entrance, thrones, treasure room)
    pitsOfInfernoQuest = 30035,          -- quest log: 1 = entered, 2 = all seven throne spirits absorbed
    pitsOfInfernoComplete = 9999,        -- final lever (aid 51954): 1 = claimed the main reward
    pitsOfInfernoPuminBureaucrats = 10281, -- A Dead Bureaucrat chain progress (was 55874012 in the 7.4 reference)
    pitsOfInfernoThroneVerminor = 10274,
    pitsOfInfernoThroneInfernatil = 10275,
    pitsOfInfernoThroneTafariel = 10276,
    pitsOfInfernoThroneApocalypse = 10277,
    pitsOfInfernoThronePumin = 10278,
    pitsOfInfernoThroneBazir = 10279,
    pitsOfInfernoThroneAshfalor = 10280,
    pitsOfInfernoRewardWeaponChoice = 10544, -- arcane staff (10544) OR epee (10545) OR crystal arrow (10546): pick one
    pitsOfInfernoRewardSoftBoots = 10547,
    pitsOfInfernoRewardBackpack = 10548,
    pitsOfInfernoRewardPandaTeddy = 10549,
    pitsOfInfernoRewardFrozenStarlight = 10550,
    pitsOfInfernoRewardOrnamentedAnkh = 10551,
    pitsOfInfernoRewardHolyTible = 10552,

    -- The Inquisition Quest (Thais temple / Femor Hills / Liberty Bay / Edron / Demon Forge)
    -- Replaces the canary `Storage.Quest.U8_2.TheInquisitionQuest.*` table, which
    -- does not exist in this engine (Henricus, Storkus, the 5 Thaian guards, Uzon
    -- and all quest scripts now use these keys). Numeric range 41691-41709 mirrors
    -- canary's `Storage.Quest.U8_2.TheInquisitionQuest` values; verified free of
    -- collisions in this file.
    inquisitionQuestline = 41691,        -- main questline: 1 = joined .. 25 = reward claimed
    inquisitionMission01 = 41692,        -- Mission 1: Interrogation (1..7)
    inquisitionMission02 = 41693,        -- Mission 2: Eclipse (1..3)
    inquisitionMission03 = 41694,        -- Mission 3: Vampire Hunt (1..6)
    inquisitionMission04 = 41695,        -- Mission 4: The Haunted Ruin (1..3)
    inquisitionMission05 = 41696,        -- Mission 5: Essential Gathering (1..3)
    inquisitionMission06 = 41697,        -- Mission 6: The Demon Ungreez (1..3)
    inquisitionMission07 = 41698,        -- Mission 7: The Shadow Nexus (1..5)
    inquisitionRewardDoor = 41699,       -- 1 = may pass the door to the reward room
    inquisitionGrofGuard = 41700,        -- 1 = Grof interrogated
    inquisitionKulagGuard = 41701,       -- 1 = Kulag interrogated
    inquisitionMilesGuard = 41702,       -- 1 = Miles interrogated
    inquisitionTimGuard = 41703,        -- 1 = Tim interrogated
    inquisitionWalterGuard = 41704,      -- 1 = Walter interrogated
    inquisitionStorkusVampiredust = 41705, -- 0..20 vampire dusts delivered to Storkus
    inquisitionEnterTeleport = 41706,    -- Demon Forge portal progression (0..6)
    inquisitionReward = 41707,           -- 1 = claimed one of the 9 reward-room chests
    inquisitionRewardRoomText = 41708,   -- 1 = heard the "choose wisely" warning
    inquisitionWitchesGrimoire = 41709,  -- 1 = looted the witches' grimoire chest

    -- Vampire Hunter rank system (Storkus, Kazordoon; post-Inquisition content)
    vampireHunterRank = 41710,           -- 0..6 vampire hunter rank via vampire lord tokens

    -- Quest action ports batch (2026-10-11): small quest mechanics
    spiderCultEggs = 30106,        -- Against the Spider Cult: spider eggs destroyed (0-4)
    botanySamples = 30107,         -- An Interest in Botany: plants sampled with obsidian knife (0-2)
    aritosTask = 30108,            -- Arito's Task: 1 = talked to Arito, may enter the nomad cave
    formorgarHoist = 30109,        -- Formorgar Mines Hoist: 1 = opened the paper+map box
    bonePitEctoplasm = 30110,      -- Into the Bone Pit: 1 = filled the ectoplasm container
    exterminator = 30111,          -- The Exterminator: 1 = poured Padreia's flask on the sewer water
    hallowedGroundGraves = 30112,  -- Rest in Hallowed Ground: graves blessed with holy water (0-15)
    fathersBurdenSinew = 30113,    -- A Father's Burden: 1 = got Strong Sinew (Heoni)
    fathersBurdenCrystal = 30114,  -- A Father's Burden: 1 = got Magic Crystal (sarcophagus)
    fathersBurdenSilk = 30115,     -- A Father's Burden: 1 = got Exquisite Silk (Spider Victim)
    fathersBurdenScale = 30116,    -- A Father's Burden: 1 = got Flexible Dragon Scale (Glitterscale)
    barbarianTestBooze = 30117,    -- Barbarian Test 1: 1 = drank the sweetened mead bucket
    barbarianTestBear = 30118,     -- Barbarian Test 2: 1 = poured mead for the bear, 2 = hugged it
    barbarianTestMammoth = 30119,  -- Barbarian Test 3: 1 = pushed the mammoth while drunk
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
    -- The Inquisition Quest: shadow nexus burn counter (canary GlobalStorage.Inquisition).
    -- Set to 4-5 when a player damages a burning nexus; each successful destruction
    -- decrements it; at 0 the nexus reverts to its dormant state.
    inquisitionShadowNexus = 65013,
    -- The Inquisition Quest: Shadow Nexus boss kill trackers (Demon Forge).
    -- The "from <ward>" teleports only open once the ward's boss storage >= 2.
    -- Latrivan and Golgordan share one storage (both must die).
    inquisitionBossUshuriel = 200,
    inquisitionBossZugurosh = 201,
    inquisitionBossMadareth = 202,
    inquisitionBossLatrivanGolgordan = 203,
    inquisitionBossAnnihilon = 204,
    inquisitionBossHellgorak = 205,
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
