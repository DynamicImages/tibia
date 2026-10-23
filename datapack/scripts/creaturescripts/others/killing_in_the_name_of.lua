--[[
	Killing in the Name of... kill counting (Grizzly Adams / Paw & Fur and the
	other task givers: Budrik, Lugri, Gabel, Malor, Raymond Striker, Daniel Steelsoul).

	Ported from opentibiabr/canary
	(scripts/quests/killing_in_the_name_of/creaturescripts_monster_kill.lua and
	creaturescripts_boss_kill.lua). The counting logic is verbatim canary; only the
	event registration differs: canary registers the death events on monster TYPES
	at startup (MonsterType:registerEvent), which this fork does not expose, so
	registration happens per monster at spawn via MonsterEvent -- the same pattern
	this datapack's CustomBestiary kill counter uses.
]]

local function killCheck(player, targetName, taskName, taskStage, taskInfo, taskAltKillCount, taskkillCount)
	if player:getStorageValue(taskName) == taskStage then
		if table.contains(taskInfo, targetName) then
			for k = 1, #taskInfo do
				if taskAltKillCount ~= nil and targetName == taskInfo[k] then
					player:setStorageValue(taskAltKillCount + k - 1, player:getStorageValue(taskAltKillCount + k - 1) + 1)
				end
			end
			player:setStorageValue(taskkillCount, player:getStorageValue(taskkillCount) + 1)
			player:setStorageValue(taskName, player:getStorageValue(taskName)) -- fake update quest tracker
		end
	end
end

local killCounter = Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.KillCount

local deathEvent = CreatureEvent("KillingInTheNameOfMonsterDeath")
function deathEvent.onDeath(creature, _corpse, _lastHitKiller, mostDamageKiller)
	local targetName = creature:getName():lower()

	onDeathForParty(creature, mostDamageKiller, function(creature, player)
		local startedTasks, taskId = player:getStartedTasks()
		for i = 1, #startedTasks do
			taskId = startedTasks[i]
			if table.contains(tasks.GrizzlyAdams[taskId].creatures, targetName) then
				if #tasks.GrizzlyAdams[taskId].creatures > 1 then
					for a = 1, #tasks.GrizzlyAdams[taskId].creatures do
						if targetName == tasks.GrizzlyAdams[taskId].creatures[a] then
							if tasks.GrizzlyAdams[taskId].raceName == "Apes" then
								local apes = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.KongraCount + a - 1
								player:setStorageValue(apes, player:getStorageValue(apes) + 1)
							elseif tasks.GrizzlyAdams[taskId].raceName == "Quara Scouts" then
								local scouts = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.QuaraConstrictorScoutCount + a - 1
								player:setStorageValue(scouts, player:getStorageValue(scouts) + 1)
							elseif tasks.GrizzlyAdams[taskId].raceName == "Underwater Quara" then
								local underwater = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.QuaraConstrictorCount + a - 1
								player:setStorageValue(underwater, player:getStorageValue(underwater) + 1)
							elseif tasks.GrizzlyAdams[taskId].raceName == "Nightmares" then
								local nightmares = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.NightmareCount + a - 1
								player:setStorageValue(nightmares, player:getStorageValue(nightmares) + 1)
							elseif tasks.GrizzlyAdams[taskId].raceName == "High Class Lizards" then
								local lizards = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.LizardChosenCount + a - 1
								player:setStorageValue(lizards, player:getStorageValue(lizards) + 1)
							elseif tasks.GrizzlyAdams[taskId].raceName == "Sea Serpents" then
								local serpents = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.SeaSerpentCount + a - 1
								player:setStorageValue(serpents, player:getStorageValue(serpents) + 1)
							elseif tasks.GrizzlyAdams[taskId].raceName == "Drakens" then
								local drakens = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.DrakenAbominationCount + a - 1
								player:setStorageValue(drakens, player:getStorageValue(drakens) + 1)
							end
						end
					end
				end
				local killAmount = player:getStorageValue(killCounter + taskId)
				player:setStorageValue(killCounter + taskId, killAmount + 1)
				player:setStorageValue(KILLSSTORAGE_BASE + taskId, player:getStorageValue(KILLSSTORAGE_BASE + taskId)) -- fake update quest tracker
			end
		end
		-- Minotaurs
		killCheck(player, targetName, Storage.Quest.U8_5.KillingInTheNameOf.BudrikMinos, 0, tasks.Budrik[1].creatures, Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.MinotaurCount, Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.MinotaurCount)
		-- Necromancers and Priestesses
		killCheck(player, targetName, Storage.Quest.U8_5.KillingInTheNameOf.LugriNecromancers, 0, tasks.Lugri[1].creatures, Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.NecromancerCount, Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.NecromancerCount)
		killCheck(player, targetName, Storage.Quest.U8_5.KillingInTheNameOf.LugriNecromancers, 3, tasks.Lugri[1].creatures, Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.NecromancerCount, Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.NecromancerCount)
		-- Green Djinns or Efreets
		killCheck(player, targetName, Storage.Quest.U8_5.KillingInTheNameOf.GreenDjinnTask, 0, tasks.Gabel[1].creatures, Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.GreenDjinnCount, Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.GreenDjinnCount)
		-- Blue Djinns or Marids
		killCheck(player, targetName, Storage.Quest.U8_5.KillingInTheNameOf.BlueDjinnTask, 0, tasks.Malor[1].creatures, Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.BlueDjinnCount, Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.BlueDjinnCount)
		-- Pirates
		killCheck(player, targetName, Storage.Quest.U8_5.KillingInTheNameOf.PirateTask, 0, tasks.RaymondStriker[1].creatures, Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.PirateMarauderCount, Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.PirateCount)
		-- Trolls
		killCheck(player, targetName, Storage.Quest.U8_5.KillingInTheNameOf.TrollTask, 0, tasks.DanielSteelsoul[1].creatures, Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.TrollCount, Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.TrollCount)
		-- Goblins
		killCheck(player, targetName, Storage.Quest.U8_5.KillingInTheNameOf.GoblinTask, 0, tasks.DanielSteelsoul[2].creatures, Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.GoblinCount, Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.GoblinCount)
		-- Rotworms
		killCheck(player, targetName, Storage.Quest.U8_5.KillingInTheNameOf.RotwormTask, 0, tasks.DanielSteelsoul[3].creatures, Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.RotwormCount, Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.RotwormCount)
		-- Cyclops
		killCheck(player, targetName, Storage.Quest.U8_5.KillingInTheNameOf.CyclopsTask, 0, tasks.DanielSteelsoul[4].creatures, Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.CyclopsCount, Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.CyclopsCount)
	end)
	return true
