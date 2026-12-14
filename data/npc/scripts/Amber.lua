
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


-- Merged from our version (wiki/.npc dialogue)
keywordHandler:addKeyword({'how', 'are', 'you'}, StdModule.say, {npcHandler = npcHandler, text = 'I\'m recovering from a {sea} passage.'})
keywordHandler:addKeyword({'how', 'are', 'you'}, StdModule.say, {npcHandler = npcHandler, text = 'I\'m recovering from a {sea} passage.'})
keywordHandler:addKeyword({'how', 'are', 'you'}, StdModule.say, {npcHandler = npcHandler, text = 'I\'m recovering from a {sea} passage.'})
keywordHandler:addKeyword({'mainland'}, StdModule.say, {npcHandler = npcHandler, text = 'You\'ll be surprised once you leave this island. The world outside there is gigantic.'})
keywordHandler:addKeyword({'tools'}, StdModule.say, {npcHandler = npcHandler, text = 'The most important tools you need are a {rope}, a {shovel} and maybe a {torch}.'})
keywordHandler:addKeyword({'rope'}, StdModule.say, {npcHandler = npcHandler, text = 'One day I fell into a hole without having a rope. I was yelling for help for three whole days! Eventually a fisherman passed by and pulled me out with his own rope, lucky me.'})
keywordHandler:addKeyword({'shovel'}, StdModule.say, {npcHandler = npcHandler, text = 'Sometimes I have the strong urge to use it to knock someone out.'})
keywordHandler:addKeyword({'torch'}, StdModule.say, {npcHandler = npcHandler, text = 'You know, on mainland you will be able to cast magic spells which provide you with light. You won\'t really need torches anymore.'})
keywordHandler:addKeyword({'bank'}, StdModule.say, {npcHandler = npcHandler, text = 'I have almost no money with me anyway, so no need to deposit any at the bank.'})
keywordHandler:addKeyword({'destiny'}, StdModule.say, {npcHandler = npcHandler, text = 'You will find your destiny. I\'m sure it\'s something big and important.'})
keywordHandler:addKeyword({'trade'}, StdModule.say, {npcHandler = npcHandler, text = 'Oh, I\'m sorry, but I\'m not interested in buying or selling anything.'})
keywordHandler:addKeyword({'premium'}, StdModule.say, {npcHandler = npcHandler, text = 'I wouldn\'t want to miss being a premium adventurer. Everything is so much easier!'})
keywordHandler:addKeyword({'al', 'dee'}, StdModule.say, {npcHandler = npcHandler, text = 'I don\'t have much to say about him. I think he sells {tools}.'})
keywordHandler:addKeyword({'al', 'dee'}, StdModule.say, {npcHandler = npcHandler, text = 'I don\'t have much to say about him. I think he sells {tools}.'})
keywordHandler:addKeyword({'loui'}, StdModule.say, {npcHandler = npcHandler, text = 'Never seen him around.'})
keywordHandler:addKeyword({'zirella'}, StdModule.say, {npcHandler = npcHandler, text = 'She seriously asked me if she could have the remains of my {raft} as fire wood! Can you imagine that??'})
keywordHandler:addKeyword({'santiago'}, StdModule.say, {npcHandler = npcHandler, text = 'He promised to repair my {raft}.'})
keywordHandler:addKeyword({'amber'}, StdModule.say, {npcHandler = npcHandler, text = 'Did you know my name is also the name of a gem?'})
keywordHandler:addKeyword({'tom'}, StdModule.say, {npcHandler = npcHandler, text = 'To me he seems a bit rude, but maybe that\'s just my impression.'})
keywordHandler:addKeyword({'lee\'delle'}, StdModule.say, {npcHandler = npcHandler, text = 'I heard her offers are extraordinarily good.'})
keywordHandler:addKeyword({'oracle'}, StdModule.say, {npcHandler = npcHandler, text = 'The oracle is said to show you your {destiny} once you are level 8.'})
keywordHandler:addKeyword({'norma'}, StdModule.say, {npcHandler = npcHandler, text = 'She has changed a lot since I last saw her.'})
keywordHandler:addKeyword({'lily'}, StdModule.say, {npcHandler = npcHandler, text = 'Hm, I think I haven\'t met her yet.'})
keywordHandler:addKeyword({'billy'}, StdModule.say, {npcHandler = npcHandler, text = 'He brought me some of his famous rat stew. I really didn\'t want to insult him, but I simply can\'t eat something like that. So I told him I\'m a vegetarian and I only eat fish. <gulps>'})
keywordHandler:addKeyword({'paulie'}, StdModule.say, {npcHandler = npcHandler, text = 'No, I didn\'t go to the {bank} yet.'})
keywordHandler:addKeyword({'dixi'}, StdModule.say, {npcHandler = npcHandler, text = 'I don\'t really know her, but she seems to be a nice girl.'})
keywordHandler:addKeyword({'zerbrus'}, StdModule.say, {npcHandler = npcHandler, text = 'An extraordinary warrior. He\'s the first and last line of defence of {Rookgaard}.'})
keywordHandler:addKeyword({'orc'}, StdModule.say, {npcHandler = npcHandler, text = 'Not the nicest guys you can encounter. I had some clashes with them and finally ended up being their {prisoner} for a few months.'})
keywordHandler:addKeyword({'salmon'}, StdModule.say, {npcHandler = npcHandler, text = 'Yeah! If you give me some salmon, I\'ll tell you another Orcish word. Okay?'})
keywordHandler:addKeyword({'book'}, StdModule.say, {npcHandler = npcHandler, text = 'Do you bring me my notebook?'})

