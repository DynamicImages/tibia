-- Ahau's Dead Chamberlain — s2ward transcript port (Port_Hope/Iksupan/Ahau's_Dead_Chamberlain.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Ahau's Dead Chamberlain")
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
handler:setGreetResponse({"Hooow does your quest come alooong... are you well?"})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Evennntful traveeels."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hooow does your quest come alooong... are you well?"})

local greet_yes = greet:keyword("yes")
function greet_yes:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "He who betrayed us, dark, heinous and weak. He left us to die and when his time came, he became just another vessel for our invaders. ...", 2000)
    queue:addToQueue(player, "After his faaall, a lot of us will feel freeeeedom again, after all those years. Yet I can seeense other souls like me that still have duties in this realm. ...", 3000)
    queue:addToQueue(player, "If you can find them, they may help you and offer information. Their burial with false gods bound their souls. Many amphoras housing their ashes are scattered throughout the city. ...", 4000)
    queue:addToQueue(player, "But there are other rulers still at the helm of our lost city. Here, you have power about the sphere in this room and can control it now. Go, fiiind the leader of the invaders and freee the shreds of soul left of us in this realm.", 5000)
    return true, "Then I will glaaadly be of service one more time. I was the chamberlain of the mighty Ahau. He who once fought valiant, heroic, strong. ..."
end

local greet_no = greet:keyword("no")
greet_no:respond("Your will is free, and your soul will beee, too.")

local name = greet:keyword("name")
name:respond("My... name. After all those years, I have forgotten...")

local job = greet:keyword("job")
job:respond("Well, Ahau is dead but, so am I. As are aaall Iks. You know, no physical form, phasing through walls and such, so... I'm kind of between jobs at the moment.")

local ahau = greet:keyword("ahau")
ahau:respond("He who once fought valiant, heroic, strong. He who betrayed us, dark, heinous and weak. He left us to die and when his time came, he became just another vessel for our invaders.")

local king = greet:keyword("king")
king:respond("No more kings and queens, lords and tyrants. I am free. Yet still, I am bound to this world for now. There are... some things I need to do.")

local device = greet:keyword("device")
device:respond("The invaders built it. We know no such magic or heinous rituals.")

local atab = greet:keyword("atab")
atab:respond("The malicious proconsul of our doomed city.")

local mitmah = greet:keyword("mitmah")
mitmah:respond("Our invaders, they control the lifeless husks that now roam this halls and fight together with them.")

