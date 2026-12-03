-- COORDINATOR APPLY NOTE: 5556 Ghostship handler STRIPPED from this applied copy (GhostShipQuest key unminted, reward 3357 unconfirmed; handler owed, see staged original). Rest applied as staged.
-- A149 B6 — Singles (actions)
-- Aids: 4225, 5556, 12505, 33216, 50237, 50238 (+ uid 19913 chest, see below)
-- Sources (mechanisms paraphrased):
--   * research-inputs/orts2 data/scripts/movements/quests/sea_of_light.lua (4225)
--   * research-inputs/orts2 data/scripts/movements/quests/ghostship_plate_armor.lua (5556)
--   * research-inputs/orts2 data/scripts/actions/quests/the_thieves_guild.lua (12505 door)
--   * research-inputs/crystalserver-zimbadev data-global/scripts/quests/others/actions_steal_from_thieves.lua (19910, mechanism only)
--   * research-inputs/orts2 data/scripts/actions/quests/hunter_outfits.lua (33216)
--   * research-inputs/orts2 data/scripts/actions/locations/kazordoon/ (50237, 50238)
-- Fork keys (verified):
--   Storage.Quest.U8_54.SeaOfLight.Questline = 42616 (serving crystal
--     Spectulus family; the 4225 gate below was rewritten to it with
--     the mission-3 batch — the old fork-key gate blocked every
--     serving-family player, whose fork key reads -1 < 8)
--   Storage.thievesGuild.Mission06 = 600472 (serving Bertram/Chantalle family)
--   Storage.Quest.U8_2.TheThievesGuildQuest.StealFromThieves = 41727
--   Storage.Quest.U7_8.HunterOutfits.HunterMusicSheet01-04 = 40788-40791
-- Fork notes:
--   * 5556 STAGED, NOT APPLY-READY: no GhostShipQuest key exists on the
--     fork (grep finds only GhostOfAPriest etc.), so GHOSTSHIP_QUEST_KEY
--     is nil and the handler safely no-ops (return false) until the
--     coordinator mints a key. Reward: orts2 2463 is a BOOKCASE on the
--     fork; fork plate armor is 3357 — the file uses 3357 pending
--     coordinator confirmation. Do NOT apply 5556 until both are settled.
--   * 12505 DUAL-FAMILY FLAG: the serving key handler
--     (data/scripts/actions/quests/large/thieves_guild/fish_napping_key.lua)
--     checks PlayerStorageKeys.thievesGuild.Mission06 = 600580, while the
--     NPCs set Storage.thievesGuild.Mission06 = 600472. This door uses
--     the NPC family (600472). If the two families are meant to be one,
--     the NPC lane must reconcile them — the door gate and the key gate
--     currently cannot both be true via the same playthrough.
--   * 12505 key branch (Mission06 == 2, consume key, teleport
--     (32359, 32788, 6)) is NOT in this file: it would duplicate the
--     serving id(7934) bind. See b6_thieves_key_7934_COLLISION.lua.
--   * 19913 chest (was aid 19910, then aid 19911): box carries aid 19911
--     AND uid 19913, children 3031/3725 (live map (33131, 32661, 7)).
--     Bound by UID since 2026-11-10: the aid is shadowed in the running
--     server by an unidentified prior registrant (boot warns duplicate
--     aid 19910, then 19911 after the aid was moved; handler never fires,
--     use swallowed silently); no file in the tree binds either aid.
--     The engine looks up UID before aid, and uid 19913 is free on the
--     map (19909/19911/19912 are taken by aid-2000 quest chests).
--     Binding by uid; contents are never disturbed (no remove/transform
--     on the chest itself).
--   * 50237 stone mapping: row-major guess (1300/1301 top row,
--     1302/1303 bottom row) — flagged; toggle behavior is unaffected.
--   * 50238 trapdoor: pre-transform id captured BEFORE transforming
--     (fork engine returns the NEW id after transform). On close
--     (stairs 413 -> trapdoor 369), movable tile items move down one
--     floor via getThing iteration (fork has no Tile:getItems()).
-- One Action per aid.

-- 4225: Sea of Light ice cube. Serving-family Questline < 8 -> return
-- false (fall through, no effect); otherwise teleport + TELEPORT.
-- (Serving family U8_54 = 42616; see header note. The ice cube is item
-- 7741 at (32011, 31709, 7), the well tile; the lair entry is the
-- mission-3 DESTINATION (32017, 31730, 8).)
local seaOfLight4225 = Action()
function seaOfLight4225.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.Quest.U8_54.SeaOfLight.Questline) < 8 then
		return false
	end
	local destination = Position(32017, 31730, 8)
	player:teleportTo(destination)
	destination:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
seaOfLight4225:aid(4225)
seaOfLight4225:register()

-- 12505: Thieves Guild fish-napping door. Mission06 == 3 slips through
-- to (32359, 32786, 6); otherwise the door stays shut with no effect.
local thievesDoor12505 = Action()
function thievesDoor12505.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.thievesGuild.Mission06) == 3 then
		player:say("You slip through the door", TALKTYPE_MONSTER_SAY)
		player:teleportTo(Position(32359, 32786, 6))
	end
	return true
