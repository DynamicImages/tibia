-- Mehkesh - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Mehkesh.lua

local npcType = Game.createNpcType("Mehkesh")
npcType:outfit({lookType = 130, lookHead = 19, lookBody = 92, lookLegs = 113, lookFeet = 40, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(0)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Mehkesh")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"May enlightenment be your path, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be mourned, |PLAYERNAME|, pilgrim in flesh. If you are looking for potions, seek no further."})

greet:keyword({"job"}):respond("I am a trader. I sell potions brewed by the foremost alchemists of the land.")
greet:keyword({"name"}):respond("I am the mourned Mehkesh.")

-- Ambient voices
handler:talk({{text = "Potions brewed by the leading alchemists of the land!"}}, 120000)