function creatureSayCallback(cid, type, msg)
	if(not npcHandler:isFocused(cid)) then
		return false
	end
	
	if msgcontains(msg, 'book') or msgcontains(msg, 'notebook') then
	npcHandler:say('Do you bring me my notebook?')
	npcHandler.topic[cid] = 1
	
	elseif msgcontains(msg, 'yes') and npcHandler.topic[cid] == 1 and getPlayerItemCount(cid,1955) >= 1 then
	npcHandler:say('Excellent. Here, take this short sword, that might serve you well.')
	doPlayerAddItem(cid, 2406)
	doPlayerRemoveItem(cid,1955, 1)
	npcHandler.topic[cid] = 0
	elseif msgcontains(msg, 'yes') and npcHandler.topic[cid] == 1 and getPlayerItemCount(cid,1955) == 0 then
	npcHandler:say('Hm, you don\'t have it.')
	npcHandler.topic[cid] = 0
	elseif msgcontains(msg, 'no') and npcHandler.topic[cid] == 1 then
	npcHandler:say('Too bad.')
	npcHandler.topic[cid] = 0
	
	elseif msgcontains(msg, 'orcish') or msgcontains(msg, 'language') or msgcontains(msg, 'prisoner') then
	npcHandler:say('I speak some orcish words, not much though, just \'yes\' and \'no\' and such basic.')
	npcHandler.topic[cid] = 2
	
	elseif msgcontains(msg, 'yes') and npcHandler.topic[cid] == 2 then
	npcHandler:say('It\'s \'mok\' in orcish. I help you more about that if you have some food.')
	elseif msgcontains(msg, 'no') and npcHandler.topic[cid] == 2 then
	npcHandler:say('In orcish that\'s \'burp\'. I help you more about that if you have some food.')
	
	elseif msgcontains(msg, 'food') then
	npcHandler:say('My favorite dish is salmon. Oh please, bring me some of it.')
	
	elseif msgcontains(msg, 'salmon') then
	npcHandler:say('Yeah! If you give me some salmon I will tell you more about the orcish language.')
	npcHandler.topic[cid] = 3
	
	elseif msgcontains(msg, 'yes') and npcHandler.topic[cid] == 3 and getPlayerItemCount(cid,2668) >= 1 then
	npcHandler:say('Thank you. Orcs call arrows \'pixo\'.')
	doPlayerRemoveItem(cid,2668,1)
	elseif msgcontains(msg, 'yes') and npcHandler.topic[cid] == 3 and getPlayerItemCount(cid,2668) == 0 then
	npcHandler:say('You don\'t have one!')
	npcHandler.topic[cid] = 0
	
	elseif msgcontains(msg, 'bye') and (npcHandler.topic[cid] >= 1 and npcHandler.topic[cid] <= 3) then
	npcHandler:say('See you later.')
	npcHandler.topic[cid] = 0
	
	end

	return true
