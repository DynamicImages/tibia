-- Minzy — s2ward transcript port (Venore/Minzy.txt), MODERN NpcsHandler style.
-- Gap: NO serving file (no XML, no scripts lua, no crystalserver lua) and NO
-- leak file (research-inputs/tibia-leak-npc/npc has no matching .npc). The
-- transcript is the ONLY source, so this file is the serving file.
-- Deliberate omissions, see npc-leak-program/specs/s2ward/<name>.md:
--   "hello"/"farewell" aliases are transcript-silent unless listed below (OPEN,
--   not wired). No shop/travel/storage/items from transcripts (transcript-
--   silent = OPEN, never invented). Multi-line responses: callback returns
--   line 1, queues lines 2..N on NpcTalkQueue at 2000/3000/... ms (respond
--   with a table would pick ONE line at random and shred the response).
--   Outfit/health/walk values: transcript-silent (see below); outfit OPEN.

local npcType = Game.createNpcType("Minzy")
-- Outfit: UNSOURCED from the transcript (no lookType in s2ward text
-- or metadata). Deliberately NOT invented here: outfit is OPEN and must
-- be filled from a pack/wiki source before live use. Engine default applies.
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler(npcType)
handler:setGreetKeywords({"hi"})
handler:setGreetResponse({"Welcome. Good you're showing up."})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Take care my friend."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome. Good you're showing up."})

local name = greet:keyword("name")
name:respond("I am known as Minzy.")

local showing_up = greet:keyword({"showing up", "job"})
showing_up:respond("I've never considered to follow a profession. But people tend to call me a swamp witch because I sometimes make brews with unusual ingredients in my cauldron. So I guess that is what I am.")

local witch = greet:keyword("witch")
function witch:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "In these days, several of us work for a common cause and put our differences aside for a greater goal. ...", 2000)
    queue:addToQueue(player, "I think there is a lot to learn from this and I hope it will somehow be an inspiration for others.", 3000)
    return true, "Not all witches are evil. Neither do all of us fit into such simple categories like good and evil at all. ..."
end

local cauldron = greet:keyword("cauldron")
cauldron:respond("The cauldron is ancient and sacred to us. It bears powerful enchantments and years of use in rituals have changed its very structure in the fabric of reality.")

local brew = greet:keyword("brew")
brew:respond("The brew is not ready by far. We are just beginning and there is much left to be done.")

local bane_bringer = greet:keyword("bane bringer")
function bane_bringer:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "But this is nothing compared to their wrath if we should fail the ritual. We would have to wait a whole year to try a new ritual and had to endure the malignant attacks of the bane bringers in the meantime.", 2000)
    return true, "We have to hold the ritual in these days when they are strongest. They might even manifest now and then harass us in our ritual with the help of rotten dead things . ..."
end

local attacks = greet:keyword("attacks")
function attacks:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Perhaps they'd let something of your possession vanish or make you look like a cheater or liar through some strange coincidence. The worst thing they do is eating away your luck and happiness though.", 2000)
    return true, "The bane bringers work in a very subtle way. You might lose connection to a dear friend, have considerable streaks of bad luck or make new enemies. ..."
end

local venore = greet:keyword("venore")
function venore:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "In the past, they even sent mercenaries to disrupt our ritual but our resistance proved too expensive for their tastes. Still, we failed to complete the ritual that year and many suffered.", 2000)
    return true, "One would guess the trade barons could easily spare the ingredients for the brew, but they won't lift a finger and call us superstitious fools. ..."
end

local magic = greet:keyword("magic")
magic:respond("I won't share my knowledge with strangers. Besides, there is little I know that would be of any practical use at all for you.")

local ferumbras = greet:keyword("ferumbras")
function ferumbras:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "We will not forget this. Although, some misguided souls sell themselves to him for some of the stolen and now lost knowledge in return.", 2000)
    return true, "He has stolen much of his knowledge from several sources. The community of witches suffered particularly from his greed. ..."
end

local excalibug = greet:keyword("excalibug")
excalibug:respond("Weapons, weapons. Is this all you people care about? The bane bringer threat is a far more imminent event. This should be our focus.")

local ingredients = greet:keyword("ingredients")
function ingredients:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "But with our numbers dwindling, we need more and more help of the Tibians to save the world. You might gain our favour by helping us in our mission.", 2000)
    return true, "We need the ingredients and we need many of them. We gather supplies the whole year and prepare most of the brew in advance. ..."
end

local favour = greet:keyword("favour")
function favour:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "We are willing to trade certain potions to you. Your current favour is 0.", 2000)
    queue:addToQueue(player, "There is also the option of choosing one of my trusty ravens instead, a black, grey or white one.", 3000)
    return true, "By sacrificing items for our cause or igniting the cauldron's fire you will gain some favour within our circle. ..."
end

local potions = greet:keyword("potions")
potions:respond("These are my offers.")

local black = greet:keyword({"black", "grey", "white"})
black:respond("Sorry, your favour is not high enough.")

local black_yes = black:keyword("yes")
black_yes:respond("Here you are.")

