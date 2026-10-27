-- Lesh the Seer — s2ward transcript port (Liberty_Bay/Bounac/Lesh_the_Seer.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Lesh the Seer")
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
handler:setFarewellResponse({"Farewell and keep safe, wanderer."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"A good day I wish, wanderer. Are you here because of the curse? I know you're here because of it... I know it."})

local name = greet:keyword("name")
name:respond("Lesh is my name, an important one for you to remember.")

local lesh = greet:keyword("lesh")
lesh:respond("That's me, I am Lesh, the seer. The same you're currently talking to, unless you're actually talking to someone else.")

local job = greet:keyword("job")
job:respond("I am a seer. The most valued seer in all of Bounac. And the only one since my evil adversary Bosh turned tail and ran.")

local seer = greet:keyword("seer")
seer:respond("I am a seer. The most valued seer in all of Bounac. And the only one since my evil adversary Bosh turned tail and ran.")

local bosh = greet:keyword("bosh")
function bosh:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "You know, I didn't very much like him when he was still around but now that he's gone and I'm stuck with old Onfroi here - let's just say I wish him all the best.", 2000)
    return true, "I have to say - a man worthy of our profession. He was a skilled healer, always a lot of things on his mind, ever busy and... then he just vanished. ..."
end

local onfroi = greet:keyword("onfroi")
onfroi:respond("Pah. Onfroi doesn't know the first thing about medicine. He likes to dabble in obscure magic and research preposterous spells. While all he'd need is everywhere around him: nature.")

local wizard = greet:keyword("wizard")
wizard:respond("Pah. Onfroi doesn't know the first thing about medicine. He likes to dabble in obscure magic and research preposterous spells. While all he'd need is everywhere around him: nature.")

local bounac = greet:keyword("bounac")
bounac:respond("Nature is pure around Bounac. Healthy and strong like a giant root, grasping firmly to the warm core of the world. With gentle arms it holds us in custody, nurturing all beings with life.")

local nature = greet:keyword("nature")
nature:respond("Nature is pure around Bounac. Healthy and strong like a giant root, grasping firmly to the warm core of the world. With gentle arms it holds us in custody, nurturing all beings with life.")

local life = greet:keyword("life")
life:respond("Nature is pure around Bounac. Healthy and strong like a giant root, grasping firmly to the warm core of the world. With gentle arms it holds us in custody, nurturing all beings with life.")

local john_the_carpenter = greet:keyword("john the carpenter")
john_the_carpenter:respond("Yes, I treated him. Treated him well and good. He was bitten by a snake. Regular warm and healthy baths in the hot springs beneath the mountain will heal him.")

local kesar_the_younger = greet:keyword("kesar the younger")
kesar_the_younger:respond("Kesar, I serve him well and true. He will know what has befallen him and his line, his eyes towards fate will be open - always. I will see to that.")

local king = greet:keyword("king")
king:respond("Kesar, I serve him well and true. He will know what has befallen him and his line, his eyes towards fate will be open - always. I will see to that.")

local wes_the_smith = greet:keyword("wes the smith")
wes_the_smith:respond("Wes is quite helpful with my cooking stuff, he always fixes my things.")

local dal_the_huntress = greet:keyword("dal the huntress")
dal_the_huntress:respond("If you need fur, Dal can provide a good assortment of hides, furs and leather.")

local jehan_the_baker = greet:keyword("jehan the baker")
jehan_the_baker:respond("Not my kind of meal.")

local fral_the_butcher = greet:keyword("fral the butcher")
fral_the_butcher:respond("He is trustworthy, if a bit obnoxious at times.")

local evrard_the_miller = greet:keyword("evrard the miller")
evrard_the_miller:respond("A good person, helping and knowledgable.")

local innkeeper_alphonse = greet:keyword("innkeeper alphonse")
innkeeper_alphonse:respond("Alphonse owns the Lionheart inn, I don't go there much but it's south of town if you want.")

local augustin = greet:keyword("augustin")
augustin:respond("That guy seems to elude me all the time. Even more so than the old wizard.")

local curse = greet:keyword("curse")
curse:respond("A curse, yes. A curse has befallen the queen. Our poor king will utter Yselda's name no more, yet his heart longs for a conclusion.")

local yselda = greet:keyword("yselda")
yselda:respond("Yselda, yes, an important name. The lands are in turmoil as of now and the king as an occupied mind, however.")

local siege = greet:keyword("siege")
siege:respond("Intrigues and lies and war and death, the usurpers have no respect for anything and will not let anyone stand in their way.")

local drume = greet:keyword("drume")
drume:respond("Intrigues and lies and war and death, the usurpers have no respect for anything and will not let anyone stand in their way.")

local fugue = greet:keyword("fugue")
fugue:respond("Intrigues and lies and war and death, the usurpers have no respect for anything and will not let anyone stand in their way.")
