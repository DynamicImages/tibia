-- Domizian — s2ward transcript port (Darashia/Domizian.txt), MODERN NpcsHandler style.
-- Gap: NO serving file (no XML, no scripts lua, no crystalserver lua) and NO
-- leak file (research-inputs/tibia-leak-npc/npc has no matching .npc). The
-- transcript is the ONLY source, so this file is the serving file.
-- Deliberate omissions, see npc-leak-program/specs/s2ward/<name>.md:
--   Greet/farewell aliases are transcript-silent unless listed below (OPEN,
--   not wired). No shop/travel/storage/items from transcripts (transcript-
--   silent = OPEN, never invented). Multi-line responses: callback returns
--   line 1, queues lines 2..N on NpcTalkQueue at 2000/3000/... ms (respond
--   with a table would pick ONE line at random and shred the response).
--   Outfit/health/walk values: transcript-silent (see below); outfit OPEN.

local npcType = Game.createNpcType("Domizian")
-- Outfit: UNSOURCED from the transcript (no lookType in s2ward text
-- or metadata). Deliberately NOT invented here: outfit is OPEN and must
-- be filled from a pack/wiki source before live use. Engine default applies.
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler(npcType)
handler:setGreetKeywords({"hi"})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Farewell."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, traveller!"})

local name = greet:keyword("name")
name:respond("I am Domizian.")

local job = greet:keyword("job")
job:respond("You might deem me a sage and a scholar.")

local daniel = greet:keyword("daniel")
daniel:respond("He is the governor of Edron and grandmaster of the Knights of Banor's Blood. I made his acquaintance some years ago, when he was visiting Darashia.")

local leader = greet:keyword("leader")
leader:respond("In case you talk about the werehyaena alpha leader: Her name is Rhargu. She lives deep down in the werehyaena lairs together with her pack.")

local rhargu = greet:keyword("rhargu")
rhargu:respond("She's a werehyaena. The leader of the pack that causes so much trouble around Darashia.")

local trade = greet:keyword("trade")
trade:respond("Of course, let me see what you have.")

local curse = greet:keyword("curse")
function curse:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Listen, the curse has indeed spread to the Darama Desert - but not recently. It exists here since a long time but only few know about it. Here, it's not werewolves or werebears. The danger that plagues this region are the werehyaenas. ...", 2000)
    queue:addToQueue(player, "Until now they were savage and smelly beasts who hunted down a travelling merchant now and then. But mostly they stayed in their subterranean lairs and lived off carrion. ...", 3000)
    queue:addToQueue(player, "But a few weeks ago something changed. Suddenly they had shamans, something I never saw before. Those shamans are using bone talismans and paint their fur with runes. Runes I saw just once before ... on an artefact from Drefia. ...", 4000)
    queue:addToQueue(player, "I'm afraid the werehyaenas have a kind of pact with the undead of Drefia but I don't have proof. Please go to their lairs and investigate. You will find the entrance north of the town, at a large standing stone. ...", 5000)
    queue:addToQueue(player, "Be careful down there, though! Werehyaenas might not be the only danger you will have to face. I heard strange stories about blood pools, a talking skull and even liches.", 6000)
    return true, "So, Daniel Steelsoul sent you? He is a most respectable man and I'm honoured to know him. It is of advantage that you have already dealt with the were-sickness so you won't hurl yourself into this adventure unprepared. ..."
end

local were = greet:keyword("were")
function were:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Listen, the curse has indeed spread to the Darama Desert - but not recently. It exists here since a long time but only few know about it. Here, it's not werewolves or werebears. The danger that plagues this region are the werehyaenas. ...", 2000)
    queue:addToQueue(player, "Until now they were savage and smelly beasts who hunted down a travelling merchant now and then. But mostly they stayed in their subterranean lairs and lived off carrion. ...", 3000)
    queue:addToQueue(player, "But a few weeks ago something changed. Suddenly they had shamans, something I never saw before. Those shamans are using bone talismans and paint their fur with runes. Runes I saw just once before ... on an artefact from Drefia. ...", 4000)
    queue:addToQueue(player, "I'm afraid the werehyaenas have a kind of pact with the undead of Drefia but I don't have proof. Please go to their lairs and investigate. You will find the entrance north of the town, at a large standing stone. ...", 5000)
    queue:addToQueue(player, "Be careful down there, though! Werehyaenas might not be the only danger you will have to face. I heard strange stories about blood pools, a talking skull and even liches.", 6000)
    return true, "So, Daniel Steelsoul sent you? He is a most respectable man and I'm honoured to know him. It is of advantage that you have already dealt with the were-sickness so you won't hurl yourself into this adventure unprepared. ..."
end

