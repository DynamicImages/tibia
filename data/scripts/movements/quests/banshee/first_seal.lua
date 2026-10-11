-- RevScript conversion (mechanical) of data/movements/scripts/Quests/banshee/first_seal.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local bansheeFirstSeal = MoveEvent()

-- Banshee Quest: 1st seal (hidden seal).
-- Step tile (aid 689): summons 2 ghosts + 1 demon skeleton, teleports the
-- player deeper into the seal chambers and sets bansheeQuestHiddenSeal.
-- Ported from realots 7.7 movements/scripts/The Queen of the Banshees Quest/first_seal.lua
local summons = {
	{ name = "Ghost", pos = Position(32277, 31902, 13) },
	{ name = "Ghost", pos = Position(32277, 31903, 13) },
	{ name = "Demon Skeleton", pos = Position(32277, 31904, 13) },
}
local destination = Position(32266, 31849, 15)

function bansheeFirstSeal.onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end
	if item:getActionId() ~= 689 then
		return true
	end
	if creature:getStorageValue(PlayerStorageKeys.bansheeQuestHiddenSeal) ~= -1 then
		return true
	end

	for _, s in ipairs(summons) do
		if Game.createMonster(s.name, s.pos) then
			s.pos:sendMagicEffect(CONST_ME_MAGIC_RED)
		end
	end

	creature:teleportTo(destination, false)
	creature:setStorageValue(PlayerStorageKeys.bansheeQuestHiddenSeal, 1)
	creature:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

bansheeFirstSeal:type("stepin")
bansheeFirstSeal:aid(689)
bansheeFirstSeal:register()
