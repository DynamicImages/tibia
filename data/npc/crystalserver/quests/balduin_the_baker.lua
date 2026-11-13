-- Balduin The Baker — s2ward transcript port (Darashia/Balduin_The_Baker.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Balduin The Baker")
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
name:respond("I am Balduin. Balduin the baker, that is.")

local job = greet:keyword("job")
job:respond("I'm a member of the Magic Bakery Alliance. We are an order that is dedicated to further the knowledge of bakery for the benefit of mankind. Our goals are as numerous as the recipes we come up with each season.")

local help = greet:keyword("help")
help:respond("I'm a member of the Magic Bakery Alliance. We are an order that is dedicated to further the knowledge of bakery for the benefit of mankind. Our goals are as numerous as the recipes we come up with each season.")

local baker = greet:keyword("baker")
baker:respond("We are a mystic order of bakers who pursue goals for the benefit of all mankind. Don't even listen to the lies and propaganda spread by those who envy us.")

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
    return true, "Well for instance there is the ultimate sweetness spell that makes everything taste extremely sweet. Even if you freeze or hit your finger with an hammer it tastes sweet! ..."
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
    queue:addToQueue(player, "And still, we don't know what happened to Kullu. He retreated from our world to fully concentrate on his research on cooking recipes and spells. ...", 2000)
    queue:addToQueue(player, "He was some sweet tooth for all that we know. And for sure a genius when it comes to baking and magic. ...", 3000)
    queue:addToQueue(player, "His kitchen magic was that amazing, you could not tell where baking ended and magic started.", 4000)
    return true, "He was a great mage but an even greater cook. His recipes and spells are priceless. Sadly, even if we succeed in breaking the defences of Cake Keep Isle, we will only manage to decipher a tiny fraction of his knowledge. ..."
end

local keep = greet:keyword("keep")
function keep:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Additionally he surrounded the isle with a sorcery of his invention that defied most attempts to reach it. ...", 2000)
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
    queue:addToQueue(player, "The good thing is it was not too late and all escaped. Well, the bad thing is their spells somehow reacted with the void-rift of that place, building astral tunnels from the void to said cities. ...", 4000)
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
    return true, "We invented machines that can extract the essence of the cake golems. That is the part that gives them the stability to move and withstand damage and environmental hazards. ..."
end

local mass = greet:keyword("mass")
mass:respond("We accumulated 116 of 200 sugary mass. We can't fail this year! We will not allow it!")

local base = greet:keyword("base")
base:respond("I'm somewhat worried. Getting the base material is always the tricky part. People are usually a bit too eager to kill. We accumulated 140 of 200 base material until now.")

local sugar = greet:keyword("sugar")
sugar:respond("Do you have some sugar for me? Please note that you can hand me all your sugar at once, if you want to.")

-- Context-gated children of 'sugar' (never flat keywords):
local yes = sugar:keyword("yes")
yes:respond("Sorry, you don't have the sugar we are looking for. You can loot it from the cake golems.")

local no = sugar:keyword("no")
no:respond("Too bad, I guess we could need some more.")

local isle = greet:keyword("isle")
function isle:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "The thing is, to reach his secrets we will have to eat the whole cake! This is easier said than done though as the cake regenerates itself periodically with the help of magic. ...", 2000)
    queue:addToQueue(player, "So we only have a few minutes to eat a whole layer of the cake, only then it will not regenerate but the upper layer will come down. So layer for layer we have to eat that cake. ...", 3000)
    queue:addToQueue(player, "It will take an army of hungry Tibians to eat them all in time. Even then things have to be somewhat coordinated. ...", 4000)
    queue:addToQueue(player, "People have to be brought here, wait for their turn to eat and of course stay hungry. Eating another layer might prove futile if you do not wait a few minutes for the hunger to return. ...", 5000)
    queue:addToQueue(player, "The good thing is that all people, big and small, can participate. ...", 6000)
    queue:addToQueue(player, "I guess the isle had a nice and flashy name in the past. But you know how people are. Someone started to call it the Cake Isle and I guess it is only a matter of time until this is shortened to CI. ...", 7000)
    queue:addToQueue(player, "People don't take their time anymore, not even for enjoyment.", 8000)
    return true, "Now once we've got enough ingredients to finish the bridge, we have to face another challenge. And that is the cake keep itself! Is is an almost impenetrable though edible fortress made completely out of cake! ..."
end

