-- The Explorer Society Quest: ice delivery (Canary adaptation).
-- Source: Canary actions_icicle.lua (verbatim logic).
-- Engine adaptation (our TFS 1.8): target.itemid -> target:getId().
-- Bindings verified against OUR data/items/items.xml: use-item 4872
-- (Canary: "ice pick"; OURS: "old dwarven pickaxe" -- NAME DIVERGENCE,
-- id exists in both trees, binding is by id so the mechanism functions;
-- whether real 8.6 used the dwarven pickaxe here is a ground-truth
-- question for the coordinator, flagged not blocking); target 4994
-- "ice stalagmite"; reward 4837 "icicle".
-- NOTE: no melt-timer script exists in the Canary quest dir (the 10-min
-- icicle melt is NPC/dialogue scope, not ported here); the branch p1p2
-- icicle binding (id 4856, our "red carpet", target 4995 "big anphora"
-- uid 3000, which is unplaced) is wrong on every axis -- not reused.
local explorerSocietyIcicle = Action()
function explorerSocietyIcicle.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getId() == 4994 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.TheIceDelivery) == 6 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine) == 6 then
		player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.TheIceDelivery, 7)
		player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine, 7)
		player:addItem(4837, 1)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	end
	return true
end

explorerSocietyIcicle:id(4872)
explorerSocietyIcicle:register()
