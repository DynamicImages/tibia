-- In Service of Yalahar Quest - Quara vortex dive (aid 7812)
-- Step into the water vortex wearing a helmet of the deep to dive.
--
-- Ported 2026-10-23 from angelion-86
-- (data/movements/scripts/Quests/yalahar_quara_vortex.lua, registered there
-- on actionid 7812 - the same stamp our World.otbm carries on the four
-- vortex tiles), converted to this fork's MoveEvent revscript style.
-- Behaviour unchanged, with one item-space adjustment: angelion accepts
-- helmet ids 5460/11585/13995, but only 5460 (helmet of the deep) exists
-- in this fork's items.xml, so only it is checked here.

local divingHelmets = { 5460 } -- helmet of the deep

local vortex = MoveEvent()
function vortex.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	local headItem = player:getSlotItem(CONST_SLOT_HEAD)
	if not headItem or not table.contains(divingHelmets, headItem.itemid) then
		player:teleportTo(fromPosition, true)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You must wear an underwater exploration helmet in order to dive.")
		return true
	end

	player:teleportTo(Position(32950, 31181, 9))
	player:getPosition():sendMagicEffect(CONST_ME_LOSEENERGY)
	player:say("Bubble Bubble .. Blub ..", TALKTYPE_MONSTER_SAY)
	return true
end

vortex:aid(7812)
vortex:register()
