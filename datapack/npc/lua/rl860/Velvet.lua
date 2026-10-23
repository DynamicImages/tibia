-- Velvet - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Velvet.lua

local npcType = Game.createNpcType("Velvet")
npcType:outfit({lookType = 136, lookHead = 59, lookBody = 96, lookLegs = 115, lookFeet = 95, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Velvet")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to our pillow and tapestry shop, |PLAYERNAME|!"})

-- Ambient voices
handler:talk({{text = "Silky smooth pillows and tapestries! No home is perfect without them!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Have a look.")
trade:shop(1)

local shop = NpcShop("Velvet", 1)
shop:addItem(1678, 20, 0) -- small purple pillow
shop:addItem(1679, 20, 0) -- small green pillow
shop:addItem(1680, 20, 0) -- small red pillow
shop:addItem(1681, 20, 0) -- small blue pillow
shop:addItem(1682, 20, 0) -- small orange pillow
shop:addItem(1683, 20, 0) -- Small Turquoise Pillow
shop:addItem(1684, 20, 0) -- small white pillow
shop:addItem(1685, 30, 0) -- heart pillow
shop:addItem(1686, 25, 0) -- blue pillow
shop:addItem(1687, 25, 0) -- red pillow
shop:addItem(1688, 25, 0) -- green pillow
shop:addItem(1689, 25, 0) -- yellow pillow
shop:addItem(1690, 25, 0) -- round blue pillow
shop:addItem(1691, 25, 0) -- round red pillow
shop:addItem(1692, 25, 0) -- round purple pillow
shop:addItem(1693, 25, 0) -- Round Turquoise Pillow
shop:addItem(1857, 25, 0) -- purple tapestry
shop:addItem(1860, 25, 0) -- green tapestry
shop:addItem(1863, 25, 0) -- yellow tapestry
shop:addItem(1866, 25, 0) -- orange tapestry
shop:addItem(1869, 25, 0) -- red tapestry
shop:addItem(1872, 25, 0) -- blue tapestry
shop:addItem(1880, 25, 0) -- white tapestry

