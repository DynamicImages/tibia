-- Emilio — s2ward transcript port (Edron/Emilio.txt), MODERN NpcsHandler style.
-- Gap: NO serving file (no XML, no scripts lua, no crystalserver lua) and NO
-- leak file (research-inputs/tibia-leak-npc/npc has no matching .npc). The
-- transcript is the ONLY source, so this file is the serving file.
-- Deliberate omissions, see npc-leak-program/specs/s2ward/<name>.md:
--   Greet/farewell aliases are transcript-silent unless listed below (OPEN,
--   not wired). No shop/travel/storage/items from transcripts (transcript-
--   silent = OPEN, never invented). Multi-line responses: callback returns
--   line 1, queues lines 2..N on NpcTalkQueue at 2000/3000/... ms (respond
--   with a table would pick ONE line at random and shred the response).
--   Outfit/health/walk values: transcript-silent (see below); outfit OPEN.

local npcType = Game.createNpcType("Emilio")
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
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Take care and come back soon!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello, brave fighter! What can I do for you? Do you want information, to trade drome points, talk about the old days or take a look at our famous Phants and attires?"})

local name = greet:keyword("name")
name:respond("Name's Emilio!")

local information = greet:keyword("information")
function information:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "If you want to know how all this works I have to ask you to refer to the sign over there. I just don't have the time to answer these questions.", 2000)
    return true, "We keep a register of every fighter that comes through. If you want to know your personal drome level, starting level or drome points you came to the right place! ..."
end

local level = greet:keyword("level")
level:respond("Your current drome level is ***.")

local starting_level = greet:keyword("starting level")
starting_level:respond("Your starting level for the current rotation will be ***. Do you want me to lower your starting level by five?")

-- Context-gated children of 'starting level' (never flat keywords):
local yes = starting_level:keyword("yes")
yes:respond("There you go! I lowered your starting level to ***. Do you want to lower it again by five?")

local drome_points = greet:keyword("drome points")
drome_points:respond("You accumulated *** drome points.")

local trade = greet:keyword("trade")
trade:respond("What do you want to exchange your points for? It's your choice!")

local phants = greet:keyword("phants")
phants:respond("They are our pride and joy. Take care of your Phant and it will make for a most trustworthy companion!")

local attires = greet:keyword("attires")
attires:respond("You're interested in the Lion of War attire? That would be a well-invested 12500 drome points. Sound good to you?")

-- Context-gated children of 'attires' (never flat keywords):
local yes_2 = attires:keyword("yes")
yes_2:respond("For 12500 drome points the Lion of War attire could be yours! As of now you amounted *** points.")

local talk = greet:keyword("talk")
talk:respond("Well, I guess you'd like to know what I'm still doing here.")

local job = greet:keyword("job")
function job:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "So I kept it. Actually my whole family earned their living this way, you can still meet my brothers and sisters by visiting the other arenas. ...", 2000)
    queue:addToQueue(player, "Maybe you'll even get to know my whole family someday!", 3000)
    return true, "I specialised in trading potions in exchange for arena badges. I always liked that job, watching the fights from time to time, helping younger heroes with their first fights. ..."
end

local doing = greet:keyword("doing")
function doing:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "So I kept it. Actually my whole family earned their living this way, you can still meet my brothers and sisters by visiting the other arenas. ...", 2000)
    queue:addToQueue(player, "Maybe you'll even get to know my whole family someday!", 3000)
    return true, "I specialised in trading potions in exchange for arena badges. I always liked that job, watching the fights from time to time, helping younger heroes with their first fights. ..."
end

local arena_badges = greet:keyword("arena badges")
function arena_badges:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "The exact amount depended on the selected difficulty level. ...", 2000)
    queue:addToQueue(player, "I can check the total amount and offer you potions in exchange for them. Do you want me to hand out your arena badges now?", 3000)
    return true, "In the old arena, if you finished all 10 waves of an arena battle, you'd obtain a fixed amount of arena badges. ..."
end

