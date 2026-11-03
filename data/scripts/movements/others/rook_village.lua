-- Rookgaard village stairs bounce (adapted from Canary
-- movements/rookgaard/rook_village.lua — ours has NO equivalent file).
--
-- BINDING (Canary, verified safe map-wide): stepin on item id 7888.
-- Full-map scan 2026-11-03: exactly 4 tiles carry 7888 anywhere, all in
-- the Rookgaard row (32073-32076, 32247, 7) — so the :id binding cannot
-- misfire outside Rookgaard. Destinations (x, y-3, z+1) verified on our
-- map: (32073-32076, 32244, 8), each a single item-101 tile, no aid/uid.
--
-- BEHAVIOR (Canary): non-players pass; players teleport to (x, y-3, z+1)
-- with "You don't have any business there anymore." — a one-way exit
-- from an area you cannot re-enter.
--
-- ERA NOTE (honest, not proof): Rookgaard content is 8.6-era, so era risk
-- is low, but Canary alone is NOT ground truth for this exact stairs row
-- — no dated transcript or leak was checked for these four tiles during
-- this audit. The coordinator deploys this as a pack-backed gap fill, not
-- as leak-verified real-8.6 behavior.
--
-- Provenance: logic + message + relative teleport from Canary
-- rookgaard/rook_village.lua verbatim; binding safety from our own map
-- scan.

local rookVillage = MoveEvent()
function rookVillage.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	player:teleportTo(Position(position.x, position.y - 3, position.z + 1))
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You don't have any business there anymore.")
	return true
end
rookVillage:type("stepin")
rookVillage:id(7888)
rookVillage:register()
