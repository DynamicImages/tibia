-- Bonifacius - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Bonifacius.lua

local npcType = Game.createNpcType("Bonifacius")
npcType:outfit({lookType = 128, lookHead = 59, lookBody = 82, lookLegs = 58, lookFeet = 95, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Bonifacius")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"May the gods bless your travels, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Thousand greetings, |PLAYERNAME|. How may I help you? I have delicious {food} to offer."})

-- Ambient voices
handler:talk({{text = "Come have a drink in the Hard Rock Racing Track."}, {text = "Tasty food! Right here!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares.")
trade:shop(1)

local shop = NpcShop("Bonifacius", 1)
shop:addItem(2666, 5, 0) -- meat
shop:addItem(2668, 4, 0) -- salmon
shop:addItem(2675, 5, 0) -- orange
shop:addItem(2676, 2, 0) -- banana
shop:addItem(2681, 3, 0) -- grapes
shop:addItem(2682, 8, 0) -- melon
shop:addItem(2683, 10, 0) -- pumpkin
shop:addItem(2690, 2, 0) -- roll
shop:addItem(2695, 2, 0) -- egg
shop:addItem(2696, 5, 0) -- cheese

