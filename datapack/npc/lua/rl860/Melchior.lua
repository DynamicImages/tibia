-- Melchior - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Melchior.lua

local npcType = Game.createNpcType("Melchior")
npcType:outfit({lookType = 130, lookHead = 0, lookBody = 25, lookLegs = 59, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Melchior")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Farewell, stranger. May Uman the Wise guide your steps in this treacherous land."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, |PLAYERNAME|. I do not see your face, but I can read a thousand things in your voice!"})

