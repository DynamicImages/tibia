-- Troll Sabotage Quest: helmet / boots-of-haste gap jumps (8.20 era).
-- ADAPTED from Canary data-otservbr-global/scripts/quests/troll_sabotage/movements_teleport.lua
-- (pin fe0f932c, read-only source; original kept in ../originals/).
-- Engine adaptation (TFS 1.8, this tree) -- READ CAREFULLY, the Canary
-- author swapped the stepin parameter names: Canary declares
-- onStepIn(player, item, fromPosition, position, target), but the 3rd
-- argument a stepin handler receives is the tile stepped ONTO and the
-- 4th is the tile stepped FROM (same order in both engines). Canary's
-- "fromPosition" is therefore the trigger tile and Canary's "position"
-- is the bounce-back tile. This port renames them to what they are:
-- onStepIn(creature, item, position, fromPosition) with position =
-- trigger tile, fromPosition = previous tile, and every use translated
-- (trigger comparisons use position; bounce-back teleports use
-- fromPosition). The jump logic itself is Canary-verbatim.
--   * config is local and declared BEFORE the helpers (Canary declares
--     it as a global after the helpers; locals must precede use).
--   * Storage: Canary Storage.Quest.U8_2.TrollSabotageQuest.JumpTimer
--     maps by NAME onto this tree's
--     Storage.Quest.U8_2.TrollSabotageQuest.JumpTimer (= 41729, already
--     in data/lib/core/storages.lua). No new key.
--   * ID translation: Canary's helmet list {5460, 11585, 13995} is cut
--     to {5460}. 5460 helmet of the deep exists in this tree's
--     items.xml; 11585 (Canary's second helmet-of-the-deep id) and
--     13995 (depth galea) do NOT exist in this tree's 8.6 items.xml
--     and are dropped, not invented. Boots 3079 boots of haste exists.
-- PROVENANCE: adapted from Canary (modern datapack), NOT real-8.6-verified.
-- MAP STATUS (2026-11-03 OTBM scan of branch data/world/World.otbm):
-- aid 50365 is ABSENT map-wide -- no trigger tile carries it. All
-- config tiles EXIST as tiles (1949 forcefields at (33234, 31748, 7),
-- ground at the rest). Prover proof used prover-map-only stamps (aid
-- 50365 on the trigger/arm tiles, restored at close); the staged file
-- is deploy-ready, the MAP placement is the open item.
-- DEPLOY PATH: data/scripts/movements/quests/troll_sabotage_teleport.lua
local config = {
	[1] = Position(33234, 31748, 7),
	[2] = Position(33234, 31749, 7),
	[3] = Position(33241, 31772, 8),
	[4] = Position(33231, 31762, 2),
	[5] = Position(33231, 31760, 2),
}

local function boots(player, triggerPos, prevPos)
	local bootsItem = player:getSlotItem(CONST_SLOT_FEET)
	if not bootsItem then
		player:teleportTo(prevPos)
		player:say("You don't dare jump over the gap.", TALKTYPE_MONSTER_SAY)
		return true
	end
	if bootsItem and bootsItem.itemid == 3079 then
		if triggerPos == config[4] then
			if player:getStorageValue(Storage.Quest.U8_2.TrollSabotageQuest.JumpTimer) < os.time() then
				player:teleportTo(prevPos)
				player:say("You don't dare jump over the gap.", TALKTYPE_MONSTER_SAY)
				return true
			end
			player:teleportTo(Position(33231, 31759, 2))
			Position(33231, 31762, 2):sendMagicEffect(CONST_ME_POFF)
			Position(33231, 31761, 2):sendMagicEffect(CONST_ME_POFF)
			Position(33231, 31760, 2):sendMagicEffect(CONST_ME_POFF)
			return true
		else
			player:teleportTo(Position(33231, 31763, 2))
			Position(33231, 31762, 2):sendMagicEffect(CONST_ME_POFF)
			Position(33231, 31761, 2):sendMagicEffect(CONST_ME_POFF)
			Position(33231, 31760, 2):sendMagicEffect(CONST_ME_POFF)
			return true
		end
	end
end

local function helmet(player, triggerPos, prevPos)
	local headItem = player:getSlotItem(CONST_SLOT_HEAD)
	if not headItem then
		player:teleportTo(prevPos)
		prevPos:sendMagicEffect(CONST_ME_TELEPORT)
		return true
	end
	if table.contains({ 5460 }, headItem.itemid) then
		if triggerPos == config[1] or triggerPos == config[2] then
			player:teleportTo(Position(33247, 31771, 8))
			player:getPosition():sendMagicEffect(CONST_ME_WATERSPLASH)
			return true
		else
			player:teleportTo(Position(33228, 31771, 9))
			player:getPosition():sendMagicEffect(CONST_ME_WATERSPLASH)
			return true
		end
	end
end

local teleport = MoveEvent()

function teleport.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if position == Position(33231, 31765, 2) then
		player:setStorageValue(Storage.Quest.U8_2.TrollSabotageQuest.JumpTimer, os.time() + 1)
	end
	for i = 1, #config do
		if position == config[i] and i < 4 then
			helmet(player, position, fromPosition)
			return true
		elseif position == config[i] and i > 3 then
			boots(player, position, fromPosition)
			return true
		end
	end
	return true
end

teleport:type("stepin")
teleport:aid(50365)
teleport:register()
