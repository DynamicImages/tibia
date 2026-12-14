
local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)



-- OTServ event handling functions
function onCreatureAppear(cid)			npcHandler:onCreatureAppear(cid)			end
function onCreatureDisappear(cid)		npcHandler:onCreatureDisappear(cid)			end
function onCreatureSay(cid, type, msg)		npcHandler:onCreatureSay(cid, type, msg)		end
function onThink()				npcHandler:onThink()					end

local shopModule = ShopModule:new()
npcHandler:addModule(shopModule)

shopModule:addSellableItem({'rat', 'dead rat'}, 2813, 2)
shopModule:addSellableItem({'rabbit', 'dead rabbit'}, 2992, 2)
shopModule:addSellableItem({'wolf', 'dead wolf'}, 2826, 5)
 
keywordHandler:addKeyword({'how are you'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Much to do, these days."})
keywordHandler:addKeyword({'job'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I'm the local tanner. I buy fresh animal corpses, tan them, and convert them into fine leather clothes ...","I'm only selling to major customers. But I'm buying fresh corpses of rats, rabbits and wolves from you."})
keywordHandler:addKeyword({'name'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "My name is Tom the tanner."})
keywordHandler:addKeyword({'tanner'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "That's my job. I buy fresh animal corpses, tan them, and convert them into fine leather clothes."})
keywordHandler:addKeyword({'corpse'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I'm buying fresh corpses of rats, rabbits and wolves. What do you want to sell?"})
keywordHandler:addKeyword({'animal'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I'm buying fresh corpses of rats, rabbits and wolves. What do you want to sell?"})
keywordHandler:addKeyword({'monster'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I'm buying fresh corpses of rats, rabbits and wolves. What do you want to sell?"})
keywordHandler:addKeyword({'wares'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I'm buying fresh corpses of rats, rabbits and wolves. What do you want to sell?"})
keywordHandler:addKeyword({'major'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Yes. Obi, Norma and good old Al. Go ask them for leather clothes."})
keywordHandler:addKeyword({'customer'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Yes. Obi, Norma and good old Al. Go ask them for leather clothes."})
keywordHandler:addKeyword({'time'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Sorry, I haven't been outside for a while, so I don't know."})
keywordHandler:addKeyword({'help'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Help? I will give you a few gold coins if you have some dead animals for me."})
keywordHandler:addKeyword({'troll'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Troll leather stinks. Can't use it."})
keywordHandler:addKeyword({'orc'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I don't buy Orcs. Their skin is too scratchy."})
keywordHandler:addKeyword({'human'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Are you crazy?!"})
keywordHandler:addKeyword({'sell'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Sorry. I'm only selling to major customers. But I'm buying fresh corpses of rats, rabbits and wolves from you."})



-- Merged from our version (wiki/.npc dialogue)
keywordHandler:addKeyword({'merchant'}, StdModule.say, {npcHandler = npcHandler, text = '{Dixi} and {Lee\'Delle} sell my leather clothes in their shops.'})
keywordHandler:addKeyword({'information'}, StdModule.say, {npcHandler = npcHandler, text = 'Do I look like a tourist information centre? Go ask someone else.'})
keywordHandler:addKeyword({'fresh'}, StdModule.say, {npcHandler = npcHandler, text = 'Fresh means: shortly after their death.'})
keywordHandler:addKeyword({'how', 'are', 'you'}, StdModule.say, {npcHandler = npcHandler, text = 'Much to do these days.'})
keywordHandler:addKeyword({'how', 'are', 'you'}, StdModule.say, {npcHandler = npcHandler, text = 'Much to do these days.'})
keywordHandler:addKeyword({'how', 'are', 'you'}, StdModule.say, {npcHandler = npcHandler, text = 'Much to do these days.'})
keywordHandler:addKeyword({'dungeon'}, StdModule.say, {npcHandler = npcHandler, text = 'Dungeons can be dangerous without proper {equipment}.'})
keywordHandler:addKeyword({'equipment'}, StdModule.say, {npcHandler = npcHandler, text = 'You need at least a {backpack}, a {rope}, a {shovel}, a {weapon}, an {armor} and a {shield}.'})
keywordHandler:addKeyword({'backpack'}, StdModule.say, {npcHandler = npcHandler, text = 'Nope, sorry, don\'t sell that. Go see {Al Dee} or {Lee\'Delle}.'})
keywordHandler:addKeyword({'armor'}, StdModule.say, {npcHandler = npcHandler, text = 'Nope, sorry, don\'t sell that. Ask {Dixi} or {Lee\'Delle}.'})
keywordHandler:addKeyword({'weapon'}, StdModule.say, {npcHandler = npcHandler, text = 'Nope, sorry, don\'t sell that. Ask {Obi} or {Lee\'Delle}.'})
keywordHandler:addKeyword({'al', 'dee'}, StdModule.say, {npcHandler = npcHandler, text = 'He\'s an apple polisher.'})
keywordHandler:addKeyword({'al', 'dee'}, StdModule.say, {npcHandler = npcHandler, text = 'He\'s an apple polisher.'})
keywordHandler:addKeyword({'amber'}, StdModule.say, {npcHandler = npcHandler, text = 'Now that\'s an interesting woman.'})
keywordHandler:addKeyword({'billy'}, StdModule.say, {npcHandler = npcHandler, text = 'He\'s a better cook than his cousin {Willie}, actually.'})
keywordHandler:addKeyword({'willie'}, StdModule.say, {npcHandler = npcHandler, text = 'I kinda like him. At least he says what he thinks.'})
keywordHandler:addKeyword({'tom'}, StdModule.say, {npcHandler = npcHandler, text = 'Yep.'})
keywordHandler:addKeyword({'seymour'}, StdModule.say, {npcHandler = npcHandler, text = 'He sticks his nose too much in books.'})
keywordHandler:addKeyword({'zirella'}, StdModule.say, {npcHandler = npcHandler, text = 'My mother?? Did you meet my mother??'})
keywordHandler:addKeyword({'santiago'}, StdModule.say, {npcHandler = npcHandler, text = 'I don\'t have a problem with him.'})
keywordHandler:addKeyword({'paulie'}, StdModule.say, {npcHandler = npcHandler, text = 'Typical pencil pusher.'})
keywordHandler:addKeyword({'oracle'}, StdModule.say, {npcHandler = npcHandler, text = 'It\'s in the academy, just above Seymour. Go there once you are level 8 to leave this place.'})
keywordHandler:addKeyword({'obi'}, StdModule.say, {npcHandler = npcHandler, text = 'He is such a hypocrite.'})
keywordHandler:addKeyword({'norma'}, StdModule.say, {npcHandler = npcHandler, text = 'I like her beer.'})
keywordHandler:addKeyword({'dixi'}, StdModule.say, {npcHandler = npcHandler, text = 'She buys my fine leather clothes.'})
keywordHandler:addKeyword({'loui'}, StdModule.say, {npcHandler = npcHandler, text = 'I wonder what spectacular monsters he has found.'})
keywordHandler:addKeyword({'lee\'delle'}, StdModule.say, {npcHandler = npcHandler, text = 'Her nose is a little high in the air, I think. She never shakes my hand.'})
keywordHandler:addKeyword({'hyacinth'}, StdModule.say, {npcHandler = npcHandler, text = 'I wonder if he\'s angry because his potion monopoly fell.'})
keywordHandler:addKeyword({'cipfried'}, StdModule.say, {npcHandler = npcHandler, text = 'I\'m not what you\'d call a \'believer\'.'})
keywordHandler:addKeyword({'dallheim'}, StdModule.say, {npcHandler = npcHandler, text = 'He\'s okay.'})

function creatureSayCallback(cid, type, msg) msg = string.lower(msg)
	if(not npcHandler:isFocused(cid)) then
		return false
	end
	
if msgcontains(msg, 'rat') then
	npcHandler:say("I'll give you 2 gold for per dead rat. Do you accept?", 1)
	npcHandler.topic[cid] = 2
	
elseif npcHandler.topic[cid] == 2 and msgcontains(msg, 'yes') then
AMOUNTRAT = getPlayerItemCount(cid,2813)
if AMOUNTRAT >= 1 then
	if doPlayerRemoveItem(cid, 2813, AMOUNTRAT) == true then
	doPlayerAddMoney(cid, AMOUNTRAT*2)
	npcHandler:say("Deal. By the way: If you'd like to hunt something bigger, check the cellar of the stables to the north. Some adventurer used to store his loot under a loose board beneath a barrel. He might have forgotten something when he left the isle.", 1)
	end
else
npcHandler:say("Sorry, you do not have any fresh one.", 1)
end
npcHandler.topic[cid] = 0

elseif npcHandler.topic[cid] == 2 and msgcontains(msg, '') then
npcHandler:say("Maybe another time.", 1)
npcHandler.topic[cid] = 0


elseif msgcontains(msg, 'rabbit') then
	npcHandler:say("I'll give you 2 gold for per dead rabbit. Do you accept?", 1)
	npcHandler.topic[cid] = 3
	
elseif npcHandler.topic[cid] == 3 and msgcontains(msg, 'yes') then
AMOUNTRABBIT = getPlayerItemCount(cid,2992)
if AMOUNTRABBIT >= 1 then
	if doPlayerRemoveItem(cid, 2992, AMOUNTRABBIT) == true then
	doPlayerAddMoney(cid, AMOUNTRABBIT*2)
	npcHandler:say("Deal. By the way: If you'd like to hunt something bigger, check the cellar of the stables to the north. Some adventurer used to store his loot under a loose board beneath a barrel. He might have forgotten something when he left the isle.", 1)
	end
else
npcHandler:say("Sorry, you do not have any fresh one.", 1)
end
npcHandler.topic[cid] = 0

elseif npcHandler.topic[cid] == 3 and msgcontains(msg, '') then
npcHandler:say("Maybe another time.", 1)
npcHandler.topic[cid] = 0


elseif msgcontains(msg, 'wolf') or msgcontains(msg, 'wolves') then
	npcHandler:say("I'll give you 5 gold for per dead worlf. Do you accept?", 1)
	npcHandler.topic[cid] = 4
	
elseif npcHandler.topic[cid] == 4 and msgcontains(msg, 'yes') then
AMOUNTWOLF = getPlayerItemCount(cid,2826)
if AMOUNTWOLF >= 1 then
	if doPlayerRemoveItem(cid, 2826, AMOUNTWOLF) == true then
	doPlayerAddMoney(cid, AMOUNTWOLF*5)
	npcHandler:say("Deal. By the way: If you'd like to hunt something bigger, check the cellar of the stables to the north. Some adventurer used to store his loot under a loose board beneath a barrel. He might have forgotten something when he left the isle.", 1)
	end
else
npcHandler:say("Sorry, you do not have any fresh one.", 1)
end
npcHandler.topic[cid] = 0

elseif npcHandler.topic[cid] == 4 and msgcontains(msg, '') then
npcHandler:say("Maybe another time.", 1)
npcHandler.topic[cid] = 0

end		
    return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())