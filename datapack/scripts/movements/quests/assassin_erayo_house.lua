-- Assassin Outfits Quest: Erayo's house guard (7.8 era).
-- ADAPTED from Canary data-otservbr-global/scripts/quests/assassin_outfit/movements_erayo_house.lua
-- (pin fe0f932c, read-only source; original kept in ../originals/).
-- Engine adaptation (TFS 1.8, this tree): Canary passes
-- player:getItemById(3086, deepSearch), where deepSearch is an undefined
-- global in the Canary source (nil -> shallow search in Canary's C++
-- binding). Prover evidence 2026-11-03 killed both getItemById forms
-- on this engine: shallow does not find a worn ring, and deep
-- (getItemById(3086, true)) finds NEITHER a worn ring NOR a backpack
-- ring. The quest text is "worn", so the port checks the ring slot
-- directly (player:getSlotItem(CONST_SLOT_RING).itemid == 3086 --
-- both idioms used in this tree, e.g. claw_of_the_noxious_spawn.lua
-- and dolls.lua). Backpack-only rings therefore do NOT protect, and
-- worn rings do. Position-registered stepin is native here; the
-- destination is wrapped in Position(). No storage.
-- Item id verified in this tree's data/items/items.xml: 3086 stealth ring.
-- SERVING-MECHANISM CHECK (conditional candidacy, PASSED): Erayo exists
-- in this tree (data/npc/Erayo.xml + lua/rl860/Erayo.lua), the trigger
-- tile (32517, 32909, 7) EXISTS on the map (stairway 485), and the
-- destination tile (32519, 32914, 7) EXISTS. No serving script for
-- this movement exists in this tree, so the mechanism is genuinely
-- unserved and servable.
-- PROVENANCE: adapted from Canary (modern datapack), NOT real-8.6-verified.
-- MAP STATUS: provable on the live map as-is (position registration
-- needs no item; no stamp).
-- DEPLOY PATH: data/scripts/movements/quests/assassin_erayo_house.lua
-- PROOF (residuals 2026-11-03): the 3086-only check did NOT protect --
-- a genuinely worn ring stays 3049 in the ring slot on this engine
-- (3049 = stealth ring unequipped form, transformEquipTo 3086; no
-- equip event is registered for 3049/3086, so the C++ equip transform
-- never runs). Corrected check accepts 3049 OR 3086 (same slot read,
-- same item family; the 3086 arm is code-carried, untestable on this
-- rig because neither furnishing path yields slot 9 = 3086).
-- Prover-proven: backpack-only ring teleports + Erayo line; ring
-- drag-equipped to slot 9 (3049) protects on entry from all 4 sides
-- (entry proven by the trigger tile's stair carry), no teleport, no
-- Erayo line. INVISIBLE-condition check unchanged.
local erayoHouse = MoveEvent()

function erayoHouse.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	local ring = player:getSlotItem(CONST_SLOT_RING)
	local wearingStealthRing = ring ~= nil and (ring.itemid == 3086 or ring.itemid == 3049)
	if not wearingStealthRing and not player:getCondition(CONDITION_INVISIBLE) then
		player:teleportTo(Position(32519, 32914, 7))
		player:getPosition():sendMagicEffect(CONST_ME_POFF)
		player:say("Why are you sneaking around to my house? Think I don't see you?", TALKTYPE_MONSTER_SAY)
	end
	return true
end

erayoHouse:type("stepin")
erayoHouse:position(Position(32517, 32909, 7))
erayoHouse:register()
