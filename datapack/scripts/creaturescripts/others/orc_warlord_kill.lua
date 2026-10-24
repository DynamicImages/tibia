-- An Uneasy Alliance Quest (8.54) - Mission 1: rebel leader's death
-- AUTHORED setter per decision TIER2-WAVEB-DECISIONS-2026-10-24.md §7. Bound via
-- monster.events on the serving Orc Warlord type (humanoids/orc_warlord.lua).
--
-- Serving Curos's Questline 1 + QuestDoor 1 branch reads: "With the death of their
-- leader, the rebels return to our camps one by one" — and the spoiler attests
-- Mission 1 ends fighting "an Orc Warlord". This handler is that event: when an
-- Orc Warlord dies, the killer and most-damage killer (players only, same crediting
-- pattern as the Wave A kill handlers) gain QuestDoor = 1, but ONLY when that
-- player's AnUneasyAlliance.Questline == 1. The warlord is also a general spawn and
-- must not arm the branch for players who never started the chain. No other
-- behaviour: no reward, no Tome (the spoiler's chest beside the warlord is a
-- separate, unattested-here object and is not invented).
--
-- Constants are ours-native (42551/42552, Storage.Quest.U8_54.AnUneasyAlliance);
-- no foreign numbers are imported.

local orcWarlordDeath = CreatureEvent("OrcWarlordKill")

local function creditPlayer(player)
	if player:getStorageValue(Storage.Quest.U8_54.AnUneasyAlliance.Questline) == 1 then
		player:setStorageValue(Storage.Quest.U8_54.AnUneasyAlliance.QuestDoor, 1)
	end
end

function orcWarlordDeath.onDeath(creature, corpse, killer, mostDamageKiller, lastHitUnjustified, mostDamageUnjustified)
	if killer and killer:isPlayer() then
		creditPlayer(killer)
	end
	if mostDamageKiller and mostDamageKiller:isPlayer() and mostDamageKiller ~= killer then
		creditPlayer(mostDamageKiller)
	end
	return true
end

orcWarlordDeath:register()
