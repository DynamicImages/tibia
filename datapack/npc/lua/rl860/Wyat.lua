-- Wyat - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Wyat.lua

local npcType = Game.createNpcType("Wyat")
npcType:outfit({lookType = 129, lookHead = 98, lookBody = 96, lookLegs = 95, lookFeet = 116, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Wyat")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"LONG LIVE THE KING!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Salutations, |PLAYERNAME|!"})

greet:keyword({"job"}):respond("I am the sheriff of the Thaian territory.")
greet:keyword({"quest"}):respond("Look up our 'Tibia's most wanted' lists.")
greet:keyword({"king"}):respond("HAIL TO KING TIBIANUS!")
greet:keyword({"god"}):respond("I am follower of Banor.")

