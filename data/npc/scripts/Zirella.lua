local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid)			npcHandler:onCreatureAppear(cid)			end
function onCreatureDisappear(cid)		npcHandler:onCreatureDisappear(cid)			end
function onCreatureSay(cid, type, msg)		npcHandler:onCreatureSay(cid, type, msg)		end
function onThink()			npcHandler:onThink()		end

local voices = {
	{ text = 'I wish someone could spare a minute and help me...' },
	{ text = 'This is too hard for an old woman like me.' },
	{ text = 'Hello, young adventurer, you look strong enough to help me!' }
}
npcHandler:addModule(VoiceModule:new(voices))

local storeTalkCid = {}
local function greetCallback(cid)
	local player = Player(cid)
	if player:getStorageValue(Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage) < 1 then
		npcHandler:setMessage(MESSAGE_GREET, "Oh, heaven must have sent you! Could you please help me with a {quest}?")
		storeTalkCid[cid] = 0
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage) == 1 then
		npcHandler:setMessage(MESSAGE_GREET, "Welcome back, darling... so about that firewood, could you please {help} me?")
		storeTalkCid[cid] = 2
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage) == 2 then
		npcHandler:setMessage(MESSAGE_GREET, "Welcome back, darling... so about the {dead trees}, let me explain that a little more, {yes}?")
		storeTalkCid[cid] = 3
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage) == 3 then
		npcHandler:setMessage(MESSAGE_GREET, "Welcome back, darling... so about the {branches}, let me explain that a little more, {yes}?")
		storeTalkCid[cid] = 4
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage) == 4 then
		npcHandler:setMessage(MESSAGE_GREET, "Welcome back, darling... so about the {pushing}, let me explain that a little more, {yes}?")
		storeTalkCid[cid] = 5
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage) == 5 then
		npcHandler:setMessage(MESSAGE_GREET, "Welcome back, darling... so about the {cart}, let me explain that a little more, {yes}?")
		storeTalkCid[cid] = 6
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage) == 6 then
		npcHandler:setMessage(MESSAGE_GREET, "Oh, sweetheart, is there a problem with the quest? Should I {explain} it again?")
		storeTalkCid[cid] = 7
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage) == 7 then
		npcHandler:setMessage(MESSAGE_GREET, "Right, thank you sweetheart! This will be enough to heat my oven. Oh, and you are probably waiting for your reward, {yes}?")
		storeTalkCid[cid] = 8
	elseif player:getStorageValue(Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage) == 8 then
		npcHandler:setMessage(MESSAGE_GREET, "Oh, welcome back, dear Isleth Eagonst! Are you here for a little chat? Just use the highlighted {keywords} again to choose a {topic}.")
	end
	return true
end

