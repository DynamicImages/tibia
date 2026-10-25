-- Holy Shrines archway portals (8.6 enchanting era) — PORT from orts2.
--
-- Source: research-inputs/orts2/data/scripts/movements/teleports/shrines_portal.lua
-- (10.98 lineage; only the archway-teleport implementation found in any shelf
-- pack). Ported to this fork's RevScript dialect (MoveEvent, :type("stepin"),
-- :uid/:aid, :register) — same shape as data/scripts/movements/others/citizen.lua.
--
-- Mechanic (TibiaWiki, Holy Shrines / Earth Archway): every city has a
-- teleporter hallway of four archways (ice, earth, fire, energy). A PREMIUM
-- player of level 30+ steps on an archway and is teleported to one of the
-- two shrines of that element; druids reach ice/earth shrines, sorcerers
-- energy/fire shrines (gems are enchanted at the shrine: raw gem + 300 mana).
--
-- DELIBERATE DEVIATIONS FROM ORTS2 (read before deploying):
-- 1. PREMIUM GATE ADDED. orts2 checks vocation + level only; the wiki mechanic
--    is premium players level 30+. player:isPremium() is native here
--    (data/scripts/creaturescripts/others/player_login_logout.lua:27).
--    If the deploy lead wants orts2-exact behaviour, delete the isPremium
--    clause — but that lets free players use a premium mechanic.
-- 2. NIL GUARD ADDED. orts2 indexes portal.vocation without checking portal;
--    safe only because registration binds exactly the table's uids. The guard
--    costs nothing and survives a future mis-stamp.
-- 3. UID RANGE EXTENDED. The brief cited 9069-9108 (10 towns); the orts2 file
--    holds TWELVE towns (9069-9116, through Svargrond 9109-9112 and Yalahar
--    9113-9116). All twelve are ported; the stamp list covers all twelve.
-- 4. DESTINATIONS ARE ORTS2'S VERBATIM — see the verification note below.
--    They are shared by every town (one ice, one earth, one fire, one
--    electric destination for the whole map).
--
-- VERIFICATION NOTE (map-prep survey, 2026-10-25, /tmp copies only):
-- Each destination tile was checked on OUR map copy with the trusted OTBM
-- reader (tools/npc-pipeline/otbm_stamp.py). Results are in map-prep/
-- REPORT.md §1.3 — read them before deploying: a destination that lands on
-- open ground still teleports (mechanics work), but it is not a proven
-- shrine room. Do NOT re-point destinations on a guess; if a destination
-- is wrong, the shrine-room research is its own task.
--
-- STORAGES 10017-10028: free in this tree (no hit in
-- data/lib/core/storages.lua). They are per-town return markers, set on entry
-- and cleared on exit — never read by any other script.
-- AID 9117 (return portal): no hit in data/scripts or data/lib — free.
-- UIDs 9069-9116: no UID binding in data/scripts or data/lib (the 9069/9070
-- hits in flower_pot.lua are ITEM ids, not uids) — free as uids.
-- VOCATION constants: VOCATION_SORCERER = 1, VOCATION_DRUID = 2 (src/enums.h).
-- getVocation():getBase():getId() is native here (party share-experience,
-- monster spells use it).

