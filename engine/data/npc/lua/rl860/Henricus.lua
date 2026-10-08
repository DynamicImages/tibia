-- Henricus - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: Henricus.lua

local npcType = Game.createNpcType("Henricus")
npcType:outfit({lookType = 132, lookHead = 0, lookBody = 78, lookLegs = 50, lookFeet = 39, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Henricus")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"God follow you!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, fellow believer |PLAYERNAME|!"})

greet:keyword({"job"}):respond("I'm an Inquisition Member")

