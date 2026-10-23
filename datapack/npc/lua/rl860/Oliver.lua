-- Oliver - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Oliver.lua

local npcType = Game.createNpcType("Oliver")
npcType:outfit({lookType = 131, lookHead = 58, lookBody = 43, lookLegs = 38, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Oliver")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good Bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello. Unless you have official business or want to {pass} the gate, please move on."})

greet:keyword({"pass"}):respond("I can take you to {Factory Quarter} or {Sunken Quarter}, where you do want to go |PLAYERNAME|?")

