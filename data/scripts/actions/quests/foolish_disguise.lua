-- What a Foolish Quest, mission 11 (mummy disguise) — adapted from Canary
-- data-otservbr-global/scripts/quests/what_a_foolish_quest/action_disguise.lua
-- No TFS 1.8 change needed: Condition(CONDITION_OUTFIT) + setOutfit is
-- the serving idiom (cf. thieves_guild/dwarf_disguise_kit.lua, lookType 66).
-- NOTE: this file is deliberately ungated (as in Canary) — the "don't use
-- it too early" failure is dialogue-side (ScaredKazzan), not enforced here.
-- Prover caveat: the client parses but discards outfit packets, so the
-- lookType-65 change itself is NOT observable in the prover; execution
-- (say text + clean log) is proven, the outfit visual is a window check.
local condition = Condition(CONDITION_OUTFIT)
condition:setTicks(10000)
condition:setOutfit({ lookType = 65 })

local whatFoolishDisguise = Action()
function whatFoolishDisguise.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	player:addCondition(condition)
	player:say("You are now disguised as a mummy for 10 seconds. Hurry up and scare the caliph!", TALKTYPE_MONSTER_SAY)
	return true
end

whatFoolishDisguise:id(144)
whatFoolishDisguise:register()