local portals = {
	-- Carlin
	[9069] = { position = Position(32192, 31419, 2), vocation = VOCATION_DRUID, storage = 10017 }, -- ice
	[9070] = { position = Position(32972, 32227, 7), vocation = VOCATION_DRUID, storage = 10017 }, -- earth
	[9071] = { position = Position(32911, 32336, 15), vocation = VOCATION_SORCERER, storage = 10017 }, -- fire
	[9072] = { position = Position(33059, 32716, 5), vocation = VOCATION_SORCERER, storage = 10017 }, -- electric

	-- Thais
	[9073] = { position = Position(32192, 31419, 2), vocation = VOCATION_DRUID, storage = 10018 }, -- ice
	[9074] = { position = Position(32972, 32227, 7), vocation = VOCATION_DRUID, storage = 10018 }, -- earth
	[9075] = { position = Position(32911, 32336, 15), vocation = VOCATION_SORCERER, storage = 10018 }, -- fire
	[9076] = { position = Position(33059, 32716, 5), vocation = VOCATION_SORCERER, storage = 10018 }, -- electric

	-- Venore
	[9077] = { position = Position(32192, 31419, 2), vocation = VOCATION_DRUID, storage = 10019 }, -- ice
	[9078] = { position = Position(32972, 32227, 7), vocation = VOCATION_DRUID, storage = 10019 }, -- earth
	[9079] = { position = Position(32911, 32336, 15), vocation = VOCATION_SORCERER, storage = 10019 }, -- fire
	[9080] = { position = Position(33059, 32716, 5), vocation = VOCATION_SORCERER, storage = 10019 }, -- electric

	-- Ab'Dendriel
	[9081] = { position = Position(32192, 31419, 2), vocation = VOCATION_DRUID, storage = 10020 }, -- ice
	[9082] = { position = Position(32972, 32227, 7), vocation = VOCATION_DRUID, storage = 10020 }, -- earth
	[9083] = { position = Position(32911, 32336, 15), vocation = VOCATION_SORCERER, storage = 10020 }, -- fire
	[9084] = { position = Position(33059, 32716, 5), vocation = VOCATION_SORCERER, storage = 10020 }, -- electric

	-- Kazordoon
	[9085] = { position = Position(32192, 31419, 2), vocation = VOCATION_DRUID, storage = 10021 }, -- ice
	[9086] = { position = Position(32972, 32227, 7), vocation = VOCATION_DRUID, storage = 10021 }, -- earth
	[9087] = { position = Position(32911, 32336, 15), vocation = VOCATION_SORCERER, storage = 10021 }, -- fire
	[9088] = { position = Position(33059, 32716, 5), vocation = VOCATION_SORCERER, storage = 10021 }, -- electric

	-- Darashia
	[9089] = { position = Position(32192, 31419, 2), vocation = VOCATION_DRUID, storage = 10022 }, -- ice
	[9090] = { position = Position(32972, 32227, 7), vocation = VOCATION_DRUID, storage = 10022 }, -- earth
	[9091] = { position = Position(32911, 32336, 15), vocation = VOCATION_SORCERER, storage = 10022 }, -- fire
	[9092] = { position = Position(33059, 32716, 5), vocation = VOCATION_SORCERER, storage = 10022 }, -- electric

	-- Ankrahmun
	[9093] = { position = Position(32192, 31419, 2), vocation = VOCATION_DRUID, storage = 10023 }, -- ice
	[9094] = { position = Position(32972, 32227, 7), vocation = VOCATION_DRUID, storage = 10023 }, -- earth
	[9095] = { position = Position(32911, 32336, 15), vocation = VOCATION_SORCERER, storage = 10023 }, -- fire
	[9096] = { position = Position(33059, 32716, 5), vocation = VOCATION_SORCERER, storage = 10023 }, -- electric

	-- Edron
	[9097] = { position = Position(32192, 31419, 2), vocation = VOCATION_DRUID, storage = 10024 }, -- ice
	[9098] = { position = Position(32972, 32227, 7), vocation = VOCATION_DRUID, storage = 10024 }, -- earth
	[9099] = { position = Position(32911, 32336, 15), vocation = VOCATION_SORCERER, storage = 10024 }, -- fire
	[9100] = { position = Position(33059, 32716, 5), vocation = VOCATION_SORCERER, storage = 10024 }, -- electric

	-- Liberty Bay
	[9101] = { position = Position(32192, 31419, 2), vocation = VOCATION_DRUID, storage = 10025 }, -- ice
	[9102] = { position = Position(32972, 32227, 7), vocation = VOCATION_DRUID, storage = 10025 }, -- earth
	[9103] = { position = Position(32911, 32336, 15), vocation = VOCATION_SORCERER, storage = 10025 }, -- fire
	[9104] = { position = Position(33059, 32716, 5), vocation = VOCATION_SORCERER, storage = 10025 }, -- electric

	-- Port Hope
	[9105] = { position = Position(32192, 31419, 2), vocation = VOCATION_DRUID, storage = 10026 }, -- ice
	[9106] = { position = Position(32972, 32227, 7), vocation = VOCATION_DRUID, storage = 10026 }, -- earth
	[9107] = { position = Position(32911, 32336, 15), vocation = VOCATION_SORCERER, storage = 10026 }, -- fire
	[9108] = { position = Position(33059, 32716, 5), vocation = VOCATION_SORCERER, storage = 10026 }, -- electric

	-- Svargrond
	[9109] = { position = Position(32192, 31419, 2), vocation = VOCATION_DRUID, storage = 10027 }, -- ice
	[9110] = { position = Position(32972, 32227, 7), vocation = VOCATION_DRUID, storage = 10027 }, -- earth
	[9111] = { position = Position(32911, 32336, 15), vocation = VOCATION_SORCERER, storage = 10027 }, -- fire
	[9112] = { position = Position(33059, 32716, 5), vocation = VOCATION_SORCERER, storage = 10027 }, -- electric

	-- Yalahar
	[9113] = { position = Position(32192, 31419, 2), vocation = VOCATION_DRUID, storage = 10028 }, -- ice
	[9114] = { position = Position(32972, 32227, 7), vocation = VOCATION_DRUID, storage = 10028 }, -- earth
	[9115] = { position = Position(32911, 32336, 15), vocation = VOCATION_SORCERER, storage = 10028 }, -- fire
	[9116] = { position = Position(33059, 32716, 5), vocation = VOCATION_SORCERER, storage = 10028 }, -- electric
}

