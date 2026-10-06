-- Chondur - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Chondur.lua

local npcType = Game.createNpcType("Chondur")
npcType:outfit({lookType = 154, lookHead = 0, lookBody = 94, lookLegs = 120, lookFeet = 116, lookAddons = 3})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Chondur")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be greeted, child. What do you want in an old shaman's hut?"})

greet:keyword({"rituals"}):respond("Hm. I don't think you need another one of my counterspells to cross the barrier on Goroma.")

local trade = greet:keyword({"trade"})
trade:respond("Well, I currently buy mysterious and enigmatic voodoo skulls and a few other things I might need for my rituals.")
trade:shop(1)

local shop = NpcShop("Chondur", 1)
shop:addItem(2798, 0, 500) -- blood herb
shop:addItem(5669, 0, 4000) -- Mysterious Voodoo Skull
shop:addItem(5670, 0, 4000) -- Enigmatic Voodoo Skull
shop:addItem(9447, 0, 10000) -- blood goblet
shop:addItem(9969, 0, 4000) -- black skull