-- Context-gated children of 'arena badges' (never flat keywords):
local yes_3 = arena_badges:keyword("yes")
yes_3:respond("It looks like you did not earn any arena badges.")

local no = arena_badges:keyword("no")
no:respond("Alright, take your time and ask me again once you made up your mind.")

local surprise_cube = greet:keyword("surprise cube")
surprise_cube:respond("As a special service for our most valued customers, we used to hand out a surprise cube. By using it, you'd have a chance of getting nice little goodies.")

local exchange = greet:keyword("exchange")
function exchange:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "You can keep the arena badges or exchange them for each kind of health, mana and spirit potions. I'll charge 1 arena badge for the amount of 100 mana or health potions. ...", 2000)
    queue:addToQueue(player, "Emilio: 100 strong potions of either mana or health will be charged with 2, 100 great health potions with 4 and 100 great mana potions with 3, 100 ultimate potions of either type with 7 and 100 supreme potions with 10 arena badges. ....", 3000)
    queue:addToQueue(player, "You can also select 100 great spirit potions for 4 and 100 ultimate spirit potions for 8 arena badges. ...", 4000)
    queue:addToQueue(player, "Would you like to exchange for health, mana or spirit potions now?", 5000)
    return true, "It's quite easy. I give you arena badges for each arena battle you completed in the past. Surviving 10 waves against monsters in the arena granted you a fixed amount of badges depending on the difficulty level. ..."
end

local health = greet:keyword("health")
health:respond("Which size are you interested in: regular, strong, great, ultimate or supreme health potions?")

-- Context-gated children of 'health' (never flat keywords):
local regular = health:keyword("regular")
function regular:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Do you want to exchange two arena badges for 100 strong health potions? Yes or no?", 2000)
    queue:addToQueue(player, "Do you want to exchange four arena badges for 100 great health potions? Yes or no?", 3000)
    queue:addToQueue(player, "Do you want to exchange seven arena badges for 100 ultimate health potions? Yes or no?", 4000)
    queue:addToQueue(player, "Do you want to exchange ten arena badges for 100 supreme health potions? Yes or no?", 5000)
    return true, "Do you want to exchange one arena badge for 100 health potions? Yes or no?"
end

local strong = health:keyword("strong")
function strong:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Do you want to exchange two arena badges for 100 strong health potions? Yes or no?", 2000)
    queue:addToQueue(player, "Do you want to exchange four arena badges for 100 great health potions? Yes or no?", 3000)
    queue:addToQueue(player, "Do you want to exchange seven arena badges for 100 ultimate health potions? Yes or no?", 4000)
    queue:addToQueue(player, "Do you want to exchange ten arena badges for 100 supreme health potions? Yes or no?", 5000)
    return true, "Do you want to exchange one arena badge for 100 health potions? Yes or no?"
end

local great = health:keyword("great")
function great:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Do you want to exchange two arena badges for 100 strong health potions? Yes or no?", 2000)
    queue:addToQueue(player, "Do you want to exchange four arena badges for 100 great health potions? Yes or no?", 3000)
    queue:addToQueue(player, "Do you want to exchange seven arena badges for 100 ultimate health potions? Yes or no?", 4000)
    queue:addToQueue(player, "Do you want to exchange ten arena badges for 100 supreme health potions? Yes or no?", 5000)
    return true, "Do you want to exchange one arena badge for 100 health potions? Yes or no?"
end

local ultimate = health:keyword("ultimate")
function ultimate:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Do you want to exchange two arena badges for 100 strong health potions? Yes or no?", 2000)
    queue:addToQueue(player, "Do you want to exchange four arena badges for 100 great health potions? Yes or no?", 3000)
    queue:addToQueue(player, "Do you want to exchange seven arena badges for 100 ultimate health potions? Yes or no?", 4000)
    queue:addToQueue(player, "Do you want to exchange ten arena badges for 100 supreme health potions? Yes or no?", 5000)
    return true, "Do you want to exchange one arena badge for 100 health potions? Yes or no?"
