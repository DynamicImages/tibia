-- Demon Oak Quest - Whispering squares puzzle (uids 9001-9005)
-- Step on the squares in order; the tree whispers temptations and the
-- Squares storage advances one step per square.
--
-- Ported 2026-10-23 from angelion-86
-- (data/movements/scripts/Quests/demon_oak_squares.lua, registered there on
-- uniqueids 9001-9005), converted to this fork's MoveEvent revscript style.
-- Behaviour unchanged. Storage.Quest.U8_2.TheDemonOak.Squares was added to
-- storages.lua for this port (600594; angelion numbers it 1014).

local demonOakPosition = Position(32716, 32351, 7)

local voices = {
	"Release me and you will be rewarded greatefully!",
	"What is this? Demon Legs lying here? Someone might have lost them!",
	"I'm trapped, come here and free me fast!!",
	"I can bring your beloved back from the dead, just release me!",
	"What a nice shiny golden armor. Come to me and you can have it!",
	"Find a way in here and release me! Pleeeease hurry!",
	"You can have my demon set, if you help me get out of here!",
}

local squares = MoveEvent()
function squares.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	local status = math.max(player:getStorageValue(Storage.Quest.U8_2.TheDemonOak.Squares), 0)
	local startUid = 9000
	if item:getUniqueId() - startUid == status + 1 then
		player:setStorageValue(Storage.Quest.U8_2.TheDemonOak.Squares, status + 1)
		player:say(voices[math.random(#voices)], TALKTYPE_MONSTER_YELL, false, player, demonOakPosition)
	end
	return true
end

squares:uid(9001, 9002, 9003, 9004, 9005)
squares:register()
