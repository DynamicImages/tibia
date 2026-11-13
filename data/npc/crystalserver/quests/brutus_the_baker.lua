-- Brutus The Baker — s2ward transcript port (Edron/Cormaya/Brutus_The_Baker.txt), MODERN NpcsHandler style.
-- Gap: NO serving file (no XML, no scripts lua, no crystalserver lua) and NO
-- leak file (research-inputs/tibia-leak-npc/npc has no matching .npc). The
-- transcript is the ONLY source, so this file is the serving file.
-- NOT the arena Brutus: serving data/npc/crystalserver/services/brutus.lua
-- (internalNpcName "Brutus", arena lore) is a different NPC. This file's
-- internal name "Brutus The Baker" is distinct.
-- Phase-3 OPEN #7 DECISION: LORE-ONLY port, following the sibling Magic
-- Bakery Alliance bakers (benny_the_baker.lua, biff_the_baker.lua). The
-- extractor/reward mechanics are dialogue text only: no shop/travel/
-- storage/items from transcripts (transcript-silent = OPEN, never invented).
-- Deliberate omissions, see npc-leak-program/specs/s2ward/brutus_the_baker.md:
--   State-gated reward-choice keywords (cabinet/backpack/tapestry/cupcake
--   + blueberry/strawberry/lemon, with before-mission / after-mission /
--   after-reward variants) are NOT wired: wiring any one variant flat would
--   lie in the other states, and no storage key or item id is sourced.
--   The descriptive "reward" and "one" turns ARE wired (text only).
--   (vanish) stage line never wired. "hello" greet alias transcript-silent
--   (OPEN, not wired). Outfit transcript-silent (OPEN, not invented).
-- Multi-line responses: callback returns line 1, queues lines 2..N on
-- NpcTalkQueue at 2000/3000/... ms (respond with a table would pick ONE
-- line at random and shred the response).

local npcType = Game.createNpcType("Brutus The Baker")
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
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hi there |PLAYERNAME|. I guess you are here to assist me in my job!"})

local name = greet:keyword("name")
name:respond("I am Brutus. Brutus the baker, that is.")

local job = greet:keyword("job")
job:respond("I'm a member of the Magic Bakery Alliance. We are an order that is dedicated to further the knowledge of bakery for the benefit of mankind. Our goals are as numerous as the recipes we come up with each season.")

local baker = greet:keyword("baker")
baker:respond("We are a mystic order of bakers who pursue goals for the benefit of all mankind. Don't ever listen to the lies and propaganda spread by those who envy us.")

local order = greet:keyword("order")
function order:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Baking is the only trade worth to be considered. Without bakers everyone would starve. We are what ties a society together, preferably with a thick, sticky and sweet mass made of fruits. ...", 2000)
    queue:addToQueue(player, "We are the momentum of culture. Baking is what divides civilization from barbarism.", 3000)
    return true, "We are a mystic baker order. Don't listen to those who envy us and spread ugly lies and propaganda. We are dedicated to uncover the greatest secrets about cooking and baking. ..."
end

local lies = greet:keyword("lies")
function lies:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Once we have revealed all of Kullu's secrets, we will be envied by all. And of course we all will become famous and incredibly rich.", 2000)
    return true, "Though most of our noble order abandoned the more theoretical studies at the academies, it is an evil lie that we are failed students who know more about drinking and eating than about magic. ..."
end

local spells = greet:keyword("spells")
spells:respond("Kullu's spells are highly sought after. There are a few minor ones he sold before he became an eremite. And there are rumours about some others.")

local rumours = greet:keyword("rumours")
function rumours:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Or the refill spell that refills your cup, bottle, bowl etc. as long as there is a tiny bit left in it. Marvels that we will rediscover!", 2000)
    return true, "Well, for instance there is the ultimate sweetness spell that makes everything taste extremely sweet. Even if you freeze or hit your finger with an hammer it tastes sweet! ..."
end

local enemies = greet:keyword("enemies")
function enemies:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "As soon as we have revealed all secrets of Kullu, the world will know how important and special we are.", 2000)
    return true, "Our enemies spread evil lies about us. Don't listen to that nonsense that we are failed students of the magic academies and know more about drinking and eating then about magic. ..."
end

local goals = greet:keyword("goals")
goals:respond("Currently we are trying to reclaim another part of Kullu's wisdom. Year after year, we try our best to break the defences of Cake Keep Isle.")

local kullu = greet:keyword("kullu")
function kullu:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "And still we don't know what happened to Kullu. He retreated from our world to fully concentrate on his research on cooking recipes and spells. ...", 2000)
    queue:addToQueue(player, "He was some sweet tooth for all that we know. And for sure a genius when it comes to baking and magic. ...", 3000)
    queue:addToQueue(player, "His kitchen magic was that amazing, you could not tell where baking ended and magic started.", 4000)
    return true, "He was a great mage but an even greater cook. His recipes and spells are priceless. Sadly, even if we succeed in breaking the defences of Cake Keep Isle, we will only manage to decipher a tiny fraction of his knowledge. ..."
