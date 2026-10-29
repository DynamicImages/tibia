-- Relaxed Bartender -- auto-converted transcript port (MODERN NpcsHandler style).
-- Source: s2ward/wiki transcript pairs (see spec.md for provenance + OPEN flags).
-- No spawn is placed by this file (era ruling); no outfit is invented (transcript-silent -> engine default).
-- No storage, quest logic, item grant, price, or travel mechanic is wired from a transcript.
local npcType = Game.createNpcType("Relaxed Bartender")
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler(npcType)
handler:setGreetKeywords({"hi"})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Maybe later."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello! You want to buy something?"})

local buy = greet:keyword("buy")
buy:respond("Of course, just browse through my wares.")

-- Voice lines (idle block / XML voices; see spec.md for sources):
handler:talk({
    {text = "Should I take this one or that one? I really don't know ..."},
    {text = "The helmet also looks great ..."},
    {text = "Quiet there in the back! I feel pressurised!"},
})
