local internalNpcName = "Gnomette"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 507,
	lookHead = 94,
	lookBody = 72,
	lookLegs = 115,
	lookFeet = 115,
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
npcHandler:setMessage(MESSAGE_GREET, "Ah, another visitor {about} to enjoy the marvels of gnomish ingenuity. Hello and welcome to the {GCTS}!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye!")
keywordHandler:addKeyword({ "gcts" }, StdModule.say, { npcHandler = npcHandler, text = "It is the amazing gnomish {crystal} teleport system! And I of course am here to help our new {recruits}! You can also ask me for a {trade} if you are in need of teleport {crystals} for the {GCTS}." })
keywordHandler:addKeyword({ "crystal" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"{Crystals} resonate at a certain frequency. If two {crystals} share the exact frequency they are bound to each other. They share not only the frequency but also other properties, ...",
		"foremost the same place in time and space, although this might seem physically impossible to an ungnomish mind. If a user now steps on our teleport platforms and has been harmonized with the teleporter in question once, ...",
		"then he will harmonize with the teleporter's frequency and seemingly allow him to travel from one {crystal} platform to its corresponding counterpart. ...",
		"Understood? Of course you have! After all it was explained to you by a gnome!!! This gnome happens to be me by the way, just in case you didn't notice!",
	},
})
keywordHandler:addKeyword({ "recruits" }, StdModule.say, { npcHandler = npcHandler, text = "So are you here to become a recruit?" })
keywordHandler:addKeyword({ "about" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"So where to begin? Oh, I know! I am a gnome! And I am not the only one! Don't panic though, we are peaceful, I promise! Of course if I'd be evil then I'd say just the same. Oh boy, we have quite a dilemma here! ...",
		"But let us assume that I am not evil, that is, of course I am not evil, what I mean is give me the benefit of the doubt. ...",
		"So we are the {gnomes}! And we are good people! Which is quite obvious since we are small. We live underground and usually mind our own gnomish business. ...",
		"Which is mostly {about} {crystals} and {mushrooms}, but that is probably not of interest for you now. Well, we are peaceful as I said, but not all underground dwellers are that peaceful, you know? ...",
		"We handled most of them with our own resources, but recently an old, faceless enemy regained power and the {threat} it poses has stretched our resources so thin ...",
		"that even things that we usually handle on a casual basis now pose a serious problem. This is where you come into play. Well that is if you become a {bigfoot}.",
	},
})
keywordHandler:addKeyword({ "bigfoot" }, StdModule.say, { npcHandler = npcHandler, text = "The {Bigfoot} {company} is a troop we are assembling. It is supposed to help us in our efforts to fight the {threats} to gnomekind." })
keywordHandler:addKeyword({ "company" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Well, yes. We figured that you might need some human contact person. To be honest, you big ones are a bit weird sometimes and a human can handle other humans a bit better than we could. ...",
		"So there is Commander Stone, he is the highest ranking {bigfoot} and he will be your contact person later on.",
	},
})
keywordHandler:addKeyword({ "threat" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The underground is a dangerous place even in the best of times. These are not remotely the best of times though. ...",
		"We fight an enormous {threat} that we call {those below} and this war drains all our resources, so that all kind of underground monsters threaten our holdings.",
	},
})
keywordHandler:addKeyword({ "those below" }, StdModule.say, { npcHandler = npcHandler, text = "We don't know who the driving force is, but we encounter their {warriors} and bases in the underground." })
keywordHandler:addKeyword({ "warriors" }, StdModule.say, { npcHandler = npcHandler, text = "Though they sometimes employ tamed monsters that are common in the underground, their foremost {warriors} are the {lost} and abominable magma {creatures}." })
keywordHandler:addKeyword({ "lost" }, StdModule.say, { npcHandler = npcHandler, text = "Their ancestors were probably {dwarfs} who became enslaved ages ago. What is left after all these years of breeding and conditioning is hardly a {dwarf} at all. They are murderous savages beyond compare." })
keywordHandler:addKeyword({ "creatures" }, StdModule.say, { npcHandler = npcHandler, text = "They can be anything, from golems to elementals. What we know is that they are dangerous and fiercely loyal to their masters. They are magma {creatures} and employ a range of fiery attacks. They are strong and fearless and a great {threat} to us." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"We have been allied with the {dwarf} for centuries. Our transfer of knowledge and resources has been quite low though. Sometimes we help each other out. More often than not we will ignore each other and mind our own business. ...",
		"In the last few years though it has become more and more evident that we have common goals and common foes. This build quite strong alliances. ...",
		"We provided the {dwarfs} with gnomish {crystal} cultivating knowledge. Only to some extent of course. ...",
		"The {dwarfs} on the other hand supplied us with metal goods, armor and weapons and have of late introduced us to their allies, that is people like you. ...",
		"That was when we decided to raise an army made up of volunteers from the outside. Something new and revolutionary in gnomish history.",
	},
})
keywordHandler:addKeyword({ "mushroom" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"{Mushrooms} are one of our major resources. We have cultivated and bred different forms of {mushrooms} for different purposes. To us they are far from being merely a food source. ...",
		"{Mushrooms} are grown to supply us with tools or even fabric. Gnomish {mushroom} wool and gnomish {mushroom} linen are an important resource for the gnomish economy. We can even substitute your overworld wood with our {mushrooms}.",
	},
})
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "I never was there but it seems to be some kind of huge city. So I imagine there are a lot of {mushroom} huts and people are singing and dancing all day long" })
keywordHandler:addKeyword({ "gnomes" }, StdModule.say, { npcHandler = npcHandler, text = "The gnomish people are free-spirited though somewhat reclusive towards outsiders." })
keywordHandler:addKeyword({ "sky" }, StdModule.say, { npcHandler = npcHandler, text = "The {sky} is a somewhat frightening concept to us {gnomes}." })
keywordHandler:addKeyword({ "surface" }, StdModule.say, { npcHandler = npcHandler, text = "For all I heard it has to be a place of incredible poverty! They say peole there are so poor, that they even are often out of doors!" })

npcConfig.shop = {
	{ itemName = "teleport crystal", clientId = 16167, buy = 150 },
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
