-- Julius - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Julius.lua

local npcType = Game.createNpcType("Julius")
npcType:outfit({lookType = 289, lookHead = 114, lookBody = 113, lookLegs = 94, lookFeet = 3, lookAddons = 3})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Julius")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Take care, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Ohh Welcome |PLAYERNAME|!"})

local trade = greet:keyword({"trade"})
trade:respond("Got some Vampire's teeth for me?")
trade:shop(1)

local shop = NpcShop("Julius", 1)
shop:addItem(10601, 0, 275) -- i

