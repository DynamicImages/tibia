-- Baxter - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Baxter.lua

local npcType = Game.createNpcType("Baxter")
npcType:outfit({lookType = 131, lookHead = 96, lookBody = 29, lookLegs = 29, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Baxter")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"LONG LIVE THE KING!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"LONG LIVE KING TIBIANUS!"})

greet:keyword({"job"}):respond("I'm a proud member of the king's army. It's my duty to guard the castle.")
greet:keyword({"king"}):respond("King Tibianus III is our wise and just leader!")

-- Ambient voices
handler:talk({{text = "The orcs are preparing for war!!!"}, {text = "People of Thais, bring honour to your king by fighting in the orc war!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("You need one bricklayer kit for each wall you want to repair or do you want to sell me fresh rats?")
trade:shop(1)

local shop = NpcShop("Baxter", 1)
shop:addItem(5964, 0, 1) -- dead rat
shop:addItem(8613, 100, 0) -- Bricklayers' Kit
shop:addItem(11109, 0, 150) -- orc tooth

