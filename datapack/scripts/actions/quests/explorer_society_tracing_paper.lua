-- The Explorer Society Quest: rune writings (Canary adaptation).
-- Source: Canary actions_tracing_paper.lua (verbatim logic).
-- Engine adaptation (our TFS 1.8): target.itemid -> target:getId(),
-- target.uid -> target:getUniqueId().
-- Bindings verified against OUR data/items/items.xml: use-item 4842
-- "sheet of tracing paper"; target 2199 "obelisk" uid 3010 -- PRESENT
-- on our map at (32754, 32559, 9) (branch and live scans agree);
-- transform 4843 "sheet of tracing paper" (traced state).
-- No serving handler binds uid 3010; no conflict.
local explorerSocietyPaper = Action()
function explorerSocietyPaper.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getId() == 2199 and target:getUniqueId() == 3010 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.TheRuneWritings) == 42 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine) == 42 then
		player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.TheRuneWritings, 43)
		player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine, 43)
		item:transform(4843)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	end
	return true
end

explorerSocietyPaper:id(4842)
explorerSocietyPaper:register()
