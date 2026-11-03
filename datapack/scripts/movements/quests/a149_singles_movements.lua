-- A149 B6 — Singles (movements)
-- Aids: 2070, 4246, 5555, 7813, 30032 (stepins), 60999 (removeitem)
-- Sources (mechanisms paraphrased):
--   * research-inputs/orts2 data/scripts/movements/quests/the_explorer_society.lua (2070)
--   * research-inputs/orts2 data/scripts/movements/quests/draconia.lua (4246, mechanism via port notes)
--   * research-inputs/orts2 data/scripts/movements/quests/sorcerer_thais.lua (5555)
--   * research-inputs/orts2 data/scripts/movements/quests/magician_quarter.lua (7813, via port notes)
--   * research-inputs/orts2 data/scripts/movements/teleports/svargrond_citizen.lua (30032)
--   * research-inputs/orts2 data/scripts/movements/others/demon_parchment.lua (60999)
-- Fork translations (all by NAME against fork items.xml, Batch 1 method):
--   * 2070 helmets: orts2 {5461, 12541, 15408} = helmet of the deep,
--     helmet of the deep (duplicate id), depth galea. Fork has ONE
--     helmet of the deep (5460); depth galea does not exist on the fork.
--     Port uses {5460} + flags the missing depth-galea equivalent.
--   * 4246 sacrifice: orts2 2319 = dragonfetish; fork dragonfetish =
--     3206 (fork 2319 is a small table). Port checks 3206. The actual
--     tile (32816, 31601, 9) contents are unread — prover confirms.
--   * 7813 soils: orts2 {8298, 8299, 8302, 8303} = natural / glimmering /
--     iced / energy soil; fork equivalents are 940 / 941 / 944 / 945
--     (same names). The removeItem or-chain assumes fork removeItem
--     returns falsy on failure (standard TFS boolean) — prover verifies.
--   * 30032 key: orts2 PlayerStorageKeys.BarbarianTest.Mission03 ->
--     fork Storage.BarbarianTest.Mission03 = 600005, the family the
--     serving Sven NPC sets (to 1 and 3). Say text keeps orts2's
--     "a honorary" wording verbatim (pack script content).
--   * 2026-11-03 KEY ALIGNMENT (staged, prover-proven): the SERVING Sven
--     is crystalserver/quests/sven.lua, which writes ONLY the U8_0 family
--     (Questline 41174, Mission03 41177) — it never touches flat 600005,
--     and its mammoth branch never set Mission03=3 at all (legacy did).
--     This handler therefore reads the U8_0 key the serving Sven actually
--     sets (mammoth branch fixed alongside to set 41177=3). No serving
--     path ever produced flat 600005==3, so the U8_0 read breaks nothing
--     reachable and opens the intended path.
--   * 60999 parchment: our map's parchment is 2819 (orts2 recreates 1953;
--     the tile at (33063, 31624, 15) holds coffin 2474 + parchment 2819
--     aid 60999). Recreate uses 2819 + the seal text. Demon corners:
--     3 of 4 read as empty tile nodes (only (33066, 31623, 15) holds
--     item 4661) — spawns ported faithfully, prover confirms monsters
--     stand on empty nodes.
-- 5555 POSITION GATING: only the Thais pair (32300, 32267, 7) and
-- (32300, 32268, 7) (glowing switches 10145 aid 5555) is bound here. The
-- isolated test-room pair at (340, 248, 7) / (341, 248, 7) (metal
-- fittings 5774/5773 + switches aid 5555) stays inert — it is a test
-- fragment, not a guild entrance. Destination (32308, 32267, 7) reads as
-- a single empty tile inside the populated guild interior (mapper item).
-- One MoveEvent per aid.

-- 2070: Calassa dive. Head-slot helmet of the deep (5460) required.
local calassa2070 = MoveEvent()
function calassa2070.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local headItem = player:getSlotItem(CONST_SLOT_HEAD)
	local headId = headItem and headItem:getId() or 0
	if headId == 5460 then
		local destination = Position(31914, 32713, 12)
		player:teleportTo(destination)
		destination:sendMagicEffect(CONST_ME_WATERSPLASH)
		destination:sendMagicEffect(CONST_ME_LOSEENERGY)
		player:say("You enter the realm of Calassa.", TALKTYPE_MONSTER_SAY)
	else
		player:teleportTo(fromPosition)
		fromPosition:sendMagicEffect(CONST_ME_TELEPORT)
		player:say("You must wear an underwater exploration helmet in order to dive.", TALKTYPE_MONSTER_SAY)
	end
	return true
end
calassa2070:aid(2070)
calassa2070:register()

-- 4246: Draconia escape. TELEPORT at the stepin tile first; with a
-- dragonfetish sacrifice (3206) on (32816, 31601, 9), remove it, clear
-- Dragonfetish if 1, and exit to (32701, 31639, 6); otherwise exit to
-- (32818, 31599, 9). TELEPORT at the destination either way.
local draconiaEscape4246 = MoveEvent()
function draconiaEscape4246.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	position:sendMagicEffect(CONST_ME_TELEPORT)
	local destination = Position(32818, 31599, 9)
	local sacrificeTile = Tile(Position(32816, 31601, 9))
	local sacrifice = sacrificeTile and sacrificeTile:getItemById(3206)
	if sacrifice then
		sacrifice:remove()
		if player:getStorageValue(Storage.Dragonfetish) == 1 then
			player:setStorageValue(Storage.Dragonfetish, 0)
		end
		destination = Position(32701, 31639, 6)
	end
	player:teleportTo(destination)
	destination:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
