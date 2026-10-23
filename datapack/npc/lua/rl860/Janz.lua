-- Janz - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Janz.lua

local npcType = Game.createNpcType("Janz")
npcType:outfit({lookType = 143, lookHead = 77, lookBody = 99, lookLegs = 118, lookFeet = 122, lookAddons = 1})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Janz")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Farewell, Warlord of the arena, |PLAYERNAME|, Hero of Svargrond!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"HAIL to the Warlord of the arena! |PLAYERNAME|, Hero of Svargrond!"})

greet:keyword({"furniture"}):respond("I have {beds}, {chairs}, {containers}, {decoration}, {flowers}, {instruments}, {pillows}, {pottery}, {statues}, {tapestries} and {tables}. Which of those would you like to see?")

-- Ambient voices
handler:talk({{text = "Moved into a new house? I got the perfect furniture for you."}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Have a look. Most furniture comes in handy kits. Just use them in your house to assemble the furniture. Do you want to see only a certain {type} of furniture?")
trade:shop(1)

local shop = NpcShop("Janz", 1)
shop:addItem(1679, 25, 0) -- green pillow
shop:addItem(1680, 25, 0) -- red pillow
shop:addItem(1681, 25, 0) -- / pillow
shop:addItem(1683, 20, 0) -- small turqoise pillow
shop:addItem(1684, 20, 0) -- white pillow
shop:addItem(1685, 30, 0) -- heart pillow
shop:addItem(1686, 25, 0) -- round blue pillow
shop:addItem(1687, 25, 0) -- round red pillow
shop:addItem(1688, 25, 0) -- round green pillow
shop:addItem(1689, 25, 0) -- round yellow pillow
shop:addItem(1690, 25, 0) -- blue round pillow
shop:addItem(1691, 25, 0) -- red round pillow
shop:addItem(1692, 25, 0) -- round purple pillow
shop:addItem(1693, 25, 0) -- round turquoise pillow
shop:addItem(1845, 40, 0) -- mirror
shop:addItem(1848, 40, 0) -- mirror
shop:addItem(1851, 40, 0) -- mirror
shop:addItem(1852, 50, 0) -- picture
shop:addItem(1853, 50, 0) -- picture
shop:addItem(1854, 50, 0) -- picture
shop:addItem(1857, 25, 0) -- purple tapestry
shop:addItem(1860, 25, 0) -- green tapestry
shop:addItem(1863, 25, 0) -- yellow tapestry
shop:addItem(1866, 25, 0) -- orange tapestry
shop:addItem(1869, 25, 0) -- red tapestry
shop:addItem(1872, 25, 0) -- blue tapestry
shop:addItem(1880, 25, 0) -- white tapestry
shop:addItem(2099, 40, 0) -- water pipe
shop:addItem(2100, 5, 0) -- god flowers
shop:addItem(2102, 6, 0) -- flower bowl
shop:addItem(2103, 5, 0) -- honey flower
shop:addItem(2104, 5, 0) -- potted flower
shop:addItem(3901, 15, 0) -- wooden chair kit
shop:addItem(3902, 55, 0) -- sofa chair kit
shop:addItem(3903, 40, 0) -- red cushioned chair kit
shop:addItem(3904, 40, 0) -- green cushioned chair kit
shop:addItem(3908, 25, 0) -- coal basin kit
shop:addItem(3909, 30, 0) -- big table kit
shop:addItem(3910, 25, 0) -- square table kit
shop:addItem(3911, 25, 0) -- round table kit
shop:addItem(3912, 20, 0) -- small table kit
shop:addItem(3916, 12, 0) -- barrel kit
shop:addItem(3917, 50, 0) -- harp kit
shop:addItem(3918, 50, 0) -- bird cage kit
shop:addItem(3921, 18, 0) -- drawer kit
shop:addItem(3925, 10, 0) -- chest kit
shop:addItem(3926, 200, 0) -- piano kit
shop:addItem(3927, 50, 0) -- globe kit
shop:addItem(3928, 25, 0) -- rocking chair kit
shop:addItem(3929, 8, 0) -- indoor plant kit
shop:addItem(3930, 10, 0) -- crate kit
shop:addItem(3932, 25, 0) -- dresser kit
shop:addItem(3934, 30, 0) -- locker kit
shop:addItem(3935, 7, 0) -- trough kit
shop:addItem(3937, 35, 0) -- table lamp kit
shop:addItem(3938, 70, 0) -- bookcase kit
shop:addItem(5086, 10, 0) -- box kit
shop:addItem(6115, 50, 0) -- large amphora kit
shop:addItem(7700, 50, 0) -- goldfish bowl kit
shop:addItem(7904, 80, 0) -- green bed kit
shop:addItem(7905, 80, 0) -- red bed kit
shop:addItem(7906, 80, 0) -- yellow bed kit
shop:addItem(7907, 80, 0) -- blue bed kit
shop:addItem(7936, 50, 0) -- trophy stand
shop:addItem(7962, 70, 0) -- telescope kit
shop:addItem(8692, 200, 0) -- furnace kit

