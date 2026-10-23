-- Livielle - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Livielle.lua

local npcType = Game.createNpcType("Livielle")
npcType:outfit({lookType = 138, lookHead = 114, lookBody = 94, lookLegs = 132, lookFeet = 132, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Livielle")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Bon appetit, and come back soon for your daily dose of vitamins!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Ah, 'ello, |PLAYERNAME|! I can see you're longing for my delicious {fruits}, cheri."})

greet:keyword({"fruits"}):respond("What's your favorite flavour today? I offer all sorts of exotic fruits as well as juice squeezers to create tasty fruit juice. Just ask for a {trade}!")
greet:keyword({"job"}):respond("Alors, guess what my job might be, standing 'ere in the middle of all these juicy exotic {fruits}?")

-- Ambient voices
handler:talk({{text = "Ah, salut! Come 'ere and 'ave some of my delicious fruits!"}}, 120000)

