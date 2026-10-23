-- Duncan - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Duncan.lua

local npcType = Game.createNpcType("Duncan")
npcType:outfit({lookType = 151, lookHead = 38, lookBody = 4, lookLegs = 1, lookFeet = 39, lookAddons = 1})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Duncan")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hi |PLAYERNAME|, come closer. Have a look at my {wares} and such."})

greet:keyword({"wares"}):respond("Well erm, currently we are a little short on weapons and the like, but I still have pirate tapestries for sale.cough, Ask me for a {trade} if you're interested.")

local trade = greet:keyword({"trade"})
trade:respond("Here you go. Those would fit nicely into your house, showing that you're a fan and supporter and all that.")
trade:shop(1)

local shop = NpcShop("Duncan", 1)
shop:addItem(5616, 40, 0) -- pirate tapestry