end

local supreme = health:keyword("supreme")
function supreme:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Do you want to exchange two arena badges for 100 strong health potions? Yes or no?", 2000)
    queue:addToQueue(player, "Do you want to exchange four arena badges for 100 great health potions? Yes or no?", 3000)
    queue:addToQueue(player, "Do you want to exchange seven arena badges for 100 ultimate health potions? Yes or no?", 4000)
    queue:addToQueue(player, "Do you want to exchange ten arena badges for 100 supreme health potions? Yes or no?", 5000)
    return true, "Do you want to exchange one arena badge for 100 health potions? Yes or no?"
end

local mana = greet:keyword("mana")
mana:respond("Which size are you interested in: regular, strong, great or ultimate mana potions?")

-- Context-gated children of 'mana' (never flat keywords):
local regular_2 = mana:keyword("regular")
function regular_2:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Do you want to exchange two arena badges for 100 strong mana potions? Yes or no?", 2000)
    queue:addToQueue(player, "Do you want to exchange three arena badges for 100 great mana potions? Yes or no?", 3000)
    queue:addToQueue(player, "Do you want to exchange seven arena badges for 100 ultimate mana potions? Yes or no?", 4000)
    return true, "Do you want to exchange one arena badge for 100 mana potions? Yes or no?"
end

local strong_2 = mana:keyword("strong")
function strong_2:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Do you want to exchange two arena badges for 100 strong mana potions? Yes or no?", 2000)
    queue:addToQueue(player, "Do you want to exchange three arena badges for 100 great mana potions? Yes or no?", 3000)
    queue:addToQueue(player, "Do you want to exchange seven arena badges for 100 ultimate mana potions? Yes or no?", 4000)
    return true, "Do you want to exchange one arena badge for 100 mana potions? Yes or no?"
end

local great_2 = mana:keyword("great")
function great_2:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Do you want to exchange two arena badges for 100 strong mana potions? Yes or no?", 2000)
    queue:addToQueue(player, "Do you want to exchange three arena badges for 100 great mana potions? Yes or no?", 3000)
    queue:addToQueue(player, "Do you want to exchange seven arena badges for 100 ultimate mana potions? Yes or no?", 4000)
    return true, "Do you want to exchange one arena badge for 100 mana potions? Yes or no?"
end

local ultimate_2 = mana:keyword("ultimate")
function ultimate_2:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Do you want to exchange two arena badges for 100 strong mana potions? Yes or no?", 2000)
    queue:addToQueue(player, "Do you want to exchange three arena badges for 100 great mana potions? Yes or no?", 3000)
    queue:addToQueue(player, "Do you want to exchange seven arena badges for 100 ultimate mana potions? Yes or no?", 4000)
    return true, "Do you want to exchange one arena badge for 100 mana potions? Yes or no?"
end

local spirit = greet:keyword("spirit")
spirit:respond("Which size are you interested in: great or ultimate spirit potions?")

-- Context-gated children of 'spirit' (never flat keywords):
local great_3 = spirit:keyword("great")
function great_3:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Do you want to exchange eight arena badges for 100 ultimate spirit potions? Yes or no?", 2000)
    return true, "Do you want to exchange four arena badges for 100 great spirit potions? Yes or no?"
end

local no_2 = great_3:keyword("no")
no_2:respond("No problem, take your time!")

local ultimate_3 = spirit:keyword("ultimate")
function ultimate_3:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Do you want to exchange eight arena badges for 100 ultimate spirit potions? Yes or no?", 2000)
    return true, "Do you want to exchange four arena badges for 100 great spirit potions? Yes or no?"
end

local difficulty = greet:keyword("difficulty")
function difficulty:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Level 1 granted one badge, level 2 granted two, level 3 granted three, level 4 granted four and level 5 granted seven arena badges.", 2000)
    return true, "There were 5 difficulty levels when fighting against waves of monsters in the old arena. Each difficulty level granted you a certain amount of arena badges. ..."
end

