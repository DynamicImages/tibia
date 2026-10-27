-- Sugar Plum Fairy — s2ward transcript port (Candia/Sugar_Plum_Fairy.txt), MODERN NpcsHandler style.
-- Gap: NO serving file (no XML, no scripts lua, no crystalserver lua) and NO
-- leak file (research-inputs/tibia-leak-npc/npc has no matching .npc). The
-- transcript is the ONLY source, so this file is the serving file.
-- Deliberate omissions, see npc-leak-program/specs/s2ward/w6b_candia.md:
--   Three "hi" turns exist: the lipstick-gesture description (first-meeting
--   variant, needs a sourced first-talk storage key) and the first-understood
--   "Ah, I see, you used the candy lipstick..." variant are NOT wired.
--   The wired greet is the plain repeatable third "hi".
--   "hello" greet alias and "farewell" farewell alias are transcript-silent
--   (OPEN, not wired).
--   Flat branches are NOT merged: the repeat "mission / sweets" turn
--   ("Did you already find my stolen sweets?...") and the repeat + found
--   "taffy bunny / cherry" turns need sweets/Cherry progress storage that
--   the transcript does not source — they are recorded in the spec as
--   OPEN, never wired flat (a flat second response would clobber the
--   initial ask). Only the initial ask + its context-gated yes/no
--   children are wired, per the Candra precedent (child keywords under
--   the offering keyword, never flat yes/no).
--   Idle lines are wired as voices via handler:talk (random +
--   interval-gated: code-present, wire observation is timing-gated).
--   Multi-line response: callback returns line 1, queues line 2 on
--   NpcTalkQueue at 2000 ms (respond with a table would pick ONE line
--   at random and shred the response).
--   No shop, no travel, no storage, no items in the transcript: none wired.
--   The stolen-sweets / Cherry quests are say-only offers here; acceptance
--   items and storages are OPEN, never invented.
--   Outfit/health/walk values: transcript-silent; outfit OPEN (engine
--   default applies, NPC will warn invisible until an outfit is sourced).

local npcType = Game.createNpcType("Sugar Plum Fairy")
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
handler:setFarewellResponse({"Farewell. May your dreams be sweet."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Sweet greetings, dear visitor!"})

local name = greet:keyword("name")
name:respond("I'm the Sugar Plum Fairy. My true name, though ... Well, that's very private and only those closest to me do know it.")

local job = greet:keyword("job")
job:respond("I'm responsible for all the sweet things here in Candia. A kind of queen, you might call me.")

local time = greet:keyword("time")
time:respond("Time for dessert, I guess.")

local toffee = greet:keyword("toffee")
toffee:respond("He is one of my royal confectioners. His creations are incredibly delicious. You should definitely try his sesame and almond cake.")

local jelly = greet:keyword("jelly")
jelly:respond("Jelly is a sugar sprite. She lives in the sugar sprite village in the western part of the island. If you have any questions about Candia, it's best to ask her, she can tell you a lot.")

local candis = greet:keyword("candis")
candis:respond("He is the forecube in the Chocolate Mines. He enjoys my complete trust when it comes to the delivery of chocolate and cherry drops.")

local coco = greet:keyword("coco")
coco:respond("She has designed some of my most beautiful dresses, for example the cotton candy garb or the strawberry cake dress.")

local maelyrra = greet:keyword("maelyrra")
maelyrra:respond("She is the queen of Feyrist and has a fairy court there, just like I do here in Candia.")

local tooth_fairy = greet:keyword("tooth fairy")
function tooth_fairy:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "I mean, she can give them toothbrushes if that helps her sleep better.", 2000)
    return true, "Yes, my sister ... *sighs* All I ever hear is that sweets are bad for the teeth. That may be true, but children need to have a bit of fun, don't they? Adults like sweets too, by the way, even if they rarely dream about them. ..."
end

local mission = greet:keyword("mission")
mission:respond("Four of my rarest and most prized sweets were stolen: a matcha turtle, a nightsky cupcake, a rose milk cake and rainbow waffles. It was Kroazur, a wicked creature from the nightmare realms, who took them. Bring them back, will you?")
local mission_yes = mission:keyword("yes")
mission_yes:respond("How very sweet of you! I hope, the monster has not eaten them yet.")
local mission_no = mission:keyword("no")
mission_no:respond("Not very sweet of you! If you change your opinion and are willing to help me, come back.")

-- Initial Cherry ask, with context-gated yes/no children (repeat + found
-- turns are flat branches needing progress storage — OPEN, see header).
-- Two response lines: callback returns line 1, queues line 2 at 2000 ms.
local taffy_bunny = greet:keyword("taffy bunny")
function taffy_bunny:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Maybe you can keep an eye out for Cherry on your travels through Candia?", 2000)
    return true, "Yes, one of my cute taffy bunnies has run away. Her name is Cherry and I'm really worried. She loves underground tunnels and caves, but there are nightmares from Roshamuul lurking down there with an appetite for sweet smaller creatures. ..."
end
local taffy_bunny_yes = taffy_bunny:keyword("yes")
taffy_bunny_yes:respond("Thank you! I hope, you will find her.")
local taffy_bunny_no = taffy_bunny:keyword("no")
taffy_bunny_no:respond("Please reconsider this. She could really be in danger.")
local cherry = greet:keyword("cherry")
function cherry:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Maybe you can keep an eye out for Cherry on your travels through Candia?", 2000)
    return true, "Yes, one of my cute taffy bunnies has run away. Her name is Cherry and I'm really worried. She loves underground tunnels and caves, but there are nightmares from Roshamuul lurking down there with an appetite for sweet smaller creatures. ..."
end
local cherry_yes = cherry:keyword("yes")
cherry_yes:respond("Thank you! I hope, you will find her.")
local cherry_no = cherry:keyword("no")
cherry_no:respond("Please reconsider this. She could really be in danger.")

-- Idle/voice lines from the transcript (idle) block (wired, random + interval-gated):
handler:talk({
    {text = "Oh, Cherry, you little runaway."},
    {text = "The cotton candy garb or the peppermint gown? Which shall I wear for the Candy Carnival?"},
    {text = "My sister is so stubborn ..."},
})
