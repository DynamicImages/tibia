-- Dal the Huntress — s2ward transcript port (Liberty_Bay/Bounac/Dal_the_Huntress.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Dal the Huntress")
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
handler:setGreetResponse({"Welcome, traveller! Feel free to browse my selection of furs."})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Goodbye, traveller!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome, traveller! Feel free to browse my selection of furs."})

local name = greet:keyword({"name", "dal"})
name:respond("My name is Dal, nice to meet you!")

local job = greet:keyword({"job", "hunter", "huntress"})
job:respond("I am a huntress. There are plenty of deer around Bounac that needs to be kept in check.")

local furs = greet:keyword({"furs", "sell", "buy"})
furs:respond("Sure, thanks to you I was able to reopen my business! Here you go!")

local bounac = greet:keyword("bounac")
bounac:respond("Aaah, don't you just love it here? Well, I do.")

local onfroi = greet:keyword("onfroi")
onfroi:respond("Quite a confused man but also really interesting once you got to know him a bit better.")

local kesar_the_younger = greet:keyword({"kesar the younger", "king"})
kesar_the_younger:respond("Our good king Kesar treats us fair and acts with wits and kindness.")

local john_the_carpenter = greet:keyword("john the carpenter")
john_the_carpenter:respond("John had an accident with a snake it seems. He's currently trying to recover.")

local wes_the_smith = greet:keyword("wes the smith")
wes_the_smith:respond("Wes, our blacksmith, is also a fine teacher. Go visit him some time!")

local jehan_the_baker = greet:keyword("jehan the baker")
jehan_the_baker:respond("Jehan is a nice guy, not exactly the brightest spot under the sun but... I shouldn't say that, he's kind and always nice to me.")

local fral_the_butcher = greet:keyword("fral the butcher")
fral_the_butcher:respond("Fral is our local butcher. He's actually an elf, did you know that? Didn't know they were so skilled with meat.")

local evrard_the_miller = greet:keyword("evrard the miller")
evrard_the_miller:respond("You know Evrard? He's quite tough but can also crack a joke now and then, I quite like that.")

local innkeeper_alphonse = greet:keyword("innkeeper alphonse")
function innkeeper_alphonse:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Not much opportunities for that anymore during the siege, however.", 2000)
    return true, "Alphonse is a good friend, I sometimes come to the Lionheart when nothing much is going on and we just talk. ..."
end

local augustin = greet:keyword("augustin")
augustin:respond("Augustin is a trader at Kesar's court as far as I know.")

local yselda = greet:keyword("yselda")
yselda:respond("I quite like that name. I wish you all the best on your travels!")

local siege = greet:keyword({"siege", "drume", "fugue"})
siege:respond("There is some kind of feud between Drume, Fugue and Kesar. Don't ask me when and where that started but it's no secret that they never got along.")

