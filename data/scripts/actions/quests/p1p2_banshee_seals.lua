-- Banshee Quest -- seal mechanisms (Questlog pack) + kiss layer note.
-- Port-queue 2026-10-30. Authority: Questlog pack (TFS 0.4, 8.6),
-- data/actions/scripts/BansheeQuest/*.lua, binds actions.xml:59-82.
-- ONE numbering: the EXISTING serving family
-- Storage.Quest.U7_2.TheQueenOfTheBanshees.* (100xx) + newly minted
-- SixthSealLever1-4 (10091-10094), DeadBody (10097), CostelloDoor
-- (10098). Questlog's raw keys (32991-32998, 2090-2098) are FOREIGN and
-- never imported -- importing them would split the quest (the served
-- stepins already use 100xx, so doors on 329xx would never open).
--
-- Seal-door mapping (Questlog uid -> our key):
--   2019 -> FirstSeal (10073), 2020 -> SecondSeal (10075),
--   2021 -> ThirdSeal (10077), 2022 -> FourthSeal (10080),
--   2023 -> FifthSeal (10082), 2024 -> SixthSeal (10085),
--   2025 -> LastSeal (10087).
--   aid 2026 (last door) -> gates on LastSeal == -1, verbatim from
--   Questlog (`last == -1`). NOTE: Questlog never SETS that flag, so the
--   door opens whenever LastSeal is unset; its meaning (and whether a
--   set belongs here) is a prover question. This aid-2026 door is NOT
--   the in-tree aid-50021 last door (a149_banshee_last_door.lua, kiss +
--   LastSeal<1 gated) -- different aid, different door, both coexist.
--   LastSealDoor (10088) is used by neither; left as-is.
--
-- KISS LAYER: already served in-tree, NOT re-ported. Klonera's Banshee
-- Queen script (seventh-seal + kiss topics, teleport (32202,31812,8),
-- Kiss=1) is identical in shape to ours
-- (data/npc/crystalserver/quests/the_queen_of_the_banshees.lua: seventh
-- seal -> topic 1; kiss at topic 7; topic 8 grant; PzLocked refusal) and
-- our flame gate (banshee_queen_flame.lua, aid 9900) + modal reward
-- (banshee_queen_reward.lua, uid 15043) are served. No NPC file here.
--
-- NOT ported (by design): the six individual reward chests
-- (towers/boh/plat/stealthr/ska/gs, uids 30016-30021, Questlog keys
-- 2090-2095, items 2528/2195/2152/2165/2197/2393) -- our choose-one modal
-- (uid 15043, rewards 3428/3281/3079/3049/3081/3035) supersedes them;
-- Questlog's per-chest unconditional grants would let a player take all
-- six, contradicting real Tibia. The chest files are corroboration only
-- (they confirm the six reward identities, already mapped in the modal).
--
-- SEAL 1-5 SETTERS: in neither pack's Banshee dir (doors are consumers).
-- The port adds consumers; it does not regress, and the setters stay owed.
--
-- LEVER-ID-BLOCK (applies to campfires, seal6levers, revealstair,
-- mwswitch): Questlog's lever states 1945/1946 are "mill" in our 8.6
-- items.xml, NOT levers. The handlers use named locals (LEVER_OFF /
-- LEVER_ON, and SEAL_REST / SEAL_PULLED for the inverted seal6 levers)
-- so the prover fix is a constant swap once the map's actual lever /
-- switch ids are confirmed (candidates: levers 8911-8914, 9125/9126;
-- switches 2772/2773, 7886). The logic is fully written; only the two
-- state constants are placeholders. Map check owed for every uid/aid.
--   * Campfire gates toggle 1423 <-> 1421 (both named "ornamented wall"
--     here; prover must confirm which is passable).
--   * 1498 ("stone wall") exists -- revealstair/mwswitch targets are live.
--   * Door guards (5106/5115, 1224/1226) are "closed door" / "mill board"
--     here, not open doors: the guards are map-sensitive (see Isle door
--     note); the +1 transform is generic.
--   * Effects use Questlog's RAW NUMBER (11), not a guessed CONST_ME_*
--     name (same rule as the Isle port).
--   * Campfire3's double-transform quirk is ported ONCE (harmless dup).
--   * Questlog's campfire event id `e` is a GLOBAL shared by all six
--     levers (pulling one overwrites another's timer). The port uses a
--     per-uid event table (fix, noted).
--   * Questlog's campfire revert recreates 1423 WITHOUT removing 1421
--     (leaves both on the gate tile). The port removes 1421 first (fix).
--   * Questlog seal6lever1's revert guard reads the STALE `item`
--     snapshot (itemid at pull time is 1946, so the `== 1945` guard never
--     passes and lever1 never visually resets). The port re-fetches the
--     lever by position at fire time, so lever1 resets after 10s like the
--     others. Storage flags persist regardless -- chain unaffected.
--   * seal6lever revert times preserved as written: lever1 10s, levers
--     2-5 300s (the 10-vs-300 difference may be a pack typo, but the
--     flags persist, so it only affects the lever's appearance).
--
-- DBODY FLAGS: container 1988 ("buried coffin") has NO containerSize in
-- our data -- it is not a container, so the grant cannot hold contents
-- as written (CONTAINER-BLOCKED). Questlog's content ids (2237, 2238,
-- 1955, 2236) are metal railings + a ramp in 8.6 -- untranslatable
-- (UNTRANSLATED). The port grants the container + sets DeadBody + keeps
-- Questlog's messages, with contents OMITTED (granting railings/ramps
-- would be visibly wrong). Real contents are owed (wiki: Banshee Quest
-- dead body). Message "You have found a backpack." is Questlog's verbatim
-- (it suggests 1988 was a backpack in 0.4's scheme).

local B = Storage.Quest.U7_2.TheQueenOfTheBanshees

-- Questlog lever states; see LEVER-ID-BLOCK in the header.
local LEVER_OFF = 1945
local LEVER_ON = 1946
-- Seal6 levers rest PULLED (1946) and pull to 1945 (Questlog's inverted
-- convention, preserved verbatim).
local SEAL_REST = 1946
local SEAL_PULLED = 1945

local SEALED_MESSAGE = "This door seems to be sealed against unwanted intruders."

-- Seal doors (uids 2019-2025) + last door (aid 2026).
local sealDoors = {
	[2019] = B.FirstSeal,
	[2020] = B.SecondSeal,
	[2021] = B.ThirdSeal,
	[2022] = B.FourthSeal,
	[2023] = B.FifthSeal,
	[2024] = B.SixthSeal,
	[2025] = B.LastSeal,
}
local function sealDoorUse(player, item)
	local uid = item:getUniqueId()
	local sealKey = sealDoors[uid]
	if sealKey and player:getStorageValue(sealKey) == 1 then
		item:transform(item:getId() + 1)
		return true -- teleport below needs toPosition; handled by caller
	end
	return false
end
for uid, _ in pairs(sealDoors) do
	local action = Action()
	function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
		if item:getId() == 5106 or item:getId() == 5115 then
			return false -- already open: default walk-through
		end
		if sealDoorUse(player, item) then
			player:teleportTo(toPosition)
		else
			player:sendTextMessage(MESSAGE_INFO_DESCR, SEALED_MESSAGE)
		end
		return true
	end
	action:uid(uid)
	action:register()
end
local lastDoor = Action()
function lastDoor.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getId() == 5106 or item:getId() == 5115 then
		return false
	end
	if player:getStorageValue(B.LastSeal) == -1 then
		item:transform(item:getId() + 1)
		player:teleportTo(toPosition)
	else
		player:sendTextMessage(MESSAGE_INFO_DESCR, SEALED_MESSAGE)
	end
	return true
end
-- DORMANT 2026-12-13 (quest_lint fixes): aid 2026 has no map item and its
-- LastSeal==-1 gate would open for everyone; registration commented out only.
-- File stays live; aids 2018 / uids 13311, 14997 held untouched.
--lastDoor:aid(2026)
--lastDoor:register()

-- Costello door (aid 2018): opens iff CostelloDoor == 1.
-- SETTER UNKNOWN (likely the White Raven diary step -- NOT invented).
local costelloDoor = Action()
function costelloDoor.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getId() == 1224 or item:getId() == 1226 then
		return false
	end
	if player:getStorageValue(B.CostelloDoor) == 1 then
		item:transform(item:getId() + 1)
		player:teleportTo(toPosition)
	else
		player:sendTextMessage(MESSAGE_INFO_DESCR, SEALED_MESSAGE)
	end
	return true
end
costelloDoor:aid(2018)
costelloDoor:register()

-- Campfires 1-6 (uids 42998-42993): each toggles a gate tile 1423 <-> 1421
-- for 300s, then auto-reverts. Revert args are POSITIONS only (no captured
-- userdata); the event id is stored per uid (Questlog's global `e` fix).
local campfires = {
	[42998] = Position(32309, 31975, 13),
	[42997] = Position(32309, 31976, 13),
	[42996] = Position(32311, 31975, 13),
	[42995] = Position(32311, 31976, 13),
	[42994] = Position(32313, 31975, 13),
	[42993] = Position(32313, 31976, 13),
}
local campfireEvents = {}
local function campfireRevert(leverPos, gatePos)
	local leverTile = Tile(leverPos)
	local lever = leverTile and leverTile:getItemById(LEVER_ON)
	if lever then
		lever:transform(LEVER_OFF)
	end
	local gateTile = Tile(gatePos)
	local floor = gateTile and gateTile:getItemById(1421)
	if floor then
		floor:remove(1)
	end
	Game.createItem(1423, 1, gatePos)
end
for uid, gatePos in pairs(campfires) do
	local action = Action()
	function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
		local gateTile = Tile(gatePos)
		if not gateTile then
			return true
		end
		if item:getId() == LEVER_OFF and gateTile:getItemById(1423) then
			gateTile:getItemById(1423):remove(1)
			Game.createItem(1421, 1, gatePos)
			item:transform(LEVER_ON)
			campfireEvents[uid] = addEvent(campfireRevert, 300 * 1000, fromPosition, gatePos)
		elseif item:getId() == LEVER_ON and gateTile:getItemById(1421) then
			gateTile:getItemById(1421):remove(1)
			Game.createItem(1423, 1, gatePos)
			item:transform(LEVER_OFF)
			if campfireEvents[uid] then
				stopEvent(campfireEvents[uid])
				campfireEvents[uid] = nil
			end
		end
		return true
	end
	action:uid(uid)
	action:register()
end

-- Sixth-seal lever chain (uids 42992-42988, in order). Each lever rests
-- at SEAL_REST (1946); pulling sets it to SEAL_PULLED (1945), sets its
-- flag, fires its effect pattern, and reverts the lever visual after its
-- timer (lever1 10s, levers 2-5 300s). Flags persist through reverts.
local seal6levers = {
	[42992] = { needs = nil, sets = B.SixthSealLever1, time = 10, cancel = "This switch has been already used.", effects = {
		Position(32217, 31845, 14), Position(32218, 31845, 14), Position(32219, 31845, 14), Position(32220, 31845, 14),
		Position(32217, 31843, 14), Position(32218, 31842, 14), Position(32219, 31841, 14),
	} },
	[42991] = { needs = B.SixthSealLever1, sets = B.SixthSealLever2, time = 300, cancel = "You have already used this switch.", effects = {
		Position(32217, 31844, 14), Position(32218, 31844, 14), Position(32219, 31843, 14),
		Position(32220, 31845, 14), Position(32219, 31845, 14),
	} },
	[42990] = { needs = B.SixthSealLever2, sets = B.SixthSealLever3, time = 300, cancel = "You have already used this switch.", effects = {
		Position(32217, 31842, 14), Position(32219, 31843, 14), Position(32219, 31845, 14),
		Position(32218, 31844, 14), Position(32217, 31844, 14), Position(32217, 31845, 14),
	} },
	[42989] = { needs = B.SixthSealLever3, sets = B.SixthSealLever4, time = 300, cancel = "You have already used this switch.", effects = {
		Position(32217, 31845, 14), Position(32218, 31846, 14), Position(32218, 31844, 14),
		Position(32219, 31845, 14), Position(32220, 31846, 14),
	} },
	[42988] = { needs = B.SixthSealLever4, sets = B.SixthSeal, time = 300, cancel = "You have already used this switch.", effects = {
		Position(32219, 31841, 14), Position(32219, 31842, 14), Position(32219, 31846, 14), Position(32217, 31843, 14),
		Position(32217, 31844, 14), Position(32217, 31845, 14), Position(32218, 31843, 14), Position(32218, 31845, 14),
	} },
}
local function seal6Revert(leverPos)
	local leverTile = Tile(leverPos)
	local lever = leverTile and leverTile:getItemById(SEAL_PULLED)
	if lever then
		lever:transform(SEAL_REST)
	end
end
for uid, lever in pairs(seal6levers) do
	local action = Action()
	function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
		if item:getId() ~= SEAL_REST then
			player:sendCancelMessage(lever.cancel)
			return true
		end
		local needsOk = lever.needs == nil or player:getStorageValue(lever.needs) == 1
		if needsOk and player:getStorageValue(lever.sets) == -1 then
			item:transform(SEAL_PULLED)
			player:setStorageValue(lever.sets, 1)
			for _, effectPos in ipairs(lever.effects) do
				effectPos:sendMagicEffect(11)
			end
			addEvent(seal6Revert, lever.time * 1000, fromPosition)
		end
		return true
	end
	action:uid(uid)
	action:register()
end

-- Reveal stair switch (uid 13311): removes the stone wall hiding the stair.
local revealstair = Action()
function revealstair.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getId() == LEVER_OFF then
		local wallTile = Tile(Position(32266, 31860, 11))
		local wall = wallTile and wallTile:getItemById(1498)
		if wall then
			wall:remove(1)
		end
		item:transform(LEVER_ON)
	else
		player:sendCancelMessage("This switch has already been used.")
	end
	return true
end
revealstair:uid(13311)
revealstair:register()

-- Magic-wall switches (uids 13309/13310): remove a stone wall for 300s,
-- then restore it. Revert args are positions only.
local function mwRevert(leverPos, wallPos)
	local wallTile = Tile(wallPos)
	if wallTile and not wallTile:getItemById(1498) then
		Game.createItem(1498, 1, wallPos)
	end
	local leverTile = Tile(leverPos)
	local lever = leverTile and leverTile:getItemById(LEVER_ON)
	if lever then
		lever:transform(LEVER_OFF)
	end
end
local mwswitches = {
	[13309] = Position(32259, 31891, 10),
	[13310] = Position(32259, 31890, 10),
}
for uid, wallPos in pairs(mwswitches) do
	local action = Action()
	function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
		if item:getId() == LEVER_OFF then
			local wallTile = Tile(wallPos)
			local wall = wallTile and wallTile:getItemById(1498)
			if wall then
				wall:remove(1)
			end
			item:transform(LEVER_ON)
			addEvent(mwRevert, 300 * 1000, fromPosition, wallPos)
		else
			player:sendCancelMessage("This switch has already been used.")
		end
		return true
	end
	action:uid(uid)
	action:register()
end

-- Dead body (uid 14997): first use grants the container; repeat: empty.
-- CONTENTS OMITTED (Questlog 2237/2238/1955/2236 are railings/ramp here --
-- see DBODY FLAGS in the header). Container 1988 itself is not a
-- container in our data (no containerSize) -- CONTAINER-BLOCKED.
local dbody = Action()
function dbody.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(B.DeadBody) == -1 then
		player:setStorageValue(B.DeadBody, 1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a backpack.")
		player:addItem(2854, 1)
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The body is empty.")
	end
	return true
end
dbody:uid(14997)
dbody:register()
