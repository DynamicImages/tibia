local config = {
	[5908] = {
		-- Minotaurs
		[4272] = {chance = 7000, newItem = 5878, after = 4012}, -- minotaur
		[5969] = {chance = 7000, newItem = 5878, after = 4012}, -- minotaur, after being killed
		[4052] = {chance = 7000, newItem = 5878, after = 4053}, -- minotaur archer
		[5982] = {chance = 7000, newItem = 5878, after = 4053}, -- minotaur archer, after being killed
		[4047] = {chance = 7000, newItem = 5878, after = 4048}, -- minotaur mage
		[5981] = {chance = 7000, newItem = 5878, after = 4048}, -- minotaur mage, after being killed
		[4057] = {chance = 7000, newItem = 5878, after = 4058}, -- minotaur guard
		[5983] = {chance = 7000, newItem = 5878, after = 4058}, -- minotaur guard, after being killed

		-- Low Class Lizards
		[4324] = {chance = 6000, newItem = 5876, after = 4325}, -- lizard sentinel
		[6040] = {chance = 6000, newItem = 5876, after = 4325}, -- lizard sentinel, after being killed
		[4327] = {chance = 6000, newItem = 5876, after = 4328}, -- lizard snakecharmer
		[6041] = {chance = 6000, newItem = 5876, after = 4328}, -- lizard snakecharmer, after being killed
		[4321] = {chance = 6000, newItem = 5876, after = 4322}, -- lizard templar
		[4239] = {chance = 6000, newItem = 5876, after = 4322}, -- lizard templar, after being killed

		-- High Class Lizards
		[10368] = {chance = 10000, newItem = 5876, after = 10369}, -- lizard chosen,
		[10371] = {chance = 10000, newItem = 5876, after = 10369}, -- lizard chosen, after being killed
		[10360] = {chance = 10000, newItem = 5876, after = 10361}, -- lizard dragon priest
		[10363] = {chance = 10000, newItem = 5876, after = 10361}, -- lizard dragon priest, after being killed
		[10352] = {chance = 10000, newItem = 5876, after = 10353}, -- lizard high guard
		[10355] = {chance = 10000, newItem = 5876, after = 10353}, -- lizard high guard, after being killed
		[10364] = {chance = 10000, newItem = 5876, after = 10365}, -- lizard zaogun
		[10367] = {chance = 10000, newItem = 5876, after = 10365}, -- lizard zaogun, after being killed

		-- Dragon
		[4286] = {chance = 5000, newItem = 5877, after = 4287},
		[5973] = {chance = 5000, newItem = 5877, after = 4287}, -- after being killed

		-- Dragon Lord
		[4062] = {chance = 5000, newItem = 5948, after = 4063},
		[5984] = {chance = 5000, newItem = 5948, after = 4063}, -- after being killed

		-- Behemoth
		[4112] = {chance = 10000, newItem = 5893, after = 4113},
		[5999] = {chance = 10000, newItem = 5893, after = 4113}, -- after being killed

		-- Bone Beast
		[4212] = {chance = 6000, newItem = 5925, after = 4213},
		[6030] = {chance = 6000, newItem = 5925, after = 4213}, -- after being killed

		-- Piece of Marble Rock
		[10426] = {
			{
				chance = 530,
				newItem = 10429,
				desc = "This little figurine of a goddess was masterfully sculpted by |PLAYERNAME|."
			}, {
				chance = 9600,
				newItem = 10428,
				desc = "This little figurine made by |PLAYERNAME| has some room for improvement."
			}, {
				chance = 24000,
				newItem = 10427,
				desc = "This shoddy work was made by |PLAYERNAME|."
			}
		},

		-- Ice Cube
		[7441] = {chance = 22000, newItem = 7442},
		[7442] = {chance = 4800, newItem = 7444},
		[7444] = {chance = 900, newItem = 7445},
		[7445] = {chance = 40, newItem = 7446}
	},
	[5942] = {
		-- Demon
		[4097] = {chance = 3000, newItem = 5906, after = 4098},
		[5995] = {chance = 3000, newItem = 5906, after = 4098}, -- after being killed

		-- Vampires
		[4137] = {chance = 6000, newItem = 5905, after = 4138}, -- vampire
		[6006] = {chance = 6000, newItem = 5905, after = 4138}, -- vampire, after being killed
		[8738] = {chance = 6000, newItem = 5905, after = 8742}, -- vampire bride
		[8744] = {chance = 6000, newItem = 5905, after = 8742} -- vampire bride, after being killed
	}
}