end

local keep = greet:keyword("keep")
function keep:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Additionally, he surrounded the isle with a sorcery of his invention that defied most attempts to reach it. ...", 2000)
    queue:addToQueue(player, "It took us quite a while to figure out that he'd never be able to weave a protection spell against something he loved so dearly like cakes and bakery wares. ...", 3000)
    queue:addToQueue(player, "So we came up with the idea of the bridge.", 4000)
    return true, "To be undisturbed, he placed his keep on an isle that existed on a planar instability which allowed him to phase the isle out of existence for most of the time. ..."
end

local bridge = greet:keyword("bridge")
bridge:respond("After a few failed attempts with gingerbread boats and the like, we figured out how to reach Cake Keep Isle. We used the very ingredients we could derive from his cake golem attacks to build a stable cake bridge to his isle.")

local golem = greet:keyword("golem")
function golem:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "You see, after the first expedition reached the isle, they took so long trying to find a way to Kullu's secrets that the isle began to vanish into the void while they were still there. ...", 2000)
    queue:addToQueue(player, "The entire time, they were harassed by Kullu's cake golem guardians of the keep. In the last minute, they cast emergency teleports to their home cities. ...", 3000)
    queue:addToQueue(player, "The good thing is it was not too late, and all escaped. Well, the bad thing is their spells somehow reacted with the void-rift of that place, building astral tunnels from the void to said cities. ...", 4000)
    queue:addToQueue(player, "Now, whenever the isle manifests, the tunnels manifest as well. The ugly part is that through this one-way tunnels the cake golem army that was apparently sucked into the void has access to the cities and can raid them. ...", 5000)
    queue:addToQueue(player, "But they are not only an annoyance but also our greatest chance. Nasty but tasty little buggers. They can be troublesome but we need them for our bridge construction.", 6000)
    return true, "Ah well, that's an .. uhm .. funny story. ..."
end

local chance = greet:keyword("chance")
function chance:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "One component is the sugary mass that can be gained if you slay one of them. We use it as a kind of mortar. ...", 2000)
    queue:addToQueue(player, "The second part is a bit trickier to get. It is the raw cake material. It is kind of challenging to gain it. We built extraction machines that can drain the base material from the still animated corpses. ...", 3000)
    queue:addToQueue(player, "We placed one in each of the raided cities. You will have to lure the golems into the machines, to extract the material from them. ...", 4000)
    queue:addToQueue(player, "We need it to have a stable base material that is resilient against wind, weather and salt water.", 5000)
    return true, "The golems that raid the cities supply us with two major materials that we need to build our bridge to Cake Keep Isle. ..."
end

local machine = greet:keyword("machine")
function machine:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Well, actually we had them built by the dwarven technomancers. But it was us who figured out the basic principles! ...", 2000)
    queue:addToQueue(player, "However, whenever a cake golem gets into one of those machines, it gets disassembled in the blink of an eye and we get the enchanted base which we use to build our bridge.", 3000)
    return true, "We invented machines that can extract the essence of the cake golems. That is the part which gives them the stability to move and withstand damage and environmental hazards. ..."
end

local isle = greet:keyword("isle")
isle:respond("Now that the isle is conquered, we can search for Kullu's secrets, at least for a while.")

local help = greet:keyword("help")
function help:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "They will extract the cake mass that is stuck on you. So if you want to feed another extractor, you'll have to visit the isle again of course. ...", 2000)
    queue:addToQueue(player, "If you manage to feed all five extractors before the time runs out, I will give you a special reward.", 3000)
    return true, "Yes, yes! Just step somewhere on the cake base on the isle. Then travel to one of our ingredient extractors at Thais, Carlin, Darashia, Liberty Bay and Edron. ..."
end

local reclaim = greet:keyword("reclaim")
function reclaim:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "That is, unless you are willing to help us in this matter!", 2000)
    return true, "Now we are on Kullu's cake isle. We can gather some of his secrets before the isle will vanish again. But we won't be able to experiment with the secrets ..."
end

local reward = greet:keyword("reward")
function reward:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "If you are interested - and have fed all five extractors with cake mass that is stuck on you -, I can hand you one.", 2000)
    return true, "Well, not all our experiments with Kullu's recipes went well. But even the failures are good for something. We used them to create some beautiful as well as practical pieces of furniture, storage and decoration. ..."
end

local one = greet:keyword("one")
function one:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "I will also give you a very sweet and tasty cupcake, if you want one. What are you interested in?", 2000)
    return true, "You have a choice of three rewards. If you didn't already claim your reward, you can tell me which one you want: a cake cabinet, a cake backpack or a cake tapestry. ..."
end

local sugar = greet:keyword("sugar")
sugar:respond("We don't need any sugar anymore.")
