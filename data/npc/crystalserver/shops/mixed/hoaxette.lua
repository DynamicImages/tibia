-- Hoaxette — s2ward transcript port (Thais/Hoaxette.txt), MODERN NpcsHandler style.
-- Gap: NO serving crystalserver file and NO leak file
-- (research-inputs/tibia-leak-npc/npc has no matching .npc). The transcript
-- is the dialogue source; the outfit and shop below are fill-in from the
-- in-tree XML mirror (data/npc/Hoaxette.xml) and the in-tree legacy
-- script (data/npc/scripts/Hoaxette.lua), which do NOT serve under
-- npcSystem="crystal" — the legacy script's jester-doll item ids are
-- carried over verbatim, not invented.
-- Dialogue (transcript): greet hi/hello, farewell bye, name, friend/job,
-- sell group, explo, fart, flatulence, frog, fun, joke, king, mad sheep,
-- news, pillow, prank, present, spellwand, trade. The transcript's
-- "trade" turn is dialogue text; the shop itself comes from the XML
-- mirror (see below), never from the transcript.
-- Jester doll (legacy script + transcript Special Dialogues 1-2): saying
-- "jester"/"doll" asks whether the player found all six parts; "yes"
-- checks parts 9694-9699, removes them, gives a jester doll (9693);
-- "no" gives the admittedly-fun line. These yes/no are context-gated
-- children of "jester", never flat keywords.
-- Shop (XML mirror, module_shop): buy Present (Explosive) 9074 @ 199,
-- Spellwand 7735 @ 299, Yellow Pillow (Supersoft) 8072 @ 299; sell
-- Spellwand 7735 @ 299. The legacy script defines no other shop items.
-- Deliberate omissions, see npc-leak-program/specs/s2ward/hoaxette.md:
--   No (idle)/voice lines: the transcript has no (idle) block (the
--   metadata "dialogues" lines are not transcript-sourced voices).
--   Walkaway text ("Hey! Fools have feelings too.") is not wired by
--   the modern handler's farewell path. No spawn is placed (era ruling);
--   s2ward metadata coords (32368, 32214, 7) are recorded in the spec
--   only. Seasonal (April-only) availability is NOT gated here: no
--   in-tree mechanism for it was found, and inventing a gate would
--   change behaviour — flagged OPEN in the spec.

local npcType = Game.createNpcType("Hoaxette")
-- Outfit from the XML mirror: lookType 270, head 78, body 80, legs 32,
-- feet 98, addons 1. Health 100, walkinterval 2000 likewise.
npcType:outfit({lookType = 270, lookHead = 78, lookBody = 80, lookLegs = 32, lookFeet = 98, lookAddons = 1})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler(npcType)
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"See you, |PLAYERNAME|! Have fun playing pranks on your friends!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hiddeliho my friend |PLAYERNAME|!"})

local name = greet:keyword("name")
name:respond("I'm the lovely, inimitable, and hilarious Hoaxette. I'll stay here for the whole month before I leave this country again.")

local friend = greet:keyword({"friend", "job"})
friend:respond("I'm here to enrich your life and to sell little trinkets of fun and joy. Just ask about my goods if you like to learn more.")

local sell = greet:keyword({"buy", "sell", "stuff", "offer", "equipment", "goods", "ware"})
sell:respond("I sell special spellwands, pillows and presents that have ... funny effects. Where would be the fun if I told everything you about it? Ask me for a trade!")

local explo = greet:keyword("explo")
explo:respond("Hahaha! Did you like it?? I hope you weren't the victim and bear me a grudge. If you need something to play a prank on somebody, just let me know. I'm in town for the whole month.")

local fart = greet:keyword("fart")
fart:respond("Oh, you own one of my super soft pillows, right? Or do you have flatulence? <giggles>")

local flatulence = greet:keyword("flatulence")
flatulence:respond("I'm so sorry for you. Hahaha! You could buy a super soft pillow to take revenge on the people who make jokes about you!")

local frog = greet:keyword("frog")
frog:respond("Oh, the spellwand turned YOU into a frog?? I'm really sorry....NOT!! Hahahaha! Sorry...<coughs>.....muahahaha!")

local fun = greet:keyword("fun")
fun:respond("If it were up to me, the whole year would be prank time!")

local joke = greet:keyword("joke")
joke:respond("I'm not specialised in telling jokes - I'm offering ITEMS that make people laugh. I can tell you something about my offers if you are interested.")

local king = greet:keyword("king")
king:respond("I'd love to play a prank on the king if he showed up here. <giggles>")

local madSheep = greet:keyword("mad sheep")
madSheep:respond("Really? That must have been a side effect that was not intended... a funny one though. <giggles>")

local news = greet:keyword("news")
news:respond("Best news is that I'm in town for the whole month!")

local pillow = greet:keyword("pillow")
pillow:respond("I love this one. Just let someone step on it and...well...you'll see <giggles>. Ask me for a trade if you want to buy one!")

local prank = greet:keyword("prank")
prank:respond("A prank in the morning and the day won't be boring <giggles>. I offer funny items for this purpose. Let me know if you are interested in my offers.")

local present = greet:keyword("present")
present:respond("Don't open it by yourself! You won't be able to return it <giggles>. Ask me for a trade if you want to buy one!")

local spellwand = greet:keyword("spellwand")
spellwand:respond("It casts minor magic spells on your target. Just try it and you'll see... <giggles> Ask me for a trade if you want to buy one!")

local trade = greet:keyword("trade")
trade:respond("Have fun with all my ... funny stuff.")
trade:shop(1)

local jester = greet:keyword({"jester", "doll"})
function jester:callback(npc, player, message, handler)
    return true, "Oh! <giggles> Have you found all six parts of a jester doll and would like me to assemble them?"
end

-- Context-gated children of "jester" (never flat keywords):
local jesterParts = {
    {id = 9694, count = 1}, -- The Head of a Jester Doll
    {id = 9695, count = 1}, -- The Torso of a Jester Doll
    {id = 9698, count = 1}, -- Part of a Jester Doll (Left Leg)
    {id = 9699, count = 1}, -- Part of a Jester Doll (Right Leg)
    {id = 9696, count = 1}, -- Part of a Jester Doll (Left Arm)
    {id = 9697, count = 1}, -- Part of a Jester Doll (Right Arm)
}

local jesterYes = jester:keyword("yes")
function jesterYes:callback(npc, player, message, handler)
    for _, part in ipairs(jesterParts) do
        if player:getItemCount(part.id) < part.count then
            return true, "Are you trying to make a fool out of me? You don't have all six body parts!"
        end
    end
    for _, part in ipairs(jesterParts) do
        player:removeItem(part.id, part.count)
    end
    player:addItem(9693, 1) -- Jester Doll
    player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
    return true, "Goodie! Here you are! <giggles>"
end

local jesterNo = jester:keyword("no")
jesterNo:respond("Well, admittedly, owning parts of a doll can be just as fun. Hehe!")

local shop = NpcShop("Hoaxette", 1)
shop:addItem(9074, 199, 0) -- Present (Explosive)
shop:addItem(7735, 299, 299) -- Spellwand
shop:addItem(8072, 299, 0) -- Yellow Pillow (Supersoft)
