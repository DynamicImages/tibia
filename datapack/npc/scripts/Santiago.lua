local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid)			npcHandler:onCreatureAppear(cid)			end
function onCreatureDisappear(cid)		npcHandler:onCreatureDisappear(cid)			end
function onCreatureSay(cid, type, msg)		npcHandler:onCreatureSay(cid, type, msg)		end
function onThink()		npcHandler:onThink()		end

local voices = {
	{ text = 'Evil little beasts... I hope someone helps me fight them.' },
	{ text = 'Nasty creepy crawlies!' },
	{ text = 'Hey! You over there, could you help me with a little quest? Just say \'hi\' or \'hello\' to talk to me!' },
	{ text = 'Don\'t be shy, can\'t hurt to greet me with \'hello\' or \'hi\'!' }
}
npcHandler:addModule(VoiceModule:new(voices))

local storeTalkCid = {}
local function greetCallback(cid)
	local player = Player(cid)
	if player:getStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage) < 1 then
		player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage, 1)
		player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoQuestLog, 1)
		npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|, nice to see you on Rookgaard! I saw you walking by and wondered if you could help me. Could you? Please, say {yes}!")
		storeTalkCid[cid] = 0
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage) == 1 then
		npcHandler:setMessage(MESSAGE_GREET, "Oh, |PLAYERNAME|, it's you again! It's probably impolite to disturb a busy adventurer like you, but I really need help. Please, say {yes}!")
		storeTalkCid[cid] = 0
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage) == 2 then
		npcHandler:say("Oh, what's wrong? As I said, simply go to my house south of here and go upstairs. Then come back and we'll continue our chat.", cid)
		Position(32033, 32277, 6):sendMagicEffect(CONST_ME_TUTORIALARROW)
		return false
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage) == 3 then
		npcHandler:setMessage(MESSAGE_GREET, "Welcome back, |PLAYERNAME|! Ahh, you found my chest. Let me take a look at you. You put on that coat, {yes}?")
		storeTalkCid[cid] = 2
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage) == 4 then
		npcHandler:setMessage(MESSAGE_GREET, "Hey, I want to give you a weapon for free! You should not refuse that, in fact you should say '{yes}'!")
		storeTalkCid[cid] = 2
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage) == 5 then
		npcHandler:say("I've forgotten to tell you something. Of course I need proof that you killed cockroaches. Please bring me at least 3 of their legs. Good luck!", cid)
		player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage, 6)
		return false
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage) == 6 then
		if player:removeItem(8710, 3) then
			npcHandler:setMessage(MESSAGE_GREET, "Good job! For that, I'll grant you 100 experience points! Oh - what was that? I think you advanced a level, {right}?")
			player:addExperience(100, true)
			player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoQuestLog, 5)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage, 7)
			storeTalkCid[cid] = 4
		else
			npcHandler:say("I've forgotten to tell you something. Of course I need proof that you killed cockroaches. Please bring me at least 3 of their legs. Good luck!", cid)
			return false
		end
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage) == 7 then
		npcHandler:setMessage(MESSAGE_GREET, "Welcome back! Where were we... ? Ah, right, I asked you if you saw your 'level up'! You did, {right}?")
		storeTalkCid[cid] = 4
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage) == 8 then
		npcHandler:setMessage(MESSAGE_GREET, "Welcome back! Where were we... ? Ah, right, I asked you if those nasty cockroaches {hurt} you! Did they?")
		storeTalkCid[cid] = 5
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage) == 9 then
		npcHandler:setMessage(MESSAGE_GREET, "Welcome back! Where were we... ? Ah, right, I asked you if I should demonstrate some damage on you. Let's do it, {okay}?")
		storeTalkCid[cid] = 6
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage) == 10 then
		npcHandler:setMessage(MESSAGE_GREET, "Welcome back! Where were we... ? Ah, right, I was about to show you how you regain health, right?")
		storeTalkCid[cid] = 7
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage) == 11 then
		npcHandler:setMessage(MESSAGE_GREET, "Welcome back! Where were we... ? Ah, right, I gave you a fish to eat?")
		storeTalkCid[cid] = 8
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage) == 12 then
		npcHandler:setMessage(MESSAGE_GREET, "Welcome back! Where were we... ? Ah, right, I asked you if you saw Zirella! Did you?")
		storeTalkCid[cid] = 9
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage) == 13 then
		npcHandler:setMessage(MESSAGE_GREET, "Hello again, |PLAYERNAME|! It's great to see you. If you like, we can chat a little. Just use the highlighted {keywords} again to choose a {topic}.")
	end
	return true