draconiaEscape4246:aid(4246)
draconiaEscape4246:register()

-- 5555: Thais sorcerer guild entrance, position-gated (see header).
-- Sorcerers pass freely; everyone else is teleported + MAGIC_BLUE.
local sorcererGuild5555 = MoveEvent()
function sorcererGuild5555.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if not (position.z == 7 and position.x == 32300 and (position.y == 32267 or position.y == 32268)) then
		return true
	end
	if player:getVocation():getBase():getId() == VOCATION_SORCERER then
		return true
	end
	local destination = Position(32308, 32267, 7)
	player:teleportTo(destination)
	destination:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	return true
end
sorcererGuild5555:aid(5555)
sorcererGuild5555:register()

-- 7813: Magician Quarter gates, dispatched on fromPosition.y (orts2's
-- geometry: the approach row selects the branch).
local magicianSoils = { 940, 941, 944, 945 }
local function hasSoil(player)
	for _, soilId in ipairs(magicianSoils) do
		if player:removeItem(soilId, 1) then
			return true
		end
	end
	return false
end
local magicianQuarter7813 = MoveEvent()
function magicianQuarter7813.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local fromY = fromPosition.y
	if fromY == 31077 then
		local destination = Position(32908, 31081, 7)
		player:teleportTo(destination)
		destination:sendMagicEffect(CONST_ME_ENERGYHIT)
	elseif fromY == 31080 then
		if hasSoil(player) then
			local destination = Position(32908, 31076, 7)
			player:teleportTo(destination)
			destination:sendMagicEffect(CONST_ME_ENERGYHIT)
		else
			player:teleportTo(Position(32908, 31081, 7))
			player:say("You may not enter without a sacrifice of elemental soil.", TALKTYPE_MONSTER_SAY)
		end
	elseif fromY == 31081 then
		if hasSoil(player) then
			local destination = Position(32908, 31085, 7)
			player:teleportTo(destination)
			destination:sendMagicEffect(CONST_ME_HITBYFIRE)
		else
			player:teleportTo(Position(32906, 31080, 7))
			player:say("You may not enter without a sacrifice of elemental soil.", TALKTYPE_MONSTER_SAY)
		end
	elseif fromY == 31084 then
		local destination = Position(32906, 31080, 7)
		player:teleportTo(destination)
		destination:sendMagicEffect(CONST_ME_HITBYFIRE)
	end
	return true
end
magicianQuarter7813:aid(7813)
magicianQuarter7813:register()

-- 30032: Svargrond citizen roof. Honorary barbarians (Mission03 == 3)
-- reach the roof (32212, 31131, 5); everyone else is sent to
-- (32210, 31134, 7) with the Jarl line. EAST + TELEPORT either way.
-- Key: Storage.Quest.U8_0.BarbarianTest.Mission03 (41177), the key the
-- SERVING (crystalserver) Sven sets — see header note above.
local svargrondCitizen30032 = MoveEvent()
function svargrondCitizen30032.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(Storage.Quest.U8_0.BarbarianTest.Mission03) == 3 then
		player:teleportTo(Position(32212, 31131, 5))
	else
		player:teleportTo(Position(32210, 31134, 7))
		player:say("You have to be a honorary barbarian to access the roof. Talk to the Jarl about it.", TALKTYPE_MONSTER_SAY)
	end
	player:setDirection(DIRECTION_EAST)
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
svargrondCitizen30032:aid(30032)
svargrondCitizen30032:register()

-- 60999: Demon parchment seal. Removing the seal strips its aid,
-- schedules its recreation in 2 hours, and spawns 4 Demons at the room
-- corners. Recreate: if a parchment (2819) is back on the tile, just
-- re-stamp aid 60999; otherwise create one with the seal text + aid.
local demonCorners = { Position(33060, 31623, 15), Position(33066, 31623, 15), Position(33060, 31627, 15), Position(33066, 31627, 15) }
local parchmentPosition = Position(33063, 31624, 15)
local sealText = "Buried forever that he never shall return. Don't remove this seal or bad things may happen."

local function recreateParchment()
	local tile = Tile(parchmentPosition)
	local parchment = tile and tile:getItemById(2819)
	if parchment then
		parchment:setActionId(60999)
	else
		local created = Game.createItem(2819, 1, parchmentPosition)
		if created then
			created:setText(sealText)
			created:setActionId(60999)
		end
	end
end

local demonParchment60999 = MoveEvent()
demonParchment60999:type("removeitem")
function demonParchment60999.onRemoveItem(item, tile, position)
	item:removeAttribute(ITEM_ATTRIBUTE_ACTIONID)
	addEvent(recreateParchment, 2 * 60 * 60 * 1000)
	for _, corner in ipairs(demonCorners) do
		Game.createMonster("Demon", corner)
	end
	return true
end
demonParchment60999:aid(60999)
demonParchment60999:register()