local skinning = Action()

local function getCharmToolBonuses(player, target)
	if CustomBestiary and CustomBestiary.getToolCharmBonuses and target then
		return CustomBestiary.getToolCharmBonuses(player, target.itemid)
	end
	return { scavenge = 0, scavengeCharmId = 0, gut = 0, gutCharmId = 0 }
end

local function notifyCharmActivated(player, charmId)
	if not player or not charmId or charmId <= 0 then
		return
	end
	if MiscAnalyzer and MiscAnalyzer.sendCharm and MiscAnalyzer.sendCharm(player, charmId) then
		return
	end
	if player.sendCharmActivated then
		player:sendCharmActivated(charmId)
	end
end

local function getEffectiveChance(chance, bonuses)
	chance = tonumber(chance) or 0
	local scavengeBonus = tonumber(bonuses.scavenge) or 0
	if scavengeBonus > 0 then
		chance = math.floor(chance * (1 + scavengeBonus / 100))
	end
	return math.min(chance, 100000)
end

local function getProductAmount(amount, bonuses)
	amount = amount or 1
	local gutBonus = tonumber(bonuses.gut) or 0
	if gutBonus <= 0 then
		return amount, 0
	end

	local extra = amount * gutBonus / 100
	local extraAmount = math.floor(extra)
	if math.random() < (extra - extraAmount) then
		extraAmount = extraAmount + 1
	end
	return amount + extraAmount, extraAmount
end

