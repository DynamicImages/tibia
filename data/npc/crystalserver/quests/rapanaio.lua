local internalNpcName = "Rapanaio"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 160,
	lookHead = 0,
	lookBody = 21,
	lookLegs = 20,
	lookFeet = 39,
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

-- Isle of Evil missions 1-5, ported 2026-11-13 (hourly driver, RECEIPT 76)
-- from the TibiaWiki The Isle of Evil Quest transcript (retrieved this run,
-- tibia.fandom.com/wiki/The_Isle_of_Evil_Quest). All dialogue lines below
-- are verbatim transcript sentences; "..." separators in the wiki rendering
-- are multi-say boundaries, not spoken text.
-- Mission state: Storage.Quest.U8_5.TheIsleOfEvil.RapanaioMission (42518):
--   -1 unstarted; 1 fishing rod / mechanical fish; 2 ten vials of rum;
--   3 one vial of fruit juice; 4 machine briefing pending; 5 machine
--   fetch underway (Mission04=1 set by the briefing); 6 crate delivered,
--   mission 5 briefing pending; 7 nautical map fetch underway;
--   8 map handed in, mission-6 briefing pending; 9 mission-6 briefed,
--   go downstairs to the boat (Rapanaio2); 10 departed, arrived on the
--   isle; 11 mission-7 briefing given (fight to the lair); 12 returned
--   to Kazordoon (quest done). States 8-12 ported 2026-11-13 (hourly
--   driver, RECEIPT 84) from the same TibiaWiki transcript.
--   The boat (Rapanaio2) and isle (Rapanaio1) variants live in their
--   own crystal files; the legacy Rapanaioboat/Rapanaioisleofevil
--   travel scripts are OTG pack files, NOT the transcript dialogue.
-- Setters this file owns:
--   * Questline (42504) = 1 on mission-1 acceptance ("quest started" --
--     the note door uid 2100 gates on Questline >= 1). Increments 2-14
--     mirror the Questlog pack's storage 100000 exactly (Questlog
--     data/npc/scripts/Rapanaio.lua: accept -> 1, mission briefing ->
--     2, rod grant -> 3, fish hand-in -> 4, rum briefing -> 5, rum
--     hand-in -> 6, juice briefing -> 7, juice hand-in -> 8, machine
--     briefing -> 9, crate hand-in -> 10, map briefing -> 11, map
--     hand-in -> 12, vessel briefing -> 13; Rapanaio1.lua sets 14 on
--     departure, corpses.lua sets 15 at the Mastermind use). The
--     steam door uid 2105 already gates on Questline >= 13 and the
--     note door on >= 1 (p1p2_isle_of_evil.lua), so these values are
--     the ones the serving gates were written for.
--   * Mission04 (42512) = 1 on the mission-4 briefing ("ask my old mate
--     Scutty about one") -- the setter Scutty's "machine" branch gates on.
-- Item ids (our 8.6 set, verified in items.xml): mechanical fishing rod
-- 9306, mechanical fish 9307, vial 2874 (fluid 27 rum / 21 fruit juice --
-- FLUID_RUM / FLUID_FRUITJUICE in src/const.h; juice_squeezer.lua already
-- mints 2874+21, rum cask 4848 has fluidSource rum), nail 953,
-- machine crate 9390, nautical map 9308.
-- NOT in this port (owed, recorded not hidden):
--   * The Yalahar-sewer fishing mechanic itself (rod + nails on water):
--     the spoiler allows a market-bought mechanical fish, so the hand-in
--     path works without it; the use-action is a separate mechanic.
--   * Mission 5 completion + missions 6-7: PORTED 2026-11-13 (hourly
--     driver, RECEIPT 84) -- map hand-in + mission-6 briefing here,
--     the boat departure chain in rapanaio2.lua, mission 7 + the return
--     trip in rapanaio1.lua, the King Tibianus card hand-in in
--     king_tibianus.lua. Questline increments 2-14 are mirrored from
--     the Questlog pack (see the setters note above); the only Questline
--     value this file does NOT set is 14 (departure, rapanaio2.lua)
--     and 15 (corpses.lua finale, p1p2_isle_of_evil.lua).
--   * Re-travel to the isle after the return trip (RM == 12): the boat
--     serves RM == 9 only; no transcript line documents a second
--     departure, so none is invented.
--   * The old Mission-7 stub line ("Now that we have arrived...") is
--     REMOVED from this file: it belongs to the isle/boat Rapanaio
--     variants (Rapanaio1/Rapanaio2, legacy scripts), not the Kazordoon
--     mission giver, and it fired for every player before this port.
-- The legacy data/npc/scripts/Rapanaio.lua chain (storage 45101, custom
-- "kill the rotworm" mission 4, ids 2006/10223/10225/10152) is a different,
-- non-real quest: structure noted, ids NOT reused (2006 is a large
-- cauldron here; fluid subtypes 27/21 confirmed from that file + engine).
-- Spawn: Kazordoon (32667, 31454, 6) from research-inputs/spawndata-86.json
-- (real 8.6 server) -- this NPC was spawnless in world-spawn.xml.
local I = Storage.Quest.U8_5.TheIsleOfEvil

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local mission = player:getStorageValue(I.RapanaioMission)

	if MsgContains(message, "mission") then
		if mission == -1 then
			npcHandler:say({
				"Mission you say? Well MY mission is to fight evil with every power at my disposal! Hm, perhaps you have it in you to join the fight.",
				"I still lack transport and a hero. Hmm .. seeing as I have no hero, you will have to do. What do you think? Are you willing to risk life and limb to save mankind? And womankind, of course?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif mission == 1 then
			if player:getItemCount(9306) == 0 then
				npcHandler:say({
					"They say there's a positive side to everything! And in this case it is perfectly true! In order for you to reach the Isle of Evil and slay its unspeakable horrors we will first finish my latest invention!",
					"As you might have guessed I am a highly talented inventor. Still, even inventors sometimes need some kind of .. inspiration. I can't tell you too much about your next mission since our enemies might capture and torture you for information.",
					"I optimized my invention by studying fish. Suffice it to say, I need one further specimen to study to put the finishing touches on my machine.",
					"I am afraid I need a specific fish, of course, as an ordinary fish just won't do the trick. Actually it is not a real fish but a kind of machine with the likeness of a fish!",
					"Imagine what I could learn from such a fish! And imagine what harm could be done if this fish were to fall into the wrong hands! We must retrieve that fish!",
					"Apparently, the people in the city of Yalahar had a mechanical fish, fish which are essential for my research.",
					"Now those Yalahari are quite elusive and even if we could get in contact with one of them, buying a fish from them would surely cost a fortune which we don't posses.",
					"But my sources have informed me that some of these fish might have escaped into the local sewers! Based on my knowledge of the fish I have designed a mechanical fishing rod which you can use.",
					"You won't catch any other fish with it but without it you haven't a chance of catching a mechanical fish. You will need to use nails as bait.",
					"Well perhaps I should mention a minor, insignificant problem that might occur.",
					"Due to the metallic nature of the fishing rod there is the very remote possibility that you might get into contact with one of the electric eels that also live in the sewers.",
					"In which case you might feel a little tingle from a teency tiny electric shock. I can't tell what effect that might have on your health but you should probably be careful that you are not badly wounded while fishing.",
					"Hm, thinking about it, perhaps those eels are part of the evil plan to thwart our efforts, who knows? So are you ready for that mission?",
				}, npc, creature)
				player:setStorageValue(I.Questline, 2) -- Questlog 100000 = 2 (mission-1 briefing)
				npcHandler:setTopic(playerId, 2)
			else
				npcHandler:say("Have you caught the mechanical fish?", npc, creature)
				npcHandler:setTopic(playerId, 3)
			end
		elseif mission == 2 then
			npcHandler:say({
				"The machines of the .. uhm my inventions need a potent fuel. I have run hundreds of tests and found that only the most potent rum makes the most powerful fuel ...",
				"I did have enough rum to make the trip but .. well, you know .. the lads came over to celebrate my birthday and we ended up .. uhm testing the fuel.. Damn that tasty rum! Well its a risk of the job when the fuel tastes that good ...",
				"However, we will need some new fuel. 10 vials of rum exactly. ...",
				"Remember it has to be vials because after we got drunk one of the lads wandered of with my funnel thinking it was hat. Only vials will fit into my machine.",
			}, npc, creature)
			player:setStorageValue(I.Questline, 5) -- Questlog 100000 = 5 (rum briefing)
			npcHandler:setTopic(playerId, 4)
		elseif mission == 3 then
			npcHandler:say("Now that we have the rum, I still desperately need a vial of fruit juice to keep things going. Just get me one so we can proceed.", npc, creature)
			player:setStorageValue(I.Questline, 7) -- Questlog 100000 = 7 (juice briefing)
			npcHandler:setTopic(playerId, 5)
		elseif mission == 4 then
			npcHandler:say({
				"My invention is only as good as the engine that powers it. I need a high quality steam machine from the technomancers guild. You should ask my old mate Scutty about one. ...",
				"I have already sent him a request and some gold but chances are you will need to convince him somehow to lend us his precious machine.",
			}, npc, creature)
			player:setStorageValue(I.Mission04, 1)
			player:setStorageValue(I.RapanaioMission, 5)
			player:setStorageValue(I.Questline, 9) -- Questlog 100000 = 9 (machine briefing; Scutty's "machine" branch gates on == 9 there)
			npcHandler:setTopic(playerId, 0)
		elseif mission == 5 then
			npcHandler:say("Did you get the requested machine from Scutty?", npc, creature)
			npcHandler:setTopic(playerId, 6)
		elseif mission == 6 then
			npcHandler:say({
				"The evil we are fighting has not chosen the Isle of Evil on a mere whim. Quite the contrary, it has shown strategic genius by selecting an isle surrounded by hidden reefs and treacherous waters. ...",
				"This serves not only to conceal it from prying eyes, but it also poses a serious threat to anyone who wants to travel there. ...",
				"The sea around that isle is as dangerous as the isle and its inhabitants themselves. ...",
				"Without a proper map we are doomed! Doomed, I tell you! ...",
				"I have found out that a ship from the Explorers' Society charted the sea around the isle some years ago, so they should have some decent maps of that area ...",
				"According to my sources, the map is now being kept at one of their northern outposts. It is somewhere north east of Carlin, in a hamlet on the coast. Get that map and we'll soon be on our way to vanquish evil! ...",
				"And be warned: if the servants of evil have learned about the map it means not only the map and the Explorers' Society are in grave danger but also you and your mission could be in peril. Trust no one. ...",
				"Don't accept gifts from strangers and don't hitchhike in strangers' wagons. Don't sit with your back to the door in a tavern and what the heck would you be doing in a tavern while on an urgent mission anyway? ...",
				"Rest assured in the unfortunate case of your death, you will be avenged. Well, only in the unlikely case that you die while on this mission, of course.",
			}, npc, creature)
			player:setStorageValue(I.RapanaioMission, 7)
			player:setStorageValue(I.Questline, 11) -- Questlog 100000 = 11 (map briefing)
			npcHandler:setTopic(playerId, 0)
		elseif mission == 7 then
			npcHandler:say("So did you get that nautical map?", npc, creature)
			npcHandler:setTopic(playerId, 7)
		elseif mission == 8 then
			-- Mission 6 (The Secret), Kazordoon half -- verbatim
			-- transcript (TibiaWiki The Isle of Evil Quest, mission 6):
			-- the vessel is finished; meet him downstairs (the boat
			-- Rapanaio2) to learn about the secret weapon.
			npcHandler:say({
				"While you were getting the map I put the finishing touches on our vessel. The machine works fine and with the improvements I have made, it should enable us to brave the seas to reach our destination. ...",
				"Meet me downstairs where you will learn more about our secret weapon.",
			}, npc, creature)
			player:setStorageValue(I.RapanaioMission, 9)
			player:setStorageValue(I.Questline, 13) -- Questlog 100000 = 13 (vessel briefing; the steam door uid 2105 gates on >= 13)
			npcHandler:setTopic(playerId, 0)
		end
		return true
	elseif MsgContains(message, "yes") then
		local topic = npcHandler:getTopic(playerId)
		if topic == 1 then
			npcHandler:say({
				"Although my instincts tell me to be wary of you, stranger, turning up so conveniently, I have no choice but to accept your help. ...",
				"Have a care! I have eyes like a hawk and am ever vigilant! If you even think about betraying me, I'll know! Well, I guess we had better talk about your first mission.",
			}, npc, creature)
			player:setStorageValue(I.RapanaioMission, 1)
			player:setStorageValue(I.Questline, 1)
			npcHandler:setTopic(playerId, 0)
		elseif topic == 2 then
			npcHandler:say("Great. Here is your fishing rod. Happy fishing. Don't return without the mechanical fish. Make sure you are not followed!", npc, creature)
			player:addItem(9306, 1) -- mechanical fishing rod
			player:addItem(953, 20) -- nails, bait (spoiler equipment list)
			player:setStorageValue(I.Questline, 3) -- Questlog 100000 = 3 (rod granted; the fishing action gates on == 3)
			npcHandler:setTopic(playerId, 0)
		elseif topic == 3 then
			if player:removeItem(9307, 1) then -- mechanical fish
				npcHandler:say("Interesting, a most interesting construction. A marvel of science. While I try to figure out how it works you might as well continue with your next mission.", npc, creature)
				player:setStorageValue(I.RapanaioMission, 2)
				player:setStorageValue(I.Questline, 4) -- Questlog 100000 = 4 (fish handed in)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("Have you caught the mechanical fish?", npc, creature)
			end
		elseif topic == 4 then
			if player:removeItem(2874, 10, 27) then -- 10 vials of rum (fluid 27)
				npcHandler:say({
					"You did it! Ye Gods, what a temptation! But I will not give in! I will put it into the machine as soon as possible. Oh and if you happen to see a dwarf wearing a funnel, please ask him to return it to me. ...",
					"But now let's talk about your next mission.",
				}, npc, creature)
				player:setStorageValue(I.RapanaioMission, 3)
				player:setStorageValue(I.Questline, 6) -- Questlog 100000 = 6 (rum handed in)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("Do you have the rum .. erm the fuel with you?", npc, creature)
			end
		elseif topic == 5 then
			if player:removeItem(2874, 1, 21) then -- 1 vial of fruit juice (fluid 21)
				npcHandler:say({
					"Ahhhh that juice was just what I needed. I haven't had any fruit juice for ages! You can't fight evil the whole day without allowing yourself a small treat! ...",
					"Though I bet it would have tasted better in a glass with one of those amusing umbrellas on top! But I don't blame you. ...",
					"I fear we hunters of evil must be content with the small pleasures life grants us. Now where were we? Oh, yes you are probably eager to learn about your next mission as part of our big plan!",
				}, npc, creature)
				player:setStorageValue(I.RapanaioMission, 4)
				player:setStorageValue(I.Questline, 8) -- Questlog 100000 = 8 (juice handed in)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("So you have brought me a vial of fruit juice?", npc, creature)
			end
		elseif topic == 6 then
			if player:removeItem(9390, 1) then -- machine crate
				npcHandler:say("Ah, marvellous. That's the little beauty I was looking for. It will fit perfectly into my invention. Not much longer and we can start on our journey. However, I have another mission for you.", npc, creature)
				player:setStorageValue(I.RapanaioMission, 6)
				player:setStorageValue(I.Questline, 10) -- Questlog 100000 = 10 (crate handed in)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("Did you get the requested machine from Scutty?", npc, creature)
			end
		elseif topic == 7 then
			-- Mission 5 completion (nautical-map hand-in) -- verbatim
			-- transcript (TibiaWiki The Isle of Evil Quest, mission 5):
			-- the map is consumed and the state advances to 8.
			if player:removeItem(9308, 1) then -- nautical map
				npcHandler:say({
					"Hmm, what fine maps those explorers draw. Wouldn't it be a cunning idea to tattoo it on your back where evil would least expect to find it! I guess with a nail from my workshop and a bucket of old ship paint I could improvise that. ...",
					"On the other hand the forces of evil probably know all too well that I am cunning, so I have to surprise them with the unexpected! I'll just hide it in my beard! There we go. Now lets talk about our final mission.",
				}, npc, creature)
				player:setStorageValue(I.RapanaioMission, 8)
				player:setStorageValue(I.Questline, 12) -- Questlog 100000 = 12 (map handed in)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("So did you get that nautical map?", npc, creature)
			end
		end
		return true
	elseif MsgContains(message, "no") then
		npcHandler:setTopic(playerId, 0)
		return true
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Me humble {name} is Rapanaio. Good old goblin {name} meaning honest, generous and nice person, I swear!" })

npcHandler:setMessage(MESSAGE_GREET, "Greetings, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Watch your back!" },
}
npcType:register(npcConfig)
