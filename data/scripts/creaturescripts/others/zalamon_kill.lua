-- Wrath of the Emperor Quest (8.6) - Mission 11: Payback Time, Zalamon chain
-- Ported from angelion-86 (data/creaturescripts/scripts/quests/wrath/zalamon_kill.lua),
-- adapted to this fork's CreatureEvent revscript style. Bound via monster.events on
-- snake_god_essence, snake_thing, lizard_abomination and mutated_zalamon.
--
-- Trigger (decision TIER2-WAVEB-DECISIONS-2026-10-24.md §3): serving Awareness of
-- the Emperor already offers the fight at Questline 30 + BossStatus 5 and teleports
-- the player to (33360, 31397, 9) with Questline 31 and Mission11 = 1. No trigger
-- is designed or invented here.
--
-- Chain texts are angelion's verbatim. Each form spawns the next at the death
-- position only if not already present in r=10 (deviation from angelion, harmless:
-- spectators are restricted to monsters, so a player name can never match a form).
--
-- Deliberately NOT ported: angelion's final-form global reset
-- (Bosses.Wrath = -1). Ours has no Bosses table, and Mission 11 completion is
-- driven by the serving sceptre-on-11429 branch (Questline 31 -> 32, Mission11 = 2
-- in mission10_sceptre.lua). Writing a stray global would be bookkeeping for a
-- system that does not exist here. 11429 CHECKED: it is Mutated Zalamon's corpse
-- (mutated_zalamon.lua: monster.corpse = 11429), so the sceptre-on-body step is
-- reachable at the death position with no map object needed — no map gap there.
--
-- OWED, not done here: the first form (Snake God Essence) has no spawn entry and
-- no spawn-on-entry mechanism in ours (only the placeholder NPC Zalamon at 0,0,8
-- in world-spawn.xml). Per the decision, ONE static spawn entry at the room centre
-- (33360, 31397, 9) is AUTHORED placement (reason: the wiki says the player "will
-- find Zalamon" on walking to the centre — the first form must be present without
-- a new mechanic). It is not added by this mission (data/world/** is out of scope
-- for edit-only work) and rides a fenced coordinator window; the chain's
-- only-if-not-present guard already prevents duplicates.

local bossForms = {
	["snake god essence"] = {
		text = "IT'S NOT THAT EASY MORTALS! FEEL THE POWER OF THE GOD!",
		newForm = "Snake Thing",
	},
	["snake thing"] = {
		text = "NOOO! NOW YOU HERETICS WILL FACE MY GODLY WRATH!",
		newForm = "Lizard Abomination",
	},
	["lizard abomination"] = {
		text = "YOU ... WILL ... PAY WITH ETERNITY ... OF AGONY!",
		newForm = "Mutated Zalamon",
	},
}

local zalamonDeath = CreatureEvent("ZalamonKill")

function zalamonDeath.onDeath(creature, corpse, killer, mostDamageKiller, lastHitUnjustified, mostDamageUnjustified)
	if creature:getName():lower() == "mutated zalamon" then
		return true
	end

	local bossConfig = bossForms[creature:getName():lower()]
	if not bossConfig then
		return true
	end

	local found = false
	for _, spectator in ipairs(Game.getSpectators(creature:getPosition(), false, false, 10, 10, 10, 10)) do
		if spectator:isMonster() and spectator:getName():lower() == bossConfig.newForm:lower() then
			found = true
			break
		end
	end

	if not found then
		local monster = Game.createMonster(bossConfig.newForm, creature:getPosition(), false, true)
		if monster then
			monster:say(bossConfig.text, TALKTYPE_MONSTER_SAY)
		end
	end
	return true
end

zalamonDeath:register()
