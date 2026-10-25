-- The Ice Islands Quest (8.0) - Nibelor dog sled
-- Ported from angelion-86 (data/movements/scripts/Quests/ice_islands_dog_sled.lua),
-- converted to this fork's MoveEvent revscript style. Behaviour unchanged, except
-- the binding: angelion keys routes by sled position and notes the script must be
-- assigned to the sled tiles; here the event binds the four stamped sled UIDs
-- (12025-12028, already on the map) and the route is still looked up by the
-- stepped-on tile position, so no UID-to-route mapping is assumed.
--
-- Storage gates mapped by NAME (angelion's and ours TheIceIslands tables number
-- identically): angelion Mission06 (Nibelor 5: Cure the Dogs) -> ours Mission06
-- (41282), gated at == 8, its quest-log completion value; angelion Mission03
-- (Nibelor 2: Ecological Terrorism) -> ours Mission03 (41279), gated at == 3,
-- its quest-log completion value. No angelion numbers imported.
--
-- Ham cost KEPT, attested from real-quest sources, not just angelion: serving
-- Nilsor's own line ("if you always carry some ham with you there shouldnt be
-- any problems", data/npc/crystalserver/quests/nilsor.lua) and the TibiaWiki
-- walkthroughs ("you should have Ham with you to use the transport"; "É preciso
-- levar um ham para usar o trenó"). Item 3582 is "ham" in our space too.
-- Nuance for the coordinator: the sources say "carry" ham; angelion consumes one
-- per ride, kept here on the "always carry" (i.e. replenish) reading. Dropping
-- the cost is a one-line change (remove the removeItem condition) if that
-- reading is ever overturned.

local sledRoutes = {
	-- Sled tile position -> { destination, gate storage, gate value }
	["32367,31058,7"] = { destination = Position(32407, 31067, 7), storage = Storage.Quest.U8_0.TheIceIslands.Mission06, value = 8 },
	["32409,31066,7"] = { destination = Position(32365, 31059, 7), storage = Storage.Quest.U8_0.TheIceIslands.Mission06, value = 8 },
	["32303,31081,7"] = { destination = Position(32329, 31045, 7), storage = Storage.Quest.U8_0.TheIceIslands.Mission03, value = 3 },
	["32327,31045,7"] = { destination = Position(32301, 31080, 7), storage = Storage.Quest.U8_0.TheIceIslands.Mission03, value = 3 },
}

local function onSledStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	local route = sledRoutes[position.x .. "," .. position.y .. "," .. position.z]
	if not route then
		return true
	end

	if player:getStorageValue(route.storage) == route.value and player:removeItem(3582, 1) then
		player:teleportTo(route.destination)
		route.destination:sendMagicEffect(CONST_ME_TELEPORT)
	else
		player:teleportTo(fromPosition)
	end
	return true
end

local dogSled = MoveEvent()
dogSled.onStepIn = onSledStepIn
-- :type("stepin") is REQUIRED: without it the event lands in the NONE
-- bucket the step-in lookup never consults (prover: 16/16 on a copy
-- with this line, dead without it). Prover-verified copy-only fix,
-- now in the serving file.
dogSled:type("stepin")
dogSled:uid(12025, 12026, 12027, 12028)
dogSled:register()
