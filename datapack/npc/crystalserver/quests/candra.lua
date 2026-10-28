-- Candra — s2ward transcript port (Marapur/Silvertides/Candra.txt), MODERN NpcsHandler style.
-- Gap: NO serving file (no XML, no scripts lua, no crystalserver lua) and NO
-- leak file (research-inputs/tibia-leak-npc/npc has no candra.npc). The
-- transcript is the ONLY source, so this file is the serving file.
-- Deliberate omissions, see npc-leak-program/specs/s2ward/candra.md:
--   "no" is wired ONLY as a child keyword under mission/quest/help (the
--   transcript shows it once, answering "Would you help us?"). A flat "no"
--   would answer the refusal to every "no" the player ever says.
--   The "yes" answer to the mission offer is transcript-SILENT (no yes turn
--   after mission in the file): quest acceptance, items and storages are
--   OPEN, never invented. The mission offer itself is wired as say-only.
--   "hello" greet alias and "farewell" farewell alias are transcript-silent
--   (OPEN, not wired). Candra has no (idle) block, so no voices are wired.
--   Multi-line responses: callback returns line 1, queues lines 2..N on
--   NpcTalkQueue at 2000/3000/... ms (respond with a table would pick ONE
--   line at random and shred the response).
--   Outfit/health/walk values: transcript-silent (see below); outfit OPEN.

local npcType = Game.createNpcType("Candra")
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
handler:setFarewellResponse({"Farewell, may Amati bless you."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, honourable stranger."})

local name = greet:keyword("name")
name:respond("My name is Candra.")

local job = greet:keyword("job")
job:respond("I'm the daughter of the raja, and thus a princess. But believe me, a princess has also many duties, not just conveniences.")

local time = greet:keyword("time")
time:respond("I'm not sure.")

local marapur = greet:keyword("marapur")
function marapur:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "The lower regions here are mostly covered by jungle and submerged lush grass. The Rising steadily claims those areas. Thus, Marapur is very slowly but unstoppably flooded by the surrounding ocean.", 2000)
    return true, "This is our home. A group of several islands, and in the south lies the lagoon city Silvertides, where we are standing at the moment. ..."
end

local silvertides = greet:keyword("silvertides")
function silvertides:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "In the meantime, however, we have accepted that the water and the land coalesce more and more. We regard it as a part of our lives and even a part of ourselves.", 2000)
    return true, "Silvertides is our city, home of the coast folk. At the beginning of the period we call 'the Rising', we still made great efforts to push the water back and keep it away from the island. ..."
end

local rising = greet:keyword("rising")
function rising:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "We adapt to living with the water and take advantage of its benefits instead of resisting it. The mountain nagas, who live in the Stardance Mountains, have not yet been affected by the Rising.", 2000)
    return true, "It began centuries ago but it progresses very slowly. We, the coast folk here in Silvertides, have strongly integrated the Rising into our culture and way of life. ..."
end

local mountain = greet:keyword("mountain")
mountain:respond("The mountain folk lives high up in the Stardance Mountains, in a city called Moonfall. It got its name after a story which is very well kown amongst the nagas.")

local story = greet:keyword("story")
function story:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Although we love the warmth of the suns, it is the moon that moves the sea, creating the tides. That can charge solid water with energy. That strengthens our magical powers. We think of the moon as a queen and the stars as her many maids. ...", 2000)
    queue:addToQueue(player, "But once, in her wanderings across the night sky, Amati took a misstep and fell. She plummeted down, right above Marapur and landed in the Stardance Mountains. Hurt and alone, she didn't know how to get back up into the sky. ...", 3000)
    queue:addToQueue(player, "And the stars missed her bitterly. Moon and stars shed many tears and mourned many nights - dark nights, without Amati's light in the sky. But then the stars decided to do something they had never done before: ...", 4000)
    queue:addToQueue(player, "They descended from the sky and surrounded the fallen moon. Here, in these mountains, they began a magical dance. And lo and behold, Amati was healed and, with the help of the stars, was able to rise into the sky again. ...", 5000)
    queue:addToQueue(player, "This is why the mountains in the centre of Marapur are called the Stardance Mountains and our city Moonfall. For it was at this very spot that Amati had fallen.", 6000)
    return true, "Since the beginning of our existence, we nagas have worshipped the moon goddess Amati. She always stood high in the sky, looking down on us benevolently and lighting up the nights. ..."
