-- Elemental Spheres Quest: team lever (Edron academy, z10 -> boss room, z12).
-- Source: canary-src @ fe0f932c (v3.6.1 pin),
--   data-otservbr-global/scripts/quests/elemental_spheres/actions_lever.lua
--   (verbatim copy under originals/actions_lever.lua).
-- Adaptation for TFS 1.8: NONE. Storage family
-- Storage.Quest.U8_2.ElementalSpheres (QuestLine 41651, BossRoom 41654)
-- already exists in our data/lib/core/storages.lua with identical values,
-- and every API used here (Tile:getTopCreature, getVocation:getBaseId,
-- getItemCount, getStorageValue, teleportTo, sendMagicEffect, transform)
-- is already used by serving scripts.
-- WINDOW NOTE (CONDITIONAL, map-blocked): no switch with uid 1010 exists
-- on our branch map (full-map uid scan 2026-11-02: zero hits for 1010,
-- and the wide academy z10 scan shows no switch at all near the stands).
-- This file is delivered bound to Canary's uid 1010 and is NOT prover-
-- proven: without a uid-1010 item onUse can never fire in-game. The
-- window must stamp the team switch on the real map (position unknown
-- from Canary's files -- Canary's main map is not in canary-src) adjacent
-- to the stands, then prove this file on the stamped map. Do NOT stage
-- alongside any other :uid(1010) binding.
-- Behaviour (Canary-verbatim): the user must stand at (33270, 31835, 10);
-- the boss room must be empty (no spectators in 30x30 around
-- (33268, 31836, 12) and BossRoom <= 0); one player of each vocation must
-- stand on the four stands holding the vocation rare item (sorcerer 946,
-- druid 947, knight 948, paladin 942) with QuestLine >= 1. All four are
-- then teleported to the boss-room floor (z12). First use on a 2772
-- switch transforms it to 2772 (no-op guard, Canary-verbatim); later uses
-- flip 2772 -> 2773.
local config = {
	{
		position = Position(33268, 31833, 10),
		itemid = 946,
		toPosition = Position(33268, 31833, 12),
		vocationId = VOCATION.BASE_ID.SORCERER,
	},
	{
		position = Position(33268, 31838, 10),
		itemid = 947,
		toPosition = Position(33267, 31838, 12),
		vocationId = VOCATION.BASE_ID.DRUID,
	},
	{
		position = Position(33266, 31835, 10),
		itemid = 948,
		toPosition = Position(33265, 31835, 12),
		vocationId = VOCATION.BASE_ID.KNIGHT,
	},
	{
		position = Position(33270, 31835, 10),
		itemid = 942,
		toPosition = Position(33270, 31835, 12),
		vocationId = VOCATION.BASE_ID.PALADIN,
	},
}

local elementalSpheresLever = Action()
function elementalSpheresLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item.itemid ~= 2772 then
		item:transform(2772)
		return true
	end

	if player:getPosition() ~= Position(33270, 31835, 10) then
		return false
	end

	local spectators = Game.getSpectators(Position(33268, 31836, 12), false, true, 30, 30, 30, 30)
	if #spectators > 0 or Game.getStorageValue(Storage.Quest.U8_2.ElementalSpheres.BossRoom) > 0 then
		player:say("Wait for the current team to exit.", TALKTYPE_MONSTER_SAY, false, 0, Position(33268, 31835, 10))
		return true
	end

	local players = {}
	for i = 1, #config do
		local creature = Tile(config[i].position):getTopCreature()
		if not creature or not creature:isPlayer() then
			player:say("You need one player of each vocation having completed the Elemental Spheres quest and also carrying the elemental rare item.", TALKTYPE_MONSTER_SAY, false, 0, Position(33268, 31835, 10))
			return true
		end

		local vocationId = creature:getVocation():getBaseId()
		if vocationId ~= config[i].vocationId or creature:getItemCount(config[i].itemid) < 1 or creature:getStorageValue(Storage.Quest.U8_2.ElementalSpheres.QuestLine) < 1 then
			player:say("You need one player of each vocation having completed the Elemental Spheres quest and also carrying the elemental rare item.", TALKTYPE_MONSTER_SAY, false, 0, Position(33268, 31835, 10))
			return true
		end

		players[#players + 1] = creature
	end

	for i = 1, #players do
		players[i]:teleportTo(config[i].toPosition)
		config[i].position:sendMagicEffect(CONST_ME_TELEPORT)
		config[i].toPosition:sendMagicEffect(CONST_ME_TELEPORT)
	end

	item:transform(item.itemid + 1)
	return true
end

elementalSpheresLever:uid(1010)
elementalSpheresLever:register()