end

deathEvent:register()

local taskBoss = {
	[0] = "the snapper",
	[1] = "hide",
	[2] = "deathbine",
	[3] = "the bloodtusk",
	[4] = "shardhead",
	[5] = "esmeralda",
	[6] = "fleshcrawler",
	[7] = "ribstride",
	[8] = "the bloodweb",
	[9] = "thul",
	[10] = "the old widow",
	[11] = "hemming",
	[12] = "tormentor",
	[13] = "flameborn",
	[14] = "fazzrah",
	[15] = "tromphonyte",
	[16] = "sulphur scuttler",
	[17] = "bruise payne",
	[18] = "the many",
	[19] = "the noxious spawn",
	[20] = "gorgo",
	[21] = "stonecracker",
	[22] = "leviathan",
	[23] = "kerberos",
	[24] = "ethershreck",
	[25] = "paiz the pauperizer",
	[26] = "bretzecutioner",
	[27] = "zanakeph",
	[28] = "tiquandas revenge",
	[29] = "demodras",
	[30] = "necropharus",
	[31] = "the horned fox",
}

local bossKillCount = Storage.Quest.U8_5.KillingInTheNameOf.BossKillCount.SnapperCount

local bossDeathEvent = CreatureEvent("KillingInTheNameOfBossDeath")
function bossDeathEvent.onDeath(creature, _corpse, _lastHitKiller, mostDamageKiller)
	local targetName = creature:getName():lower()

	onDeathForParty(creature, mostDamageKiller, function(creature, player)
		for i, bossName in pairs(taskBoss) do
			if targetName == bossName then
				if player:getStorageValue(bossKillCount + i) == 0 then
					player:setStorageValue(bossKillCount + i, 1)
				end
				return true
			end
		end
	end)
	return true
end

bossDeathEvent:register()

-- Registration (fork adaptation, replaces canary's onStartup MonsterType pass)
local pawAndFurCreatureNames = {}
local pawAndFurBossNames = {}
for _, bossName in pairs(taskBoss) do
	pawAndFurBossNames[bossName] = true
	pawAndFurCreatureNames[bossName] = true
end
local function collectTaskCreatures(taskTable)
	if not taskTable then
		return
	end
	for _, entry in pairs(taskTable) do
		if entry.creatures then
			for _, creatureName in ipairs(entry.creatures) do
				pawAndFurCreatureNames[creatureName:lower()] = true
			end
		end
	end
end
collectTaskCreatures(tasks.GrizzlyAdams)
collectTaskCreatures(tasks.Budrik)
collectTaskCreatures(tasks.Lugri)
collectTaskCreatures(tasks.Gabel)
collectTaskCreatures(tasks.Malor)
collectTaskCreatures(tasks.RaymondStriker)
collectTaskCreatures(tasks.DanielSteelsoul)

-- NOTE: this fork has no MonsterEvent global in the creaturescript context
-- (bare MonsterEvent() is nil here and kills the whole file at load). Use the
-- same guarded idiom as custom_bestiary.lua / bounty_talisman.lua: the Event()
-- fallback is dispatched by data/events/scripts/monster.lua's Monster:onSpawn.
local pawAndFurSpawn = MonsterEvent and MonsterEvent("KillingInTheNameOfSpawn") or Event()
function pawAndFurSpawn.onSpawn(monster)
	local monsterName = monster:getName():lower()
	if pawAndFurCreatureNames[monsterName] then
		monster:registerEvent("KillingInTheNameOfMonsterDeath")
		if pawAndFurBossNames[monsterName] then
			monster:registerEvent("KillingInTheNameOfBossDeath")
		end
	end
	return true
end
pawAndFurSpawn:register()
