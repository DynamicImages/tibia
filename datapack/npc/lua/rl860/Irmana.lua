-- Irmana - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Irmana.lua

local npcType = Game.createNpcType("Irmana")
npcType:outfit({lookType = 140, lookHead = 78, lookBody = 90, lookLegs = 13, lookFeet = 15, lookAddons = 3})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Irmana")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to the house of {fashion}, |PLAYERNAME|!"})

greet:keyword({"fashion"}):respond("If you'd like to take a look at what I buy from you, ask me for a {trade}. I can also {fabricate} cloth.")
greet:keyword({"fabricate"}):respond("I can fabricate green cloth from green tunics, red cloth from red robes and blue cloth from mystic turbans.")

-- Ambient voices
handler:talk({{text = "Welcome to the house of fashion, Iron Sparrow!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("I'm currently interested in these materials.")
trade:shop(1)

local shop = NpcShop("Irmana", 1)
shop:addItem(5876, 0, 150) -- lizard leather
shop:addItem(5877, 0, 100) -- green dragon leather
shop:addItem(5878, 0, 80) -- minotaur leather
shop:addItem(5883, 0, 120) -- i
shop:addItem(5886, 0, 1000) -- spider silk yarn
shop:addItem(5909, 0, 100) -- white piece of cloth
shop:addItem(5910, 0, 200) -- green piece of cloth
shop:addItem(5911, 0, 300) -- red piece of cloth
shop:addItem(5912, 0, 200) -- blue piece of cloth
shop:addItem(5913, 0, 100) -- brown piece of cloth
shop:addItem(5914, 0, 150) -- yellow piece of cloth
shop:addItem(5948, 0, 200) -- red dragon leather
shop:addItem(9837, 0, 800) -- velvet tapestry
shop:addItem(9958, 0, 1000) -- royal tapestry
shop:addItem(10574, 0, 160) -- i
shop:addItem(10600, 0, 120) -- i
shop:addItem(10605, 0, 30) -- i
shop:addItem(10606, 0, 90) -- i
shop:addItem(10607, 0, 60) -- i
shop:addItem(10610, 0, 400) -- i
shop:addItem(11185, 0, 50) -- i
shop:addItem(11190, 0, 15) -- i
shop:addItem(11203, 0, 35) -- i
shop:addItem(11204, 0, 50) -- i
shop:addItem(11206, 0, 20) -- i
shop:addItem(11210, 0, 15) -- i
shop:addItem(11218, 0, 150) -- i
shop:addItem(11228, 0, 380) -- i
shop:addItem(11229, 0, 30) -- i
shop:addItem(11230, 0, 15) -- i
shop:addItem(11318, 0, 25) -- i

