local internalNpcName = "Rachel"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 136,
	lookHead = 58,
	lookBody = 84,
	lookLegs = 86,
	lookFeet = 114,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

local itemsTable = {
	["potions"] = {
		{ itemName = "empty potion flask", clientId = 283, sell = 5 },
		{ itemName = "empty potion flask", clientId = 284, sell = 5 },
		{ itemName = "empty potion flask", clientId = 285, sell = 5 },
		{ itemName = "great health potion", clientId = 239, buy = 225 },
		{ itemid = 238, clientId = 238, buy = 158 },
		{ itemName = "great spirit potion", clientId = 7642, buy = 254 },
		{ itemName = "health potion", clientId = 266, buy = 50 },
		{ itemName = "mana potion", clientId = 268, buy = 56 },
		{ itemName = "strong health potion", clientId = 236, buy = 115 },
		{ itemName = "strong mana potion", clientId = 237, buy = 108 },
		{ itemName = "ultimate health potion", clientId = 7643, buy = 379 },
		{ itemName = "vial", clientId = 2874, sell = 5 },
	},
	["runes"] = {
		{ itemName = "avalanche rune", clientId = 3161, buy = 64 },
		{ itemName = "blank rune", clientId = 3147, buy = 10 },
		{ itemName = "chameleon rune", clientId = 3178, buy = 210 },
		{ itemName = "convince creature rune", clientId = 3177, buy = 80 },
		{ itemName = "cure poison rune", clientId = 3153, buy = 65 },
		{ itemName = "destroy field rune", clientId = 3148, buy = 15 },
		{ itemName = "energy field rune", clientId = 3164, buy = 38 },
		{ itemName = "energy wall rune", clientId = 3166, buy = 85 },
		{ itemName = "explosion rune", clientId = 3200, buy = 31 },
		{ itemName = "fire bomb rune", clientId = 3192, buy = 147 },
		{ itemName = "fire field rune", clientId = 3188, buy = 28 },
		{ itemName = "fire wall rune", clientId = 3190, buy = 61 },
		{ itemName = "great fireball rune", clientId = 3191, buy = 64 },
		{ itemName = "heavy magic missile rune", clientId = 3198, buy = 12 },
		{ itemName = "intense healing rune", clientId = 3152, buy = 95 },
		{ itemName = "light magic missile rune", clientId = 3174, buy = 4 },
		{ itemName = "poison field rune", clientId = 3172, buy = 21 },
		{ itemName = "poison wall rune", clientId = 3176, buy = 52 },
		{ itemName = "stalagmite rune", clientId = 3179, buy = 12 },
		{ itemName = "sudden death rune", clientId = 3155, buy = 162 },
		{ itemName = "ultimate healing rune", clientId = 3160, buy = 175 },
	},
	["wands"] = {
		{ itemName = "moonlight rod", clientId = 3070, buy = 1000 },
		{ itemName = "necrotic rod", clientId = 3069, buy = 5000 },
		{ itemName = "snakebite rod", clientId = 3066, buy = 500 },
		{ itemName = "terra rod", clientId = 3065, buy = 10000 },
		{ itemName = "wand of cosmic energy", clientId = 3073, buy = 10000 },
		{ itemName = "wand of decay", clientId = 3072, buy = 5000 },
		{ itemName = "wand of dragonbreath", clientId = 3075, buy = 1000 },
		{ itemName = "wand of vortex", clientId = 3074, buy = 500 },
	},
	-- NOTE: no "exercise weapons" category: its 6 modern clientIds
	-- (35283/35284/28556/28557/35289/35290) are absent from this fork's
	-- items.xml and the names do not exist there at all (0 hits) --
	-- exercise weapons are post-8.6 content with no 8.6 item or sprite.
	-- The category opened an empty shop window (prover 0/6 buy entries);
	-- dropped rather than invented. Do not re-add without 8.6 items.
	["others"] = {
		{ itemName = "spellwand", clientId = 651, sell = 299 },
	},
	["valuables"] = {
		{ itemName = "talon", clientId = 3034, sell = 320 },
	},
	["shields"] = {
		{ itemName = "spellbook", clientId = 3059, buy = 150 },
	},
}

npcConfig.shop = {}
for _, categoryTable in pairs(itemsTable) do
	for _, itemTable in ipairs(categoryTable) do
		table.insert(npcConfig.shop, itemTable)
	end
end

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

keywordHandler:addKeyword({ "magic" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Okay, then just browse through all of my wares.",
})

