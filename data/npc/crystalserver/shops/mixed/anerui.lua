local internalNpcName = "Anerui"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 63,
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

keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the mistress of the {hunt}. At this place you may {buy} the {food} our {hunts} provide." })
keywordHandler:addKeyword({ "hunt" }, StdModule.say, { npcHandler = npcHandler, text = "Hunting is an art, practiced too often by diletantes. Every fool with a {bow} or a {spear} considers himself a {hunter}." })
keywordHandler:addKeyword({ "bow" }, StdModule.say, { npcHandler = npcHandler, text = "{Bow}, {arrow}, and {spear} are the {hunters}' best friends. In the northeast of the town one of us may {sell} such tools." })
keywordHandler:addKeyword({ "hunter" }, StdModule.say, { npcHandler = npcHandler, text = "{Hunters} live a {life} of freedom and closeness to {nature}, unlike a simple farmer or {bugherder}." })
keywordHandler:addKeyword({ "nature" }, StdModule.say, { npcHandler = npcHandler, text = "{Nature} is not a friend but an unforgiving {teacher}, and the lessons we have to learn are endless." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Watch the sky, it will tell you." })
keywordHandler:addKeyword({ "crunor" }, StdModule.say, { npcHandler = npcHandler, text = "I guess it's a {human} god for the {human} sight of {nature}. I have not much knowledge of this entity." })
keywordHandler:addKeyword({ "teshial" }, StdModule.say, { npcHandler = npcHandler, text = "If they ever existed they are gone now." })
keywordHandler:addKeyword({ "kuridai" }, StdModule.say, { npcHandler = npcHandler, text = "The {Kuridai} are too agressive not only to people but also to the enviroment. They lack any understanding of the {balance} that we know as {nature}." })
keywordHandler:addKeyword({ "balance" }, StdModule.say, { npcHandler = npcHandler, text = "The {balance} of {nature}, of course. It's everywhere, so don't ask but observe and learn." })
keywordHandler:addKeyword({ "deraisim" }, StdModule.say, { npcHandler = npcHandler, text = "We try to live in harmony with the forces of {nature}, may they be living or unliving." })
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, text = "The {humans} are a loud and ugly race. They lack any grace and are more kin to the orcs then to us." })
keywordHandler:addKeyword({ "death" }, StdModule.say, { npcHandler = npcHandler, text = "{Life} and {death} are significant parts of the {balance}." })
keywordHandler:addKeyword({ "life" }, StdModule.say, { npcHandler = npcHandler, text = "{Life} and {death} are significant parts of the {balance}." })
keywordHandler:addKeyword({ "troll" }, StdModule.say, { npcHandler = npcHandler, text = "I despise their presence in our town, but it may be a necessary evil." })
keywordHandler:addKeyword({ "elf" }, StdModule.say, { npcHandler = npcHandler, text = "That is the race to which I belong." })
keywordHandler:addKeyword({ "cenath" }, StdModule.say, { npcHandler = npcHandler, text = "The magic they wield is all that matters to them." })

keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Carlin} needs our protection and resources. Of course they will turn on us as soon as they feel strong enough." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Thais} is to far away to prove a threat but also is of little help if problems should occur." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Venore} profits greatly from the {trade} with Ab'Denriel. I see those traders as leeches that suck away our resources." })
keywordHandler:addKeyword({ "roderick" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He is our contact person to the thaian kingdom and a necessary evil." })
keywordHandler:addKeyword({ "olrick" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He would love to be an {elf} but still is more kind of a pale orc." })
keywordHandler:addKeyword({ "game" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hunting is an art, practiced too often by diletantes. Every fool with a {bow} or a {spear} considers himself a {hunter}." })
keywordHandler:addKeyword({ "pray" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hunting is an art, practiced too often by diletantes. Every fool with a {bow} or a {spear} considers himself a {hunter}." })
keywordHandler:addKeyword({ "forest" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {forests} are the gardens of {life}. {Nature} provides enough for everyone's need, but not enough for everyone's greed." })
keywordHandler:addKeyword({ "teach" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Most lessons {nature} teaches are about {life} and {death}." })
keywordHandler:addKeyword({ "dea" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Life} and {death} are significant parts of the {balance}." })
keywordHandler:addKeyword({ "bugherder" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, a person who herds {bugs} of course." })
keywordHandler:addKeyword({ "bugs" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {bugs} provide us with chitin for equipment, {bugmilk}, and bugmeat." })
keywordHandler:addKeyword({ "bugmilk" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's delicious. Brasith {sells} it in his store." })
keywordHandler:addKeyword({ "arrow" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Bow}, {arrow}, and {spear} are the {hunters}' best friends. In the northeast of the town one of us may {sell} such tools." })
keywordHandler:addKeyword({ "spear" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Bow}, {arrow}, and {spear} are the {hunters}' best friends. In the northeast of the town one of us may {sell} such tools." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That is the race to which I belong." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I will never understand these little people of the mountains." })
keywordHandler:addKeyword({ "abdaisim" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {Abdaisim} are our brothers and sisters in spirit. We stay in contact with them, exchanging news and items." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The defiler. I will not talk about him." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} meat and ham." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} meat and ham." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} meat and ham." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} meat and ham." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} meat and ham." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} meat and ham." })

-- Greeting message
keywordHandler:addGreetKeyword({ "ashari" }, { npcHandler = npcHandler, text = "Ashari, |PLAYERNAME|." })
-- Farewell message
keywordHandler:addFarewellKeyword({ "asgha thrazi" }, { npcHandler = npcHandler, text = "{Asha Thrazi}." })


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "asha thrazi" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Asha Thrazi}." })
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} meat and ham." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} meat and ham." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {sell} meat and ham." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am Anerui Mourningleaf." })
keywordHandler:addKeyword({ "olrik" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He would love to be an {elf} but still is more kind of a pale orc." })
keywordHandler:addKeyword({ "prey" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hunting is an art, practiced too often by diletantes. Every fool with a {bow} or a {spear} considers himself a {hunter}." })
keywordHandler:addKeyword({ "teacher" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Most lessons {nature} teaches are about {life} and {death}." })
npcHandler:setMessage(MESSAGE_GREET, "Ashari |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "{Asha Thrazi}.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "{Asha Thrazi}.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcConfig.shop = {
	{ itemName = "ham", clientId = 3582, buy = 6 },
	{ itemName = "meat", clientId = 3577, buy = 4 },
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
