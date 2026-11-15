local internalNpcName = "Ezean"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 339,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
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

npcHandler:setMessage(MESSAGE_GREET, "Hello. How may I help you |PLAYERNAME|? Ask me for a {trade} if you want to {buy} something. I can also explain the {mail} system.")
npcHandler:setMessage(MESSAGE_FAREWELL, "It was a pleasure to help you, |PLAYERNAME|.")
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, text = "You are not like ze ozer humanz in {Zao}. Zey are nozing but animalz. You at leazt zhow zome form of intelligence and you have even won ze great {tournament}." })
keywordHandler:addKeyword({ "zao" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"{Zalamon} zayz ze land waz a better plaze before ze {dragon kingz} came here. In fact it waz zo wonderful zat ze lizard people became lazy in zeir whorship of ze great znake. ...",
		"Zey did not learn from ze warningz he zend zem and in zeir greatezt blazphemy turned away from ze great znake to ze dragonz. Now {Zao} iz ill. You can zee ze zicknez everywhere. ...",
		"I zink ze dragonz came from a curzed place zat waz deztroyed by zat zicknez and zey brought it here and doomed uz all.",
	},
})
keywordHandler:addKeyword({ "tournament" }, StdModule.say, { npcHandler = npcHandler, text = "I guezz {Zalamon} coonziderz you an {ally}." })
keywordHandler:addKeyword({ "ally" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Yez, Yez, {human}. You have achieved zome amazing zingz. Ztill I wonder what made {Zalamon} aczept ze help of you zoftzkinz. I zink he muzt act on zome kind of divine inzpiration to invite outziderz into our {movement}. ...",
		"We rely on greatezt zercercy and I do not like ze idea of rizking our zafety by truzting non-lizardz. But I will aczept ze decizion of our leader. I guez it iz too late to mourn over a crushed eggshell anyway.",
	},
})
keywordHandler:addKeyword({ "zalamon" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"{Zalamon}, ze priezt, iz blezzed by ze great znake. It iz hiz wizdom and rezolve zat formed uz into a {movement} zat one day might free our people. He iz ze head of ze reziztanze. ...",
		"Wizout him everyzing would collapze. He haz to be guarded at all coztz.",
	},
})
keywordHandler:addKeyword({ "movement" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Zere are only a few of uz who can rezizt zat pull in our mindz. Our people are bound to ze {dragon kingz} in zome magic way I don't underztand. ...",
		"Zoze few of uz, born wizout zat connection are uzually killed az zoon az zey are dizcovered. Zome of uz zough, zeem to develop a reziztance to zat prezenze in our mindz. ...",
		"It iz hard for zose who don't feel ze conztant urge to zerve ze {dragon kingz} to zurvive in our zoziety let alone to find each ozer. ...",
		"Ze great znake haz gifted {Zalamon} with ze 'zight'. He can zee who iz not captured in ze web of ze {dragon kingz} zat zpanz ze land. Ziz iz how he found uz. ...",
		"Zough we are few now, az zoon az ze domination by ze {dragon kingz} will end our people will be free onze again. I do my bezt to help and {offer} my zervice.",
	},
})
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "Of courze, have a look on my ztuff. When I left I managed to take enough offize ztationery wiz me to equip an entire army. Of penzil pusherz." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "Of courze, have a look on my ztuff. When I left I managed to take enough offize ztationery wiz me to equip an entire army. Of penzil pusherz." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "Of courze, have a look on my ztuff. When I left I managed to take enough offize ztationery wiz me to equip an entire army. Of penzil pusherz." })
keywordHandler:addKeyword({ "stuff" }, StdModule.say, { npcHandler = npcHandler, text = "Of courze, have a look on my ztuff. When I left I managed to take enough offize ztationery wiz me to equip an entire army. Of penzil pusherz." })
keywordHandler:addKeyword({ "ware" }, StdModule.say, { npcHandler = npcHandler, text = "Of courze, have a look on my ztuff. When I left I managed to take enough offize ztationery wiz me to equip an entire army. Of penzil pusherz." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "Of courze, have a look on my ztuff. When I left I managed to take enough offize ztationery wiz me to equip an entire army. Of penzil pusherz." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, text = "Of courze, have a look on my ztuff. When I left I managed to take enough offize ztationery wiz me to equip an entire army. Of penzil pusherz." })
keywordHandler:addKeyword({ "trade" }, StdModule.say, { npcHandler = npcHandler, text = "Of courze, have a look on my ztuff. When I left I managed to take enough offize ztationery wiz me to equip an entire army. Of penzil pusherz." })
keywordHandler:addKeyword({ "corruption" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"I have no idea what zat truly iz. Zere are ancient talez about a great plague. Perhapz it iz ztill not over but haz changed? Who knowz. ...",
		"We have more urgent matterz to handle. When we got rid of the dragonz we have all zhe time we need to care for zuch zingz.",
	},
})
keywordHandler:addKeyword({ "emperor" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"It iz ze mozt powerful and ruzlezz of ze dragonz zat came here. It waz ze oldezt of zem. Ancient even by dragon ztandartz. After he gazered control of ze empire he took rezidenze in ze imperial palaze. ...",
		"Only hiz clozezt minionz have aczezz to him and he rulez zrough ze lezzer dragonz.",
	},
})
keywordHandler:addKeyword({ "snake" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"It iz a shame zat I know zo little about ze great znake. Zhe teachingz of zhe znake god became forbidden long ago. If it where not for {Zalamon} ze great znake might have become forgotten. ...",
		"Zis iz why ze great znake gifted him wiz an impozzibly long life and beztowed upon him ozer powers like hiz 'zight'.",
	},
})
keywordHandler:addKeyword({ "chosen" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Zey are filled wiz ze {corruption} zat taintz ze land. Firzt zoze mad zingz were zeen az abominationz and cazt out or deztroyed. ...",
		"But az mad az zhy might be, zeir connection to ze {dragon kingz} iz ztrong and zey did not allow zis creaturez to be punished. ...",
		"Ze {dragon kingz} told ze people zat zis creaturez are blezzed and should be reveered.",
	},
})
keywordHandler:addKeyword({ "dragon kingz" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Ze {dragon kingz} came from nowhere in a time of great dezpair. Zey zeized ze opportunity and offered zeir help. My people did not know ze prize zey would have to pay. ...",
		"Zey moved into pozitionz of power in ze war againzt ze orcz and zoon zeir zuggeztionz became orderz. ...",
		"Az zey begun to demand obedienze mozt people zaw zem ztill az zaviourz, ozerz zought zey were nezezary to win ze war and ze only hope for our people to zurvive and yet ozerz feared zeir might. ...",
		"When ze ozerz rebelled zey where crushed by ze {dragon kingz} and all ozerz were bound by zome foul magic to ze {dragon kingz} will.",
	},
})
keywordHandler:addKeyword({ "orc" }, StdModule.say, { npcHandler = npcHandler, text = "Zey are ze onez to blame for our mizery. If not for zeze beaztz, our nation would have been ztrong enough to drive zose dragonz away when zey came." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am a lezzer bureaucrat of ze empire but my true calling iz to free my people from ze clawz of ze {dragon kingz} once and for all. I gather intelligence for our {movement} and carry out ze planz of our great leader {Zalamon}." })
keywordHandler:addKeyword({ "rebellion" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Ze firzt uprizing againzt ze dragonz datez back to ze dayz when zey zeized power. Zen a coalition waz haztily formed to oppoze zem. But zey were few and zey undereztimated ze power of ze dragonz. ...",
		"Zey were crushed and ze few survivorz became hunted.",
	},
})
keywordHandler:addKeyword({ "sight" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"I don't underztand ze zpecificz but it zeemz {Zalamon} zeez an invizible band zat connectz mozt of ze lizard people to one of ze {dragon kingz}. ...",
		"And if I underztood it right ze {dragon kingz} zemzelvez are connected zrough zuch a bond to zomezing in ze imperial palaze, probably ze dragon {emperor} itzelf. Everyone bound zat way feelz ze urge to pleaze and obey ze {dragon kingz}. ...",
		"Ze zight allowz {Zalamon} to find zoze who ezcaped ze domination of ze {dragon kingz} az well az being dizcovered and eleminated.",
	},
})
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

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
