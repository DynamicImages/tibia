-- A Wrinkled Beholder — deep port from the CipSoft leak (beholder.npc)
-- Spawn (existing, not moved): world-spawn.xml (32785,31684,13).
-- Modern NpcsHandler style. Deliberate omissions, see quest-deep-program/specs/beholder-spec.md:
--   VANISH line + BUSY line have no modern handler path (not wired, recorded in spec).
--   Leak Burning(10,25) on "blinky" is unsourced semantics — NOT implemented;
--   speech + both magic effects (5 = EXPLOSIONAREA on player, 8 = YELLOW_RINGS on NPC) are ported.
--   Effects go through addEvent + id re-lookup: sync effects inside onSay never reach the wire.

local npcType = Game.createNpcType("A Wrinkled Beholder")
npcType:outfit({lookType = 17, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler(npcType)
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Wait right there. I will eat you after writing down what I found out."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"What is this? An optically challenged entity called |PLAYERNAME|. How fascinating!"})

local job = greet:keyword("job")
job:respond("I am the great librarian.")

local name = greet:keyword("name")
name:respond("I am 486486 and NOT 'Blinky' as some people called me ... before they died.")

local blinky = greet:keyword("blinky")
function blinky:callback(npc, player, message, handler)
    local playerId = player:getId()
    local npcId = npc:getId()
    addEvent(function(pid, nid)
        local p = Player(pid)
        if p then
            p:getPosition():sendMagicEffect(CONST_ME_EXPLOSIONAREA)
        end
        local n = Npc(nid)
        if n then
            n:getPosition():sendMagicEffect(CONST_ME_YELLOW_RINGS)
        end
    end, 500, playerId, npcId)
    return true, "How interesting you are that stupid. Let me apply this on you and see how long you last"
end

local tibia = greet:keyword("tibia")
tibia:respond("It's 1, not 'Tibia', silly.")

local abdendriel = greet:keyword("ab'dendriel")
abdendriel:respond("I heard that elves moved in upstairs.")

local elves = greet:keyword("elves")
elves:respond("These fools and their superstitious life cult don't understand anything of importance.")

local humans = greet:keyword("humans")
humans:respond("Good tools to work with ... After their death, that is.")

local orcs = greet:keyword("orcs")
orcs:respond("Noisy pests.")

local minotaurs = greet:keyword("minotaurs")
minotaurs:respond("Their mages are so close to the truth. Closer then they know and closer then it's good for them.")

local god = greet:keyword("god")
god:respond("They will mourn the day they abandoned us.")

local death = greet:keyword("death")
death:respond("Yes, yes, I will kill you soon enough, now let me continue my investigation on you.")

local numbers = greet:keyword("numbers")
numbers:respond("Numbers are essential. They are the secret behind the scenes. If you are a master of mathematics you are a master over life and death.")

local library = greet:keyword("library")
library:respond("It's a fine library, isn't it?")

local books = greet:keyword("books")
books:respond("Our books are written in 469, of course you can't understand them.")

local lang469 = greet:keyword("469")
lang469:respond("The language of my kind. Superior to any other language and only to be spoken by entities with enough eyes to blink it.")

local cyclops = greet:keyword("cyclops")
cyclops:respond("Uglyness incarnate. One eye! Imagine that! Horrible!")

local excalibug = greet:keyword("excalibug")
excalibug:respond("Only inferior species need weapons.")
