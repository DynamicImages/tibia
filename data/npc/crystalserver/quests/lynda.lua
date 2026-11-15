local internalNpcName = "Lynda"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 138,
	lookHead = 79,
	lookBody = 81,
	lookLegs = 67,
	lookFeet = 95,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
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

-- STAGED REPLACEMENT for data/npc/crystalserver/quests/lynda.lua
-- (Kissing a Pig Quest, mission "Ice cream for Lynda", 8.10).
-- Served Lynda had wedding/healing/addon content only; the only
-- "kiss" line was the wedding "You may now kiss your bride."
-- Added here (diff = this header + the "ice cream" branch + the
-- topic-10 "yes" handling, nothing else): "ice cream" -> the
-- transcript question "Are you saying you have ... some Venorean
-- ice cream for me???" (topic 10); "yes" (topic 10) -> if the player
-- carries the melting Venorean cone (item 7372, decay 120s = the
-- spoiler's 2-minute melt; Boozer sells clientId 229 @ 10 gp --
-- prover shop_buy must confirm 229 maps to 7372, see PROOF.md):
-- remove it, transcript thank-you lines, Lynda flag = 1. "Yes"
-- without the cone repeats the question (GT text reuse). Once the
-- flag is set, "ice cream" gets no further response (no repeat
-- dialogue recorded).
-- Storages (see NOTES.md patch): U8_1.KissingAPig.Lynda (41363).

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	-- Healing service (ported from the legacy script).
	if MsgContains(message, "heal") or MsgContains(message, "help") then
		if player:getCondition(CONDITION_FIRE) then
			npcHandler:say("You are burning. I will help you.", npc, creature)
			player:removeCondition(CONDITION_FIRE)
			player:getPosition():sendMagicEffect(CONST_ME_MAGIC_RED)
		elseif player:getCondition(CONDITION_POISON) then
			npcHandler:say("You are poisoned. I will help you.", npc, creature)
			player:removeCondition(CONDITION_POISON)
			player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
		elseif player:getHealth() < 40 then
			npcHandler:say("You are looking really bad. Let me heal your wounds.", npc, creature)
			player:addHealth(40 - player:getHealth())
			-- FIXLANE item 3: a synchronous sendMagicEffect inside an NPC
			-- onSay callback never reaches the wire (C++ returns true, no
			-- 0x83 packet); the same call from a later tick delivers.
			-- Send it delayed, re-looking the player up by id so a logout
			-- inside the delay cannot touch a stale object.
			local pid = player:getId()
			addEvent(function()
				local p = Player(pid)
				if p then
					p:getPosition():sendMagicEffect(CONST_ME_ENERGYHIT)
				end
			end, 500)
		else
			npcHandler:say("You aren't looking that bad. Sorry, I can't help you. But if you are looking for additional protection you should go on the {pilgrimage} of {ashes}.", npc, creature)
		end
	end

	if MsgContains(message, "angelina") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand) == 1 then
			npcHandler:say({
				"Angelina had been imprisoned? My, these are horrible {news}, but I am so glad to hear that she is safe now. ...",
				"I will happily carry out her wish and reward you, but I fear I need some important ingredients for my {blessing} spell first. ...",
				"Will you gather them for me?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "wand") or MsgContains(message, "rod") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand) == 2 then
			npcHandler:say("Did you bring a sample of each wand and each rod with you?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		end
	elseif MsgContains(message, "sulphur") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand) == 3 then
			npcHandler:say("Did you obtain 10 ounces of magic sulphur?", npc, creature)
			npcHandler:setTopic(playerId, 4)
		end
	elseif MsgContains(message, "soul stone") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand) == 4 then
			npcHandler:say("Were you actually able to retrieve the Necromancer's soul stone?", npc, creature)
			npcHandler:setTopic(playerId, 5)
		end
	elseif MsgContains(message, "ankh") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand) == 5 then
			npcHandler:say("Am I sensing enough holy energy from ankhs here?", npc, creature)
			npcHandler:setTopic(playerId, 6)
		end
	elseif MsgContains(message, "ritual") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand) == 6 then
			if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWandTimer) < os.time() then
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand, 7)
				player:addOutfitAddon(141, 1) --female summoner addon
				player:addOutfitAddon(130, 1) --male mage addon
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				npcHandler:say("I'm glad to tell you that I have finished the ritual, |PLAYERNAME|. Here is your new wand. I hope you carry it proudly for everyone to see..", npc, creature)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("Please let me focus for a while, |PLAYERNAME|.", npc, creature)
			end
		end
	elseif MsgContains(message, "ice cream") then
		if player:getStorageValue(Storage.Quest.U8_1.KissingAPig.Lynda) ~= 1 then
			npcHandler:say("Are you saying you have ... some Venorean ice cream for me???", npc, creature)
			npcHandler:setTopic(playerId, 10)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 10 then
			if player:removeItem(7372, 1) then
				npcHandler:say({
					"Oh, that is marvellous. Thank you very much. You know, I just LOVE ice cream! Of course it can't be compared to the love to the {gods} ...",
					"To truly love is pure happiness of heart and soul. <She tells you much about pure love and devotion. You learn a lot for life.>",
				}, npc, creature)
				player:setStorageValue(Storage.Quest.U8_1.KissingAPig.Lynda, 1)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("Are you saying you have ... some Venorean ice cream for me???", npc, creature)
			end
		elseif npcHandler:getTopic(playerId) == 1 then
			npcHandler:say({
				"Thank you, I promise that your efforts won't be in vain! Listen closely now: First, I need a sample of five druid rods and five sorcerer wands. ...",
				"I need a snakebite rod, a moonlight rod, a necrotic rod, a terra rod and a hailstorm rod. Then, I need a wand of vortex, a wand of dragonbreath ...",
				"... a wand of decay, a wand of cosmic energy and a wand of inferno. Please bring them all at once so that their energy will be balanced. ...",
				"Secondly, I need 10 ounces of magic sulphur. It can absorb the elemental energy of all the wands and rods and bind it to something else. ...",
				"Next, I will need a soul stone. These can be used as a vessel for energy, {evil} as well as {good}. They are rarely used nowaday though. ...",
				"Lastly, I need a lot of holy energy. I can extract it from ankhs, but only a small amount each {time}. I will need about 20 ankhs. ...",
				"Did you understand everything I told you and will help me with my {blessing}?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("Alright then. Come back to with a sample of all five wands and five rods, please.", npc, creature)
			player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand, 2)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 3 then
			if player:getItemCount(3065) > 0 and player:getItemCount(3066) > 0 and player:getItemCount(3067) > 0 and player:getItemCount(3069) > 0 and player:getItemCount(3070) > 0 and player:getItemCount(3071) > 0 and player:getItemCount(3072) > 0 and player:getItemCount(3073) > 0 and player:getItemCount(3074) > 0 and player:getItemCount(3075) > 0 then
				npcHandler:say("Thank you, that must have been a lot to carry. Now, please bring me 10 ounces of magic sulphur.", npc, creature)
				player:removeItem(3065, 1)
				player:removeItem(3066, 1)
				player:removeItem(3067, 1)
				player:removeItem(3069, 1)
				player:removeItem(3070, 1)
				player:removeItem(3071, 1)
				player:removeItem(3072, 1)
				player:removeItem(3073, 1)
				player:removeItem(3074, 1)
				player:removeItem(3075, 1)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand, 3)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 4 then
			if player:removeItem(5904, 10) then
				npcHandler:say("Very {good}. I will immediately start to prepare the ritual and extract the elemental energy from the wands and rods. Please bring me the Necromancer's soul stone now.", npc, creature)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand, 4)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 5 then
			if player:removeItem(5809, 1) then
				npcHandler:say("You have found a rarity there, |PLAYERNAME|. This will become the tip of your blessed wand. Please bring me 20 ankhs now to complete the ritual.", npc, creature)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand, 5)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 6 then
			if player:removeItem(3077, 20) then
				npcHandler:say("The ingredients for the ritual are complete! I will start to prepare your blessed wand, but I have to medidate first. Please come back later to hear how the ritual went.", npc, creature)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand, 6)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWandTimer, os.time() + 10800)
				npcHandler:setTopic(playerId, 0)
			end
		end
	end
