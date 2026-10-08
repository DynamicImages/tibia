-- Aruda - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Aruda.lua

local npcType = Game.createNpcType("Aruda")
npcType:outfit({lookType = 140, lookHead = 77, lookBody = 83, lookLegs = 79, lookFeet = 95, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Aruda")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Oh, sorry, I was distracted, what did you say?"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Oh, hello, handsome! It's a pleasure to meet you, |PLAYERNAME|."})

greet:keyword({"job"}):respond("I do some work now and then. Nothing unusual, though.")

