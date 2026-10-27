-- Evrard — s2ward transcript port (Liberty_Bay/Bounac/Evrard.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Evrard")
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
handler:setFarewellResponse({"Farewell then."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome! I hope you're well and good today. If you just want to use the mill, feel free to do so."})

local name = greet:keyword("name")
name:respond("My name is Evrard.")

local evrard = greet:keyword("evrard")
evrard:respond("That's me. Evrard the miller.")

local job = greet:keyword("job")
job:respond("I am the local miller.")

local mill = greet:keyword("mill")
mill:respond("Well, you can make some excellent flour here. Just put your grain under the millstone and and grind.")

local flour = greet:keyword("flour")
flour:respond("Well, you can make some excellent flour here. Just put your grain under the millstone and and grind.")

local bounac = greet:keyword("bounac")
function bounac:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "We also have a harbour but trade overseas is basically non-existent. And not exactly needed, I might add. ...", 2000)
    queue:addToQueue(player, "Still, the siege has taken its toll on our fine city and its people.", 3000)
    return true, "A fine place, we got everything we need here. There's traders for everything, a nice inn, a castle and even a cathedral. ..."
end

local siege = greet:keyword("siege")
siege:respond("Drume and Fugue have caused quite a ruckus around here. This siege is very hard for Bounac and its people.")

local drume = greet:keyword("drume")
drume:respond("Drume and Fugue have caused quite a ruckus around here. This siege is very hard for Bounac and its people.")

local fugue = greet:keyword("fugue")
fugue:respond("Drume and Fugue have caused quite a ruckus around here. This siege is very hard for Bounac and its people.")

local onfroi = greet:keyword("onfroi")
onfroi:respond("Onfroi is also a healer and quite fun guy once you lean to know him better. He has his quirks, sure - but who doesn't.")

local john_the_carpenter = greet:keyword("john the carpenter")
john_the_carpenter:respond("John's been bitten by a snake as far as I heard. Hope he's alright.")

local kesar_the_younger = greet:keyword("kesar the younger")
kesar_the_younger:respond("Kesar is our king, let nobody tell you otherwise.")

local king = greet:keyword("king")
king:respond("Kesar is our king, let nobody tell you otherwise.")

local wes_the_smith = greet:keyword("wes the smith")
wes_the_smith:respond("Wes is our blacksmith and a very skilled one indeed.")

local dal_the_huntress = greet:keyword("dal the huntress")
dal_the_huntress:respond("Dal is a kind souls, return her kindness with some respect.")

local hunter = greet:keyword("hunter")
hunter:respond("Dal is a kind souls, return her kindness with some respect.")

local jehan_the_baker = greet:keyword("jehan the baker")
jehan_the_baker:respond("I often deliver flour directly to Jehan but it's become a bit of a hassle during the siege.")

local fral_the_butcher = greet:keyword("fral the butcher")
fral_the_butcher:respond("Our butcher, Fral, is well-known for his fine meat.")

local innkeeper_alphonse = greet:keyword("innkeeper alphonse")
innkeeper_alphonse:respond("You'll like Alphonse, I guarantee. And if you don't, you'll like his exquisite wine and cheese.")

local augustin = greet:keyword("augustin")
augustin:respond("Augustin is a trader working for Kesar. I wonder who his sources and suppliers are.")

local yselda = greet:keyword("yselda")
yselda:respond("Did I tell you of this? Well, remember it then.")
