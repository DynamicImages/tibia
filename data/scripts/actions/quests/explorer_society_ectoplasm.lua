-- The Explorer Society Quest: ectoplasm collection (Canary adaptation).
-- Source: Canary scripts/quests/others/actions_ectoplasm_container.lua
-- (verbatim logic). Engine adaptation (our TFS 1.8): target.itemid ->
-- target:getId() (not needed here — the branches key on target.actionid
-- and target.itemid == 4094; our engine exposes target.actionid as in
-- Canary and target:getId() for the item id).
-- Two branches, one use-item (4852 "ectoplasm container"):
-- * TibiaTales IntoTheBonePit (actionid 4206): needs IntoTheBonePit == 1,
--   sets 2, transforms the container to 131, removes the target.
--   Our tree HAS Storage.Quest.U8_1.TibiaTales.IntoTheBonePit (41477).
-- * Explorer Society (target 4094 or 5993, both named "remains of a
--   ghost"): needs TheEctoplasm 45 / QuestLine 45, sets 46/46,
--   transforms the container to 4853 (filled), removes the target.
--   CORRECTION (2026-11-10): Canary targets ONLY 4094 — but NO monster
--   in our tree (or Canary's) leaves a 4094 corpse: the Ghost's corpse
--   is 5993 in ours, in Canary's ghost.lua, and in BOTH 8.6-era packs
--   (OTG + angelion ghost.lua = 5993; 4094 does not even exist in their
--   items.xml). Canary's 4094 branch can never fire. The 5993 branch is
--   the 8.6-correct one; 4094 is kept as a harmless Canary-faithful
--   alternative.
local explorerSocietyEctoplasm = Action()
function explorerSocietyEctoplasm.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target.actionid == 4206 then
		if player:getStorageValue(Storage.Quest.U8_1.TibiaTales.IntoTheBonePit) ~= 1 then
			return false
		end
		player:setStorageValue(Storage.Quest.U8_1.TibiaTales.IntoTheBonePit, 2)
		item:transform(131)
		target:remove()
		toPosition:sendMagicEffect(CONST_ME_POFF)
	elseif target:getId() == 4094 or target:getId() == 5993 then
		if player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.TheEctoplasm) == 45 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine) == 45 then
			player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.TheEctoplasm, 46)
			player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine, 46)
			toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
			item:transform(4853)
			target:remove()
		end
	end
	return true
end

explorerSocietyEctoplasm:id(4852)
explorerSocietyEctoplasm:register()
