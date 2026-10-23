-- Demon Oak Quest - Ambient tree voices
-- Every 15 seconds the tree yells a temptation at nearby players (players
-- inside the quest area hear the combat yells instead, so the tick is
-- skipped for everyone while anyone is inside).
--
-- Ported 2026-10-23 from angelion-86
-- (data/globalevents/scripts/demon_oak_voices.lua, globalevent
-- "DemonOakVoices" interval 15000), converted to this fork's GlobalEvent
-- revscript style. Behaviour unchanged; the yell uses the same say() idiom
-- as our demon_oak.lua action (the angelion original passed a numeric
-- target, which this fork's say() does not accept).

local questAreaFrom = Position(32706, 32345, 7)
local questAreaTo = Position(32725, 32357, 7)
local demonOakPosition = Position(32716, 32351, 7)

local sounds = {
	"Release me and you will be rewarded greatefully!",
	"What is this? Demon Legs lying here? Someone might have lost them!",
	"I'm trapped, come here and free me fast!!",
	"I can bring your beloved back from the dead, just release me!",
	"What a nice shiny golden armor. Come to me and you can have it!",
	"Find a way in here and release me! Pleeeease hurry!",
	"You can have my demon set, if you help me get out of here!",
}

local demonOakVoices = GlobalEvent("DemonOakVoices")
function demonOakVoices.onThink(interval)
	local spectators = Game.getSpectators(demonOakPosition, false, true, 15, 15, 15, 15)
	local sound = sounds[math.random(#sounds)]
	for i = 1, #spectators do
		local spectator = spectators[i]
		-- Skip players inside the quest area (they hear the combat yells instead)
		if spectator:getPosition():isInRange(questAreaFrom, questAreaTo) then
			return true
		end
		spectator:say(sound, TALKTYPE_MONSTER_YELL, false, spectator, demonOakPosition)
	end
	return true
end

demonOakVoices:interval(15000)
demonOakVoices:register()
