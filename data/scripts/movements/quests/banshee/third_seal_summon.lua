-- RevScript conversion (mechanical) of data/movements/scripts/Quests/banshee/third_seal_summon.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local bansheeThirdSealSummon = MoveEvent()

-- Banshee Quest: 3rd seal (demonrage), warlock ambush.
-- Step tile (aid 690): summons 2 warlocks once per player (guarded by a
-- one-time storage so re-stepping only shows an effect).
-- Ported from realots 7.7 movements/scripts/The Queen of the Banshees Quest/third_seal_summon.lua
local warlocks = {
	{ name = "Warlock", pos = Position(32215, 31841, 15) },
	{ name = "Warlock", pos = Position(32215, 31833, 15) },
}
-- One-time guard; not part of the quest log (local trap storage)
local SUMMON_GUARD = PlayerStorageKeys.bansheeQuestWarlockTrap

function bansheeThirdSealSummon.onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end
	if item:getActionId() ~= 690 then
		return true
	end

	if creature:getStorageValue(SUMMON_GUARD) == -1 then
		for _, w in ipairs(warlocks) do
			Game.createMonster(w.name, w.pos)
		end
		creature:setStorageValue(SUMMON_GUARD, 1)
	else
		creature:getPosition():sendMagicEffect(CONST_ME_MAGIC_RED)
	end
	return true
end

bansheeThirdSealSummon:type("stepin")
bansheeThirdSealSummon:aid(690)
bansheeThirdSealSummon:register()
