-- Pydar - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Pydar.lua

local npcType = Game.createNpcType("Pydar")
npcType:outfit({lookType = 160, lookHead = 95, lookBody = 94, lookLegs = 132, lookFeet = 118, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Pydar")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good Bye, noble |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be greeted, noble |PLAYERNAME|. I can provide you with {bless}."})

greet:keyword({"offer"}):respond("I can bless you with The {Spark} {of} {the} {Phoenix} or {fifth bless}")
greet:keyword({"help"}):respond("I can bless you with The {Spark} {of} {the} {Phoenix} or {fifth bless}")
greet:keyword({"bless"}):respond("I can bless you with The {Spark} {of} {the} {Phoenix} or {fifth bless}")

