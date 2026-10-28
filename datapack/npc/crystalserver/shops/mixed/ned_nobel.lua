-- Ned Nobel — s2ward transcript port (Ab'Dendriel/Ned_Nobel.txt), MODERN NpcsHandler style.
-- Gap: NO serving crystalserver file and NO leak file
-- (research-inputs/tibia-leak-npc/npc has no matching .npc). The transcript
-- is the dialogue source; the outfit, greet/farewell/trade texts and shop
-- below are fill-in from the in-tree XML mirror (data/npc/Ned Nobel.xml)
-- and the in-tree legacy script (data/npc/scripts/Ned Nobel.lua), which
-- do NOT serve under npcSystem="crystal".
-- Dialogue (transcript): greet hi, farewell bye, name, job, father/alfred,
-- invention, secret, stop/tomorrow/next, else, sell group, trade. The
-- transcript's "trade" turn is dialogue text; the shop itself comes from
-- the XML mirror (see below), never from the transcript.
-- Shop (XML mirror, module_shop): buy and sell Fireworks Rocket 6576 @ 50.
-- Deliberate omissions, see npc-leak-program/specs/s2ward/ned_nobel.md:
--   The transcript's "secret (idle)" turn: "(idle)" is a transcriber
--   annotation (NPC returns to idle), NOT spoken text — stripped, the
--   response itself is wired. The legacy script's reset+ungreet on
--   "secret" is not replicated (modern handler focus semantics differ).
--   Walkaway text ("Bye, bye.") is not wired by the modern handler's
--   farewell path. No spawn is placed (era ruling).

local npcType = Game.createNpcType("Ned Nobel")
-- Outfit from the XML mirror: lookType 132, head 82, body 66, legs 96,
-- feet 98, addons 3. Health 100, walkinterval 2000 likewise.
npcType:outfit({lookType = 132, lookHead = 82, lookBody = 66, lookLegs = 96, lookFeet = 98, lookAddons = 3})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler(npcType)
handler:setGreetKeywords({"hi"})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"I wish you a prosperous new year |PLAYERNAME|!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hi fellow, do you need rockits for the upcoming turn of the year? Just let me know if you want to trade."})

local name = greet:keyword("name")
name:respond("My name is Ned. Ned Nobel. Maybe you knew my father, his name was Alfred!")

local father = greet:keyword({"father", "alfred"})
father:respond("He laid the foundation for my invention.")

local job = greet:keyword("job")
job:respond("I'm an inventor and a salesman. You know, without money no inventions.")

local invention = greet:keyword("invention")
invention:respond("I did plenty of testing and I can proudly say that they are much safer and better now. Nevertheless I can't tell you the formula. It's a secret.")

local secret = greet:keyword("secret")
secret:respond("No, I will not tell you and now stop bothering me I have to work.")

local stop = greet:keyword({"stop", "tomorrow", "next"})
stop:respond("Tomorrow, I'll return to my secret laboratory and be sure that I won't tell you where that is. I need that privacy to come up with new inventions.")

local elseKw = greet:keyword("else")
elseKw:respond("I invented many, many things. It would go too far to explain every single invention to you.")

local sell = greet:keyword({"equipment", "goods", "stuff", "offer", "sell", "ware"})
sell:respond("I can offer you rockits to celebrate the upcoming new year! Just ask me for a trade.")

local trade = greet:keyword("trade")
trade:respond("Here, take a look. But don't light them here in my pocket! I wish you a Happy New Year!")
trade:shop(1)

local shop = NpcShop("Ned Nobel", 1)
shop:addItem(6576, 50, 50) -- Fireworks Rocket
