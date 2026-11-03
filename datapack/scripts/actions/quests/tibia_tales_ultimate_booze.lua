-- Tibia Tales: Ultimate Booze Quest -- fill the empty beer bottle (8.10 era).
-- ADAPTED from Canary data-otservbr-global/scripts/quests/tibia_tales/actions_ultimate_booze_beer_bottle.lua
-- (pin fe0f932c, read-only source; original kept in ../originals/).
-- Engine adaptation (TFS 1.8, this tree): storage only. Canary
-- Storage.Quest.U8_1.TibiaTales.UltimateBoozeQuest maps by NAME onto
-- this tree's Storage.Quest.U8_1.TibiaTales.UltimateBoozeQuest (= 41473,
-- already in data/lib/core/storages.lua). No new key. The say form
-- (5 args, target 0) is used in-tree (cf. dolls.lua) and kept verbatim.
-- Item ids verified in this tree's data/items/items.xml: 138 empty
-- beer bottle, 136 beer bottle, 5538 cask of brown ale. Note the fill
-- itself (remove 138, add 136) is NOT gated on storage -- only the
-- 1 -> 2 advance is; that matches Canary exactly.
-- PROVENANCE: adapted from Canary (modern datapack), NOT real-8.6-verified.
-- MAP STATUS: no map item is involved (inventory item used on a cask);
-- the cask id exists in items.xml. Provable on the live map as-is with
-- /i items (no stamp).
-- DEPLOY PATH: data/scripts/actions/quests/tibia_tales_ultimate_booze.lua
local ultimateBoozer = Action()
function ultimateBoozer.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target.itemid ~= 5538 then
		return false
	end

	if player:getStorageValue(Storage.Quest.U8_1.TibiaTales.UltimateBoozeQuest) == 1 then
		player:setStorageValue(Storage.Quest.U8_1.TibiaTales.UltimateBoozeQuest, 2)
	end
	player:removeItem(138, 1)
	player:addItem(136, 1)
	player:say("GULP, GULP, GULP", TALKTYPE_MONSTER_SAY, false, 0, toPosition)
	toPosition:sendMagicEffect(CONST_ME_SOUND_YELLOW)
	return true
end

ultimateBoozer:id(138)
ultimateBoozer:register()