end

local function tryEngage(npc, creature, message, keywords, parameters, node)
	local player = Player(creature)
	local playerStatus = getPlayerMarriageStatus(player:getGuid())
	local playerSpouse = getPlayerSpouse(player:getGuid())
	if playerStatus == MARRIED_STATUS then -- check if the player is already married
		npcHandler:say("You are already married to {" .. player:getName() .. "}.", npc, creature)
	elseif playerStatus == PROPOSED_STATUS then --check if the player already made a proposal to some1 else
		npcHandler:say("You already made a wedding proposal to {" .. player:getName() .. "}. You can always {remove} the proposal by saying {remove} proposal.", npc, creature)
	else
		local candidate = getPlayerGUIDByName(message)
		if candidate == 0 then -- check if there is actually a player called like this
			npcHandler:say("A player with this {name} does not exist.", npc, creature)
		elseif candidate == player:getGuid() then -- if it's himself, cannot marry
			npcHandler:say("You REALLY want to {marry} yourself? c'mon, be serious.", npc, creature)
		else
			if player:getItemCount(ITEM_WEDDING_RING) == 0 or player:getItemCount(9586) == 0 then -- check for items (wedding ring and outfit box)
				npcHandler:say("As I said, you need a wedding ring and the wedding outfit box in order to {marry}.", npc, creature)
			else
				local candidateStatus = getPlayerMarriageStatus(candidate)
				local candidateSpouse = getPlayerSpouse(candidate)
				if candidateStatus == MARRIED_STATUS then -- if the player you want to marry is already married and to whom
					npcHandler:say("{" .. getPlayerNameById(candidate) .. "} is already married to {" .. getPlayerNameById(candidateSpouse) .. "}.", npc, creature)
				elseif candidateStatus == PROPACCEPT_STATUS then -- if the player you want to marry is already going to marry some1 else
					npcHandler:say("{" .. getPlayerNameById(candidate) .. "} is already engaged to {" .. getPlayerNameById(candidateSpouse) .. "} and they will going to {marry} soon.", npc, creature)
				elseif candidateStatus == PROPOSED_STATUS then -- if he/she already made a proposal to some1
					if candidateSpouse == player:getGuid() then -- if this someone is you.
						-- if this some1 is not you
						npcHandler:say("Since both of you are willing to {marry}, I accept to celebrate your marriage, go prepare yourself, and tell me when you are ready for the {celebration}", npc, creature)
						player:removeItem(ITEM_WEDDING_RING, 1)
						player:removeItem(9586, 1) -- wedding outfit box
						player:addOutfit(329) --Wife
						player:addOutfit(328) --Husb
						setPlayerMarriageStatus(player:getGuid(), PROPACCEPT_STATUS)
						setPlayerMarriageStatus(candidate, PROPACCEPT_STATUS)
						setPlayerSpouse(player:getGuid(), candidate)
						local player = Player(getPlayerNameById(candidate))
						player:addOutfit(329)
						player:addOutfit(328)
					else
						npcHandler:say("{" .. getPlayerNameById(candidate) .. "} already made a wedding proposal to {" .. getPlayerNameById(candidateSpouse) .. "}.", npc, creature)
					end
				else -- if the player i want to propose doesn't have other proposal
					npcHandler:say("Ok, now let's wait and see if {" .. getPlayerNameById(candidate) .. "} accepts your proposal. I'll give you back your wedding ring as soon as {" .. getPlayerNameById(candidate) .. "} accepts your proposal or you {remove} it.", npc, creature)
					player:removeItem(ITEM_WEDDING_RING, 1)
					player:removeItem(9586, 1)
					setPlayerMarriageStatus(player:getGuid(), PROPOSED_STATUS)
					setPlayerSpouse(player:getGuid(), candidate)
				end
			end
		end
	end
	keywordHandler:moveUp(player, 1)
	return false
