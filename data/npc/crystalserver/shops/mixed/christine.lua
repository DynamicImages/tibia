local internalNpcName = "Christine"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 140,
	lookHead = 2,
	lookBody = 23,
	lookLegs = 2,
	lookFeet = 115,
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
npcHandler:setMessage(MESSAGE_GREET, "Welcome, sweetheart! Want a bite to eat? I'll {trade}!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Bye, bye, love!")
keywordHandler:addKeyword({ "trade" }, StdModule.say, { npcHandler = npcHandler, text = "Sure, here's our menu!" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I run the {Opera} Café and {sell} delicacies to go! Ask me for a {trade}!" })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I'd be delighted to {sell} you something! Ask me for a {trade} to see our list of delicious resfreshments and provisions." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I'd be delighted to {sell} you something! Ask me for a {trade} to see our list of delicious resfreshments and provisions." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I'd be delighted to {sell} you something! Ask me for a {trade} to see our list of delicious resfreshments and provisions." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "I'd be delighted to {sell} you something! Ask me for a {trade} to see our list of delicious resfreshments and provisions." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Traditionally, it's Miss D'Albay, but you may call me {Christine}. <flashes you a smile>" })
keywordHandler:addKeyword({ "christine" }, StdModule.say, { npcHandler = npcHandler, text = "I was named after my grandmother. Did you know that she established this café? She was a very forward-thinking lady." })
keywordHandler:addKeyword({ "mother" }, StdModule.say, { npcHandler = npcHandler, text = "{Mother} disapproves of me running the café. She thinks I should be getting married and leave the shop to my younger brother Cedric. But I love it here! You meet so very many interesting people!" })
keywordHandler:addKeyword({ "father" }, StdModule.say, { npcHandler = npcHandler, text = "{Father} thinks I have too many fancy ideas and that I will quietly settle down once I'm married. <winks> Well, I believe I will continue just fine the way I am!" })
keywordHandler:addKeyword({ "opera" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"We used to have one, but after that dreadful fire one day it was torn down and an experimental {glooth} factory was established instead. ...",
		"That didn't go well, either; the factory's been closed for years and the whole area is, quite frankly, gone to rack and ruin. I'd love to rebuild the {opera}, though. <sighs>",
	},
})
keywordHandler:addKeyword({ "glooth" }, StdModule.say, { npcHandler = npcHandler, text = "The stuff Rathleton's dreams are made of! <winks> Seriously, honey, I make some delicious sandwiches and steaks out of it. Ask me for a {trade} to find out for yourself!" })
keywordHandler:addKeyword({ "airtight cloth" }, StdModule.say, { npcHandler = npcHandler, text = "Hmm, yes, I see the idea, but does it work? It's just an idea so far. I'd like to see such a cloth." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "Really? How romantic! We haven't had a {king} or queen for a long time. It really didn't work for us, I don't know why. Maybe the historian or some old history book of his can tell you more." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "Your lands sound fascinating! When I get married, I will make sure my husband takes me for a honeymoon there." })
keywordHandler:addKeyword({ "fyodor" }, StdModule.say, { npcHandler = npcHandler, text = "He can be so funny! And the way he talks about his ideas for the city! {Father} disapproves of him, of course. But I think this place could go much forward if {Fyodor} had a say in matters. Is it true he vistied your capital city? What's it like there?" })
keywordHandler:addKeyword({ "graham" }, StdModule.say, { npcHandler = npcHandler, text = "Lady Balfour's son? He lives for his duties as a knight. When his {father} disappeared, {mother} dropped the acquaintance entirely." })
keywordHandler:addKeyword({ "nicholas" }, StdModule.say, { npcHandler = npcHandler, text = "He's a true artist of interior design! {Mother} had all of our mansion's rooms refurnished according to his plans." })
keywordHandler:addKeyword({ "fayla" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Oh, Madame Fay is such a great singer! I take lessons there, I hope one day I'll be as accomplished as her. She was very famous in her youth. ...",
		"She sang the leading roles in the {Opera} House before it was torn down. If I make enough money some day, I'll have it rebuilt, no matter what {father} says! ...",
	},
})
keywordHandler:addKeyword({ "alaistar" }, StdModule.say, { npcHandler = npcHandler, text = "Dr Stanton is such an interesting man! Did you know he goes out there into the wild, fearless, and studies Oramonds wilderness? What a man!" })
keywordHandler:addKeyword({ "azalea" }, StdModule.say, { npcHandler = npcHandler, text = "She's nice, but she does not go out much. I think she's a little shy with people. The only thing we ever talked about was her flowers. They are lovely though, you should have a look when you're at the temple!" })
keywordHandler:addKeyword({ "edmund" }, StdModule.say, { npcHandler = npcHandler, text = "He makes the most gorgeous jewellery you can imagine. I love to visit him, just to look at his wares! If I ever get married, I will make sure to {buy} at least half of his stock at once!" })
keywordHandler:addKeyword({ "flint" }, StdModule.say, { npcHandler = npcHandler, text = "He keeps to himself. What a tragic hero! He saved so many, but his own friend he could not save - is this not like in one of the great novels?" })
keywordHandler:addKeyword({ "maro" }, StdModule.say, { npcHandler = npcHandler, text = "That minotaur that Dr Stanton brought with him from the fields? I believe he is not very musical." })
keywordHandler:addKeyword({ "mordecai" }, StdModule.say, { npcHandler = npcHandler, text = "I was quite afraid of him as a child, his bushy eyebrows and his mumbling always made me think of an evil sorcerer! But he's quite a nice old man, even if he's a little distracted." })
keywordHandler:addKeyword({ "silas" }, StdModule.say, { npcHandler = npcHandler, text = "{Mother} would love for me to marry into the family. The D'Arbalesses are one of the oldest families on the island. At least, one of the oldest that we know of. Some even say that they're descended from elves! <laughs>" })
keywordHandler:addKeyword({ "virgil" }, StdModule.say, { npcHandler = npcHandler, text = "He's a great friend of {father}'s. Very respectable, and a bore through and through! 'Money this, {glooth} papers that...' - it's time for a fresh breeze in this stuffy city!" })

npcConfig.shop = {
	{ itemName = "banana", clientId = 3587, buy = 5 },
	{ itemName = "bottle of glooth wine", clientId = 21145, buy = 10 },
	{ itemName = "bowl of glooth soup", clientId = 21144, buy = 4 },
	{ itemName = "bread", clientId = 3600, buy = 4 },
	{ itemName = "cake", clientId = 6277, buy = 50 },
	{ itemName = "cheese", clientId = 3607, buy = 6 },
	{ itemName = "cookie", clientId = 3598, buy = 2 },
	{ itemName = "cucumber", clientId = 8014, buy = 3 },
	{ itemName = "egg", clientId = 3606, buy = 2 },
	{ itemName = "fish", clientId = 3578, buy = 5 },
	{ itemName = "glooth sandwich", clientId = 21143, buy = 7 },
	{ itemName = "glooth steak", clientId = 21146, buy = 10 },
	{ itemName = "ham", clientId = 3582, buy = 8 },
	{ itemName = "meat", clientId = 3577, buy = 5 },
	{ itemName = "potato", clientId = 8010, buy = 4 },
	{ itemName = "red apple", clientId = 3585, buy = 3 },
	{ itemName = "roll", clientId = 3601, buy = 2 },
	{ itemName = "salmon", clientId = 3579, buy = 10 },
	{ itemName = "tomato", clientId = 3596, buy = 5 },
	{ itemName = "white mushroom", clientId = 3723, buy = 10 },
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