end

local function creatureSayCallback(cid, type, msg)
	if not npcHandler:isFocused(cid) then
		return false
	end

	local player = Player(cid)
	if isInArray({"yes", "right", "ok"}, msg) then
		if storeTalkCid[cid] == 0 then
			npcHandler:say("Great, please go to my house, just a few steps south of here. Upstairs in my room, you'll find a chest. You can keep what you find inside of it! Come back after you got it and greet me to talk to me again. {Yes}?", cid)
			Position(32033, 32277, 6):sendMagicEffect(CONST_ME_TUTORIALARROW)
			storeTalkCid[cid] = 1
		elseif storeTalkCid[cid] == 1 then
			npcHandler:say("Alright! Do you see the button called 'Quest Log'? There you can check the status of quests, like this one. {Bye} for now!", cid)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage, 2)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoQuestLog, 2)
			player:sendTutorial(3)
			npcHandler:releaseFocus(cid)
			npcHandler:resetNpc(cid)
		elseif storeTalkCid[cid] == 2 then
			if player:getItemCount(2651) > 0 then
				local coatSlot = player:getSlotItem(CONST_SLOT_ARMOR)
				if coatSlot then
					npcHandler:say("Ah, no need to say anything, I can see it suits you perfectly. Now we're getting to the fun part, let's get you armed! Are you ready for some {action}?", cid)
					player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage, 4)
					storeTalkCid[cid] = 3
				else
					npcHandler:say("Oh, you don't wear it properly yet. You need to drag and drop it from your bag to your armor slot. Here, let me show you again. Is it a little {clearer} now?", cid)
					player:sendTutorial(5)
					storeTalkCid[cid] = 2
				end
			else
				player:addItem(2651, 1)
				npcHandler:say("Oh no, did you lose my coat? Well, lucky you, I have a spare one here. Don't lose it again! Now we're getting to the fun part, let's get you armed! Are you ready for some {action}?", cid)
				storeTalkCid[cid] = 3
			end
		elseif storeTalkCid[cid] == 3 then
			npcHandler:say("I knew I could count on you. Here, take this good and sturdy weapon in your hand. Then go back to my house and down the ladder. Good luck, and {bye} for now!", cid)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoQuestLog, 4)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage, 5)
			Position(32036, 32277, 6):sendMagicEffect(CONST_ME_TUTORIALARROW)
			player:addItem(2382, 1)
			npcHandler:releaseFocus(cid)
			npcHandler:resetNpc(cid)
		elseif storeTalkCid[cid] == 4 then
			npcHandler:say("That's just great! Now you have more health points, can carry more stuff and walk faster. Talking about health, did you get {hurt} by those cockroaches?", cid)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage, 8)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoQuestLog, 6)
			storeTalkCid[cid] = 5
		elseif storeTalkCid[cid] == 5 then
			npcHandler:say("Really? You look fine to me, must have been just a scratch. Well, there are much more dangerous monsters than cockroaches out there. Take a look at your status bar. You have 155 Health right now. I'll show you something, {yes}?", cid)
			player:sendTutorial(19)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage, 9)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoQuestLog, 7)
			storeTalkCid[cid] = 6
		elseif storeTalkCid[cid] == 6 then
			npcHandler:say("This is an important lesson from me - an experienced veteran fighter. Take this! Look at your status bar again. As you can see, you've lost health. Now I'll tell you how to heal that, {yes}?", cid)
			player:getPosition():sendMagicEffect(CONST_ME_MORTAREA)
			Npc():getPosition():sendMagicEffect(CONST_ME_MORTAREA)
			player:addHealth(-20)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage, 10)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoQuestLog, 8)
			player:sendTutorial(19)
			storeTalkCid[cid] = 7
		elseif storeTalkCid[cid] == 7 then
			npcHandler:say({
				"Here, take this fish which I've caught myself. Find it in your inventory, then 'Use' it to eat it. This will slowly refill your health. ...",
				"By the way: If your hitpoints are below 150, you will regenerate back to 150 hitpoints after few seconds as long as you are not hungry, outside a protection zone and do not have a battle sign. {Easy}, yes?"
			}, cid)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoQuestLog, 9)
			player:addItem(2667, 1)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage, 11)
			storeTalkCid[cid] = 8
		elseif storeTalkCid[cid] == 8 then
			npcHandler:say("I knew you'd get it right away. You can loot food from many creatures, such as deer and rabbits. You can find them in the forest nearby. By the way... have you seen {Zirella}?", cid)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage, 12)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoQuestLog, 10)
			storeTalkCid[cid] = 9
		elseif storeTalkCid[cid] == 9 then
			npcHandler:say("Really?? She was looking for someone to help her. Maybe you could go and see her. She lives just to the east and down the mountain. So, thank you again and {bye} for now!", cid)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage, 13)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoQuestLog, 11)
			player:addMapMark(Position(32045, 32270, 6), MAPMARK_GREENSOUTH, "To Zirella")
			npcHandler:releaseFocus(cid)
			npcHandler:resetNpc(cid)
		end
	elseif msgcontains(msg, "hurt") then
		if storeTalkCid[cid] == 6 then
			npcHandler:say("This is an important lesson from me - an experienced veteran fighter. Take this! Look at your status bar again. As you can see, you've lost health. Now I'll tell you how to heal that, {yes}?", cid)
			player:getPosition():sendMagicEffect(CONST_ME_MORTAREA)
			Npc():getPosition():sendMagicEffect(CONST_ME_MORTAREA)
			player:addHealth(-20)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage, 8)
			player:sendTutorial(19)
			storeTalkCid[cid] = 7
		end
	elseif msgcontains(msg, "action") then
		if storeTalkCid[cid] == 3 then
			npcHandler:say("I knew I could count on you. Here, take this good and sturdy weapon in your hand. Then go back to my house and down the ladder. Good luck, and {bye} for now!", cid)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoQuestLog, 4)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage, 5)
			Position(32036, 32277, 6):sendMagicEffect(CONST_ME_TUTORIALARROW)
			player:addItem(2382, 1)
			npcHandler:releaseFocus(cid)
			npcHandler:resetNpc(cid)
		end
	elseif msgcontains(msg, "easy") then
		if storeTalkCid[cid] == 8 then
			npcHandler:say("I knew you'd get it right away. You can loot food from many creatures, such as deer and rabbits. You can find them in the forest nearby. By the way... have you seen {Zirella}?", cid)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage, 11)
			player:setStorageValue(Storage.RookgaardTutorialIsland.SantiagoQuestLog, 10)
			storeTalkCid[cid] = 9
		end
	end
	-- Transcript chat (fandom + .br, Phase 3 Worker B): post-tutorial chat ONLY, gated to storage == 13.
	-- Tutorial stages 0-12 cannot reach this block. 'hints' wires the FIRST transcript response verbatim;
	-- 29 further sourced hints responses exist and selection is OPEN (see specs/parser/santiago.md).
	-- 'tom' (.br only), 'dallheim'/'zerbrus' (both spellings, one shared response) and
	-- 'rookgard'/'rookgaard' (sic + Zirella-sourced spelling) are wired as aliases. 'yes' uses exact match.
	if player:getStorageValue(Storage.RookgaardTutorialIsland.SantiagoNpcGreetStorage) == 13 then
		if msgcontains(msg, 'keywords') then
			npcHandler:say('Right, this was a keyword. But actually there are more interesting topics to talk about.', cid)
		elseif msgcontains(msg, 'job') then
			npcHandler:say('I catch fish for a living. But I\'m telling you, those cockroaches are ruining me.', cid)
		elseif msgcontains(msg, 'name') then
			npcHandler:say('Oh, my name is Santiago. I could tell you some gossip about me, harhar. I also know many stories.', cid)
		elseif msgcontains(msg, 'time') then
			npcHandler:say('Time is passing slowly on Rookgaard, I can tell you!', cid)
		elseif msgcontains(msg, 'rookgard') or msgcontains(msg, 'rookgaard') then
			npcHandler:say('We are currently south of the village of Rookgaard, just follow the path to the east. Once you are there, you will meet many other citizens.', cid)
		elseif msgcontains(msg, 'main') then
			npcHandler:say('The main continent is so much bigger than Rookgaard. You can travel there once you are level 8 and have chosen a vocation.', cid)
		elseif msgcontains(msg, 'vocation') then
			npcHandler:say('The Tibian vocations are knight, paladin, sorcerer and druid, each of them has its own specialities.', cid)
		elseif msgcontains(msg, 'knight') then
			npcHandler:say('Knights are strong melee fighters. They usually use weapons such as swords, clubs or axes.', cid)
		elseif msgcontains(msg, 'druid') then
			npcHandler:say('Druids are nature magic users, specialised in earth, ice and healing.', cid)
		elseif msgcontains(msg, 'paladin') then
			npcHandler:say('Paladins are distance fighters and holy magic users. They outrun their enemies and shoot them with arrows or bolts.', cid)
		elseif msgcontains(msg, 'sorcerer') then
			npcHandler:say('Sorcerers are elemental magic users, specialised in fire, energy and death magic.', cid)
		elseif msgcontains(msg, 'cockroach') then
			npcHandler:say('Every morning, I\'m missing about a dozen fishes. Once, I\'ve seen one of those beasts nibbling on a fish! They are SO disgusting!', cid)
		elseif msgcontains(msg, 'tibia') then
			npcHandler:say('Tibia is a huge world with many cities - most of them threatened by monsters. If you help us fighting them, you will earn experience and grow into a strong warrior.', cid)
		elseif msgcontains(msg, 'cities') then
			npcHandler:say('There are many cities on the main continent, much bigger than our little village here. You should visit all of them!', cid)
		elseif msgcontains(msg, 'monsters') then
			npcHandler:say('Here on Rookgaard, we are lucky that the monsters threatening our village are rather weak. I wouldn\'t want to have the dragons and demons of the main continent here!', cid)
		elseif msgcontains(msg, 'dragons') then
			npcHandler:say('You\'ll never forget your first dragon. That is true even after all those years. Fierce beasts they are!', cid)
		elseif msgcontains(msg, 'demons') then
			npcHandler:say('There are numerous different demons all over Tibia. They mostly hide deep in dungeons, but sometimes they dare entering the human realm.', cid)
		elseif msgcontains(msg, 'citizens') then
			npcHandler:say('Most of the citizens are merchants. We have also two guards and a healer, and a teacher in our academy.', cid)
		elseif msgcontains(msg, 'santiago') then
			npcHandler:say('Everyone in Tibia has a job, and I\'m a fisherman! Well - I used to be a famous pirate, to be honest, but all those adventures were too much for me.', cid)
		elseif msgcontains(msg, 'gossip') then
			npcHandler:say('Did you hear that story about me catching this HUUUUGE fish?! It was so big that I couldn\'t pull it on board of my ship... and... and ...', cid)
		elseif msgcontains(msg, 'stories') then
			npcHandler:say('There are so many things I could tell you, I don\'t even know where to start! My best stories are about Svargrond and the explorer society.', cid)
		elseif msgcontains(msg, 'merchants') then
			npcHandler:say('We have a weapon smith called Obi, Dixi is selling armors and Al Dee is offering general tools. Also, you can buy potions from Lily. I think those are the most important people to trade with.', cid)
		elseif msgcontains(msg, 'guards') then
			npcHandler:say('The bridge guards Dallheim and Zerbrus can tell you which monsters are suitable for your level and where to find them.', cid)
		elseif msgcontains(msg, 'healer') then
			npcHandler:say('Our healer is called Cipfried. He guards the temple.', cid)
		elseif msgcontains(msg, 'teacher') then
			npcHandler:say('The teacher of the academy is called Seymour. The academy is just north of the temple.', cid)
		elseif msgcontains(msg, 'fisherman') then
			npcHandler:say('To be a fisherman, you only need a fishing rod and worms. You can become one too! Fishing rods can be bought in all cities, even in Rookgaard.', cid)
		elseif msgcontains(msg, 'pirate') then
			npcHandler:say('Oh, that life is over. I\'ve settled down. Fighting against those cockroaches is the only excitement I have nowadays, and that\'s already enough!', cid)
		elseif msgcontains(msg, 'adventures') then
			npcHandler:say('You\'ll experience more than enough adventures soon enough, I\'m sure! You look young and strong, Tibia awaits you!', cid)
		elseif msgcontains(msg, 'svargrond') then
			npcHandler:say({
				'There was a huge fuzz about it. Actually no one ever knew that it existed until a while ago when the sea serpents which had blocked the sea passage there suddenly disappeared',
				'Nowadays there is a barbarian settlement, and I heard that you need to win a drinking contest to become an inhabitant! Now that\'s something!',
				'Also, there are many different types of fish. They catch them through ice holes there.',
			}, cid)
		elseif msgcontains(msg, 'explorer society') then
			npcHandler:say('The explorer society has always work for brave adventurers. You can join them in Port Hope or Northport once you arrive on the main continent.', cid)
		elseif msgcontains(msg, 'port hope') then
			npcHandler:say('That\'s a small settlement in the south of Tibia. The jungle of Tiquanda is all around it. There are many places to discover like Banuta, Trapwood or Chor.', cid)
		elseif msgcontains(msg, 'northport') then
			npcHandler:say('That\'s a very small village near one of the main cities, Carlin. I considered living there because it\'s almost as quiet as Rookgaard.', cid)
		elseif msgcontains(msg, 'banuta') then
			npcHandler:say('That is the name of the ape town. They say there is an ape who can talk! I don\'t believe that, harharhar!', cid)
		elseif msgcontains(msg, 'chor') then
			npcHandler:say('This place was discovered some years ago. It\'s a lizard town and those snake-human mixed thingies are still there! I wonder why they haven\'t been discovered earlier.', cid)
		elseif msgcontains(msg, 'trapwood') then
			npcHandler:say('Wild horses couldn\'t drag me there!! Evil little beasts called dworcs live there. They use a weird type of voodoo magic.', cid)
		elseif msgcontains(msg, 'trade') then
			npcHandler:say('Oh sorry, I don\'t trade. But if you meet other citizens, it can\'t hurt to ask them for a trade! If they have offers or buy your stuff, they\'ll tell you.', cid)
		elseif msgcontains(msg, 'obi') then
			npcHandler:say('Obi is a skilled smith. If you need weapons, you can buy them at his shop.', cid)
		elseif msgcontains(msg, 'dixi') then
			npcHandler:say('She\'s Obi\'s granddaughter and deals with armors and shields, just upstairs from Obi\'s shop.', cid)
		elseif msgcontains(msg, 'al dee') then
			npcHandler:say('Al Dee sells tools such as torches, ropes and shovels. You will learn about them soon!', cid)
		elseif msgcontains(msg, 'lily') then
			npcHandler:say('Lily\'s shop is just behind the bridge that leads to the village. She sells potions which will refill your health or cure poison.', cid)
		elseif msgcontains(msg, 'dallheim') or msgcontains(msg, 'zerbrus') then
			npcHandler:say('He\'s a great warrior. He can also tell you much about monsters and dungeons on this island.', cid)
		elseif msgcontains(msg, 'cipfried') then
			npcHandler:say('Visiting Cipfried is a good idea if you are badly injured or poisoned. Just ask him for a heal.', cid)
		elseif msgcontains(msg, 'seymour') then
			npcHandler:say('Seymour is a teacher running the academy. He has many important information about Tibia.', cid)
		elseif msgcontains(msg, 'experience') then
			npcHandler:say('Earning experience and gaining levels will make you stronger. It\'s all about power in Tibia!', cid)
		elseif msgcontains(msg, 'warrior') then
			npcHandler:say('Well, everybody is a \'warrior\' in general. You can choose between four vocations once you are level 8.', cid)
		elseif msgcontains(msg, 'quest') then
			npcHandler:say('I think apart from killing cockroaches there\'s no quest I could give you. There are many more quests on the main continent, just ask around!', cid)
		elseif msgcontains(msg, 'oracle') then
			npcHandler:say('Oh, you\'re a bit young to hear about the oracle. Be patient, you\'ll learn everything in time.', cid)
		elseif msgcontains(msg, 'skip tutorial') then
			npcHandler:say('Oh, so you know everything about Tibia already? Do you really want to skip the tutorial?', cid)
		elseif msg == 'yes' then
			npcHandler:say('Well, then good luck and take care!', cid)
		elseif msgcontains(msg, 'tom') then
			npcHandler:say('He\'s the locla tanner. You could try selling fresh corpses or leather to him.', cid)
		elseif msgcontains(msg, 'hints') then
			npcHandler:say('If you don\'t know the meaning of an icon on the right side, move the mouse cursor on it and wait a moment.', cid)
		end
	end
	return true
end

local function onReleaseFocus(cid)
	storeTalkCid[cid] = nil
end

npcHandler:setCallback(CALLBACK_ONRELEASEFOCUS, onReleaseFocus)

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setMessage(MESSAGE_FAREWELL, "Take care, |PLAYERNAME|!.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye traveller, and enjoy your stay on Rookgaard.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
