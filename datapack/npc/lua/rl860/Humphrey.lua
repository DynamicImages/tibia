-- Humphrey - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Humphrey.lua

local npcType = Game.createNpcType("Humphrey")
npcType:outfit({lookType = 133, lookHead = 0, lookBody = 96, lookLegs = 101, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Humphrey")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good Bye, noble |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome, noble |PLAYERNAME|. I can provide you with {bless}."})

greet:keyword({"offer"}):respond("I can bless you with The {Embrace} {of} {Tibia} or {second bless}")
greet:keyword({"help"}):respond("I can bless you with The {Embrace} {of} {Tibia} or {second bless}")
greet:keyword({"bless"}):respond("I can bless you with The {Embrace} {of} {Tibia} or {second bless}")

