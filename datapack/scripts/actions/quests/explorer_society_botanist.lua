-- The Explorer Society Quest: botanist's container (Canary adaptation).
-- Source: Canary actions_botanist.lua (verbatim logic).
-- Engine adaptation (our TFS 1.8): target.itemid -> target:getId(),
-- target.uid -> target:getUniqueId(). No quest-log framework: raw storage
-- logic preserved (Storage.Quest.U7_6.ExplorerSociety, all keys exist in
-- our data/lib/core/storages.lua; zero storage edits).
-- Bindings verified against OUR data/items/items.xml: use-item 4867
-- "botanist's container"; targets 3874 "jungle bells", 3885 "witches
-- cauldron plant", 3878 "giant jungle rose"; transforms 4868/4869/4870
-- (container states); griffinclaw 5658 "blooming griffinclaw" uid 3152
-- (present on our map at (32024, 32830, 4)) -> 5687 "dry griffinclaw",
-- 5937 "griffinclaw container", DruidOutfits.GriffinclawFlower 40785.
-- NOTE: the 4th branch is mission-independent Druid Outfits content
-- piggybacking in Canary's Explorer file; kept verbatim (7.8-era).
local explorerSocietyBotanist = Action()

function explorerSocietyBotanist.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getId() == 3874 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.ThePlantCollection) == 18 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine) == 18 then
		player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.ThePlantCollection, 19)
		player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine, 19)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
		item:transform(4868)
	elseif target:getId() == 3885 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.ThePlantCollection) == 21 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine) == 21 then
		player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.ThePlantCollection, 22)
		player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine, 22)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
		item:transform(4869)
	elseif target:getId() == 3878 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.ThePlantCollection) == 24 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine) == 24 then
		player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.ThePlantCollection, 25)
		player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine, 25)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
		item:transform(4870)
	elseif target:getId() == 5658 and target:getUniqueId() == 3152 and player:getStorageValue(Storage.Quest.U7_8.DruidOutfits.GriffinclawFlower) ~= 1 then --Mission-independent function that uses the same item
		toPosition:sendMagicEffect(CONST_ME_MAGIC_RED)
		item:transform(5937)
		target:transform(5687)
		player:setStorageValue(Storage.Quest.U7_8.DruidOutfits.GriffinclawFlower, 1)
		player:say("You successfully took a sample of the rare griffinclaw flower.", TALKTYPE_MONSTER_SAY)
	end

	return true
end

explorerSocietyBotanist:id(4867)
explorerSocietyBotanist:register()
