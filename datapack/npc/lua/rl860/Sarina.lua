-- Sarina - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Sarina.lua

local npcType = Game.createNpcType("Sarina")
npcType:outfit({lookType = 136, lookHead = 41, lookBody = 72, lookLegs = 95, lookFeet = 96, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Sarina")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Oh, please come in, |PLAYERNAME|. What can I do for you? If you need adventure equipment, ask me for a {trade}."})

greet:keyword({"equipment"}):respond("I sell equipment for your adventure! Just ask me for a {trade} to see my wares.")

-- Ambient voices
handler:talk({{text = "General equipment and all sorts of goods. Visit my store!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares. {Footballs} have to be purchased separately.")
trade:shop(1)

local shop = NpcShop("Sarina", 1)
shop:addItem(1948, 8, 0) -- parchment
shop:addItem(1949, 5, 0) -- roll
shop:addItem(1952, 12, 0) -- document
shop:addItem(1994, 5, 0) -- cherry
shop:addItem(2001, 20, 0) -- carrot
shop:addItem(2013, 3, 0) -- cup
shop:addItem(2035, 6, 0) -- plate
shop:addItem(2036, 20, 0) -- roll
shop:addItem(2041, 8, 0) -- candelaburm
shop:addItem(2047, 3, 0) -- candlestick
shop:addItem(2050, 2, 0) -- roll
shop:addItem(2120, 50, 0) -- cookie
shop:addItem(2550, 50, 0) -- roll
shop:addItem(2553, 50, 0) -- pick
shop:addItem(2554, 50, 0) -- roll
shop:addItem(2580, 150, 0) -- rod
shop:addItem(3976, 1, 0) -- roll

