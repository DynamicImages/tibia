-- Lyonel - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Lyonel.lua

local npcType = Game.createNpcType("Lyonel")
npcType:outfit({lookType = 151, lookHead = 38, lookBody = 58, lookLegs = 22, lookFeet = 95, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Lyonel")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye and come again."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome, my friend. Make yourself comfortable and have some {food} and {rum}."})

greet:keyword({"food"}):respond("I can offer you bread, cheese, ham, or meat. If you'd like to see my offers, ask me for a {trade}.")
greet:keyword({"rum"}):respond("There is nothing like rum.")

-- Ambient voices
handler:talk({{text = "Relax in my tavern after an exhausting hunt!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just take a look what you'd like to order.")
trade:shop(1)

local shop = NpcShop("Lyonel", 1)
shop:addItem(2666, 5, 0) -- meat
shop:addItem(2671, 8, 0) -- ham
shop:addItem(2689, 4, 0) -- bread
shop:addItem(2696, 6, 0) -- cheese
shop:addItem(5553, 150, 0) -- rum flask of rum

