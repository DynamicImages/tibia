-- Gnomcruiter — s2ward transcript port (Edron/Gnomcruiter.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Gnomcruiter")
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
handler:setFarewellResponse({"Take care."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Oh, hello. You might be one of the talented adventurers we are looking for!"})

local name = greet:keyword("name")
name:respond("I'm Gnomcruiter.")

local job = greet:keyword("job")
job:respond("I'm a recruiter of the gnomish expedition corps.")

local time = greet:keyword("time")
time:respond("It's 10:06 pm.")

local news = greet:keyword("news")
news:respond("I doubt anything exciting can happen above ground.")

local gnomprona = greet:keyword("gnomprona")
function gnomprona:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Given the fact that many of the local creatures seem to be the forefathers of creatures that we know, we might unearth a connection to known civilisations. ...", 2000)
    queue:addToQueue(player, "Not to mention the abundance of natural resources that we can gather in the area.", 3000)
    return true, "It's a very primal area, teeming with life and some of it might even not try to eat you. At some point of the very distant past there must have been a thriving civilisation. ..."
end

local recruiter = greet:keyword("recruiter")
recruiter:respond("I'm looking for talented people to assist our expedition corps.")

local talented = greet:keyword("talented")
talented:respond("Are you interested in joining the efforts of the gnomish expedition corps?")

-- Context-gated children of 'talented' (never flat keywords):
local no = talented:keyword("no")
no:respond("You are probably too big anyway.")

local yes = talented:keyword("yes")
function yes:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "It is a whole landmass illuminated by a strange mist that hangs over it. ...", 2000)
    queue:addToQueue(player, "It's populated by all kinds of primordeal creatures. ...", 3000)
    queue:addToQueue(player, "Some are probably the progenitors of creatures that we currently know, whereas other creatures have never been seen before. ...", 4000)
    queue:addToQueue(player, "In a joint venture with the adventurers guild we try to unearth the area's treasures and even discovered the remains of a mysterious civilisation that has become extinct long ago. ...", 5000)
    queue:addToQueue(player, "Our greatest accomplishment yet was the discovery of the so called exaltation forge. ...", 6000)
    queue:addToQueue(player, "Our gnomish scientists made the thing work and the adventurers' guild transported it to one of their bases. ...", 7000)
    queue:addToQueue(player, "And we can only guess what other discoveries await us. ...", 8000)
    queue:addToQueue(player, "As of now though, our operation has run into problems. That's where you come into play. ...", 9000)
    queue:addToQueue(player, "We are looking for experienced people that want to join our efforts.", 10000)
    return true, "So listen, our prospectors recently discovered a marvelous new place deep under the surface of the world ..."
end

local join = greet:keyword("join")
join:respond("Wait, now I recognize you. You already joined the expedition. Oh my, did you hit your head on a stalactite, lately? Oh, nevermind.")

