-- Elemental Spheres Quest: gem deposit at the Edron machine (fragment).
-- Source: canary-src @ fe0f932c (v3.6.1 pin),
--   data-otservbr-global/scripts/actions/other/enchanting.lua, machine
--   branch ONLY (verbatim full file under originals/enchanting.lua).
-- This fragment is OUTSIDE the inventory's 11 files, but it is the ONLY
-- writer of MachineGemCount: without it, machine1's teleport branch
-- (gemCount >= 20) can never become true. It is therefore delivered
-- alongside the 11 as a narrow, separately-labelled fragment. The rest
-- of Canary's enchanting.lua (altar enchanting, item enchanting, Dream
-- Courts grind) is NOT ported here -- our tree has no enchanting action
-- at all (verified: no branch script binds 675-678), so this fragment
-- registers cleanly with no conflict. If the window later ports full
-- enchanting, this fragment must MERGE into it, not stage alongside
-- (duplicate :id(675, 676, 677, 678) registration).
-- Adaptation for TFS 1.8: NONE beyond extraction. Storage
-- Storage.Quest.U8_2.ElementalSpheres.QuestLine (41651) and
-- MachineGemCount (41653) already exist in our storages.lua.
-- PROOF STATUS: prover-proven for deposit (+1 count, 1 gem consumed,
-- purple effect) for all four vocation/gem pairs, plus the
-- wrong-vocation negative (no count, no consume). The OFF-machine
-- branch ("Turn off the machine first." for target 846/847) is
-- CONDITIONAL: at the machine room the mapped targets are 1949
-- forcefield + 2111 coal basins, never 846/847, so that branch cannot
-- trigger on the current map (it becomes live only if the window
-- stamps machine parts at the machine room).
-- Behaviour (Canary-verbatim): use a vocation-matched small enchanted
-- gem (paladin 675 sapphire, sorcerer 676 ruby, druid 677 emerald,
-- knight 678 amethyst) on a target at (33268|33269, 31830, 10) with
-- QuestLine > 0: count = max(1, count + 1) -- note: a -1 (unset) count
-- becomes 1, not 0+1, on the first deposit -- and one gem is consumed.
-- No 20-cap message exists in Canary (the real guide's "Turn on the
-- machine now!!" over-deposit message is NOT in Canary's code).
local spheres = {
	[675] = { VOCATION.BASE_ID.PALADIN },
	[676] = { VOCATION.BASE_ID.SORCERER },
	[677] = { VOCATION.BASE_ID.DRUID },
	[678] = { VOCATION.BASE_ID.KNIGHT },
}

local gemDeposit = Action()

function gemDeposit.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if table.contains({ 33268, 33269 }, toPosition.x) and toPosition.y == 31830 and toPosition.z == 10 and player:getStorageValue(Storage.Quest.U8_2.ElementalSpheres.QuestLine) > 0 then
		if not table.contains(spheres[item.itemid], player:getVocation():getBaseId()) then
			return false
		elseif table.contains({ 846, 847 }, target.itemid) then
			player:say("Turn off the machine first.", TALKTYPE_MONSTER_SAY)
			return true
		else
			player:setStorageValue(Storage.Quest.U8_2.ElementalSpheres.MachineGemCount, math.max(1, player:getStorageValue(Storage.Quest.U8_2.ElementalSpheres.MachineGemCount) + 1))
			toPosition:sendMagicEffect(CONST_ME_PURPLEENERGY)
			item:transform(item.itemid, item.type - 1)
			return true
		end
	end
	return false
end

gemDeposit:id(675, 676, 677, 678)
gemDeposit:register()
