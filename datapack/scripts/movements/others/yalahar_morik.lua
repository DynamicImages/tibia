-- In Service of Yalahar Quest - Morik's rock (uid 3087)
-- Stepping on the rock after the final fight (questline 51) closes the
-- Morik mission: advances Mission10 and the questline to 52.
--
-- Ported 2026-10-23 from angelion-86
-- (data/movements/scripts/Quests/yalahar_morik.lua, registered there on
-- uniqueid 3087 - the same stamp our World.otbm carries), converted to
-- this fork's MoveEvent revscript style. Behaviour unchanged.

local morik = MoveEvent()
function morik.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	if player:getStorageValue(PlayerStorageKeys.InServiceofYalahar.Questline) == 51 then
		player:setStorageValue(PlayerStorageKeys.InServiceofYalahar.Mission10, 3)
		player:setStorageValue(PlayerStorageKeys.InServiceofYalahar.Questline, 52)
		player:say(
			"You see a room with a huge magical apparatus. It seems to be connected to the crystals and the teleports in this and the adjacent rooms. Someone seems to have operated this apparatus recently to open a vortex to the demon realm which has been been closed by the defeat of Azerus. The Yalahari might have used a similar device to open a vortex.",
			TALKTYPE_MONSTER_SAY
		)
		position:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	end
	return true
end

morik:uid(3087)
morik:register()
