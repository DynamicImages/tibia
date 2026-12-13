local internalNpcName = "Paulie"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 128,
	lookHead = 78,
	lookBody = 86,
	lookLegs = 114,
	lookFeet = 116,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Don't forget to deposit your {money} here in the Global {Bank} before you head out for adventure.", yell = false },
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onMove = function(npc, creature, fromPosition, toPosition)
	npcHandler:onMove(npc, creature, fromPosition, toPosition)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

local count = {}

local function greetCallback(npc, creature)
	local playerId = creature:getId()
	local player = Player(creature)
	-- Mission 8: The Rookie Guard Quest
	if player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission08) == 1 then
		npcHandler:setMessage(MESSAGE_GREET, "Welcome |PLAYERNAME|! Special newcomer {offer}, today only! Deposit some {money} - or {deposit ALL} of your {money}! - and get 50 gold for free!")
	else
		npcHandler:setMessage(MESSAGE_GREET, "Yes? What may I do for you, |PLAYERNAME|? {Bank} business, perhaps?")
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	--Help
	if MsgContains(message, "bank account") then
		npcHandler:say({
			"Every Adventurer has one. \z
					The big advantage is that you can access your {money} in every branch of the World {Bank}! ...",
			"Would you like to know more about the {basic} {functions} of your {bank} {account}, the {advanced} {functions}, \z
					or are you already bored, perhaps?",
		}, npc, creature, 10)
		npcHandler:setTopic(playerId, 0)
		return true
		--Balance
	elseif MsgContains(message, "balance") then
		npcHandler:setTopic(playerId, 0)
		if player:getBankBalance() >= 100000000 then
			npcHandler:say("I think you must be one of the richest inhabitants in the world! \z
				Your {account} balance is " .. player:getBankBalance() .. " gold.", npc, creature)
			return true
		elseif player:getBankBalance() >= 10000000 then
			npcHandler:say("You have made ten millions and it still grows! Your {account} balance is \z
				" .. player:getBankBalance() .. " gold.", npc, creature)
			return true
		elseif player:getBankBalance() >= 1000000 then
			npcHandler:say("Wow, you have reached the magic number of a million gp!!! \z
				Your {account} balance is " .. player:getBankBalance() .. " gold!", npc, creature)
			return true
		elseif player:getBankBalance() >= 100000 then
			npcHandler:say("You certainly have made a pretty penny. Your {account} balance is \z
				" .. player:getBankBalance() .. " gold.", npc, creature)
			return true
		else
			npcHandler:say("Your {account} balance is " .. player:getBankBalance() .. " gold.", npc, creature)
			return true
		end
		--Deposit
	elseif MsgContains(message, "deposit") then
		count[playerId] = player:getMoney()
		if count[playerId] < 1 then
			npcHandler:say("You do not have enough gold.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return false
		elseif not isValidMoney(count[playerId]) then
			npcHandler:say("Sorry, but you can't deposit that much.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return false
		end
		if MsgContains(message, "all") then
			count[playerId] = player:getMoney()
			npcHandler:say("Would you really like to deposit " .. count[playerId] .. " gold?", npc, creature)
			npcHandler:setTopic(playerId, 2)
			return true
		else
			if string.match(message, "%d+") then
				count[playerId] = getMoneyCount(message)
				if count[playerId] < 1 then
					npcHandler:say("You do not have enough gold.", npc, creature)
					npcHandler:setTopic(playerId, 0)
					return false
				end
				npcHandler:say("Would you really like to deposit " .. count[playerId] .. " gold?", npc, creature)
				npcHandler:setTopic(playerId, 2)
				return true
			else
				npcHandler:say("Please tell me how much gold it is you would like to deposit.", npc, creature)
				npcHandler:setTopic(playerId, 1)
				return true
			end
		end
	elseif npcHandler:getTopic(playerId) == 1 then
		count[playerId] = getMoneyCount(message)
		if isValidMoney(count[playerId]) then
			npcHandler:say("Would you really like to deposit " .. count[playerId] .. " gold?", npc, creature)
			npcHandler:setTopic(playerId, 2)
			return true
		else
			npcHandler:say("You do not have enough gold.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
	elseif npcHandler:getTopic(playerId) == 2 then
		if MsgContains(message, "yes") then
			if player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission08) == 1 then
				-- Cheat-hardening 2026-12-13: bonus only on a deposit that
				-- actually succeeded (gold may have left inventory since
				-- the amount was quoted); unchecked return minted 50gp.
				if not player:depositMoney(count[playerId]) then
					npcHandler:say("You do not have enough gold.", npc, creature)
					npcHandler:setTopic(playerId, 0)
					return true
				end
				-- Bank.credit was never defined in this datapack
				-- (mortal proof 2026-12-13: lua error, bonus unpaid).
				player:setBankBalance(player:getBankBalance() + 50)
				npcHandler:say("Alright, we have added the amount of " .. count[playerId] .. " +50 gold to your {balance} - that is the {money} you deposited plus a bonus of 50 gold. \z
				Thank you! You can withdraw your {money} anytime.", npc, creature)
				player:setStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission08, 2)
				npcHandler:setTopic(playerId, 0)
				return false
			end
			if player:depositMoney(count[playerId]) then
				npcHandler:say("Alright, we have added the amount of " .. count[playerId] .. " gold to your {balance}. \z
				You can {withdraw} your {money} anytime you want to.", npc, creature)
			else
				npcHandler:say("You do not have enough gold.", npc, creature)
			end
		elseif MsgContains(message, "no") then
			npcHandler:say("As you wish. Is there something else I can do for you?", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
		return true
		--Withdraw
	elseif MsgContains(message, "withdraw") then
		if string.match(message, "%d+") then
			count[playerId] = getMoneyCount(message)
			if isValidMoney(count[playerId]) then
				npcHandler:say("Are you sure you wish to withdraw " .. count[playerId] .. " gold from your {bank} {account}?", npc, creature)
				npcHandler:setTopic(playerId, 7)
			else
				npcHandler:say("There is not enough gold on your {account}.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
			return true
		else
			npcHandler:say("Please tell me how much gold you would like to withdraw.", npc, creature)
			npcHandler:setTopic(playerId, 6)
			return true
		end
	elseif npcHandler:getTopic(playerId) == 6 then
		count[playerId] = getMoneyCount(message)
		if isValidMoney(count[playerId]) then
			npcHandler:say("Are you sure you wish to withdraw " .. count[playerId] .. " gold from your {bank} {account}?", npc, creature)
			npcHandler:setTopic(playerId, 7)
		else
			npcHandler:say("There is not enough gold on your {account}.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
		return true
	elseif npcHandler:getTopic(playerId) == 7 then
		if MsgContains(message, "yes") then
			if player:getFreeCapacity() >= getMoneyWeight(count[playerId]) then
				if not player:withdrawMoney(count[playerId]) then
					npcHandler:say("There is not enough gold on your {account}.", npc, creature)
				else
					npcHandler:say("Here you are, " .. count[playerId] .. " gold. \z
						Please let me know if there is something else I can do for you.", npc, creature)
				end
			else
				npcHandler:say(
					"Whoah, hold on, you have no room in your inventory to carry all those coins. \z
					I don't want you to drop it on the floor, maybe come back with a cart!",
					npc,
					creature
				)
			end
			npcHandler:setTopic(playerId, 0)
		elseif MsgContains(message, "no") then
			npcHandler:say("The customer is {king}! Come back anytime you want to if you wish to {withdraw} your {money}.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
		return true
		--Money exchange
	elseif MsgContains(message, "change gold") then
		npcHandler:say("How many platinum coins would you like to get?", npc, creature)
		npcHandler:setTopic(playerId, 14)
	elseif npcHandler:getTopic(playerId) == 14 then
		if getMoneyCount(message) < 1 then
			npcHandler:say("Sorry, you do not have enough gold coins.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		else
			count[playerId] = getMoneyCount(message)
			npcHandler:say("So you would like me to {change} " .. count[playerId] * 100 .. " of your gold \z
				coins into " .. count[playerId] .. " platinum coins?", npc, creature)
			npcHandler:setTopic(playerId, 15)
		end
	elseif npcHandler:getTopic(playerId) == 15 then
		if MsgContains(message, "yes") then
			if player:removeItem(3031, count[playerId] * 100) then
				player:addItem(3035, count[playerId])
				npcHandler:say("Here you are.", npc, creature)
			else
				npcHandler:say("Sorry, you do not have enough gold coins.", npc, creature)
			end
		else
			npcHandler:say("Well, can I {help} you with something else?", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "change platinum") then
		npcHandler:say("Would you like to {change} your platinum coins into gold or crystal?", npc, creature)
		npcHandler:setTopic(playerId, 16)
	elseif npcHandler:getTopic(playerId) == 16 then
		if MsgContains(message, "gold") then
			npcHandler:say("How many platinum coins would you like to {change} into gold?", npc, creature)
			npcHandler:setTopic(playerId, 17)
		elseif MsgContains(message, "crystal") then
			npcHandler:say("How many crystal coins would you like to get?", npc, creature)
			npcHandler:setTopic(playerId, 19)
		else
			npcHandler:say("Well, can I {help} you with something else?", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif npcHandler:getTopic(playerId) == 17 then
		if getMoneyCount(message) < 1 then
			npcHandler:say("Sorry, you do not have enough platinum coins.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		else
			count[playerId] = getMoneyCount(message)
			npcHandler:say("So you would like me to {change} " .. count[playerId] .. " of your platinum \z
				coins into " .. count[playerId] * 100 .. " gold coins for you?", npc, creature)
			npcHandler:setTopic(playerId, 18)
		end
	elseif npcHandler:getTopic(playerId) == 18 then
		if MsgContains(message, "yes") then
			if player:removeItem(3035, count[playerId]) then
				player:addItem(3031, count[playerId] * 100)
				npcHandler:say("Here you are.", npc, creature)
			else
				npcHandler:say("Sorry, you do not have enough platinum coins.", npc, creature)
			end
		else
			npcHandler:say("Well, can I {help} you with something else?", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 19 then
		if getMoneyCount(message) < 1 then
			npcHandler:say("Sorry, you do not have enough platinum coins.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		else
			count[playerId] = getMoneyCount(message)
			npcHandler:say("So you would like me to {change} " .. count[playerId] * 100 .. " of your platinum coins \z
				into " .. count[playerId] .. " crystal coins for you?", npc, creature)
			npcHandler:setTopic(playerId, 20)
		end
	elseif npcHandler:getTopic(playerId) == 20 then
		if MsgContains(message, "yes") then
			if player:removeItem(3035, count[playerId] * 100) then
				player:addItem(3043, count[playerId])
				npcHandler:say("Here you are.", npc, creature)
			else
				npcHandler:say("Sorry, you do not have enough platinum coins.", npc, creature)
			end
		else
			npcHandler:say("Well, can I {help} you with something else?", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "change crystal") then
		npcHandler:say("How many crystal coins would you like to {change} into platinum?", npc, creature)
		npcHandler:setTopic(playerId, 21)
	elseif npcHandler:getTopic(playerId) == 21 then
		if getMoneyCount(message) < 1 then
			npcHandler:say("Sorry, you do not have enough crystal coins.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		else
			count[playerId] = getMoneyCount(message)
			npcHandler:say("So you would like me to {change} " .. count[playerId] .. " of your crystal coins \z
				into " .. count[playerId] * 100 .. " platinum coins for you?", npc, creature)
			npcHandler:setTopic(playerId, 22)
		end
	elseif npcHandler:getTopic(playerId) == 22 then
		if MsgContains(message, "yes") then
			if player:removeItem(3043, count[playerId]) then
				player:addItem(3035, count[playerId] * 100)
				npcHandler:say("Here you are.", npc, creature)
			else
				npcHandler:say("Sorry, you do not have enough crystal coins.", npc, creature)
			end
		else
			npcHandler:say("Well, can I {help} you with something else?", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setMessage(MESSAGE_FAREWELL, "Have a nice day.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Have a nice day.")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
-- Classic flavour keywords ported from data/npc/scripts/Paulie.lua
-- (the classic the crystal shadows). The bank itself stays the
-- crystal's parseBank callback; these answer everything around it.
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = 'I\'m {Paulie}.' })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = 'I\'m still a {bank} clerk-in-training. They say I can work on the {mainland} of Tibia once I have proven myself!' })
keywordHandler:addKeyword({ "transfer" }, StdModule.say, { npcHandler = npcHandler, text = 'I\'m afraid this service is not available to you until you reach {mainland}.' })
keywordHandler:addKeyword({ "change" }, StdModule.say, { npcHandler = npcHandler, text = 'There are three different coin types in Tibia: 100 gold coins equal 1 platinum coin, 100 platinum coins equal 1 crystal coin. For example, if you like to {change} 100 gold coins into 1 platinum coin, simply say \'{change gold}\' and then \'1 platinum\'.' })
keywordHandler:addKeyword({ "advanced" }, StdModule.say, { npcHandler = npcHandler, text = 'Once you are on the Tibian {mainland}, you can access new {functions} of your {bank} {account}, such as transferring {money} to other players safely or taking part in house auctions.' })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = 'HAIL TO THE {KING}!' })
keywordHandler:addKeyword({ "academy" }, StdModule.say, { npcHandler = npcHandler, text = 'The {academy} is the big stone building in the town centre. When you are ready to leave {Rookgaard}, you should visit the {oracle} there.' })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = 'It\'s exactly |{TIME}|.' })
keywordHandler:addKeyword({ "temple" }, StdModule.say, { npcHandler = npcHandler, text = 'The {temple} is south of the city. Go there and talk to {Cipfried} if you are in dire need of healing.' })
keywordHandler:addKeyword({ "mainland" }, StdModule.say, { npcHandler = npcHandler, text = 'I\'m looking forward to work on the {mainland}. The great Tibian cities are so much more interesting than this little village of {Rookgaard}.' })
keywordHandler:addKeyword({ "rookgaard" }, StdModule.say, { npcHandler = npcHandler, text = 'What a godforsaken place! Well, at least there are no criminals robbing the {bank} which would be - me. <gulp>' })
keywordHandler:addKeyword({ "premium" }, StdModule.say, { npcHandler = npcHandler, text = 'Another excellent way of investing your {money}.' })
keywordHandler:addKeyword({ "trade" }, StdModule.say, { npcHandler = npcHandler, text = 'I don\'t {trade}. Ask the shop owners for a {trade} instead. I can only {help} you with your {bank account}.' })
-- Trade-refusal aliases (Phase 3 Worker B, transferred from the legacy
-- mirror data/npc/scripts/Paulie.lua). CORRECTION NOTE: the crystal file
-- had NO alias set on 'trade' at all — not even the mirror's singular
-- 'potion'. B's mirror fix was sword + potions; the equivalent crystal
-- fix restores the full 13-keyword transcript trade-refusal set, so all
-- of sell/buy/wares/offer/stuff/weapon/armor/sword/shield/equip/food/
-- potion/potions reach the refusal instead of silence. None of these
-- words is another crystal keyword or a bank-callback word here.
keywordHandler:addAliasKeyword({ "offer" })
keywordHandler:addAliasKeyword({ "potion" })
keywordHandler:addAliasKeyword({ "sell" })
keywordHandler:addAliasKeyword({ "buy" })
keywordHandler:addAliasKeyword({ "stuff" })
keywordHandler:addAliasKeyword({ "wares" })
keywordHandler:addAliasKeyword({ "weapon" })
keywordHandler:addAliasKeyword({ "equip" })
keywordHandler:addAliasKeyword({ "food" })
keywordHandler:addAliasKeyword({ "armor" })
keywordHandler:addAliasKeyword({ "shield" })
keywordHandler:addAliasKeyword({ "sword" })
keywordHandler:addAliasKeyword({ "potions" })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, text = 'Every Tibian has a {bank} {account}. You can {deposit} your gold in one {bank} and {withdraw} it from the same or any other Tibian {bank}. Ask me for your {balance} to learn how much {money} you\'ve already saved. There are also {advanced} {functions}.' })
-- Rookgaard leak-less audit: restore the legacy mirror's help aliases
-- (wiki .br pair 30 keywords: functions,account,help). Substring matching
-- means 'function' also answers 'functions'. NOTE: keywords run before
-- CALLBACK_MESSAGE_DEFAULT, so the exact phrase 'bank account' now
-- answers this help text (alias node precedes the 'bank' node) — the
-- legacy mirror behaves the same way; no serving text changed.
keywordHandler:addAliasKeyword({ "function" })
keywordHandler:addAliasKeyword({ "account" })
keywordHandler:addKeyword({ "bank" }, StdModule.say, { npcHandler = npcHandler, text = 'You can {deposit} and {withdraw} {money} from your {bank account} here. I can also {change} {money} for you.' })
-- Rookgaard leak-less audit: restore the legacy mirror's bank alias
-- (wiki .br pair 29 keywords: money,bank).
keywordHandler:addAliasKeyword({ "money" })
keywordHandler:addKeyword({ "zerbrus" }, StdModule.say, { npcHandler = npcHandler, text = 'Thank god that guy guards our bridge. Without him, I believe all sorts of critters would storm the {bank}!' })
-- Rookgaard leak-less audit: restore the legacy mirror's zerbrus alias
-- (wiki .br pair 16 keywords: dallheim,zerbrus).
keywordHandler:addAliasKeyword({ "dallheim" })
keywordHandler:addKeyword({ "al dee" }, StdModule.say, { npcHandler = npcHandler, text = 'He {sells} general equipment such as ropes or torches.' })
keywordHandler:addKeyword({ "amber" }, StdModule.say, { npcHandler = npcHandler, text = '<blushes> It\'s making me nervous to have her around my working place all the {time}. Actually it\'s distracting, but I can\'t say why.' })
keywordHandler:addKeyword({ "billy" }, StdModule.say, { npcHandler = npcHandler, text = 'A fine cook and farmer.' })
keywordHandler:addKeyword({ "willie" }, StdModule.say, { npcHandler = npcHandler, text = 'He\'s incredibly rude! I don\'t know what I\'ve done to him. Well, he {buys} and {sells} {food}.' })
keywordHandler:addKeyword({ "tom" }, StdModule.say, { npcHandler = npcHandler, text = 'He\'s the local tanner. You could try selling fresh corpses or leather to him and then bring the earnt {money} to our {bank}.' })
keywordHandler:addKeyword({ "seymour" }, StdModule.say, { npcHandler = npcHandler, text = 'A well-educated man.' })
keywordHandler:addKeyword({ "zirella" }, StdModule.say, { npcHandler = npcHandler, text = 'She\'s a nice old lady, but I guess she prefers keeping her savings in one of her socks. She never comes to my {bank}.' })
keywordHandler:addKeyword({ "santiago" }, StdModule.say, { npcHandler = npcHandler, text = 'Just a fisherman living outside the village.' })
keywordHandler:addKeyword({ "paulie" }, StdModule.say, { npcHandler = npcHandler, text = 'That\'s me, in all my beauty! <coughs>' })
keywordHandler:addKeyword({ "oracle" }, StdModule.say, { npcHandler = npcHandler, text = 'You can find the {oracle} on the top floor of the {academy}, just above {Seymour}. Go there when you are level 8.' })
keywordHandler:addKeyword({ "obi" }, StdModule.say, { npcHandler = npcHandler, text = 'He {sells} {weapons}. His shop is south west of town, close to the {temple}.' })
keywordHandler:addKeyword({ "norma" }, StdModule.say, { npcHandler = npcHandler, text = 'Going to her bar is not so much my cup of tea... I prefer reading a good book about economy.' })
keywordHandler:addKeyword({ "loui" }, StdModule.say, { npcHandler = npcHandler, text = 'I don\'t know that guy.' })
keywordHandler:addKeyword({ "lily" }, StdModule.say, { npcHandler = npcHandler, text = '{Lily} {sells} {potions} in the South of town.' })
keywordHandler:addKeyword({ "lee\'delle" }, StdModule.say, { npcHandler = npcHandler, text = 'Her shop is on the {premium} side of town. She has really good {offers}.' })
keywordHandler:addKeyword({ "hyacinth" }, StdModule.say, { npcHandler = npcHandler, text = 'Hm, I\'ve never seen him. He\'s supposed to be a druid.' })
keywordHandler:addKeyword({ "dixi" }, StdModule.say, { npcHandler = npcHandler, text = 'She\'s {Obi\'s} granddaughter and deals with {armors} and {shields}. Her shop is southwest of town, close to the {temple}.' })
keywordHandler:addKeyword({ "cipfried" }, StdModule.say, { npcHandler = npcHandler, text = 'He guards the {temple} and can heal you if you are badly injured or poisoned.' })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
