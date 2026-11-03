-- The Outlaw Camp Quest: entrance shaft (bright sword quest entry).
-- ADAPTED from Canary data-otservbr-global/scripts/quests/the_outlaw_camp/movements_entrance.lua
-- (pin fe0f932c, read-only source; original kept in ../originals/).
-- Engine adaptation (TFS 1.8, this tree): position-registered stepin is
-- native here (cf. zao_way_out_jail_exit.lua); Canary's pairs() loop
-- over a one-entry config is collapsed to the single position, and the
-- destination is wrapped in Position(). No storage is involved.
-- PROVENANCE: adapted from Canary (modern datapack), NOT real-8.6-verified.
-- MAP STATUS (2026-11-03 OTBM scan of branch data/world/World.otbm):
-- trigger tile (32619, 32248, 6) EXISTS (ground 408) and destination
-- tile (32619, 32249, 8) EXISTS. Position registration needs no item,
-- so this mechanism is provable on the live map as-is (no stamp).
-- DEPLOY PATH: data/scripts/movements/quests/outlaw_camp_entrance.lua
local brightSword = MoveEvent()

function brightSword.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if position == Position(32619, 32248, 6) then
		player:teleportTo(Position(32619, 32249, 8))
		return true
	end
	return true
end

brightSword:type("stepin")
brightSword:position(Position(32619, 32248, 6))
brightSword:register()
