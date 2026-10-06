-- Quero - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Quero.lua

local npcType = Game.createNpcType("Quero")
npcType:outfit({lookType = 128, lookHead = 55, lookBody = 30, lookLegs = 23, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Quero")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello |PLAYERNAME|."})

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Quero", 1)
shop:addItem(2071, 120, 0) -- lyre
shop:addItem(2072, 195, 0) -- lute
shop:addItem(2073, 140, 0) -- drum
shop:addItem(2075, 150, 0) -- simple fanfare

