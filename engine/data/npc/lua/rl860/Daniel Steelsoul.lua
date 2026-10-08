-- Daniel Steelsoul - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/default.lua

local npcType = Game.createNpcType("Daniel Steelsoul")
npcType:outfit({lookType = 73, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Daniel Steelsoul")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"PRAISE TO BANOR!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings and Banor be with you, |PLAYERNAME|!"})

greet:keyword({"job"}):respond("I am the governor of this isle, Edron, and grandmaster of the Knights of Banor's Blood.")
greet:keyword({"king"}):respond("LONG LIVE THE KING!")

