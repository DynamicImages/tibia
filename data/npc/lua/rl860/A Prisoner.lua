-- A Prisoner - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/A Prisoner.lua

local npcType = Game.createNpcType("A Prisoner")
npcType:outfit({lookType = 130, lookHead = 81, lookBody = 40, lookLegs = 55, lookFeet = 94, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("A Prisoner")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Next time we should talk about my surreal numbers."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Huh? What? I can see! Wow! A non-mino. Did they capture you as well?"})

