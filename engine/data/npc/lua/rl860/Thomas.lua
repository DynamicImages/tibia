-- Thomas - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Thomas.lua

local npcType = Game.createNpcType("Thomas")
npcType:outfit({lookType = 128, lookHead = 116, lookBody = 11, lookLegs = 101, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Thomas")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Feel welcome, |PLAYERNAME|. If you are interested in paperware such as books or scrolls, ask me for a {trade}."})

-- Ambient voices
handler:talk({{text = "The Horn of Plenty is always open for tired adventurers."}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares.")
trade:shop(1)

local shop = NpcShop("Thomas", 1)
shop:addItem(1948, 8, 0) -- parchment
shop:addItem(1949, 5, 0) -- scroll
shop:addItem(1950, 15, 0) -- book
shop:addItem(1952, 12, 0) -- document
shop:addItem(1955, 15, 0) -- book
shop:addItem(1958, 15, 0) -- book
shop:addItem(2175, 150, 0) -- spellbook
shop:addItem(2600, 8, 0) -- inkwell
shop:addItem(6538, 30, 0) -- valentines card

