-- The Orc King - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/The Orc King.lua

local npcType = Game.createNpcType("The Orc King")
npcType:outfit({lookType = 238, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("The Orc King")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"LEAVE!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello |PLAYERNAME|."})

greet:keyword({"job"}):respond("HOW DARE YOU TO ASK MY JOB? I AM THE ORC KING. THAT IS MY JOB, RRRUMAN!")
greet:keyword({"name"}):respond("You dun need to know my name... I'm the orc king.")
greet:keyword({"orc fortress"}):respond("You are in our fortress. How dare you to kill my citizens?")
greet:keyword({"fortress"}):respond("You are in our fortress. How dare you to kill my citizens?")
greet:keyword({"orc"}):respond("I am theirrr king!")
greet:keyword({"offer"}):respond("OFFER? ARE YOU ASKING FOR AN OFFER? LEAVE, NOW!")
greet:keyword({"human"}):respond("HUMAN... YOU, HUMANS, MAKE THE WORLD WORSE!")
greet:keyword({"mission"}):respond("Do you really want a mission? Ok, the mission is: Leave the orc fortress immediatly!")
greet:keyword({"quest"}):respond("Do you really want a mission? Ok, the mission is: Leave the orc fortress immediatly!")

