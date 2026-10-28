-- Dulcineo — s2ward transcript port (Candia/Dulcineo.txt), MODERN NpcsHandler style.
-- Gap: NO serving file (no XML, no scripts lua, no crystalserver lua) and NO
-- leak file (research-inputs/tibia-leak-npc/npc has no matching .npc). The
-- transcript is the ONLY source, so this file is the serving file.
-- Deliberate omissions, see npc-leak-program/specs/s2ward/w6b_candia.md:
--   First "hi" turn is the lipstick-gesture description (first-meeting
--   variant, needs a sourced first-talk storage key): NOT wired. The
--   wired greet is the speakable second "hi".
--   "hello" greet alias and "farewell" farewell alias are transcript-silent
--   (OPEN, not wired).
--   Leading NPC lines before the first player turn are the idle block
--   (same structure as the Worker's): wired as voices via handler:talk.
--   W6-B2 correction 2026-10-27: the adopted file omitted these 3 lines
--   and claimed "no idle block" — that was wrong; verified against
--   Candia/Dulcineo.txt and fixed here.
--   No shop, no travel, no storage, no items in the transcript: none wired.
--   Outfit/health/walk values: transcript-silent; outfit OPEN (engine
--   default applies, NPC will warn invisible until an outfit is sourced).

local npcType = Game.createNpcType("Dulcineo")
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
handler:setFarewellResponse({"Sweet dreams!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Ah, I guess, you found the candy lipstick. Now I understand you! But I'm afraid the Candy Carnival is still closed. We will only reopen when my lady's worries have been allayed."})

local name = greet:keyword("name")
name:respond("I'm Dulcineo. It means 'sweet one'.")

local job = greet:keyword("job")
job:respond("I'm the Sugar Plum Fairy's cavalier.")

local time = greet:keyword("time")
time:respond("Time for some sweets, if you ask me.")

local lady = greet:keyword("lady")
lady:respond("I'm talking about the Sugar Plum Fairy. She takes care of Candia's well-being. And I take care of hers. I am her cavalier, so to speak.")

local cavalier = greet:keyword("cavalier")
cavalier:respond("Well, a fae cavalier is many things, my friend: an attendant, an escort, an admirer of a lady. Also a lady's dancing partner which is very important among the sugar fairies. They love dancing. And we fauns are exceptional dancers.")

local sugar_plum_fairy = greet:keyword("sugar plum fairy")
sugar_plum_fairy:respond("She's the most beautiful and shrewd sugar fairy! She takes care of Candia's well-being. Our queen, so to say, and I'm very proud to be one of her knights and cavaliers.")

local candia = greet:keyword("candia")
candia:respond("Oh, there's a lot to tell, but we're all pretty busy here. Why don't you ask Jelly? She lives in the sugar fairy village north of here and she likes to talk a lot. I'm sure she'll be able to tell you a lot about Candia and its inhabitants.")

local jelly = greet:keyword("jelly")
jelly:respond("Jelly is funny. She talks a lot, likes to dance and knows lots of stories. If you want to know anything about Candia, it's best to ask her.")

local coco = greet:keyword("coco")
coco:respond("She is an excellent designer of sugar dresses. She made me a fondant tailcoat and also some of the most beautiful gowns for my lady, the Sugar Plum Fairy.")

local candis = greet:keyword("candis")
candis:respond("Thanks to his excellent work in the Chocolate Mines, the supply of cherry drops is always guaranteed.")

local tooth_fairy = greet:keyword("tooth fairy")
tooth_fairy:respond("Ah, my lady's sister. Unfortunately, their relationship is a bit strained. But I have hope that something can be done about it.")

local maelyrra = greet:keyword("maelyrra")
maelyrra:respond("She is the fairy queen of Feyrist. I used to live at her court, but now I'm residing in Candia permanently. I am a cavalier of the Sugar Plum Fairy after all.")

-- Idle/voice lines from the transcript's leading lines (wired, random +
-- interval-gated: code-present, wire observation is timing-gated).
handler:talk({
    {text = "There must be a way to resolve these disagreements."},
    {text = "Ah, the Candy Carnival ... one of the best festivities in Candia."},
    {text = "It's like tilting at windmills."},
})
