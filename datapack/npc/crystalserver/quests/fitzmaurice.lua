-- Fitzmaurice — s2ward transcript port (Liberty_Bay/Bounac/Fitzmaurice.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Fitzmaurice")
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
handler:setGreetResponse({"Oh, hello there!"})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Farewell!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Oh, hello there!"})

local name = greet:keyword("name")
name:respond("My name is Fitzmaurice. Maybe you already made the acquaintance of one of my older brothers.")

local job = greet:keyword("job")
job:respond("Do I look like I'm working?")

local brothers = greet:keyword({"brothers", "fitzwilliam"})
function brothers:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Fitzwilliam has always wanted to visit exotic locations. Then again, he never did go out much in the first place. ...", 2000)
    queue:addToQueue(player, "Fitzgerald also liked the warmth of this world's southern regions but he's not known to be that enthusiastic about travelling in general.", 3000)
    return true, "They're about as steadfast as me and could be practically anywhere and nowhere these days. ..."
end

local fitz = greet:keyword("fitz")
fitz:respond("Don't know who you're talking about there, sorry.")

local bounac = greet:keyword("bounac")
bounac:respond("What a fine place to live, eat, drink and enjoy life!")

local king = greet:keyword("king")
king:respond("Kesar is a good ruler. They say he doesn't see himself much of a king, well, to each their own I guess.")

local prison = greet:keyword("prison")
prison:respond("Yes, welcome! Well it may be more of a prison to you than it is to me. I grew quite fond of it.")

local siege = greet:keyword("siege")
siege:respond("Ah, you know, battering rams here, catapults there... overall it has been pretty quite down here so far.")

local help = greet:keyword("help")
help:respond("Help? You need help? What can I do for... oh, you mean me? No, no thanks. I'm good, just fine.")

local fine = greet:keyword("fine")
function fine:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "You get better food down here in this prison than in most places up there out in the world. ...", 2000)
    queue:addToQueue(player, "Well, there is one thing, though... but I wouldn't want to bother you with an errand.", 3000)
    return true, "Of course! I mean, look around you! I got everything I need here! It's dry, not too hot during the warmer days and I've got plenty to eat! ..."
end

local errand = greet:keyword({"errand", "wine"})
function errand:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "It sure tastes like the real thing but they seem to stretch it with water. ...", 2000)
    queue:addToQueue(player, "Now I don't know if this is just for us prisoners down here or if it's because of the siege but I'd really like to taste some good wine. ...", 3000)
    queue:addToQueue(player, "Don't know if you ever met my brothers but one of them, Fitzwilliam, is a keen gourmet of wine and used to have a vineyard estate.", 4000)
    return true, "Hm, nah, I shouldn't really bother you with this. You know, they have some excellent food down here but the wine... ..."
end

