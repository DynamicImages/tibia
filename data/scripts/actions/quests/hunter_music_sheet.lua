-- Hunter Outfits Quest: music sheets -- learn the four hymn verses (7.8 era).
-- ADAPTED from Canary data-otservbr-global/scripts/quests/hunter_outfits_quest/action_music_sheet.lua
-- (pin fe0f932c, read-only source; original kept in ../originals/).
-- Engine adaptation (TFS 1.8, this tree): storage only. Canary
-- Storage.Quest.U7_8.HunterOutfits.HunterMusicSheet01-04 map 1:1 onto
-- this tree's Storage.Quest.U7_8.HunterOutfits.HunterMusicSheet01-04
-- (= 40788-40791, already in data/lib/core/storages.lua). No new key.
-- Item ids verified in this tree's data/items/items.xml: 6087-6090
-- music sheet (the four verses are also sold in this tree's shops).
-- NOTE on the Canary piano file (action_all_hymn_piano_teleport.lua,
-- aid 33216): NOT staged. This tree already serves it verbatim in
-- data/scripts/actions/quests/a149_singles_actions.lua
-- (hunterPiano33216, same destination (32402, 32794, 9), same effects
-- and same hymn line), and the piano tile (32406, 32794, 9) carries
-- aid 33216 on the map. Staging a duplicate would double-register
-- the aid. The piano mechanism is verified in PROOF.md against the
-- existing handler instead.
-- SERVING-MECHANISM CHECK (conditional candidacy, PASSED): piano
-- served, sheet items exist, sheet storages exist, no serving script
-- for the sheet uses exists in this tree.
-- PROVENANCE: adapted from Canary (modern datapack), NOT real-8.6-verified.
-- MAP STATUS: no map item is involved (inventory item use); provable
-- on the live map as-is with /i items (no stamp).
-- DEPLOY PATH: data/scripts/actions/quests/hunter_music_sheet.lua
local config = {
	[6087] = { storage = Storage.Quest.U7_8.HunterOutfits.HunterMusicSheet01, text = "first" },
	[6088] = { storage = Storage.Quest.U7_8.HunterOutfits.HunterMusicSheet02, text = "second" },
	[6089] = { storage = Storage.Quest.U7_8.HunterOutfits.HunterMusicSheet03, text = "third" },
	[6090] = { storage = Storage.Quest.U7_8.HunterOutfits.HunterMusicSheet04, text = "fourth" },
}

local hunterMusic = Action()
function hunterMusic.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local useItem = config[item.itemid]
	if not useItem then
		return true
	end

	local cStorage = useItem.storage
	if player:getStorageValue(cStorage) ~= 1 then
		player:setStorageValue(cStorage, 1)
		player:sendTextMessage(MESSAGE_GAME_HIGHLIGHT, "You have learned the " .. useItem.text .. " part of a hymn.")
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_RED)
		item:remove(1)
	else
		player:sendTextMessage(MESSAGE_GAME_HIGHLIGHT, "You already know the " .. useItem.text .. " verse of the hymn.")
	end
	return true
end

hunterMusic:id(6087, 6088, 6089, 6090)
hunterMusic:register()
