-- Citizen tiles with temple reset (adapted replacement for
-- data/scripts/movements/others/citizen.lua).
--
-- CORRECTION (gap-aid census 2026-11-03 — this file was first drafted
-- with ours' aid-range binding, which is WRONG for our map; see below):
-- the serving citizen handler binds item 1949 + aid range 30020-30050,
-- but the ONLY tile on our map carrying a citizenship-range aid is
-- (32208, 31134, 7) aid 30032 — the Svargrond ROOF tile, not a citizen
-- tile. The serving handler therefore fires ONLY on the roof tile (a
-- misfire: it grants Svargrond citizenship to anyone stepping there)
-- and NEVER on a real citizen tile. The real citizen tiles carry
-- Canary's UIDs, not ours' aids.
--
-- BINDING (Canary teleport/citizen.lua — ADOPTED, because the tiles
-- exist): stepin on tile UID per town. Full-map census 2026-11-03: all
-- 13 classic-town UIDs present, each on a 1949 tile near that town's
-- temple — 9056 Carlin (32360, 31784, 8), 9057 Thais (32369, 32246, 6),
-- 9058 Venore (32951, 32035, 7), 9059 Ab'Dendriel (32607, 31682, 7),
-- 9060 Kazordoon (32642, 31925, 12), 9061 Darashia (33216, 32455, 2),
-- 9062 Ankrahmun (33195, 32849, 6), 9063 Edron (33210, 31804, 8),
-- 9064 Liberty Bay (32313, 32818, 7), 9065 Port Hope (32595, 32749, 6),
-- 9066 Svargrond (32214, 31133, 5), 9067 Yalahar (32785, 31277, 7),
-- 9068 Farmine (33008, 31493, 11). No movement handler in our tree binds
-- these UIDs today (grep 2026-11-03: only unrelated item-id hits in
-- shops/transforms), so this binding is collision-free.
-- Canary's MODERN rows (9240 Gray Beach, 9510 Rathleton, 9500 Roshamuul,
-- 9515 Issavi) are STRIPPED: 0 tiles carry those UIDs on our map, and
-- those towns are post-8.6.
--
-- BEHAVIOR (Canary — the gap Jared named): setTown + teleport to the
-- town temple + teleport effect + "You are now a citizen of …".
--
-- SVARGROND GATE (Canary, same file): BarbarianTest.Questline < 8
-- refuses citizenship and teleports to the temple instead. Storage key
-- is IDENTICAL in our tree (Storage.Quest.U8_0.BarbarianTest.Questline
-- = 41174, data/lib/core/storages.lua) — zero translation — and the
-- serving crystalserver Sven sets it to 8 at quest completion.
-- Town ids below are ours (Venore 1, Thais 2, Kazordoon 3, Carlin 4,
-- Ab'Dendriel 5, Liberty Bay 7, Port Hope 8, Ankrahmun 9, Darashia 10,
-- Edron 11, Svargrond 12, Yalahar 13, Farmine 14).
--
-- The old aid-range handler must be RETIRED when this file deploys, or
-- it keeps misfiring on the roof tile (32208, 31134, 7). The roof tile
-- itself stays served by quests/a149_singles_movements.lua.
--
-- Era: citizenship + temple teleport is timeless Tibia behavior
-- (pre-8.6); no era risk. The UID stamps are shared-upstream lineage,
-- corroborated by their presence on our own map — not claimed as
-- leak-verified.
--
-- Provenance: UID table + temple teleport + Svargrond gate from Canary
-- teleport/citizen.lua; town ids from our town table; storage key
-- confirmed identical in our tree; modern rows stripped by era rule.

local citizen = MoveEvent()
local config = {
	[9056] = 4, -- Carlin
	[9057] = 2, -- Thais
	[9058] = 1, -- Venore
	[9059] = 5, -- Ab'Dendriel
	[9060] = 3, -- Kazordoon
	[9061] = 10, -- Darashia
	[9062] = 9, -- Ankrahmun
	[9063] = 11, -- Edron
	[9064] = 7, -- Liberty Bay
	[9065] = 8, -- Port Hope
	[9066] = 12, -- Svargrond
	[9067] = 13, -- Yalahar
	[9068] = 14, -- Farmine
}

function citizen.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local townId = config[item.uid]
	if not townId then
		return true
	end
	local town = Town(townId)
	if not town then
		return true
	end
	if townId == 12 and player:getStorageValue(Storage.Quest.U8_0.BarbarianTest.Questline) < 8 then
		player:sendTextMessage(MESSAGE_GAME_HIGHLIGHT, "You first need to absolve the Barbarian Test Quest to become citizen!")
		player:teleportTo(town:getTemplePosition())
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		return true
	end
	player:setTown(town)
	player:teleportTo(town:getTemplePosition())
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You are now a citizen of " .. town:getName() .. ".")
	return true
end
citizen:type("stepin")
for uid in pairs(config) do
	citizen:uid(uid)
end
citizen:register()