local shrinesPortal = MoveEvent()

function shrinesPortal.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	local portal = portals[item.uid]
	if not portal then
		return true
	end

	if player:getVocation():getBase():getId() ~= portal.vocation or player:getLevel() < 30 or not player:isPremium() then
		player:teleportTo(fromPosition, true)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		player:say("Only " .. (portal.vocation == 1 and "Sorcerers" or "Druids") .. " of level 30 or higher may enter this portal.", TALKTYPE_MONSTER_SAY)
		return true
	end

	player:teleportTo(portal.position)
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	player:setStorageValue(portal.storage, 1)
	return true
end

shrinesPortal:type("stepin")

for index, _ in pairs(portals) do
	shrinesPortal:uid(index)
end

shrinesPortal:register()

local config = {
	{ storageKey = 10017, teleportPosition = Position(32360, 31781, 9) }, -- Carlin
	{ storageKey = 10018, teleportPosition = Position(32369, 32242, 6) }, -- Thais
	{ storageKey = 10019, teleportPosition = Position(32958, 32077, 5) }, -- Venore
	{ storageKey = 10020, teleportPosition = Position(32681, 31686, 2) }, -- Ab'Dendriel
	{ storageKey = 10021, teleportPosition = Position(32646, 31925, 11) }, -- Kazordoon
	{ storageKey = 10022, teleportPosition = Position(33230, 32392, 5) }, -- Darashia
	{ storageKey = 10023, teleportPosition = Position(33130, 32815, 4) }, -- Ankrahmun
	{ storageKey = 10024, teleportPosition = Position(33266, 31835, 9) }, -- Edron
	{ storageKey = 10025, teleportPosition = Position(32337, 32837, 8) }, -- Liberty Bay
	{ storageKey = 10026, teleportPosition = Position(32628, 32743, 4) }, -- Port Hope
	{ storageKey = 10027, teleportPosition = Position(32213, 31132, 8) }, -- Svargrond
	{ storageKey = 10028, teleportPosition = Position(32786, 31245, 5) }, -- Yalahar
}

local shrinesPortalOut = MoveEvent()

function shrinesPortalOut.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	for i = 1, #config do
		local entry = config[i]
		if player:getStorageValue(entry.storageKey) >= 1 then
			player:teleportTo(entry.teleportPosition)
			entry.teleportPosition:sendMagicEffect(CONST_ME_TELEPORT)
			player:setStorageValue(entry.storageKey, 0)
			return true
		end
	end

	player:teleportTo(player:getTown():getTemplePosition())
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

shrinesPortalOut:type("stepin")
shrinesPortalOut:aid(9117)
shrinesPortalOut:register()