end

local function confirmWedding(npc, creature, message, keywords, parameters, node)
	local player = Player(creature)
	local playerStatus = getPlayerMarriageStatus(player:getGuid())
	local candidate = getPlayerSpouse(player:getGuid())
	if playerStatus == PROPACCEPT_STATUS then
		--  local item3 = Item(doPlayerAddItem(creature,ITEM_Meluna_Ticket,2))
		setPlayerMarriageStatus(player:getGuid(), MARRIED_STATUS)
		setPlayerMarriageStatus(candidate, MARRIED_STATUS)
		setPlayerSpouse(player:getGuid(), candidate)
		setPlayerSpouse(candidate, player:getGuid())
		local itemAttribute = Item(doPlayerAddItem(creature, ITEM_ENGRAVED_WEDDING_RING, 1))
		npcHandler:say({
			"Dear friends and family, we are gathered here today to witness and celebrate the union of " .. getPlayerNameById(candidate) .. " and " .. player:getName() .. " in marriage.",
			"Through their {time} together, they have come to realize that their personal dreams, hopes, and goals are more attainable and more meaningful through the combined effort and mutual support provided in love, commitment, and family;",
			"and so they have decided to live together as husband and wife. And now, by the power vested in me by the {Gods} of {Tibia}, I hereby pronounce you husband and wife.",
			"*After a whispered {blessing} opens an hand towards " .. player:getName() .. "* Take these two engraved wedding rings and give one of them to your spouse.",
			"You may now kiss your bride.",
			npc,
			creature,
			10000,
		})
		itemAttribute:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION, player:getName() .. " & " .. getPlayerNameById(candidate) .. " forever - married on " .. os.date("%B %d, %Y."))
		itemAttribute:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION, player:getName() .. " & " .. getPlayerNameById(candidate) .. " forever - married on " .. os.date("%B %d, %Y."))
	else
		npcHandler:say("Your partner didn't accept your proposal, yet", npc, creature)
	end
	return true