end

local rumors = greet:keyword({"rumors", "rumours", "news"})
rumors:respond("Dhira seems to need a new fence for the beaver compound. The wooden one is really not a good option.")

local water = greet:keyword("water")
water:respond("There is a blessed pond from which you have to take the water. You will find it on a small island in the north, a silent and holy place where we lay to rest our departed.")

local frozen = greet:keyword("frozen")
frozen:respond("From what you are telling I assume that some powerful magic is behind this. It could be the doing of the frost flower asuri, to be honest. I'm not completely sure but I guess the only thing able to thaw frost flower ice are dawnfire flames.")

local pearl = greet:keyword("pearl")
function pearl:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "We still consider it a sacred site and the moonshine shell rests in there, in a secret chamber. Inside the clam you will find the moonshine pearl.", 2000)
    return true, "There is a special clam, the moonshine shell. It is unique and exists only once in the waters around this island. You can find it in an old temple, that sunk below sea level long ago. ..."
end

local nilavarna = greet:keyword("nilavarna")
nilavarna:respond("He is my father and also the raja of the coast folk. You would call him a king, I guess. He is very beloved by our people.")

local saraki = greet:keyword("saraki")
saraki:respond("She is the maharani of the mountain folk. You would call her a queen, I guess. She is a charming and strong-willed woman who takes her responsibilities very seriously. She's also a bit ... intimidating as a mother-in-law.")

local nihaka = greet:keyword("nihaka")
nihaka:respond("He is wonderful! Brave, handsome and always kind and understanding. A true prince, I tell you. I'm sure that I want be with him forever, really.")

local amra = greet:keyword("amra")
amra:respond("If you want to send a letter or parcel to someone, ask Amra at the post office in Moonfall.")

local asphota = greet:keyword("asphota")
asphota:respond("Asphota sells tools at the market here in Silvertides.")

local giri = greet:keyword("giri")
giri:respond("If you want to sell some gems, Giri is the one you should ask. You can find him at the market in Moonfall.")

local isika = greet:keyword("isika")
isika:respond("Isika sells ammunition at the market here in Silvertides.")

local nipuna = greet:keyword("nipuna")
nipuna:respond("Nipuna is selling wands and runes at the market here in Silvertides.")

local sundara = greet:keyword("sundara")
sundara:respond("She is a gifted alchemist and is selling potions at the market in Moonfall.")

local haani = greet:keyword("haani")
haani:respond("She is a young two-leg from Issavi and is selling two-leg friendly furniture at the market in Moonfall.")

local sissek = greet:keyword("sissek")
sissek:respond("He is a two-leg but a different kind of biped than you are. Scaly all over, like our lower bodies. He came to Marapur from Zao a long time ago. Until then we didn't know what a bank was. But he established one in Moonfall.")

local sessek = greet:keyword("sessek")
sessek:respond("He is Sissek's brother and arrived together with him from Zao, a long time ago. He runs the tavern in the House of Rest and Wisdom in Moonfall.")

local udu = greet:keyword("udu")
udu:respond("She is an astronomer in Moonfall and has a laboratory slightly away from the city.")

local vrisaki = greet:keyword("vrisaki")
vrisaki:respond("She is the coast folk's shaman. As far as I know, the maharani highly appreciates her wise advice.")

local tarisu = greet:keyword("tarisu")
tarisu:respond("He is our shaman, a powerful wave shaper and one of the wisest tide sages.")

local kaumudi = greet:keyword("kaumudi")
kaumudi:respond("She is a hatch-mother in Moonfall.")

