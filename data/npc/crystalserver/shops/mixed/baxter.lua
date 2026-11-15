-- STAGED REPLACEMENT for data/npc/crystalserver/shops/mixed/baxter.lua
-- (Machinery of War Quest, 8.20, Thais + Orc Fortress/Ulderek's Rock).
-- What is new here vs the served file (see NOTES.md for provenance):
--   * "mission"/"quest" now answer with the transcript's rat text PLUS
--     the orc-war hook (served gave the rat text only).
--   * "orc war" -> the 4-part transcript text (outposts, burning,
--     war plans, achievements).
--   * "orc land" -> the transcript directions text.
--   * "achievement" -> burn-report logic: base exp (1000, or 2000 once
--     War Hero), promotion lines + bonus exp at 3/6/12/20 achievements
--     (Henchman +2000, Mercenary +3000, Orc Butcher +5000,
--     War Hero +7000), "Salutations <rank>" when already ranked,
--     "Not bad..." otherwise. Fires only when a burn cycle awaits
--     report (BurnPending); the burn/repair task scripts themselves
--     are HELD (see NOTES.md), so the pending flag is set by those
--     scripts when built, and the logic here is provable via storage.
--   * "war plans" -> the 3 transcript variants (offer / cooldown /
--     completion +1000 exp), gated on having completed both other
--     missions at least once; cooldown is a judgment-call 3 days
--     ("a few days" per wiki, exact duration unrecorded).
-- Unchanged from served: greet/farewell, voices, all generic keywords,
-- rat "work" line, shop (incl. bricklayers kit 7785 @ 100).
-- Points model (wiki-rule-derived, NOT a GT storage): a burn cycle is
-- worth 2 points, a repair cycle 1 point; ranks at 6/12/24/40 points
-- (= 3/6/12/20 achievements, since 1 burn cycle or 2 repair cycles =
-- 1 rank step per the wiki Ranks section). Repairs auto-count on
-- completion (no Baxter report is recorded for them); burns count on
-- the "achievement" report.
-- Storages (see NOTES.md patch): Storage.Quest.U8_2.MachineryOfWar.*

local internalNpcName = "Baxter"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 131,
	lookHead = 77,
	lookBody = 29,
	lookLegs = 29,
	lookFeet = 115,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "People of Thais, bring honour to your {king} by fighting in the orc war!" },
	{ text = "The orcs are preparing for war!!!" },
	{ text = "Volunteer for the orc war!" },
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


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "ass" }, StdModule.say, { npcHandler = npcHandler, text = "Take this!" })
keywordHandler:addKeyword({ "asshole" }, StdModule.say, { npcHandler = npcHandler, text = "Take this!" })
keywordHandler:addKeyword({ "fag" }, StdModule.say, { npcHandler = npcHandler, text = "Take this!" })
keywordHandler:addKeyword({ "fuck" }, StdModule.say, { npcHandler = npcHandler, text = "Take this!" })
keywordHandler:addKeyword({ "idiot" }, StdModule.say, { npcHandler = npcHandler, text = "Take this!" })
keywordHandler:addKeyword({ "lunatic" }, StdModule.say, { npcHandler = npcHandler, text = "Take this!" })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "It is rumoured that Ferumbras is planning a {new} attack on town." })
keywordHandler:addKeyword({ "shit" }, StdModule.say, { npcHandler = npcHandler, text = "Take this!" })
keywordHandler:addKeyword({ "stupid" }, StdModule.say, { npcHandler = npcHandler, text = "Take this!" })
keywordHandler:addKeyword({ "tyrant" }, StdModule.say, { npcHandler = npcHandler, text = "Take this!" })
npcHandler:setMessage(MESSAGE_GREET, "LONG LIVE {KING} TIBIANUS!")
npcHandler:setMessage(MESSAGE_FAREWELL, "LONG LIVE THE {KING}!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "LONG LIVE THE {KING}!")
npcHandler:setMessage(MESSAGE_SENDTRADE, "Do you bring freshly killed rats for a bounty of 1 gold each? By the way, I also buy orc teeth and other stuff you ripped from their bloody corp... I mean... well, you know what I mean.")

-- Classic dialogue ported from Baxter.lua (dialect-shadow sweep):
-- the crystal file had no keyword dialogue at all; wording is the classic's own.
keywordHandler:addKeyword({ "how are you" }, StdModule.say, { npcHandler = npcHandler, text = "I am healthy and vigilant." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, text = "It is rumoured that Ferumbras is planning a {new} attack on town." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "Visit Tibia's shopkeepers to buy their fine wares." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "{King} Tibianus III is our wise and just {leader}!" })
keywordHandler:addKeyword({ "leader" }, StdModule.say, { npcHandler = npcHandler, text = "{King} Tibianus III is our wise and just {leader}!" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am a proud member of the {king}'s {army}. It is my duty to {guard} the {castle}." })
keywordHandler:addKeyword({ "dogs of war" }, StdModule.say, { npcHandler = npcHandler, text = "They are our main {army}." })
keywordHandler:addKeyword({ "red guard" }, StdModule.say, { npcHandler = npcHandler, text = "They are our special forces. Some serve as cityguards, others as {secret police}." })
keywordHandler:addKeyword({ "silver guard" }, StdModule.say, { npcHandler = npcHandler, text = "The best sorcerers, paladins, knights, or druids of our forces are choosen to serve as silver {guards}. They are the bodyguards of the {king}." })
keywordHandler:addKeyword({ "secret police" }, StdModule.say, { npcHandler = npcHandler, text = "Ask a higher offical about that." })
keywordHandler:addKeyword({ "battlegroup" }, StdModule.say, { npcHandler = npcHandler, text = "There are the {dogs of war}, the red {guards}, and the silver {guards}." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = "Our brave {army}, which protects our {city}, consists of three {battlegroups}." })
keywordHandler:addKeyword({ "guard" }, StdModule.say, { npcHandler = npcHandler, text = "Our brave {army}, which protects our {city}, consists of three {battlegroups}." })
keywordHandler:addKeyword({ "castle" }, StdModule.say, { npcHandler = npcHandler, text = "His Royal Highness ordered the {castle} to be open for all his {subjects}" })
keywordHandler:addKeyword({ "subject" }, StdModule.say, { npcHandler = npcHandler, text = "We all live under the benevolent guidance of our {king}." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, text = "Now that the {king} returned, we will clean the {city} from all {scum}." })
keywordHandler:addKeyword({ "scum" }, StdModule.say, { npcHandler = npcHandler, text = "To much {scum} roams our streets in our days, the red {guards} will take care of them." })
keywordHandler:addKeyword({ "stutch" }, StdModule.say, { npcHandler = npcHandler, text = "He is soldier in the {silver guard}." })
keywordHandler:addKeyword({ "harsky" }, StdModule.say, { npcHandler = npcHandler, text = "He is soldier in the {silver guard}." })
keywordHandler:addKeyword({ "bozo" }, StdModule.say, { npcHandler = npcHandler, text = "The royal jester. I dont think he is funny." })
keywordHandler:addKeyword({ "sam" }, StdModule.say, { npcHandler = npcHandler, text = "He is a fine blacksmith. Almost all our weapons are made by him." })
keywordHandler:addKeyword({ "gorn" }, StdModule.say, { npcHandler = npcHandler, text = "An old friend of mine. He was once a great warrior and adventurer, now he is running a shop." })
keywordHandler:addKeyword({ "benjamin" }, StdModule.say, { npcHandler = npcHandler, text = "He was one of the {king}'s best generals, now he is a bit ...uhm... forgetful." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "{Gorn} and I searched for this weapon in the darkest corners of each dungeon, but found nothing." })
keywordHandler:addKeyword({ "chester" }, StdModule.say, { npcHandler = npcHandler, text = "This man is paranoid, but I guess that is useful in his {job}." })
keywordHandler:addKeyword({ "tbi" }, StdModule.say, { npcHandler = npcHandler, text = "There is almost nothing known about that organization." })
keywordHandler:addKeyword({ "work" }, StdModule.say, { npcHandler = npcHandler, text = "We have a rat problem in the sewers. In the name of our glorious {king} I am paying 1 blinking piece of gold for every freshly killed rat you bring to me." })
-- "mission" and "quest" are handled in creatureSayCallback below
-- (rat text + orc-war hook, per the transcript).

local War = Storage.Quest.U8_2.MachineryOfWar

local RANK_NAMES = { "henchman", "mercenary", "orc butcher", "war hero" }
local RANK_THRESHOLDS = { 6, 12, 24, 40 }
local RANK_BONUS = { 2000, 3000, 5000, 7000 }
local RANK_PROMOTION_LINES = {
	"Good news everyone!! |PLAYERNAME| will be promoted to 'henchman' of war! Congratulations!",
	"Good news everyone!! |PLAYERNAME| will be promoted to 'mercenary' of war! Congratulations!",
	"Good news everyone!! |PLAYERNAME| will be promoted to the rank of an 'orc butcher'! Congratulations!",
	"Good news everyone!! |PLAYERNAME| will be promoted to the highest rank, a 'war hero'! Congratulations!",
}

local function storageOrZero(player, key)
	local value = player:getStorageValue(key)
	if value < 0 then
		return 0
	end
	return value
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "mission") or MsgContains(message, "quest") then
		npcHandler:say({
			"We've got a rat problem in the sewers. In the name of our glorious {king}, I'm paying 1 blinking piece of gold for every freshly killed rat you bring me. ...",
			"You seem strong! Do you want to help fighting the orcs? They prepare themselves for war! We need everyone who's capable of killing greenskins! Ask me about the orc war if you are interested.",
		}, npc, creature)
	elseif MsgContains(message, "orc war") then
		npcHandler:say({
			"I hope you know where to find orc land!! There are various things that you can do for your country! First of all, we need to establish some outposts that need to be maintained. ...",
			"For that, you can buy bricklayer kits from me. Just tell me if you need some. Secondly, the orcs are building ballistae, catapults and siege towers for their attack! Set them on fire! ...",
			"Thirdly, we need to find out what they are planning. Go find the current war plans! Actually they are not THAT smart, so they don't change them very often. Ask me first before you are heading there for nothing! ...",
			"That would be all for the moment. Oh I forgot, you collect achievement points while you're on duty. Ask me regularly about them, you might get a promotion if you're doing well!",
		}, npc, creature)
	elseif MsgContains(message, "orc land") then
		npcHandler:say("It's north east of here. Pass the mountains of Kazordoon and go east. Past the wyvern nest, you'll find our outpost and then you'll enter Ulderek's Rock. Take care!", npc, creature)
	elseif MsgContains(message, "achievement") then
		if player:getStorageValue(War.BurnPending) ~= 1 then
			return true
		end
		player:setStorageValue(War.BurnPending, 0)
		player:setStorageValue(War.BurnTotal, storageOrZero(player, War.BurnTotal) + 1)
		local oldRank = storageOrZero(player, War.Rank)
		local points = storageOrZero(player, War.WarPoints) + 2
		player:setStorageValue(War.WarPoints, points)
		local newRank = oldRank
		while newRank < 4 and points >= RANK_THRESHOLDS[newRank + 1] do
			newRank = newRank + 1
		end
		player:setStorageValue(War.Rank, newRank)
		if oldRank == 4 then
			player:addExperience(2000)
		else
			player:addExperience(1000)
		end
		if newRank > oldRank then
			player:addExperience(RANK_BONUS[newRank])
			npcHandler:say(RANK_PROMOTION_LINES[newRank], npc, creature)
		elseif newRank > 0 then
			npcHandler:say("Salutations " .. RANK_NAMES[newRank] .. " |PLAYERNAME|!! Keep up the good {work}! Here you go.", npc, creature)
		else
			npcHandler:say("Not bad, you will come a long way if you keep up the good {work}!", npc, creature)
		end
	elseif MsgContains(message, "war plans") then
		local state = storageOrZero(player, War.WarPlansState)
		if state == 2 then
			player:addExperience(1000)
			player:setStorageValue(War.WarPlansState, 0)
			player:setStorageValue(War.WarPlansCooldownUntil, os.time() + 3 * 24 * 3600)
			npcHandler:say("Great {job}!! I have to discuss their plans with the {king} immediately. Keep it up!", npc, creature)
		elseif state == 1 then
			npcHandler:say("The orcs are moving their troops. We need to know what they are up to! Go to the orc fortress. There should be some kind of blackboard somewhere. Study it and tell me their plans!", npc, creature)
		else
			local cooldownUntil = storageOrZero(player, War.WarPlansCooldownUntil)
			if cooldownUntil > os.time() then
				npcHandler:say("We already know their current plan! Come back in a few days. By then they might have changed their plans and I will have a mission for you.", npc, creature)
			elseif storageOrZero(player, War.BurnTotal) >= 1 and storageOrZero(player, War.RepairTotal) >= 1 then
				player:setStorageValue(War.WarPlansState, 1)
				npcHandler:say("The orcs are moving their troops. We need to know what they are up to! Go to the orc fortress. There should be some kind of blackboard somewhere. Study it and tell me their plans!", npc, creature)
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "bricklayers kit", clientId = 7785, buy = 100 },
	{ itemName = "broken helmet", clientId = 11453, sell = 20 },
	{ itemName = "broken shamanic staff", clientId = 11452, sell = 35 },
	{ itemName = "dead rat", clientId = 2418, sell = 1 },
	{ itemName = "orc leather", clientId = 11479, sell = 30 },
	{ itemName = "orc tooth", clientId = 10196, sell = 150 },
	{ itemName = "orcish gear", clientId = 11477, sell = 85 },
	{ itemName = "shamanic hood", clientId = 11478, sell = 45 },
	{ itemName = "skull belt", clientId = 11480, sell = 80 },
}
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