local mission = greet:keyword("mission")
function mission:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Listen, the curse has indeed spread to the Darama Desert - but not recently. It exists here since a long time but only few know about it. Here, it's not werewolves or werebears. The danger that plagues this region are the werehyaenas. ...", 2000)
    queue:addToQueue(player, "Until now they were savage and smelly beasts who hunted down a travelling merchant now and then. But mostly they stayed in their subterranean lairs and lived off carrion. ...", 3000)
    queue:addToQueue(player, "But a few weeks ago something changed. Suddenly they had shamans, something I never saw before. Those shamans are using bone talismans and paint their fur with runes. Runes I saw just once before ... on an artefact from Drefia. ...", 4000)
    queue:addToQueue(player, "I'm afraid the werehyaenas have a kind of pact with the undead of Drefia but I don't have proof. Please go to their lairs and investigate. You will find the entrance north of the town, at a large standing stone. ...", 5000)
    queue:addToQueue(player, "Be careful down there, though! Werehyaenas might not be the only danger you will have to face. I heard strange stories about blood pools, a talking skull and even liches.", 6000)
    return true, "So, Daniel Steelsoul sent you? He is a most respectable man and I'm honoured to know him. It is of advantage that you have already dealt with the were-sickness so you won't hurl yourself into this adventure unprepared. ..."
end

local destroy = greet:keyword("destroy")
function destroy:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "But you can do that only at a special altar in our sanctum. Go to the Lion's Rock in the north-west of Darashia. Descend to the area where the most noble lions are guarding a secret entrance. ...", 2000)
    queue:addToQueue(player, "There is a door, you can only open if you know the right phrase. It is: 'The sun guides our hearts. The moon guards our dreams'. Down there you will find a room with a mosaic, showing a sun and a moon. ...", 3000)
    queue:addToQueue(player, "There is an altar where you can bless the torch. You have to find a lion mane flower and chop the petals up small. Then sprinkle the chopped petals into the flame while standing at the altar. ...", 4000)
    queue:addToQueue(player, "Thus, the fire will be blessed and should be able to burn down the evil bone shrine.", 5000)
    return true, "I guess you need something holy or at least blessed to destroy this evil site. The werelions know a ritual that allows you to bless fire in general. It should work with this torch, too. ..."
end

local shrine = greet:keyword("shrine")
function shrine:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "But you can do that only at a special altar in our sanctum. Go to the Lion's Rock in the north-west of Darashia. Descend to the area where the most noble lions are guarding a secret entrance. ...", 2000)
    queue:addToQueue(player, "There is a door, you can only open if you know the right phrase. It is: 'The sun guides our hearts. The moon guards our dreams'. Down there you will find a room with a mosaic, showing a sun and a moon. ...", 3000)
    queue:addToQueue(player, "There is an altar where you can bless the torch. You have to find a lion mane flower and chop the petals up small. Then sprinkle the chopped petals into the flame while standing at the altar. ...", 4000)
    queue:addToQueue(player, "Thus, the fire will be blessed and should be able to burn down the evil bone shrine.", 5000)
    return true, "I guess you need something holy or at least blessed to destroy this evil site. The werelions know a ritual that allows you to bless fire in general. It should work with this torch, too. ..."
end

local kill = greet:keyword("kill")
function kill:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "There's something special to the werelions: We can control the curse and don't attack people like mindless beasts. This is the reason why I can live here in the city and talk to you in such a civilized way. ...", 2000)
    queue:addToQueue(player, "Well, the werehyaenas were a danger to Darashia but they also caused a very personal problem for me. Look, I assumed that they are up to something and that this something could be the undead in Drefia. ...", 3000)
    queue:addToQueue(player, "I warned our king, Heliodor, about it but he didn't believe me. I insisted and got short-tempered - which is never a good idea in the presence of your king. He exiled me as punishment for my impudence. ...", 4000)
    queue:addToQueue(player, "This is the reason why I live here in Darashia. This city has its conveniences but I would like to return to my pride. Please find Heliodor and tell him about the werehyaenas' pact with the undead. ...", 5000)
    queue:addToQueue(player, "Take this ring, it will allow you to enter the lower part of the sanctum. Wear it while you touch one of the lion columns in the centre of the sanctum's upper floor. Then you will reach the lower part.", 6000)
    return true, "Yes, there are less of them now! What a relief for Darashia. Well, I guess, now I can trust you enough to tell you a little secret about myself. I'm actually a werelion. Don't be scared, though. ..."
end

local special = greet:keyword("special")
special:respond("The werelions are special among the therianthropes. We are not weak-willed victims of the curse. We control it. That means we can change form at will and are not feral beasts as soon as the full moon rises.")

local therianthropes = greet:keyword("therianthropes")
function therianthropes:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "But there are many others, too, like bears, hyaenas or lions.", 2000)
    return true, "Therianthropy is the ability of human beings to metamorphose into other animals. The most well known form of therianthropy is found in stories concerning werewolves. ..."
end

local king = greet:keyword("king")
king:respond("My king will consider to pardon me! Thank you again!")

local sanctum = greet:keyword("sanctum")
sanctum:respond("My king will consider to pardon me! Thank you again!")

