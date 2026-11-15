local internalNpcName = "Fyodor"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 132,
	lookHead = 40,
	lookBody = 114,
	lookLegs = 60,
	lookFeet = 78,
	lookAddons = 1,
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

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Ah, hello! You come from our... mutual {friend} again?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Always a pleasure to be of assistance, |PLAYERNAME|.")
keywordHandler:addKeyword({ "friend" }, StdModule.say, { npcHandler = npcHandler, text = "I believe you are a {friend} and a helper in a good cause. We need more like you if we want to make this city a truly great place to live for all the people!" })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My full {name} is Fyodor Bariton Fairfax." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm your local post office contact. If you have questions about the Royal Tibia Mail System or the depots, ask me. I am also the local {news} editor." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "It is 3:03 pm. If you need a watch, why not visit Edmund or Maro and buy a nice watch?" })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "What shall it be? Pens and {papers}, or postal wares? {Papers} on explicit request only; {trade} will show you our standard postal wares." })
keywordHandler:addKeyword({ "papers" }, StdModule.say, { npcHandler = npcHandler, text = "Of course, here is our selection of {papers} and pens. If you need labels, letters or parcels, just ask for a {trade}." })
keywordHandler:addKeyword({ "alaistar" }, StdModule.say, { npcHandler = npcHandler, text = "A brilliant scientist and observer of nature, but not, alas, so very much engaged in town affairs. We could use a steady character such as his in the {magistrate}!" })
keywordHandler:addKeyword({ "azalea" }, StdModule.say, { npcHandler = npcHandler, text = "I wonder how she looks underneath that hood? Have you ever heard such a sweet, gentle voice? She must be the most beautiful creature in the world! <dreamily> If only I could look into her eyes..." })
keywordHandler:addKeyword({ "christine" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"She's actually my great-grand cousin. She's always singing and in good humour, though her father really disapproves of her modern views. ...",
		"Her big dream is to sing at the opera, but she makes some fabulous glooth sandwiches, you should absolutely try them.",
	},
})
keywordHandler:addKeyword({ "merlay" }, StdModule.say, { npcHandler = npcHandler, text = "Thank you for your support in this. I know that as an outsider, our Oramondian affairs must seem small to you, but I assure you, they mean much to us!" })
keywordHandler:addKeyword({ "emily" }, StdModule.say, { npcHandler = npcHandler, text = "She's lived alone all these years and has never accepted her rich family's {offer} to take her back and remarry her, or even to have her husband declared dead. A remarkable lady! She still hopes he'll come back one day." })
keywordHandler:addKeyword({ "graham" }, StdModule.say, { npcHandler = npcHandler, text = "A young man of very sober and honourable character. He's helped his mother all these years, but the price he paid is that of hope. He never once believed his father could be alive, as his mother does." })
keywordHandler:addKeyword({ "virgil" }, StdModule.say, { npcHandler = npcHandler, text = "The voice of the upper class of {Rathleton}, and the Oramondian bank manager. We cordially detest each other." })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, text = "If you want to {offer} your {help} to the city, you should talk to Terrence down at the eastern gate, or to Ezebeth in the {magistrate}. Both are always looking for helping hands." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, have you perhaps read the '{Oramond Observer}'? I try to establish a neutral and objective paper to inform the Oramondian people of everything relevant." })
keywordHandler:addKeyword({ "oramond observer" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, have you perhaps read the '{Oramond Observer}'? I try to establish a neutral and objective paper to inform the Oramondian people of everything relevant." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "Saw him briefly. I really liked the atmosphere in {Thais}. Though we do things differently here." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "I only visited it briefly." })
keywordHandler:addKeyword({ "rathleton" }, StdModule.say, { npcHandler = npcHandler, text = "This is a city of light and darkness! We have achieved so much, yet there are so many things still amiss! We have scientists and mages of great wisdom, but monsters stalk the lower streets while the rich look on! <continues talk in this fashion>" })
keywordHandler:addKeyword({ "magistrate" }, StdModule.say, { npcHandler = npcHandler, text = "A tool of the people it should be, yet look at how many actually can use their vote? Have you read Thackleby's research on this subject? Oh, you haven't? I can strongly recommend it to you. He writes a very witty column in the {Oramond Observer}." })
keywordHandler:addKeyword({ "writing" }, StdModule.say, { npcHandler = npcHandler, text = "I love {writing} and am also an experienced calligrapher. If you wish to have something copied out, please come to me." })
keywordHandler:addKeyword({ "copy" }, StdModule.say, { npcHandler = npcHandler, text = "I love {writing} and am also an experienced calligrapher. If you wish to have something copied out, please come to me." })
keywordHandler:addKeyword({ "kevin" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, so you have met our postmaster? I can see we have a lot in common!" })
keywordHandler:addKeyword({ "gazette" }, StdModule.say, { npcHandler = npcHandler, text = "That biased paper? It only reflects the selective view of the elite and completely ignores pressing social matters of this town." })
keywordHandler:addKeyword({ "instrument" }, StdModule.say, { npcHandler = npcHandler, text = "If you love music, you should talk to Madame Fayla upstairs. She has some lovely {instruments} to sell and sometimes, there's a little musical soirée." })
keywordHandler:addKeyword({ "airtight cloth" }, StdModule.say, { npcHandler = npcHandler, text = "I would not have use for such a thing. Who would write on an airtight, watertight cloth? Exactly my point." })
keywordHandler:addKeyword({ "captain caveworm" }, StdModule.say, { npcHandler = npcHandler, text = "I've seen him once as a kid when he battled Mean Green on top of the factory my father worked in. He's for real!" })
keywordHandler:addKeyword({ "maxxen" }, StdModule.say, { npcHandler = npcHandler, text = "{Maxxen} was some brilliant scientist a long {time} ago. Then he became evil though." })

npcConfig.shop = {
	{ itemName = "label", clientId = 3507, buy = 1 },
	{ itemName = "letter", clientId = 3505, buy = 8 },
	{ itemName = "parcel", clientId = 3503, buy = 15 },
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