end
-- END --

local function confirmRemoveEngage(npc, creature, message, keywords, parameters, node)
	local player = Player(creature)
	local playerStatus = getPlayerMarriageStatus(player:getGuid())
	local playerSpouse = getPlayerSpouse(player:getGuid())
	if playerStatus == PROPOSED_STATUS then
		npcHandler:say("Are you sure you want to {remove} your wedding proposal with {" .. getPlayerNameById(playerSpouse) .. "}?", npc, creature)
		node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, moveup = 3, text = "Ok, let's keep it then." })

		local function removeEngage(creature, message, keywords, parameters, node)
			doPlayerAddItem(creature, ITEM_WEDDING_RING, 1)
			doPlayerAddItem(creature, 9586, 1)
			setPlayerMarriageStatus(player:getGuid(), 0)
			setPlayerSpouse(player:getGuid(), -1)
			npcHandler:say(parameters.text, npc, creature)
			keywordHandler:moveUp(player, parameters.moveup)
		end
		node:addChildKeyword({ "yes" }, removeEngage, { moveup = 3, text = "Ok, your marriage proposal to {" .. getPlayerNameById(playerSpouse) .. "} has been removed. Take your wedding ring back." })
	else
		npcHandler:say("You don't have any pending proposal to be removed.", npc, creature)
		keywordHandler:moveUp(player, 2)
	end
	return true
end

local function confirmDivorce(npc, creature, message, keywords, parameters, node)
	local player = Player(creature)
	local playerStatus = getPlayerMarriageStatus(player:getGuid())
	local playerSpouse = getPlayerSpouse(player:getGuid())
	if playerStatus == MARRIED_STATUS then
		npcHandler:say("Are you sure you want to {divorce} of {" .. getPlayerNameById(playerSpouse) .. "}?", npc, creature)
		node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, moveup = 3, text = "Great! Marriages should be an eternal commitment." })

		local function divorce(creature, message, keywords, parameters, node)
			local player = Player(creature)
			local spouse = getPlayerSpouse(player:getGuid())
			setPlayerMarriageStatus(player:getGuid(), 0)
			setPlayerSpouse(player:getGuid(), -1)
			setPlayerMarriageStatus(spouse, 0)
			setPlayerSpouse(spouse, -1)
			npcHandler:say(parameters.text, npc, creature)
			keywordHandler:moveUp(player, parameters.moveup)
		end
		node:addChildKeyword({ "yes" }, divorce, { moveup = 3, text = "Ok, you are now divorced of {" .. getPlayerNameById(playerSpouse) .. "}. Think better next time after marrying someone." })
	else
		npcHandler:say("You aren't married to get a {divorce}.", npc, creature)
		keywordHandler:moveUp(player, 2)
	end
	return true
end

local node1 = keywordHandler:addKeyword({ "marry" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Would you like to get married? Make sure you have a wedding ring and the wedding outfit box with you." })
node1:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, moveup = 1, text = "That's fine." })
local node2 = node1:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "And who would you like to {marry}?" })
node2:addChildKeyword({ "[%w]" }, tryEngage, {})

local node3 = keywordHandler:addKeyword({ "celebration" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Is your soulmate and friends here with you for the {celebration}?" })
node3:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, moveup = 1, text = "Then go bring them here!" })
local node4 = node3:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Good}, let's {begin} then!" }) --, confirmWedding, {})
node4:addChildKeyword({ "begin" }, confirmWedding, {})

keywordHandler:addKeyword({ "remove" }, confirmRemoveEngage, {})

keywordHandler:addKeyword({ "divorce" }, confirmDivorce, {})

