-- The Explorer Society Quest: butterfly conservation kit (Canary adaptation).
-- Source: Canary actions_butterfly.lua (verbatim logic).
-- Engine adaptation (our TFS 1.8): target.itemid -> target:getId().
-- Bindings verified against OUR data/items/items.xml: use-item 4863
-- "butterfly conservation kit"; targets 4992 / 4993 / 4991 "exotic
-- butterfly" (corpses); transforms 4864/4865/4866 (kit states).
-- Monster check: our data/monsters/quests/the_explorer_society/ serves
-- blue_butterfly (corpse 4993) and red_butterfly (corpse 4991), both
-- spawned; NO purple butterfly monster is served, so the 4992 branch is
-- unprovable by hunting (see PROOF.md). CONFLICT (deploy blocker):
-- serving bone_pit_ectoplasm.lua also binds :id(4863); our engine keeps
-- the FIRST-registered action (src/actions.cpp emplace), so deploying
-- this file alongside bone_pit_ectoplasm.lua leaves one of them dead.
local explorerSocietyButterfly = Action()
function explorerSocietyButterfly.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getId() == 4992 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.TheButterflyHunt) == 9 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine) == 9 then
		player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.TheButterflyHunt, 10)
		player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine, 10)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
		item:transform(4864)
		target:remove()
	elseif target:getId() == 4993 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.TheButterflyHunt) == 12 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine) == 12 then
		player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.TheButterflyHunt, 13)
		player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine, 13)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
		item:transform(4865)
		target:remove()
	elseif target:getId() == 4991 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.TheButterflyHunt) == 15 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine) == 15 then
		player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.TheButterflyHunt, 16)
		player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine, 16)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
		item:transform(4866)
		target:remove()
	end
	return true
end

explorerSocietyButterfly:id(4863)
explorerSocietyButterfly:register()