end
thievesDoor12505:aid(12505)
thievesDoor12505:register()

-- 19913: Steal from thieves chest. First take gives a bag (235) and
-- sets StealFromThieves = 2; later takes report "It's empty."
-- (Bound by UID 19913 since 2026-11-10; the aid is shadowed — see note
-- above. UID 19913 is free on the map; the 1990x series are aid-2000
-- quest chests, so this fits the series.)
local stealFromThieves19913 = Action()
function stealFromThieves19913.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.StealFromThieves) > 1 then
		player:say("It's empty.", TALKTYPE_MONSTER_SAY)
		return true
	end
	player:addItem(235, 1)
	player:setStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.StealFromThieves, 2)
	player:say("You found a bag.", TALKTYPE_MONSTER_SAY)
	return true
end
stealFromThieves19913:uid(19913)
stealFromThieves19913:register()

-- 33216: Hunter piano. All four music sheets learned -> teleport to
-- (32402, 32794, 9) with TELEPORT at the destination and SOUND_YELLOW
-- at the piano; otherwise the hymn line + POFF.
local hunterPiano33216 = Action()
function hunterPiano33216.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	-- FIX (2026-11-03): plain use passes a DUMMY TABLE as target (engine
	-- Lua::pushThing pushes {uid=0,itemid=0,actionid=0,type=0} for a null
	-- Thing, not nil), so the old `target or item` / `target:getActionId()`
	-- guard crashed with "attempt to call a nil value (method
	-- 'getActionId')" on every plain use (64 events in tfs.log). Only
	-- trust target when it carries a real Item method; otherwise the
	-- used item itself is the piano. Real-Item use-with semantics are
	-- preserved: target wins when it is a genuine Item.
	local piano = item
	if target and target.getActionId then
		piano = target
	end
	if piano:getActionId() ~= 33216 then
		return true
	end
	local hunter = Storage.Quest.U7_8.HunterOutfits
	local learned = player:getStorageValue(hunter.HunterMusicSheet01) == 1
		and player:getStorageValue(hunter.HunterMusicSheet02) == 1
		and player:getStorageValue(hunter.HunterMusicSheet03) == 1
		and player:getStorageValue(hunter.HunterMusicSheet04) == 1
	if learned then
		local destination = Position(32402, 32794, 9)
		player:teleportTo(destination)
		destination:sendMagicEffect(CONST_ME_TELEPORT)
		toPosition:sendMagicEffect(CONST_ME_SOUND_YELLOW)
	else
		player:say("You have not learned all the verses of the hymn", TALKTYPE_MONSTER_SAY)
		toPosition:sendMagicEffect(CONST_ME_POFF)
	end
	return true
end
hunterPiano33216:aid(33216)
hunterPiano33216:register()

-- 50237: Kazordoon stone lever. OFF (2772) -> remove the four stones;
-- ON -> recreate them; then flip the lever. Pre-id captured first.
local kazordoonStones = {
	{ id = 1300, position = Position(32604, 31904, 3) },
	{ id = 1301, position = Position(32605, 31904, 3) },
	{ id = 1302, position = Position(32604, 31905, 3) },
	{ id = 1303, position = Position(32605, 31905, 3) },
}
local kazordoonStone50237 = Action()
function kazordoonStone50237.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local preId = item:getId()
	if preId == 2772 then
		for _, stone in ipairs(kazordoonStones) do
			local tile = Tile(stone.position)
			local found = tile and tile:getItemById(stone.id)
			if found then
				found:remove()
			end
		end
		item:transform(2773)
	elseif preId == 2773 then
		for _, stone in ipairs(kazordoonStones) do
			Game.createItem(stone.id, 1, stone.position)
		end
		item:transform(2772)
	end
	return true
end
kazordoonStone50237:aid(50237)
kazordoonStone50237:register()

-- 50238: Kazordoon trapdoor. Ground at (32605, 31902, 4) toggles
-- trapdoor (369) <-> stairs (413). On close (stairs -> trapdoor),
-- movable tile items move down one floor first.
local kazordoonTrapdoorPosition = Position(32605, 31902, 4)
local kazordoonTrapdoor50238 = Action()
function kazordoonTrapdoor50238.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local tile = Tile(kazordoonTrapdoorPosition)
	if not tile then
		return true
	end
	local ground = tile:getGround()
	if not ground then
		return true
	end
	local preId = ground:getId()
	if preId == 413 then
		for i = tile:getThingCount() - 1, 0, -1 do
			local thing = tile:getThing(i)
			local thingItem = thing and thing:getItem()
			if thingItem and ItemType(thingItem:getId()):isMovable() then
				thingItem:moveTo(Position(kazordoonTrapdoorPosition.x, kazordoonTrapdoorPosition.y, kazordoonTrapdoorPosition.z + 1))
			end
		end
		ground:transform(369)
	elseif preId == 369 then
		ground:transform(413)
	end
	return true
end
kazordoonTrapdoor50238:aid(50238)
kazordoonTrapdoor50238:register()
