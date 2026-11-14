-- The Isle of Evil Quest: mechanical fishing in the Yalahar sewers.
-- Ported 2026-11-14 (quest hourly run 97) from the 8.6 Questlog pack
-- (data/actions/scripts/tools/mechanical_fishing.lua), translated to the
-- modern Action() API. Crystalserver's modern mechanical_fishing.lua
-- corroborates the sewer zone and the skeleton-zap hazard; ORTS2
-- corroborates that the rod only works in the sewers.
--
-- 8.6 behaviour (Questlog pack):
--   * The rod only works inside the Yalahar sewers
--     (32736,31142,7)-(32856,31297,7); outside the zone it does nothing.
--     CORRECTED 2026-11-14 (run 97): the pack script says z=8, but BOTH
--     maps put the sewer water at z=7 -- the pack's own world.otbm
--     (60 water tiles in-zone at z=7, 0 at z=8) and our World.otbm
--     (live-verified: "shallow water" 6639 at 32810,31166,7). The z=8
--     in the pack script (and crystalserver's copy) is a shared script
--     error, not the map: cross-pack agreement is circulation, the maps
--     are the ground truth.
--   * In the zone, each use has a 50% chance to zap the fisher: skeleton
--     outfit + 35 energy damage, "Yikes! That DID hurt!"
--   * The catch uses the 8.6 skill formula; a successful catch consumes
--     1 nail (953) and grants a mechanical fish (9307); fishing skill
--     tries are granted on a catch only.
--   * If Questline (Storage.Quest.U8_5.TheIsleOfEvil.Questline, 42504)
--     == 3, the catch sets QuestCounter (42510) = 4
--     (pack: 100000 == 3 -> 100063 = 4).
--
-- Map note (OTBM scan + live verify 2026-11-14): the sewer channels
-- carry both 4597-4602 and 6639-6650 ("shallow water", live-verified at
-- 32810,31166,7), so the list below is the pack's list minus 493
-- (wooden floor in our set) and 4608 (grass in our set), plus 6639-6650.
-- The pack's 10499 loot branch is NOT ported: 10499 does not exist in
-- our items.xml (single-source, no corroboration).
local waterIds = {
	622, 629, 630, 631, 632, 633, 634,
	4597, 4598, 4599, 4600, 4601, 4602,
	4609, 4610, 4611, 4612, 4613, 4614, 4625,
	6639, 6640, 6641, 6642, 6643, 6644, 6645, 6646, 6647, 6648, 6649, 6650,
}

local sewersFrom = Position(32736, 31142, 7)
local sewersTo = Position(32856, 31297, 7)

local SKELETON_ZAP_CHANCE = 50 -- %, per use in the sewers (Questlog pack)
local SKELETON_ZAP_DAMAGE = 35
local SKELETON_OUTFIT = { lookType = 33 }
local SKELETON_OUTFIT_DURATION = 4000 -- ms (pack: 200; crystalserver: 4000)

local function revertOutfit(playerId, outfit)
	local player = Player(playerId)
	if player then
		player:setOutfit(outfit)
	end
end

local mechanicalFishing = Action()

function mechanicalFishing.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not player:getPosition():isInRange(sewersFrom, sewersTo) then
		return true
	end

	if math.random(100) <= SKELETON_ZAP_CHANCE then
		local previousOutfit = player:getOutfit()
		player:addHealth(-SKELETON_ZAP_DAMAGE)
		toPosition:sendMagicEffect(CONST_ME_ENERGYHIT)
		player:say("Yikes! That DID hurt!", TALKTYPE_MONSTER_SAY)
		player:setOutfit(SKELETON_OUTFIT)
		addEvent(revertOutfit, SKELETON_OUTFIT_DURATION, player:getId(), previousOutfit)
	end

	if not table.contains(waterIds, target.itemid) then
		return false
	end

	toPosition:sendMagicEffect(CONST_ME_LOSEENERGY)

	local tile = Tile(player:getPosition())
	if tile and tile:hasFlag(TILESTATE_PROTECTIONZONE) then
		return true
	end

	local skill = player:getEffectiveSkillLevel(SKILL_FISHING)
	if math.random(1, 100 + math.floor(skill / 10)) < skill then
		if not player:removeItem(953, 1) then
			return true
		end
		if player:getStorageValue(Storage.Quest.U8_5.TheIsleOfEvil.Questline) == 3 then
			player:setStorageValue(Storage.Quest.U8_5.TheIsleOfEvil.QuestCounter, 4)
		end
		player:addItem(9307, 1)
		player:addSkillTries(SKILL_FISHING, 1)
		player:say("You have caught one of the elusive mechanical fishes!", TALKTYPE_MONSTER_SAY)
	end
	return true
end

mechanicalFishing:id(9306)
mechanicalFishing:allowFarUse(true)
mechanicalFishing:register()
