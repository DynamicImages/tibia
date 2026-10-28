-- Owin — s2ward transcript port (Edron/Grimvale/Owin.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Owin")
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
handler:setFarewellResponse({"Farewell."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings!"})

local name = greet:keyword("name")
name:respond("My name is Owin.")

local owin = greet:keyword("owin")
owin:respond("Yes, that's my name.")

local job = greet:keyword("job")
job:respond("I'm actually a hunter. Or used to be, at any rate. But lately I made some efforts to find out more about the so called Curse of the Full Moon. So I'm also a kind of researcher by now.")

local time = greet:keyword("time")
time:respond("It's exactly 3:48 pm.")

local news = greet:keyword("news")
news:respond("The savage beasts that frequently threaten Grimvale grow bolder again. With the full moon they may overrun this village.")

local mission = greet:keyword("mission")
mission:respond("You should see Maeryn, she may have some errand for you.")

local task = greet:keyword("task")
task:respond("You should see Maeryn, she may have some errand for you.")

local quest = greet:keyword("quest")
quest:respond("You should see Maeryn, she may have some errand for you.")

local maeryn = greet:keyword("maeryn")
maeryn:respond("She's a close friend and something of a protector for this village. Stunning woman. Fearless and unsurpassed with the bow.")

local gladys = greet:keyword("gladys")
gladys:respond("Our village druid still lives here, and has done since she was a little girl. Any were-creature body parts you find, she will trade you for some coin.")

local cornell = greet:keyword("cornell")
cornell:respond("The ferryman? Used to be a fisherman. Makes a living by sailing between Grimvale and Edron these days.")

local grimvale = greet:keyword("grimvale")
grimvale:respond("This island you are standing on. It used to be such a peaceful and placid place. But now it has become dangerous to live here.")

local dangerous = greet:keyword("dangerous")
dangerous:respond("So you don't know it yet. This village and the whole island are affected by were-sickness. We also call it the Curse of the Full Moon.")

local beasts = greet:keyword("beasts")
beasts:respond("So you don't know it yet. This village and the whole island are affected by were-sickness. We also call it the Curse of the Full Moon.")

local curse = greet:keyword("curse")
curse:respond("Humans transform into wild beasts: wolves, boars, bears and others. If you want to know more, feel free to read the parchment here on my cot. I wrote down all my insights.")

local moon = greet:keyword("moon")
moon:respond("At full moon humans transform into wild beasts: wolves, boars, bears and others. Some call it the Curse of the Full Moon, others think it is a kind of sickness.")

local werewolf = greet:keyword("werewolf")
werewolf:respond("Yes, friend, werewolves indeed dwell here on Grimvale. The were-sickness transforms peaceful villagers into savage beasts. Though we don't know exactly how this curse has come upon us, there's no denying it is here.")

local village = greet:keyword("village")
village:respond("The few, mostly abandoned cottages you see here. The village is called Grimvale, as is the island.")

local temple = greet:keyword("temple")
temple:respond("There are old legends about a subterranean temple that was once built in this area. I don't know the details, but Maeryn could tell you more, I guess.")

local trap = greet:keyword("trap")
trap:respond("It can be assumed that powerful were-creatures should be fought with the help of silvered traps. A common leghold trap can be primed with liquid silver and thus be very effective against were-creatures. I believe Gladys could sell you a trap.")

local liquid_silver = greet:keyword("liquid silver")
liquid_silver:respond("Liquid silver is not easy to be found. But at full moon there are some spots in the tunnels under Grimvale where you could find this rare substance.")

local moonlight_crystals = greet:keyword("moonlight crystals")
moonlight_crystals:respond("I'm sorry, I fear I know nothing about the moonlight crystals. But I heard Maeryn talking about them once. Perhaps she can give you a hint.")
