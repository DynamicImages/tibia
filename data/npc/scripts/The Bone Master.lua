local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid)			npcHandler:onCreatureAppear(cid)			end
function onCreatureDisappear(cid)		npcHandler:onCreatureDisappear(cid)			end
function onCreatureSay(cid, type, msg)		npcHandler:onCreatureSay(cid, type, msg)		end
function onThink()				npcHandler:onThink()					end

local function creatureSayCallback(cid, type, msg)
	if not npcHandler:isFocused(cid) then
		return false
	end

	local player = Player(cid)
	if msgcontains(msg, "join") or msgcontains(msg, "group") then
		if player:getStorageValue(Storage.OutfitQuest.NightmareOutfit) < 1 and player:getStorageValue(Storage.OutfitQuest.BrotherhoodOutfit) < 1 then
			npcHandler:say({
				"The Brotherhood of Bones has suffered greatly in the past, but we did survive as we always will ...",
				"You have proven resourceful by beating the silly riddles the Nightmare Knights set up to test their candidates ...",
				"It's an amusing thought that after passing their test you might choose to join the ranks of their sworn enemies ...",
				"For the irony of this I ask you, |PLAYERNAME|: Do you want to join the Brotherhood of Bones?"
			}, cid)
			npcHandler.topic[cid] = 1
		end
	elseif msgcontains(msg, "advancement") then
		if player:getStorageValue(Storage.OutfitQuest.BrotherhoodOutfit) == 1 then
			npcHandler:say("So you want to advance to a {Hyaena} rank? Did you bring 500 demonic essences with you?", cid)
			npcHandler.topic[cid] = 3
		elseif player:getStorageValue(Storage.OutfitQuest.BrotherhoodOutfit) == 2 then
			npcHandler:say("So you want to advance to a {Death Dealer} rank? Did you bring 1000 demonic essences with you?", cid)
			npcHandler.topic[cid] = 4
		elseif player:getStorageValue(Storage.OutfitQuest.BrotherhoodOutfit) == 3 then
			npcHandler:say("So you want to advance to a {Dread Lord} rank? Did you bring 1500 demonic essences with you?", cid)
			npcHandler.topic[cid] = 5
		end
	elseif msgcontains(msg, "yes") then
		if npcHandler.topic[cid] == 1 then
			npcHandler:say({
				"But know that your decision will be irrevocable. You will abandon the opportunity to join any order whose doctrine is incontrast to our own ...",
				"Do you still want to join the Brotherhood?"
			}, cid)
			npcHandler.topic[cid] = 2
		elseif npcHandler.topic[cid] == 2 then
			npcHandler:say({
				"Welcome to the Brotherhood! From now on you will walk the path of Bones. A life full of promises and power has just beenoffered to you ...",
				"Take it, if you are up to that challenge ... or perish in agony if you deserve this fate ...",
				"You can always ask me about your current rank and about the privileges the ranks grant to those who hold them."
			}, cid)
			player:setStorageValue(Storage.OutfitQuest.BrotherhoodOutfit, 1)
			player:addAchievement('Bone Brother')
			npcHandler.topic[cid] = 0
		elseif npcHandler.topic[cid] == 3 then
			if player:removeItem(6500, 500) then
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				player:setStorageValue(Storage.OutfitQuest.BrotherhoodOutfit, 2)
				npcHandler:say("You advanced to {Hyaena} rank! You are now able to use teleports of second floor of Knightwatch Tower.", cid)
			else
				npcHandler:say("Come back when you gather all essences.", cid)
			end
			npcHandler.topic[cid] = 0
		elseif npcHandler.topic[cid] == 4 then
			if player:removeItem(6500, 1000) then
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				player:setStorageValue(Storage.OutfitQuest.BrotherhoodOutfit, 3)
				player:addItem(6433, 1)
				player:addAchievement('Skull and Bones')
				npcHandler:say("You advanced to {Death Dealer} rank!", cid)
			else
				npcHandler:say("Come back when you gather all essences.", cid)
			end
			npcHandler.topic[cid] = 0
		elseif npcHandler.topic[cid] == 5 then
			if player:removeItem(6500, 1500) then
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				player:setStorageValue(Storage.OutfitQuest.BrotherhoodOutfit, 4)
				player:setStorageValue(Storage.OutfitQuest.BrotherhoodDoor, 1)
				player:setStorageValue(Storage.KnightwatchTowerDoor, 1)
				player:addAchievement('Dread Lord')
				npcHandler:say("You advanced to {Dread Lord} rank! You are now able to use teleports of fourth floor of Knightwatch Tower and to create addon scrolls.", cid)
			else
				npcHandler:say("Come back when you gather all essences.", cid)
			end
			npcHandler.topic[cid] = 0
		end
	end
	-- Transcript lore (fandom, Phase 3 Worker B). 'group' reaches the existing 'join' branch above;
	-- these 12 lore keywords are new. Serving greet kept (transcript Hi conflicts, see spec).
	if msgcontains(msg, 'brotherhood') then
		npcHandler:say({
			'We\'re a group of powerful individuals that doesn\'t care for rules that others set up. We will no longer be shaped by the world around us. Instead, we will shape the world as it pleases us',
			'We\'ve left behind meaningless conventions and morals, we prize only the power that we wield. We are masters of our fate and we will battle to cleanse the world.',
		}, cid)
	elseif msgcontains(msg, 'morals') then
		npcHandler:say({
			'Morals are nothing but a handicap. A self-imposed chain that slows you down. There is no need for morals since it is you who decides and you have none but yourself to take into consideration',
			'Others have to take care of themselves.',
		}, cid)
	elseif msgcontains(msg, 'goshnar') then
		npcHandler:say({
			'Goshnar was admittedly a great leader. He gathered our forces and formed them into one powerful army. Yet he was not one of us for a long time and he had much to learn',
			'His greatest failure was to underestimate the power of patience. As the dead have all time in the world to realise their plans, a good member of the Brotherhood should know to take their time',
			'He was too impatient and struck way too early. Thus he became a pawn of the traitorous demons instead of using them as pawns on his own',
			'Rather than waiting for the Nightmare Knights ranks to be thinned out by the demons he exposed his forces too early so the knights could challenge them in open battle. Only the betrayal of the demons lead to his failure though',
			'It was only because the demons withheld their forces until it was too late that they rather than us managed to destroy the Nightmare Knights.',
		}, cid)
	elseif msgcontains(msg, 'nightmare knights') then
		npcHandler:say({
			'They were a bunch of fools. Doomed to fail in their attempts to weaken the world by eliminating conflict',
			'They used their powers to foresee dangers and threats and in their arrogance they tried to stop these threats. By doing so, they weakened themselves in battles that were not theirs',
			'But they also weakened the community they claimed to protect since they prevented the weak from being rooted out and the strong to grow by the challenge',
			'They also hindered the powerful ones they branded as evil from achieving what was rightfully theirs.',
		}, cid)
	elseif msgcontains(msg, 'conflict') then
		npcHandler:say('Conflict is the revitalising fire. Devouring what is weak, leaving space for what is strong. Only those who are powerful and therefore worthy are allowed to survive.', cid)
	elseif msgcontains(msg, 'ferumbras') then
		npcHandler:say({
			'Ferumbras is a traitor to our cause. His heritage granted him many of our secrets that no outsider was meant to know. He is the consort of demons and probably on the best way to become one of them',
			'He is our sworn enemy and we will make him pay for everything he has done.',
		}, cid)
	elseif msgcontains(msg, 'necromancy') then
		npcHandler:say('Necromancy is but a tool, although I admit it\'s a powerful one. Not only can you overcome the limits of the flesh if the need arises, but you also inspire fear in the hearts of you enemies.', cid)
	elseif msgcontains(msg, 'dreams') then
		npcHandler:say({
			'Dreams are of no importance or substance. The fear of their so-called prophetic dreams lead the Nightmare Knights to pursue agendas that were not truly their own',
			'They imagined things and based their decisions on illusions and badly understood omens.',
		}, cid)
	elseif msgcontains(msg, 'ruthless seven') then
		npcHandler:say({
			'They built their kingdom of terror with cunning and force. Among the fearless and cruel demons, they shine as an example of the most pure power',
			'They used us as a diversion and a tool to weaken the Nightmare Knights before launching a full scale attack on the Pits of Inferno',
			'I admire that move but we cannot tolerate to be used by anyone and they will have to pay for what they have done',
			'We nearly were annihilated in the war with the Nightmare Knights, but in the end the most shrewd and powerful of us survived',
			'The Ruthless Seven have bred us into something even more dangerous and powerful. They will feel our wrath and then it will be us who make them suffer!',
		}, cid)
	elseif msgcontains(msg, 'pits of inferno') then
		npcHandler:say({
			'The Nightmare Knights conquered and held this place of power for a while. Foolishly they sealed its power as good as they could instead of using it',
			'In the end, this led to their downfall. Let this serve as an example that those who foolishly deny power when it is presented to them are damned to fail and suffer.',
		}, cid)
	elseif msgcontains(msg, 'undead') then
		npcHandler:say('Death is our enemy, death is our weapon. Undeath not only overcomes death but allows you to turn your fallen enemies into weapons. Undead come in different shapes and sizes but all will do your bidding, as long as your willpower is strong enough.', cid)
	elseif msgcontains(msg, 'death') then
		npcHandler:say({
			'Death is our greatest enemy. Ultimately everything you have achieved will become meaningless in the face of death. So death is the ultimate enemy we must overcome',
			'Turning this enemy into your weapon is the ultimate victory. Although undeath is not an ultimately preferable state, it is a victory over death.',
		}, cid)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
