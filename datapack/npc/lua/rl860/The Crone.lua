-- The Crone - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/The Crone.lua

local npcType = Game.createNpcType("The Crone")
npcType:outfit({lookType = 78, lookHead = 20, lookBody = 30, lookLegs = 40, lookFeet = 50, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("The Crone")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be greeted, |PLAYERNAME|... mortal."})

greet:keyword({"job"}):respond("Once I was Vashresamun's favourite handmaid. But I have fallen from grace and now I'm exiled from her tomb.")
greet:keyword({"name"}):respond("I don't remember my name, neither my days as a mortal.")

-- Ambient voices
handler:talk({{text = "Let me mourn in peace."}}, 120000)

