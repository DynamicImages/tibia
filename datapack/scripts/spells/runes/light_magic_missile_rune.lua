local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_ENERGYHIT)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_ENERGY)

-- Formula from orts2's 8.6-era light magic missile script: exactly half
-- the Heavy Magic Missile curve (tibiawiki: "about half the damage of
-- Heavy Magic Missile Rune").
local function callback(player, level, magicLevel)
	local min = (level / 5) + (magicLevel * 0.4) + 3
	local max = (level / 5) + (magicLevel * 0.8) + 5
	return -min, -max
end

combat:setCallback(CallBackParam.LEVELMAGICVALUE, callback)

local spell = Spell("rune")
function spell.onCastSpell(creature, variant, isHotkey)
	return combat:execute(creature, variant)
end


spell:group("attack")
spell:id(3174)
spell:runeId(3174)
spell:name("Light Magic Missile Rune")
spell:level(15)
spell:needCasterTargetOrDirection(true)
spell:needTarget(true)
spell:cooldown(2 * 1000)
spell:groupCooldown(2 * 1000)
spell:needLearn(false)
spell:allowFarUse(true)
spell:magicLevel(0)
spell:charges(10)
spell:isBlocking(true) -- True = Solid / False = Creature
spell:register()
