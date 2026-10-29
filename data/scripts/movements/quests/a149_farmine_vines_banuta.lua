-- A149 B6 — Farmine vines + Deeper Banuta shortcut
-- Aids: 12141, 12142 (vine actions), 50084, 50085, 50086 (stepins)
-- Sources (mechanism paraphrased):
--   * research-inputs/orts2 data/scripts/actions/locations/farmine/temple_of_equilibrium_vines.lua
--   * research-inputs/orts2 data/scripts/movements/quests/deeper_banuta_shortcut.lua
-- Fork keys: Storage.BanutaSecretTunnel.DeeperBanutaShortcut = 51680
--   (verified in mateuzkl-86 data/lib/core/storages.lua).
-- Fork itemids: vines 7890, burnt wall 8795 (both confirmed in fork
-- items.xml). Vine tiles confirmed on the live map: 7890 aid 12141 at
-- (33187, 31205, 6), 8795 aid 12142 at (33187, 31205, 7).
-- Destination status (2026-10-26 live map): vine descent (33187, 31206, 7)
-- holds items (6483 + 6373) — fires normally. Banuta destinations:
-- 50084 (32857, 32667, 9) empty, 50085 (32892, 32632, 11) holds cracks
-- 6298, 50086 (32886, 32632, 11) empty (LANDING OPEN for 50084/50086).
-- One Action per vine aid; one MoveEvent per Banuta aid.

-- 12141: slide down the vines to (33187, 31206, 7), POFF at both ends.
local vinesDown12141 = Action()
function vinesDown12141.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local destination = Position(33187, 31206, 7)
	fromPosition:sendMagicEffect(CONST_ME_POFF)
	player:teleportTo(destination)
	destination:sendMagicEffect(CONST_ME_POFF)
	player:say("The slippery vines barely hold your weight and you rather slide than climb down.", TALKTYPE_MONSTER_SAY)
	return true
end
vinesDown12141:aid(12141)
vinesDown12141:register()

-- 12142: the vines below are too slippery to climb. No teleport.
local vinesUp12142 = Action()
function vinesUp12142.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	player:say("The vines are too slippery down here to climb them.", TALKTYPE_MONSTER_SAY)
	fromPosition:sendMagicEffect(CONST_ME_SMALLPLANTS)
	return true
end
vinesUp12142:aid(12142)
vinesUp12142:register()

-- Deeper Banuta shortcut: gate DeeperBanutaShortcut == 1, else silent
-- no-op (orts2 has no message and no bounce for the unopened shortcut).
local banutaDestinations = {
	[50084] = Position(32857, 32667, 9),
	[50085] = Position(32892, 32632, 11),
	[50086] = Position(32886, 32632, 11),
}

local function banutaShortcut(aid)
	local stepIn = MoveEvent()
	function stepIn.onStepIn(creature, item, position, fromPosition)
		local player = creature:getPlayer()
		if not player then
			return true
		end
		if player:getStorageValue(Storage.BanutaSecretTunnel.DeeperBanutaShortcut) == 1 then
			local destination = banutaDestinations[aid]
			player:teleportTo(destination)
			destination:sendMagicEffect(CONST_ME_TELEPORT)
		end
		return true
	end
	stepIn:aid(aid)
	stepIn:register()
end

banutaShortcut(50084)
banutaShortcut(50085)
banutaShortcut(50086)
