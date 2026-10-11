-- RevScript conversion (mechanical) of data/movements/scripts/Quests/banshee/blood_effect.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local bansheeBloodEffect = MoveEvent()

-- Banshee Quest: 4th seal (sacrifice), blood altar ambience.
-- AddItem on the altar tile (aid 693): magic effects flare up around the
-- altar whenever blood (2025) is poured onto it.
-- Ported from realots 7.7 movements/scripts/The Queen of the Banshees Quest/blood_effect.lua
local BLOOD_SPLASH = 2025
local effectPositions = {
	Position(32243, 31891, 14),
	Position(32242, 31891, 14),
	Position(32242, 31892, 14),
	Position(32242, 31893, 14),
	Position(32243, 31893, 14),
}

function bansheeBloodEffect.onAddItem(moveItem, tileItem, position)
	if moveItem:getId() == BLOOD_SPLASH then
		for _, pos in ipairs(effectPositions) do
			pos:sendMagicEffect(0) -- mirrors reference (effect id 0)
		end
	end
	return true
end

bansheeBloodEffect:type("additem")
bansheeBloodEffect:aid(693)
bansheeBloodEffect:tileItem(true)
bansheeBloodEffect:register()