-- Lore dialogue ported from the leaked lynda.npc, the legacy Lynda.lua and the
-- classic Lynda.xml. The heal service, the wand-addon quest and the marriage
-- system above are serving behaviour and stay untouched. The leak's blessing
-- lines gated on CipSoft QuestValues (101-105) are NOT ported: those numbers
-- are not our storages and the matching hasBlessing indices are unverified,
-- so only the ungated location lines are given.
local function addLoreKeyword(words, text)
	keywordHandler:addKeyword(words, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = text })
end

addLoreKeyword({ "job" }, "I am a priest of the great pantheon.")
keywordHandler:addAliasKeyword({ "pilgrim" })
addLoreKeyword({ "priest" }, "Well, as a priest I can tell you everything about {blessings}. I can also carry out a {marriage ceremony} to bind your and your beloved's soul together.")
addLoreKeyword({ "news" }, "Sorry, I had no enlightening visions lately.")
addLoreKeyword({ "name" }, "My name is Lynda. And the spirits tell me that you are |PLAYERNAME|.")
addLoreKeyword({ "tibia" }, "The world of Tibia is the creation of the gods.")
addLoreKeyword({ "how are you" }, "Thank you, I'm fine, the gods are with me.")
addLoreKeyword({ "sell" }, "The grace of the gods must be earned, not bought!")
addLoreKeyword({ "life" }, "Life is a gift of the gods, honor life and don't destroy it.")
addLoreKeyword({ "citizen" }, "The things I know about our citizens are confidential.")
addLoreKeyword({ "lugri" }, "He is a follower of evil. May the gods punish him.")
addLoreKeyword({ "king" }, "King Tibianus is our benevolent sovereign.")
addLoreKeyword({ "monster" }, "They are creatures of the gods of evil!")
addLoreKeyword({ "quest" }, "It is my mission to spread knowledge about the gods.")
keywordHandler:addAliasKeyword({ "mission" })
addLoreKeyword({ "fight" }, "It is MY mission to teach, it is YOUR mission to fight!")
keywordHandler:addAliasKeyword({ "slay" })
addLoreKeyword({ "anything" }, "Meditate on that and pray for your soul.")
addLoreKeyword({ "ferumbras" }, "He is a favourite of the gods of evil and one of the champions of evil.")
addLoreKeyword({ "time" }, "Now, it is |TIME|.")
addLoreKeyword({ "excalibug" }, "This fabled weapon was lost in ancient times. If someone found it, this person would be nearly invincible.")

