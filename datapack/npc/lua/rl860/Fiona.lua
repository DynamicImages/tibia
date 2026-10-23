-- Fiona - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Fiona.lua

local npcType = Game.createNpcType("Fiona")
npcType:outfit({lookType = 137, lookHead = 115, lookBody = 63, lookLegs = 95, lookFeet = 38, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Fiona")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye and please come back soon."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Good day, |PLAYERNAME|. I hope you bring a lot of {magical} {ingredients} with you."})

greet:keyword({"magical ingredients"}):respond("Oof, there are too many to list. Magical ingredients can sometimes be found when you defeat a monster, for example bat wings. I buy many of these things if you don't want to use them for quests, just ask me for a {trade}.")

-- Ambient voices
handler:talk({{text = "The Edron academy is always in need of magical ingredients!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Sure, take a look. Apart from those, I also buy some of the possessions from famous demonlords and bosses. Ask me about it if you found anything interesting.")
trade:shop(1)

local shop = NpcShop("Fiona", 1)
shop:addItem(5879, 0, 100) -- spider silk
shop:addItem(5881, 0, 120) -- lizard scale
shop:addItem(5882, 0, 200) -- red dragon scale
shop:addItem(5883, 0, 120) -- ape fur
shop:addItem(5885, 0, 10000) -- warriors sweat
shop:addItem(5890, 0, 30) -- chicken feather
shop:addItem(5891, 0, 20000) -- enchanted chicken wing
shop:addItem(5893, 0, 250) -- perfect behemoth fang
shop:addItem(5894, 0, 50) -- bat wing
shop:addItem(5895, 0, 150) -- fish fin
shop:addItem(5898, 0, 80) -- beholder eye
shop:addItem(5899, 0, 90) -- turtle shell
shop:addItem(5902, 0, 40) -- honeycomb
shop:addItem(5904, 0, 8000) -- magic sulphur
shop:addItem(5905, 0, 100) -- vampire dust
shop:addItem(5906, 0, 300) -- demon dust
shop:addItem(5920, 0, 100) -- green dragon scale
shop:addItem(5921, 0, 50) -- heaven blossom
shop:addItem(5922, 0, 90) -- holy orchid
shop:addItem(5925, 0, 70) -- hardened bone
shop:addItem(5930, 0, 2000) -- behemoth claw
shop:addItem(5954, 0, 1000) -- demon horn
shop:addItem(9966, 0, 20) -- glob of mercury
shop:addItem(9967, 0, 25) -- slime
shop:addItem(9968, 0, 30) -- glob of tar
shop:addItem(10552, 0, 375) -- i
shop:addItem(10558, 0, 95) -- i
shop:addItem(10560, 0, 265) -- i
shop:addItem(10563, 0, 80) -- i
shop:addItem(10565, 0, 90) -- i
shop:addItem(10576, 0, 700) -- i
shop:addItem(10577, 0, 280) -- i
shop:addItem(10581, 0, 400) -- i
shop:addItem(10582, 0, 520) -- i
shop:addItem(11186, 0, 35) -- i
shop:addItem(11187, 0, 150) -- i
shop:addItem(11188, 0, 210) -- i
shop:addItem(11189, 0, 120) -- i
shop:addItem(11191, 0, 380) -- i
shop:addItem(11215, 0, 475) -- i
shop:addItem(11223, 0, 450) -- i
shop:addItem(11308, 0, 250) -- i
shop:addItem(11355, 0, 175) -- i