-- Ported from classic/legacy Rachel.lua + leak rachel.npc (FULL BEHAVIOUR Wave 2):
-- lore and rune-category dialogue. Shop structure (itemsTable -> npcConfig.shop) untouched.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the head alchemist of Carlin. I keep the secret recipies of our {ancestors}. Besides, I am selling mana and life fluids, spellbooks, wands, rods and runes." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am the illusterous Rachel, of course." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "{Time} is of no meaning to us {sorcerers}." })
keywordHandler:addKeyword({ "wisdom" }, StdModule.say, { npcHandler = npcHandler, text = "{Wisdom} arises from {patience}." })
keywordHandler:addKeyword({ "patience" }, StdModule.say, { npcHandler = npcHandler, text = "You have to free yourself from unpatience to learn the deeper secrets of {magic}." })
keywordHandler:addKeyword({ "ancestor" }, StdModule.say, { npcHandler = npcHandler, text = "We are a guild of old traditions and even older secrets." })
keywordHandler:addKeyword({ "sorcerer" }, StdModule.say, { npcHandler = npcHandler, text = "{Spells} are the minor parts that make a {sorcerer}. To be one is a state of mind, not of a full spellbook." })
keywordHandler:addKeyword({ "power" }, StdModule.say, { npcHandler = npcHandler, text = "{Power} is important, but it is just the way, not the ultimate {goal}." })
keywordHandler:addKeyword({ "goal" }, StdModule.say, { npcHandler = npcHandler, text = "This secrect will be taught you by life, not by me." })
keywordHandler:addKeyword({ "vocation" }, StdModule.say, { npcHandler = npcHandler, text = "Your {vocation} is your profession. There are four {vocations} in Tibia: {Sorcerers}, paladins, knights, and druids." })
keywordHandler:addKeyword({ "spell rune" }, StdModule.say, { npcHandler = npcHandler, text = "I sell missile runes, {explosive runes}, {field runes}, wall runes, {bomb runes}, {healing runes}, convince creature runes and chameleon runes." })
-- NOTE: "spell rune" MUST register before "spell": the matcher is substring
-- + first-registered-wins, so the later "spell" node used to swallow it
-- (prover: "spell rune" answered the "spell" line). Plain "spell" still
-- reaches the "spell" node below ("spell rune" is not a substring of it).
keywordHandler:addKeyword({ "spell" }, StdModule.say, { npcHandler = npcHandler, text = "I am too busy to teach you, ask in your guild about that." })
keywordHandler:addKeyword({ "spells" }, StdModule.say, { npcHandler = npcHandler, text = "I am too busy to teach you, ask in your guild about that." })
-- NOTE: no bare {"rune"} keyword -- substring matching would shadow her "runes" shop
-- category; the rune line is answered in creatureSayCallback after the category branch.
keywordHandler:addKeyword({ "missile rune" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you light {magic} missile runes, heavy {magic} missile runes and sudden death runes." })
keywordHandler:addKeyword({ "explosive runes" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you fireball runes, great fireball runes and explosion runes." })
keywordHandler:addKeyword({ "field runes" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you fire {field runes}, energy {field runes}, poison {field runes} and destroy {field runes}." })
keywordHandler:addKeyword({ "wall rune" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you fire wall runes, energy wall runes and poison wall runes." })
keywordHandler:addKeyword({ "bomb runes" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you firebomb runes." })
keywordHandler:addKeyword({ "healing runes" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you antidote runes, intense {healing runes} and ultimate {healing runes}." })
keywordHandler:addKeyword({ "wand of inferno" }, StdModule.say, { npcHandler = npcHandler, text = "Sorry, this wand contains {magic} far too powerful and we are afraid to store it here. I heard they have a few of these at the Edron academy though" })
keywordHandler:addKeyword({ "tempest rod" }, StdModule.say, { npcHandler = npcHandler, text = "Sorry, this rod contains {magic} far too powerful and we are afraid to store it here. I heard they have a few of these at the Edron academy though." })

-- Sorcerer greet (classic/legacy greetCallback + leak): brother/sister for sorcerers.
local function greetCallback(npc, creature)
	local player = Player(creature)
	if player and player:getVocation():getBaseId() == VOCATION.BASE_ID.SORCERER then
		if player:getSex() == PLAYERSEX_FEMALE then
			npcHandler:setMessage(MESSAGE_GREET, "Welcome back, sister |PLAYERNAME|!")
		else
			npcHandler:setMessage(MESSAGE_GREET, "Welcome back, brother |PLAYERNAME|!")
		end
	else
		npcHandler:setMessage(MESSAGE_GREET, "Welcome |PLAYERNAME|! Whats your need?")
	end
	return true
end
npcHandler:setCallback(CALLBACK_GREET, greetCallback)

local items = {
	[VOCATION.BASE_ID.SORCERER] = 3074,
	[VOCATION.BASE_ID.DRUID] = 3066,
}

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local categoryTable = itemsTable[message:lower()]
	local itemId = items[player:getVocation():getBaseId()]
	if MsgContains(message, "first rod") or MsgContains(message, "first wand") then
		if player:isMage() then
			if player:getStorageValue(Storage.FirstMageWeapon) == -1 then
				npcHandler:say("So you ask me for a {" .. ItemType(itemId):getName() .. "} to begin your adventure?", npc, creature)
				npcHandler:setTopic(playerId, 1)
			else
				npcHandler:say("What? I have already gave you one {" .. ItemType(itemId):getName() .. "}!", npc, creature)
			end
		else
			npcHandler:say("Sorry, you aren't a druid either a {sorcerer}.", npc, creature)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			player:addItem(itemId, 1)
			npcHandler:say("Here you are young adept, take care yourself.", npc, creature)
			player:setStorageValue(Storage.FirstMageWeapon, 1)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("The {names} of the rods are 'Snakebite Rod', 'Moonlight Rod', 'Volcanic Rod', 'Quagmire Rod', and '{Tempest Rod}'. Which one would you like to buy?", npc, creature)
		elseif npcHandler:getTopic(playerId) == 3 then
			npcHandler:say("The {names} of the wands are 'Wand of Vortex', 'Wand of Dragonbreath', 'Wand of Plague', 'Wand of Cosmic Energy' and '{Wand of Inferno}'. Which one would you like to buy?", npc, creature)
		elseif npcHandler:getTopic(playerId) == 4 then
			-- Vial/flask deposit (leak Topic=5): 5 gold each, same prices as her shop sell entries.
			-- Item ids verified by name in data/items/items.xml: vial 2874, empty potion flask 283/284/285.
			local count = player:getItemCount(2874) + player:getItemCount(283) + player:getItemCount(284) + player:getItemCount(285)
			if count > 0 then
				player:removeItem(2874, player:getItemCount(2874))
				player:removeItem(283, player:getItemCount(283))
				player:removeItem(284, player:getItemCount(284))
				player:removeItem(285, player:getItemCount(285))
				player:addMoney(count * 5)
				npcHandler:say(string.format("Here you are ... %d gold.", count * 5), npc, creature)
			else
				npcHandler:say("You don't have any empty vials!", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("Ok then.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) == 4 then
		npcHandler:say("Hmm, but please keep Tibia litter free.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and (npcHandler:getTopic(playerId) == 2 or npcHandler:getTopic(playerId) == 3) then
		npcHandler:say("Hmm, maybe next {time}.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif categoryTable then
		local remainingCategories = npc:getRemainingShopCategories(message:lower(), itemsTable)
		npcHandler:say("Of course, just browse through my wares. You can also look at " .. remainingCategories .. ".", npc, player)
		npc:openShopWindowTable(player, categoryTable)
	elseif MsgContains(message, "rune") then
		npcHandler:say("I sell blank runes and {spell} runes.", npc, creature)
	elseif MsgContains(message, "deposit") or MsgContains(message, "vial") or MsgContains(message, "flask") then
		-- Leak/classic vial deposit dialogue (mechanic under topic 4 above).
		npcHandler:say("I will pay you 5 gold for every empty vial. Ok?", npc, creature)
		npcHandler:setTopic(playerId, 4)
	elseif MsgContains(message, "rod") then
		npcHandler:say("Rods can be wielded by druids only and have a certain level requirement. There are five different rods, would you like to hear about them?", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif MsgContains(message, "wand") then
		npcHandler:say("Wands can be wielded by {sorcerers} only and have a certain level requirement. There are five different wands, would you like to hear about them?", npc, creature)
		npcHandler:setTopic(playerId, 3)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setMessage(MESSAGE_GREET, "Welcome |PLAYERNAME|! Whats your need?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "These impatient young brats!")
npcHandler:setMessage(MESSAGE_SENDTRADE, "Of course, just browse through my wares. Or do you want to look only at " .. GetFormattedShopCategoryNames(itemsTable) .. ".")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- On buy npc shop message
npcType.onBuyItem = function(npc, player, itemId, subType, amount, ignore, inBackpacks, totalCost)
	npc:sellItem(player, itemId, amount, subType, 0, ignore, inBackpacks)
end
-- On sell npc shop message
npcType.onSellItem = function(npc, player, itemId, subtype, amount, ignore, name, totalCost)
	player:sendTextMessage(MESSAGE_INFO_DESCR, string.format("Sold %ix %s for %i gold.", amount, name, totalCost))
end
-- On check npc shop message (look item)
npcType.onCheckItem = function(npc, player, clientId, subType) end

npcType:register(npcConfig)
