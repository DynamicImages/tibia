-- Vladruc - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Vladruc.lua

local npcType = Game.createNpcType("Vladruc")
npcType:outfit({lookType = 68, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Vladruc")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Go safely |PLAYERNAME|, and leave something of the happiness you bring!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"I am Vladruc Urghain and welcome you, |PLAYERNAME|, to my house."})

greet:keyword({"job"}):respond("I am a humble merchant of little importance to the beautiful Venore.")