function skinning.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	-- An Interest In Botany Quest (Canary data-otservbr-global
	-- scripts/actions/tools/skinning.lua, retrieved not invented):
	-- obsidian knife (5908) on the two rare Zao plants while carrying
	-- Rabaz' Botany Almanach (11699). Plant 10735 advances Questline
	-- (42964) 1 -> 2, plant 10697 advances 2 -> 3; Rabaz' turn-in
	-- fires at 3. The old botany_sampling.lua (deleted with this fix)
	-- targeted AIDs 15103/15104, used almanach 12655 (not in
	-- items.xml) and a private counter 600525, so it could never meet
	-- Rabaz' Questline-gated dialogue; it also registered id 5908,
	-- conflicting with this file's skinning registration.
	if item.itemid == 5908 and target and target:isItem() then
		local targetId = target:getId()
		local questline = Storage.Quest.U8_6.AnInterestInBotany.Questline
		if targetId == 10735 and player:getItemCount(11699) > 0 and
			player:getStorageValue(questline) == 1 then
			player:say("The plant feels cold but dry and very soft. You streak the plant gently with your knife and put a fragment in the almanach.", TALKTYPE_MONSTER_SAY)
			player:setStorageValue(questline, 2)
			return true
		elseif targetId == 10697 and player:getItemCount(11699) > 0 and
			player:getStorageValue(questline) == 2 then
			player:say("You cut a leaf from a branch and put it in the almanach. It smells strangely sweet and awfully bitter at the same time.", TALKTYPE_MONSTER_SAY)
			player:setStorageValue(questline, 3)
			return true
		end
	end
	-- Mutated Pumpkin skinning (2026-12-13): obsidian knife on slain
	-- mutated pumpkin (8133). Era otservme/otx2 reward table converted
	-- by name, cumulative thresholds. Catalog: 100% success, corpse
	-- does not degrade, once per participant -- participant tracking
	-- does not exist here, so once per player per year (storage
	-- 600710 = year claimed). Corpse intentionally NOT transformed.
	if item.itemid == 5908 and target and target:isItem() and target:getId() == 8133 then
		local year = tonumber(os.date("%Y"))
		if player:getStorageValue(600710) == year then
			player:sendCancelMessage("You have already claimed your Halloween reward this year.")
			return true
		end
		local rewards = {
			{ 5000, 123, 1 }, -- toy mouse
			{ 10000, 653, 1 }, -- costume bag
			{ 20000, 6491, 1 }, -- bat decoration
			{ 30000, 8032, 1 }, -- spiderwebs
			{ 45000, 3594, 1 }, -- pumpkin
			{ 60000, 2977, 1 }, -- pumpkinhead
			{ 90000, 8177, 50 }, -- yummy gummy worm
		}
		local roll = math.random(1, 100000)
		for _, reward in ipairs(rewards) do
			if roll <= reward[1] then
				player:addItem(reward[2], reward[3])
				break
			end
		end
		player:setStorageValue(600710, year)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_GREEN)
		return true
	end
	local skin = config[item.itemid][target.itemid]
	if not skin then
		player:sendCancelMessage(RETURNVALUE_NOTPOSSIBLE)
		return true
	end
	local randomChance = math.random(1, 100000)
	local charmBonuses = getCharmToolBonuses(player, target)
	local effect = CONST_ME_MAGIC_GREEN
	local transform = true
	if type(skin[1]) == "table" then
		local added = false
		for _, skinChild in ipairs(skin) do
			if randomChance <= getEffectiveChance(skinChild.chance, charmBonuses) then
				if target.itemid == 10426 then
					local marble = player:addItem(skinChild.newItem, skinChild.amount or 1)
					if marble then
						marble:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION,
						                    skinChild.desc:gsub("|PLAYERNAME|", player:getName()))
					end
					if skinChild.newItem == 10429 then
						player:addAchievement("Marblelous")
						player:addAchievementProgress("Marble Madness", 5)
					end
					effect = CONST_ME_HITAREA
					target:remove()
					added = true
				else
					target:transform(skinChild.newItem, skinChild.amount or 1)
					effect = CONST_ME_HITAREA
					added = true
				end
				notifyCharmActivated(player, charmBonuses.scavengeCharmId)
				break
			end
		end

		if not added and target.itemid == 10426 then
			effect = CONST_ME_HITAREA
			player:say("Your attempt at shaping that marble rock failed miserably.",
			           TALKTYPE_MONSTER_SAY)
			transform = false
			target:remove()
		end
	elseif randomChance <= getEffectiveChance(skin.chance, charmBonuses) then
		if table.contains({7441, 7442, 7444, 7445}, target.itemid) then
			if skin.newItem == 7446 then
				player:addAchievement("Ice Sculptor")
				player:addAchievementProgress("Cold as Ice", 10)
			end
			notifyCharmActivated(player, charmBonuses.scavengeCharmId)
			target:transform(skin.newItem, 1)
			effect = CONST_ME_HITAREA
		else
			if table.contains({5906, 5905}, skin.newItem) then
				player:addAchievementProgress("Ashes to Dust", 500)
			else
				player:addAchievementProgress("Skin-Deep", 500)
			end
			local amount, extraAmount = getProductAmount(skin.amount or 1, charmBonuses)
			notifyCharmActivated(player, charmBonuses.scavengeCharmId)
			if extraAmount > 0 then
				notifyCharmActivated(player, charmBonuses.gutCharmId)
			end
			player:addItem(skin.newItem, amount)
		end
	else
		if table.contains({7441, 7442, 7444, 7445}, target.itemid) then
			player:say("The attempt of sculpting failed miserably.", TALKTYPE_MONSTER_SAY)
			effect = CONST_ME_HITAREA
			target:remove()
		else
			effect = CONST_ME_BLOCKHIT
		end
	end
	if transform then
		target:transform(
			skin.after or target:getType():getDecayId() or target.itemid + 1)
	else
		target:remove()
	end
	if toPosition.x == CONTAINER_POSITION then toPosition = player:getPosition() end
	toPosition:sendMagicEffect(effect)
	return true
end

skinning:id(5908, 5942)
skinning:register()