end

keywordHandler:addKeyword({'how are you'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I am recovering from a sea journey."})
keywordHandler:addKeyword({'job'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I explore and seek adventure."})
keywordHandler:addKeyword({'explore'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I have been almost everywhere in Tibia."})
keywordHandler:addKeyword({'adventure'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I fought fierce monsters, climbed the highest mountains, and crossed the sea on a raft."})
keywordHandler:addKeyword({'sea'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "My trip over the sea was horrible. The weather was bad, the waves high and my raft quite simple."})
keywordHandler:addKeyword({'time'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Sorry, I lost my watch in a storm."})
keywordHandler:addKeyword({'help'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I can't help you much beyond information."})
keywordHandler:addKeyword({'information'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Just ask and I'll try to answer."})
keywordHandler:addKeyword({'dungeon'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I have not had the time to explore the dungeons of this isle, but I have seen two big caves in the east, and there is a ruined tower in the northwest."})
keywordHandler:addKeyword({'sewer'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I like sewers. I made my very first battle experience in the Thais sewers. The small sewersystem of Rookgaard has some nasty rats to fight."})
keywordHandler:addKeyword({'assistant'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I have a job of great responsibility. Mostly I keep annoying persons away from my boss."})
keywordHandler:addKeyword({'monster'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Oh, I fought orcs, cyclopses, minotaurs, and even green dragons."})
keywordHandler:addKeyword({'cyclops'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Horrible monsters they are."})
keywordHandler:addKeyword({'minotaur'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Horrible monsters they are."})
keywordHandler:addKeyword({'dragon'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Horrible monsters they are."})
keywordHandler:addKeyword({'raft'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I left my raft at the south eastern shore. I forgot my private notebook on it. If you could return it to me I would be very grateful."})
keywordHandler:addKeyword({'quest'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I left my raft at the south eastern shore. I forgot my private notebook on it. If you could return it to me I would be very grateful."})
keywordHandler:addKeyword({'mission'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I left my raft at the south eastern shore. I forgot my private notebook on it. If you could return it to me I would be very grateful."})
keywordHandler:addKeyword({'seymour'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I think this poor guy was a bad choice as the head of the academy."})
keywordHandler:addKeyword({'academy'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "A fine institution, but it needs definitely more funds from the king."})
keywordHandler:addKeyword({'king'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "King Tibianus is the ruler of Thais."})
keywordHandler:addKeyword({'thais'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "A fine city, but the king has some problems enforcing the law."})
keywordHandler:addKeyword({'cipfried'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "A gentle person. You should visit him, if you have problems."})
keywordHandler:addKeyword({'dallheim'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "An extraordinary warrior. He's the first and last line of defense of Rookgaard."})
keywordHandler:addKeyword({'hyacinth'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Hyacinth is a great healer. He lives somewhere hidden on this isle."})
keywordHandler:addKeyword({'willie'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "He's funny in his own, gruffy way."})
keywordHandler:addKeyword({'obi'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "He's a funny little man."})
keywordHandler:addKeyword({'weapon'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "The best weapons on this isle are just toothpicks, compared with the weapons warriors of the mainland wield."})
keywordHandler:addKeyword({'magic'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "You can learn spells only in the guildhalls of the mainland."})
keywordHandler:addKeyword({'tibia'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I try to explore each spot of Tibia, and one day I will succeed."})
keywordHandler:addKeyword({'castle'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "If you travel to Thais, you really should visit the marvelous castle."})
keywordHandler:addKeyword({'language'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I speak some orcish words, not much though, just 'yes' and 'no' and such basic."})
keywordHandler:addKeyword({'prisoner'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "I speak some orcish words, not much though, just 'yes' and 'no' and such basic."})
keywordHandler:addKeyword({'food'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "My favorite dish is salmon. Oh please, bring me some of it."})

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())