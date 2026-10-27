-- Demon Mother — s2ward transcript port (Venore/Demon_Mother.txt), MODERN NpcsHandler style.
-- Gap: NO serving file (no XML, no scripts lua, no crystalserver lua) and NO
-- leak file (research-inputs/tibia-leak-npc/npc has no matching .npc). The
-- transcript is the ONLY source, so this file is the serving file.
-- Deliberate omissions, see npc-leak-program/specs/s2ward/<name>.md:
--   "hello"/"farewell" aliases are transcript-silent unless listed below (OPEN,
--   not wired). No shop/travel/storage/items from transcripts (transcript-
--   silent = OPEN, never invented). Multi-line responses: callback returns
--   line 1, queues lines 2..N on NpcTalkQueue at 2000/3000/... ms (respond
--   with a table would pick ONE line at random and shred the response).
--   Outfit/health/walk values: transcript-silent (see below); outfit OPEN.

local npcType = Game.createNpcType("Demon Mother")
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
handler:setGreetResponse({"Greetings, meatbag. Speak quick, my patience is short."})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"<Grumbles>"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, meatbag. Speak quick, my patience is short."})

local job = greet:keyword({"job", "patience"})
function job:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "I desperately need a few days off or I cannot guarantee for anything!", 2000)
    return true, "I'm the mother of thousands of demons. If you think they are a pain when they are grown up, you haven't met the young ones. And particularly the babies can be bothersome. ..."
end

local babies = greet:keyword("babies")
function babies:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "And it's not easy for a single demon mother to meet an evil guy. As soon as they hear you have a few hundred children at home, they teleport into another dimension! ...", 2000)
    queue:addToQueue(player, "Even demon mothers want to relax now and then, have a bath in the lava pits and listen to the screams of some tortured souls. ...", 3000)
    queue:addToQueue(player, "And I am not the kind of mother that let's her little demons watch the torture pits the whole day. I expect from them to do something creative and evil on their own. ...", 4000)
    queue:addToQueue(player, "I won't drop them into some foreign dimension to take care of their own like other demon mothers do. ...", 5000)
    queue:addToQueue(player, "Of course a torn off head will regrow in a few days but I'm old-fashioned and don't like to see my little darlings suffer. ...", 6000)
    queue:addToQueue(player, "This is where you come in! I entrust this world to take care for my little darlings for a while!", 7000)
    return true, "My little darlings are somewhat tiresome sometimes. And there are hundreds of them. Even I need a rest from time to time. Some time for myself. Do you have any idea for how long I didn't have had my horns done? ..."
end

local care = greet:keyword({"care", "mission"})
care:respond("Listen, ugly mortal. I need a few days off to pursue my hobbies like torture and plunder. This is not even remotely possible with all those children I have to care for! So I challenge your world!")

local challenge = greet:keyword("challenge")
function challenge:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "I'll hand you one of my babies and you'll take care of it. You can only care for one baby at a time. ...", 2000)
    queue:addToQueue(player, "Demon babies are moody and spoilt. Each few hours it will request something from you and you will have to fulfil its wishes to keep it happy. It will let you know what it wants. ...", 3000)
    queue:addToQueue(player, "Do whatever pleases the baby to satisfy it for a few hours. If you comply with its wishes often enough, it will become cheery. It might take a few days and don't think it's easy. ...", 4000)
    queue:addToQueue(player, "Some of the baby's wishes might be exotic and others outright dangerous. But that is the fate of babysitters since the dawn of time. ...", 5000)
    queue:addToQueue(player, "Bring my darlings back to me as soon as they are cheery. This phase will last for a while and it will be easy for me to keep an eye on them. ...", 6000)
    queue:addToQueue(player, "If enough of your people help me and bring me my cheery darlings, I will be pleased and your world will be rewarded. ...", 7000)
    queue:addToQueue(player, "If you fail though .. well, let's say you will not like this alternative. I can become really mean if I am mad and most demons owe me something! ...", 8000)
    queue:addToQueue(player, "So are you up to this?", 9000)
    return true, "I need some of you mortals to care for some of my children. They are only demon babies so it shouldn't be too hard, even for such limited creatures as you are. ..."
end

local challenge_yes = challenge:keyword("yes")
challenge_yes:respond("Uh ... Uhm ... Really? Fabulous! Here we go! Take care! It is now bound to YOU, so don't try to swap it with another baby. My magic will prevent that and return it to you!")

local pacifier = greet:keyword("pacifier")
pacifier:respond("Ah, well. My kids sometimes like it rough. To calm them, I usually slap something hard on their head. Hey, don't give me that look, we are demons after all.")

local babysitters = greet:keyword("babysitters")
babysitters:respond("Hey! I already gave you one of my children! Don't try to fool me!")

local babysitters_yes = babysitters:keyword("yes")
babysitters_yes:respond("Hey! I already gave you one of my children! If you have failed to take care of it, it will find me. And then I'll find YOU!")

local babysitters_no = babysitters:keyword("no")
babysitters_no:respond("Though I feel like tearing you apart, I can't even blame you. Still, if your world fails, I will make you suffer!")

local baby = greet:keyword("baby")
baby:respond("Are you here to bring one of my little darlings back to me?")

local baby_no = baby:keyword("no")
baby_no:respond("You should know better than to annoy a mother!")

local baby_yes = baby:keyword("yes")
baby_yes:respond("Brilliant! Your world might actually avert my wrath. We will see.")

local demon = greet:keyword("demon")
demon:respond("We are creatures of power and knowledge. We are more diverse than you mortals will ever comprehend. The knowledge and wisdom we have gained in our long lives are paling your fleeting vision of what you think is the world.")

local zathroth = greet:keyword("zathroth")
function zathroth:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "But I guess he is too busy and can't answer those prayers, so I take the matter into my own hands, just like mothers usually do.", 2000)
    return true, "Do you really think I have time to think about gods? I have hardly time for a spontaneous prayer that Zathroth may give me some spare time! ..."
end

local pits_of_inferno = greet:keyword("pits of inferno")
pits_of_inferno:respond("I forbid my children to play there. With all those good-doers questing there, they might get hurt.")