local dhira = greet:keyword("dhira")
dhira:respond("He's one of our best beaver whisperers.")

local whisperers = greet:keyword("whisperers")
function whisperers:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "These beavers are taken care of by the beaver whisperers, who build a trusting relationship with the animals and thus get them to work for us.", 2000)
    return true, "We use the island's giant beavers as beasts of burden to transport timbers, star leaf and other material. ..."
end

local ziyad = greet:keyword("ziyad")
ziyad:respond("He has a magic carpet with which he can fly through the air. If you ask him, he might be able to fly you to other islands or continents.")

local timira = greet:keyword("timira")
timira:respond("Timira is a very well known sage and philosopher amongst my people. But I'm afraid, I can't talk about her at the moment. It's a rather unfortunate story but one my father doesn't want me to discuss with everyone, I'm sorry.")

local sages = greet:keyword("sages")
function sages:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "They know when schools of fish come close to the coasts, making it a good time to fish. And they can estimate which islands will be affected by the Rising soon.", 2000)
    return true, "Tide sages know everything about the tidal currents and can reliably predict when it is safe to navigate the sea with the small naga boats. ..."
end

local shaper = greet:keyword("shaper")
function shaper:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "They have a sort of water-empathy that allows them to solidify the water and then shape it as if it were soft wax.", 2000)
    return true, "Wave shapers are a kind of water-magicians who can create solid water, charge it with magic and also transform it into other forms. ..."
end

local makara = greet:keyword("makara")
makara:respond("Makara are native to the waters of Marapur. They look like a cross between a hippopotamus and a seahorse, but are clearly comparable to the former in size. Many two-legs call it a quite unusual creature, as I heard.")

local foam_stalker = greet:keyword("foam stalker")
function foam_stalker:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Since they cannot survive on land for long, they quickly retreat below sea level after their emergence and thus populate the reef caves beneath and around Marapur.", 2000)
    return true, "Foam stalkers are elemental water creatures. Here on Marapur they emerge from the spray of waterfalls cascading down from the mountains. ..."
end

local jungle_moa = greet:keyword("jungle moa")
function jungle_moa:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "In fact, however, they are good flyers and prefer to build their nests in the high mountainous areas of Marapur.", 2000)
    return true, "Moas are large birds with a striking, colourful plumage. Because of their strong legs, with which they can move quickly on land, you might think that moas are incapable of flight. ..."
end

local parder = greet:keyword("parder")
function parder:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Be careful, two-leg: Parders prey on humanoid bipeds.", 2000)
    return true, "The parder is a wild cat living here in Marapur. Its fur is of a dark ochreous ground-color, obliterated by a dark-brown blotched pattern on legs and flanks. A dark stripe also runs from the head across the neck and back. ..."
end

local two_headed_turtle = greet:keyword("two-headed turtle")
function two_headed_turtle:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Although it feeds mainly on plants and fish, it can become aggressive and dangerous if you intrude on its territory.", 2000)
    return true, "The two-headed turtle has its name for a rather obvious reason: it has two heads. But otherwise it is a common, albeit very large, reptile. It is aquatic and lives mainly in the large reefs around and beneath Marapur. ..."
end

local mission = greet:keyword({"mission", "quest", "help"})
function mission:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "The fact that his mother is the mountain nagas' maharani doesn't help, of course. Neither that my father is our raja. We want to marry but our parents are not happy about it. ...", 2000)
    queue:addToQueue(player, "We need their approval but they won't listen to us. Would you help us?", 3000)
    return true, "You know, in fact there is something ... It is a very personal matter, but I'm really desperate, so I will tell you about it. I'm in love with Nihaka. The problem is, he's not one of the coast folk, but he is a mountain naga. ..."
end

-- Context-gated branch: "no" ONLY under mission/quest/help (see header).
local mission_no = mission:keyword("no")
mission_no:respond("I'm brokenhearted but I understand that you can't solve this problem for us.")