-- The gods (leak lynda.npc: "god" opens the topic, "good"/"evil" list the pantheon;
-- the god names themselves answer unconditionally, as in the legacy script).
local godNode = keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {gods} of {good} guard us and guide us, the {gods} of {evil} want to destroy us and steal our souls!" })
keywordHandler:addAliasKeyword({ "gods" })
godNode:addChildKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {gods} we call the {good} ones are {Fardos}, {Uman}, the Elements, {Suon}, {Crunor}, {Nornur}, {Bastesh}, {Kirok}, {Toth}, and {Banor}.", reset = true })
godNode:addChildKeyword({ "evil" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {gods} we call the {evil} ones are {Zathroth}, {Fafnar}, {Brog}, {Urgith}, and the {Archdemons}!", reset = true })
addLoreKeyword({ "fardos" }, "Fardos is the creator, the great obsever. He is our caretaker.")
addLoreKeyword({ "uman" }, "Uman is the positive aspect of magic. He brings us the secrets of the arcane arts.")
addLoreKeyword({ "suon" }, "Suon is the lifebringing sun. He observes the creation with love.")
addLoreKeyword({ "crunor" }, "Crunor, the great tree, is the father of all plantlife. He is a prominent god for many druids.")
addLoreKeyword({ "nornur" }, "Nornur is the mysterious god of fate. Who knows if he is its creator or just a chronist?")
addLoreKeyword({ "bastesh" }, "Bastesh, the deep one, is the goddess of the sea and its creatures.")
addLoreKeyword({ "kirok" }, "Kirok, the mad one, is the god of scientists and jesters.")
addLoreKeyword({ "toth" }, "Toth, lord of death, is the keeper of the souls, the guardian of the afterlife.")
addLoreKeyword({ "banor" }, "Banor, the heavenly warrior, is the patron of all fighters against evil. He is the gift of the gods to inspire humanity.")
addLoreKeyword({ "tibiasula" }, "Tibiasula lost her life, but out of her essence the world was created.")
addLoreKeyword({ "sula" }, "Sula is the essence of the elemental power of water.")
addLoreKeyword({ "air" }, "Air is one of the primal elemental forces, sometimes worshipped by tribal shamans.")
addLoreKeyword({ "fire" }, "Fire is one of the primal elemental forces, sometimes worshipped by tribal shamans.")
addLoreKeyword({ "zathroth" }, "Zathroth is the destructive aspect of magic. He is the deceiver and the thief of souls.")
addLoreKeyword({ "fafnar" }, "Fafnar is the scorching sun. She observes the creation with hate and jealousy.")
addLoreKeyword({ "brog" }, "Brog, the raging one, is the great destroyer. The berserk of darkness.")
addLoreKeyword({ "urgith" }, "The bonemaster Urgith is the lord of the undead and keeper of the damned souls.")
addLoreKeyword({ "archdemons" }, "The demons are followers of Zathroth. The cruelest are known as the ruthless seven.")
addLoreKeyword({ "ruthless seven" }, "I dont want to talk about that subject!")

-- Blessings and the pilgrimage of ashes (ungated lines only, see note above).
addLoreKeyword({ "pilgrimage" }, "Whenever you receive a lethal wound your lifeforce is damaged. With every single of the five blessings you have this damage will be reduced.")
keywordHandler:addAliasKeyword({ "ashes" })
addLoreKeyword({ "blessing" }, "There are five different blessings available in five sacred places. These blessings are: the spiritual shielding, the spark of the phoenix, the embrace of tibia, the fire of the suns and the wisdom of solitude.")
keywordHandler:addAliasKeyword({ "blessings" })
addLoreKeyword({ "sacred places" }, "Just ask in which of the five blessings you are interested in.")
addLoreKeyword({ "spiritual shielding" }, "You can receive the spiritual shielding in the whiteflower temple south of Thais.")
keywordHandler:addAliasKeyword({ "spiritual" })
keywordHandler:addAliasKeyword({ "shielding" })
addLoreKeyword({ "spark of the phoenix" }, "The spark of the phoenix is given by the dwarven priests of earth and fire in Kazordoon.")
keywordHandler:addAliasKeyword({ "spark" })
keywordHandler:addAliasKeyword({ "phoenix" })
addLoreKeyword({ "embrace of tibia" }, "The druids north of Carlin can provide you with the embrace of tibia.")
keywordHandler:addAliasKeyword({ "embrace" })
addLoreKeyword({ "fire of the suns" }, "Ask for the blessing of the two suns in the suntower near Ab'Dendriel .")
keywordHandler:addAliasKeyword({ "fire suns" })
keywordHandler:addAliasKeyword({ "suns" })
addLoreKeyword({ "wisdom of solitude" }, "Talk to the hermit Eremo on the isle of Cormaya about this blessing.")
keywordHandler:addAliasKeyword({ "wisdom" })
keywordHandler:addAliasKeyword({ "solitude" })

-- Donation (leak lynda.npc Topic=1, price 15 gold).
local function addDonationKeyword(word)
	local node = keywordHandler:addKeyword({ word }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Do you want to make a {donation}?" })
	node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "May the {gods} bless you!", reset = true }, function(player)
		return player:getMoney() >= 15
	end, function(player)
		player:removeMoney(15)
	end)
	node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Dont be ashamed, but you lack the {gold}.", reset = true })
	node:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "As you wish.", reset = true })
end
addDonationKeyword("donation")
addDonationKeyword("gold")
addDonationKeyword("money")

-- Confession (leak lynda.npc Topic=3/4).
local sinNode = keywordHandler:addKeyword({ "sin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Do you whish to confess your {sins}?" })
keywordHandler:addAliasKeyword({ "sins" })
local sinYesNode = sinNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "So tell me what shadows your soul, my child." })
sinYesNode:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Meditate on that and pray for your soul.", reset = true })
sinNode:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "As you wish.", reset = true })

npcHandler:setMessage(MESSAGE_GREET, "Welcome in the {name} of the {gods}, {pilgrim} |PLAYERNAME|!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Be careful on your journeys.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Be careful on your journeys.")
npcHandler:setMessage(MESSAGE_IDLETIMEOUT, "May the {gods} be with you!")
npcHandler:setMessage(MESSAGE_ALREADYFOCUSED, "|PLAYERNAME|! Please be patient, my child.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
