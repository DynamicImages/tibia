-- Penny, secretary on the Isle of Solitude (GM island).
-- Crystal port of the OTLand CIP-format Penny ("Real Tibia NPC Penny Isle
-- of Solitude", Nottinghster), RECONCILED against the tibiawiki.com.br
-- Penny transcript (section 0, fetched via the wiki CLI). Where the two
-- sources disagree on spoken wording, the TRANSCRIPT wins: it is a direct
-- in-game transcript and matches the previous serving file on six lines.
--   * greet: fixed Lua precedence bug -- the old
--     "Welcome home, " .. sex == PLAYERSEX_FEMALE and "Lady" or "Sir" ..
--     parsed as (string .. sex) == FEMALE, always false, so every player
--     got "Sir". Now parenthesised, matching the canonical crystal pattern
--     (e.g. a_dead_bureaucrat1.lua). Both sources agree on the gendered
--     "Welcome home, Sir/Lady" wording.
--   * job: TRANSCRIPT wording ("I'm a secretary. I'm organising all those
--     papers and your mail."), NOT the OTLand CIP line ("criminal
--     records"/"organizing"). The transcript line is also the previous
--     serving file's line.
--   * farewell: TRANSCRIPT "Farewell, and may Justice be with you!"
--     (also the previous serving file's line), NOT the OTLand CIP bye
--     line "May Justice be with you!".
--   * walkaway: TRANSCRIPT "Wait... will you take me a diamond when
--     you're back!" (the <vanish> exchange). The OTLand CIP vanish line
--     "May Justice be with you!" is NOT used for walkaway.
--   * "penny", "paper", "?" keywords: RESTORED from the transcript
--     ("Penny" self-name exchange, "Criminal / Record / Paper" exchange,
--     "?" exchange). An earlier port revision dropped them for lack of an
--     OTLand source; the transcript supplies that source.
--   * "letter" keyword: "Here you are." + a letter (item 3505). CIP
--     Create(3505); 2597 is "blackboard" in our items.xml, NOT a letter,
--     so the OTLand OpenTibia XML's 2597 is wrong for this item space
--     and is not used. The transcript states the line but omits the item
--     id, so the id comes from CIP. Repeatable, no storage.
--   * shop KEPT (cake 6277 + letter 3505, 1 gold each): OTLand's shop is
--     empty, but removing serving behaviour would be a regression. NOTE:
--     the transcript's notes say she gives letters and chocolate cakes
--     free to whoever asks and lists no trade items ("Nenhum") -- that
--     contradicts a 1-gold shop and is reported as an open divergence;
--     no free-cake exchange exists in the transcript to build from.
--   * outfit colours KEPT from the previous serving file (58/116/117/59):
--     OTLand lists 96/79/95/96 but no second source resolves it; the
--     transcript states no outfit. Reported open.
local internalNpcName = "Penny"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 137,
	lookHead = 58,
	lookBody = 116,
	lookLegs = 117,
	lookFeet = 59,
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

local function greetCallback(npc, creature)
	local playerId = creature:getId()
	npcHandler:setMessage(MESSAGE_GREET, "Welcome home, " .. (Player(creature):getSex() == PLAYERSEX_FEMALE and "Lady" or "Sir") .. " |PLAYERNAME|.")
	return true
end

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am miss {Penny}, your secretary." })
keywordHandler:addKeyword({ "penny" }, StdModule.say, { npcHandler = npcHandler, text = "Yep, {Penny}'s my {name}. You seem to be as smart as you're talkative." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm a secretary. I'm organising all those {papers} and your {mail}." })
keywordHandler:addKeyword({ "criminal" }, StdModule.say, { npcHandler = npcHandler, text = "<Sigh> It's an evil world, isn't it?" })
keywordHandler:addKeyword({ "record" }, StdModule.say, { npcHandler = npcHandler, text = "<Sigh> It's an evil world, isn't it?" })
keywordHandler:addKeyword({ "paper" }, StdModule.say, { npcHandler = npcHandler, text = "<Sigh> It's an evil world, isn't it?" })
keywordHandler:addKeyword({ "mail" }, StdModule.say, { npcHandler = npcHandler, text = "You can get a {letter} from me." })
keywordHandler:addKeyword({ "?" }, StdModule.say, { npcHandler = npcHandler, text = "Don't stare at me." })
keywordHandler:addKeyword({ "letter" }, StdModule.say, { npcHandler = npcHandler, text = "Here you are." }, nil, function(player)
	player:addItem(3505, 1)
end)

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell, and may Justice be with you!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Wait... will you take me a diamond when you're back?")
-- OTLand busy line is "Just a minute, Sir/Lady %N." Crystal's
-- MESSAGE_ALREADYFOCUSED is static text, so the gendered word cannot be
-- expressed here; the "Just a minute" wording and the name are kept.
npcHandler:setMessage(MESSAGE_ALREADYFOCUSED, "Just a minute, |PLAYERNAME|.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "cake", clientId = 6277, buy = 1 },
	{ itemName = "letter", clientId = 3505, buy = 1 },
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
