-- Gilmak Copperbeard — s2ward transcript port (Port_Hope/Gilmak_Copperbeard.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Gilmak Copperbeard")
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
handler:setFarewellResponse({"Farewell. Take care of yourself!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Ha! You're still free, lucky you."})

local name = greet:keyword("name")
name:respond("My name is Gilmak Copperbeard.")

local job = greet:keyword("job")
job:respond("I'm a dwarf as you may easily see. We have a camp nearby, where my luckier brethren still dwell.")

local time = greet:keyword("time")
time:respond("Do I look like I have a clock in this cell?")

local free = greet:keyword("free")
free:respond("Yes, unlike me. I'm a prisoner in this palace. I was careless enough to leave our camp in the north alone. So I was easy prey for the damned asuri.")

local palace = greet:keyword("palace")
palace:respond("At the first glance it is a place of great beauty, filled with riches and luxury, as you certainly have noticed yet. But in truth it is a threshold to hell, full of demons.")

local demons = greet:keyword("demons")
demons:respond("Yes, the so called asuri. They are demonic creatures who usually hide their faces and appear in the form of a beautiful woman.")

local faces = greet:keyword("faces")
function faces:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Behind its marvellous veneer, it is full of prison cells, torture chambers and even rooms where sacrificial altars await the asuri's emaciated victims. Take care of yourself!", 2000)
    return true, "In truth they are ugly and ill-favoured. And this palace is as foul as the asuri are. ..."
end

local mission = greet:keyword("mission")
mission:respond("I fear there is nothing you can do for this old dwarf. These damned demonesses already took too much of my vital energy.")

local quest = greet:keyword("quest")
quest:respond("I fear there is nothing you can do for this old dwarf. These damned demonesses already took too much of my vital energy.")

local task = greet:keyword("task")
task:respond("I fear there is nothing you can do for this old dwarf. These damned demonesses already took too much of my vital energy.")

local rumours = greet:keyword("rumours")
rumours:respond("The only news I know: I'm a prisoner here!")

local rumors = greet:keyword("rumors")
rumors:respond("The only news I know: I'm a prisoner here!")

local news = greet:keyword("news")
news:respond("The only news I know: I'm a prisoner here!")

local prisoner = greet:keyword("prisoner")
prisoner:respond("Yes, I'm a prisoner in this palace. Stupid old me, leaving camp all alone like that. Easy prey for the damned asuri.")

