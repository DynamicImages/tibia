-- Elemental Spheres Quest: boss-room exit stepin (aid 9029).
-- Source: canary-src @ fe0f932c (v3.6.1 pin),
--   data-otservbr-global/scripts/quests/elemental_spheres/movements_aoe_teleport_out.lua
--   (verbatim copy under originals/movements_aoe_teleport_out.lua).
-- Adaptation for TFS 1.8: NONE.
-- PROOF STATUS: CONDITIONAL (map-blocked). No tile with aid 9029 exists
-- anywhere on our branch map (full-map aid scan 2026-11-02: zero hits),
-- so the stepin can never fire in-game until the window stamps aid 9029
-- on the boss-room exit tile. The tile's position is NOT determinable
-- from Canary's files (Canary's main map is not in canary-src); the
-- destination (33265, 31838, 10) is the academy-side landing, the same
-- as the lord lever's exitPosition. Delivered bound to Canary's aid;
-- logic reviewed, not in-game proven.
-- NOTE (Canary namespace asymmetry, preserved): this resets PLAYER
-- storages 10005-10008, while soils2 sets GLOBAL storages 10005-10008.
-- Those are different namespaces in TFS, so this reset does not clear
-- the soils2 machine flags -- and nothing reads those globals anyway
-- (see es_soils2.lua). Preserved verbatim; do not "fix" by changing
-- namespaces without a design call.
local aoeTeleportOut = MoveEvent()

function aoeTeleportOut.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	player:teleportTo(Position(33265, 31838, 10))
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	for i = 10005, 10008 do
		player:setStorageValue(i, -1)
	end
	return true
end

aoeTeleportOut:type("stepin")
aoeTeleportOut:aid(9029)
aoeTeleportOut:register()
