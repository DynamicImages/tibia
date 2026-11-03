-- To Blind the Enemy Quest: mirror on the scrying crystal ball (8.10 era).
-- ADAPTED from Canary data-otservbr-global/scripts/quests/to_blind_the_enemy_quest/mirror.lua
-- (pin fe0f932c, read-only source; original kept in ../originals/).
-- Engine adaptation (TFS 1.8, this tree):
--   * Storage: Canary Storage.Quest.U8_1.ToBlindTheEnemy.Questline maps
--     by NAME onto this tree's Storage.Quest.U8_1.ToBlindTheEnemy.Questline
--     (= 41487, already in data/lib/core/storages.lua). No new key.
--   * Canary falls back to onUseMirror(...) for non-quest uses; that
--     helper exists nowhere in this tree (or in the Canary source tree
--     -- it is a Canary-engine global), so the fallback is dropped: a
--     use that does not meet the quest gate is a no-op returning true.
--     The quest branch itself is Canary-verbatim (remove the 132,
--     MAGIC_POWDER, Questline 1 -> 2, "KABOOM !!", mirror consumed).
--   * The 60 s revertItem is kept verbatim even though it is a no-op in
--     practice: it looks up item 132 on the tile after the item was
--     removed, so it finds nothing to transform. Flagged, not redesigned.
-- Item ids verified in this tree's data/items/items.xml: 3463 mirror,
-- 132 orb (Canary's "scrying crystal ball" -- same id, our name "orb").
-- PROVENANCE: adapted from Canary (modern datapack), NOT real-8.6-verified.
-- MAP STATUS (2026-11-03 OTBM scan of branch data/world/World.otbm):
-- NO tile carries item 132 with aid 4001 (the two aid-4001 tiles hold
-- 1632 closed door and 431 stone tile). Prover proof used a
-- prover-map-only stamp (item 132 + aid 4001 fixture, restored at
-- close); the staged file is deploy-ready, the MAP placement is the
-- open item. (Branch aid-4001 movement poiStone4001 is a different
-- event type and does not conflict with this Action's target check.)
-- DEPLOY PATH: data/scripts/actions/quests/blind_enemy_mirror.lua
local mirror = Action()

local function revertItem(position, itemId)
	local item = Tile(position):getItemById(itemId)
	if item then
		item:transform(itemId)
	end
end

function mirror.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.Quest.U8_1.ToBlindTheEnemy.Questline) == 1 then
		if target:getActionId() == 4001 and target.itemid == 132 then
			local itemToRemove = Tile(toPosition):getItemById(132)
			if itemToRemove then
				itemToRemove:remove()
				toPosition:sendMagicEffect(CONST_ME_MAGIC_POWDER)
				player:setStorageValue(Storage.Quest.U8_1.ToBlindTheEnemy.Questline, 2)
				player:say("KABOOM !!", TALKTYPE_MONSTER_SAY, false, player, toPosition)
				addEvent(revertItem, 60 * 1000, toPosition, 132)
				item:remove(1)
			end

			return true
		end
	end

	return true
end

mirror:id(3463)
mirror:register()