local function creatureSayCallback(cid, type, msg)
	if not npcHandler:isFocused(cid) then
		return false
	end

	local player = Player(cid)
	if isInArray({"yes", "quest", "ok"}, msg) then
		if storeTalkCid[cid] == 0 then
			npcHandler:say("By the way, 'quest' is a keyword that many NPCs react to, especially those which have tasks for you. So darling, about that {quest}... are you listening?", cid)
			storeTalkCid[cid] = 1
		elseif storeTalkCid[cid] == 1 then
			npcHandler:say("Thank you so much for your kindness. I'm an old woman and I desperately need firewood for my oven. Could you please help me?", cid)
			player:setStorageValue(Storage.RookgaardTutorialIsland.ZirellaQuestLog, 1)
			player:setStorageValue(Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage, 1)
			storeTalkCid[cid] = 2
		elseif storeTalkCid[cid] == 2 then
			npcHandler:say("You're such a treasure. In the forest south of here, there are {dead trees} without any leaves. The first thing you have to do is search for one, {okay}?", cid)
			player:setStorageValue(Storage.RookgaardTutorialIsland.ZirellaQuestLog, 2)
			player:setStorageValue(Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage, 2)
			storeTalkCid[cid] = 3
		elseif storeTalkCid[cid] == 3 then
			npcHandler:say("Splendid, once you've found one, 'Use' it to break a branch from it. Did you understand that so far?", cid)
			player:setStorageValue(Storage.RookgaardTutorialIsland.ZirellaQuestLog, 3)
			player:setStorageValue(Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage, 3)
			storeTalkCid[cid] = 4
		elseif storeTalkCid[cid] == 4 then
			npcHandler:say("Good... so after you broke a branch, please push it here and select 'use with'. That will turn your mouse cursor into crosshairs. Then left-click on my cart. {Alright}?", cid)
			player:setStorageValue(Storage.RookgaardTutorialIsland.ZirellaQuestLog, 4)
			player:setStorageValue(Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage, 4)
			storeTalkCid[cid] = 5
		elseif storeTalkCid[cid] == 5 then
			npcHandler:say("To push the branch, drag and drop it on the grass by holding the left mousebutton and moving the cursor to where you want to throw the branch. Just push it near my cart before you 'Use' it, {alright}?", cid)
			player:setStorageValue(Storage.RookgaardTutorialIsland.ZirellaQuestLog, 5)
			player:setStorageValue(Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage, 5)
			storeTalkCid[cid] = 6
		elseif storeTalkCid[cid] == 6 then
			npcHandler:say({
				"Thank you darling! My cart is right beside me. It's a little complicated: I need some firewood, but it's very difficult for my slightly advanced age. ...",
				"Please go into the the forest southeast of here. You will find fine old rotten brown trees. Please RIGHT-CLICK in the lower right corner of that tree and choose 'USE'. That way, a branch should appear on the map. ...",
				"Don't put it in your inventory like before, but instead DRAG it over the map by LEFT-CLICKING the loose branch, HOLDING the LEFT MOUSE BUTTON and moving it over the map. ...",
				"When you are close to my cart, USE the branch WITH the cart: RIGHT-CLICK the branch on the floor and select 'USE WITH', Then LEFT-CLICK on the cart. Don't worry, you will see what I mean on the way. Thanks and {bye} for now!"
			}, cid)
			player:setStorageValue(Storage.RookgaardTutorialIsland.ZirellaQuestLog, 6)
			player:setStorageValue(Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage, 6)
			Position(32064, 32273, 7):sendMagicEffect(CONST_ME_TUTORIALARROW)
			npcHandler:releaseFocus(cid)
			npcHandler:resetNpc(cid)
		elseif storeTalkCid[cid] == 7 then
			npcHandler:say({
				"Well, you know that old women like me like to talk a lot. If you see three dots at the end of a sentence, I have still something to say and you should not interrupt, like now ...",
				"Patience is a virtue, young adventurer! So, the quest was to go into the forest south of here and to find a dead tree. Wait, let me continue! ...",
				"'Use' a tree to break a dry branch from it. Afterwards, drag and drop the branch back to my cart and select 'Use with', then left-click on my cart. Thanks again for offering your help!"
			}, cid)
			storeTalkCid[cid] = nil
		elseif storeTalkCid[cid] == 8 then
			npcHandler:say("Oh, you deserve it. You really have earned some experience! Also, you may enter my little house now and take what's in that chest beside my bed. Good {bye} for now!", cid)
			player:addExperience(50, true)
			Position(32058, 32266, 6):sendMagicEffect(CONST_ME_TUTORIALARROW)
			player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
			player:setStorageValue(Storage.RookgaardTutorialIsland.ZirellaQuestLog, 8)
			player:setStorageValue(Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage, 8)
			npcHandler:releaseFocus(cid)
			npcHandler:resetNpc(cid)
		end
	elseif msgcontains(msg, "no") then
		if storeTalkCid[cid] == 7 then
			npcHandler:say("Well then, I hope you find nice and dry branches for me! Good {bye}!", cid)
			npcHandler:releaseFocus(cid)
			npcHandler:resetNpc(cid)
		end
	end
	-- Transcript chat (fandom + .br, Phase 3 Worker B): post-tutorial chat ONLY, gated to storage == 8.
	-- Tutorial stages 0-7 cannot reach this block. 'hints' wires the FIRST transcript response verbatim;
	-- 29 further sourced hints responses exist and selection is OPEN (see specs/parser/zirella.md).
	-- .br 'hints' differs in exactly one response (unquoted CTRL vs fandom quoted 'CTRL').
	-- 'tom' (.br only) and 'dallheim'/'zerbrus' (both spellings, one shared response) are wired as aliases.
	-- The 'zirella' self-pair is DELIBERATELY NOT wired: both wikis carry Santiago's fisherman/pirate text there (wiki copy error).
	if player:getStorageValue(Storage.RookgaardTutorialIsland.ZirellaNpcGreetStorage) == 8 then
		if msgcontains(msg, 'keywords') then
			npcHandler:say('Right, this was a keyword. But actually there are more interesting topics to talk about.', cid)
		elseif msgcontains(msg, 'time') then
			npcHandler:say('An old woman like me has all the time in the world.', cid)
		elseif msgcontains(msg, 'rookgaard') then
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
		elseif msgcontains(msg, 'stories') then
			npcHandler:say('Hmm hmm, I could tell you some stories about Thais and the old days..', cid)
		elseif msgcontains(msg, 'merchants') then
			npcHandler:say('We have a weapon smith called Obi, Dixi is selling armors and Al Dee is offering general tools. Also, you can buy potions from Lily. I think those are the most important people to trade with.', cid)
		elseif msgcontains(msg, 'guards') then
			npcHandler:say('The bridge guards Dallheim and Zerbrus can tell you which monsters are suitable for your level and where to find them.', cid)
		elseif msgcontains(msg, 'healer') then
			npcHandler:say('Our healer is called Cipfried. He guards the temple.', cid)
		elseif msgcontains(msg, 'teacher') then
			npcHandler:say('The teacher of the academy is called Seymour. The academy is just north of the temple.', cid)
		elseif msgcontains(msg, 'thais') then
			npcHandler:say({
				'Thais was the first city in Tibia, back then it was even called \'Tibia City\'. There were dragons just outside the gates!',
				'In the past years, brave adventurers have pushed them back into the dungeons, though. Also, there was this great battle with Ferumbras! Those were the days.',
			}, cid)
		elseif msgcontains(msg, 'ferumbras') then
			npcHandler:say({
				'He is a mighty and evil wizard. Back then, all Tibians stuck together and managed to defeat him. I heard he fled and found a refuge to recover.',
				'There is a citadel on one of the Tibian islands which he uses to regain his power. Now and then, brave Tibians invade and weaken him again.',
			}, cid)
		elseif msgcontains(msg, 'trade') then
			npcHandler:say('Oh sorry, I don\'t trade. But if you meet other citizens, it can\'t hurt to ask them for a trade! If they have offers or buy your stuff, they\'ll tell you.', cid)
		elseif msgcontains(msg, 'dungeons') then
			npcHandler:say('There is a huge cave system under Tibia. Even Rookgaard has many underground dungeons. The bridge guards know all about them.', cid)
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
		elseif msgcontains(msg, 'oracle') then
			npcHandler:say('Oh, you\'re a bit young to hear about the oracle. Be patient, you\'ll learn everything in time.', cid)
		elseif msgcontains(msg, 'tom') then
			npcHandler:say('Oh, my beloved son. He is a tanner, so he buys fresh corpses. I wish he would visit me more often.', cid)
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
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye |PLAYERNAME|, may Uman bless you!.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye traveller, take care.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
