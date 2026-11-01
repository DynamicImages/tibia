local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_HEALING)
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
combat:setParameter(COMBAT_PARAM_DISPEL, CONDITION_PARALYZE)
combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)

-- Vocation Adjustment: base power 70, scales with magic level + shielding.
function onGetFormulaValues(player, level, magicLevel)
	local shielding = (player and player:getEffectiveSkillLevel(SKILL_SHIELD)) or 0
	-- TUNABLE
	local BASE, ML_MIN, ML_MAX, SHIELD_COEFF, LEVEL_COEFF = 70, 4.0, 7.95, 1.0, 0.20
	local common = level * LEVEL_COEFF + shielding * SHIELD_COEFF + BASE
	return common + magicLevel * ML_MIN, common + magicLevel * ML_MAX
end

combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues")

local spell = Spell("instant")

function spell.onCastSpell(creature, variant)
	return combat:execute(creature, variant)
end

spell:name("Wound Cleansing")
-- Real-Tibia words: Wound Cleansing is "exura ico" (PT wiki, added 8.1);
-- "exana mort" is Cure Curse's word, and sharing it made Cure Curse win
-- the words registry so knights got "wrong vocation".
spell:words("exura ico")
spell:group("healing")
spell:vocation("knight;true", "elite knight;true")
spell:castSound(SOUND_EFFECT_TYPE_SPELL_WOUND_CLEANSING)
spell:id(123)
spell:cooldown(1 * 1000)
spell:groupCooldown(1 * 1000) -- 8.6 value; 2s group cooldown came with the 2026 rework
spell:level(30)
spell:mana(65)
spell:isPremium(true)
spell:isSelfTarget(true)
spell:isAggressive(false)

spell:register()
