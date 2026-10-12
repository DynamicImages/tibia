-- Rachel - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Asima.lua

local npcType = Game.createNpcType("Rachel")
npcType:outfit({lookType = 136, lookHead = 58, lookBody = 84, lookLegs = 86, lookFeet = 114, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Rachel")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye and come again."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Oh, please come in, |PLAYERNAME|. If you need magical equipment such as runes or wands, just ask me for a {trade}."})

greet:keyword({"job"}):respond("I'm sorcerer and trade with all kinds of magic items.")

-- Ambient voices
handler:talk({{text = "These impatient young brats!"}}, 120000)

