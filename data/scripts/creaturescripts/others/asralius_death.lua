-- Asralius -- Rookie Guard Quest, Mission 1 death flow (spec §6).
-- Spec: npc-leak-program/specs/asralius-spec.md (map verdict 2026-10-28).
--
-- CHOSEN EQUIVALENT (no engine changes): prevent-death + modal + in-memory
-- adjust + teleport + kick. onPrepareDeath returning false cancels the
-- killing blow entirely; there is no "dead but waiting for modal OK" state,
-- so the modal is shown while the player is still alive and the outcome is
-- applied from onModalWindow, from the 120s timeout, or on next login.
--
-- LIVE-INERT until the Dimension bridge exists: the flow is gated on
-- Mission01 == 0 (the bridge marker, set by the future Dimension bridge
-- script -- nothing sets it yet). It NEVER fires on Mission01 == -1, so no
-- new player's first death is hijacked. No Dimension bridge, demon spawn,
-- world-spawn entry, chest script, or map op lives in this file.
--
-- ROOF_POS (32097, 32219, 5) is SUPERSEDED. JARED'S TRUE POSITION
-- 2026-10-28: ROOF_POS (32100, 32192, 5), verified on branch map
-- (md5 7097c5aceeef5d9c93a1aacb38d9864e) AND on a fresh VPS fetch of the
-- live map (md5 c0ab51706559d5b65c0f786372a45e81), identical on both:
-- sole item 408 wooden flooring, no action/unique id, no blocking item.
-- It is the z5 top floor of the NORTHERN building (x32097-32108,
-- y32189-32196 wooden flooring; west railing/wall x32096, north
-- wall/railing y32188; stairs at the south edge (32098, 32197, 5)
-- 469 down / (32098, 32197, 6) 500 + 1977 stone stairs).
-- MAP DISCREPANCY, FLAGGED NOT HIDDEN: this tile is NOT above the
-- temple footprint (x32092-32102, y32215-32223) -- it is 27 tiles
-- north of the temple centre, with a z5 void gap y32198-32214 between
-- them, and the tile directly below it at z7 (32100, 32192, 7) is a
-- WALL (500 stone floor + 1294 stone wall + 2908 lit wall lamp), not
-- temple interior. So "temple roof" is Jared's label, not a map
-- relation this worker could confirm; the coordinate itself is
-- Jared-confirmed and map-verified walkable, and the proof run must
-- use it. NEVER use a z6 interior coordinate: there is still NO
-- walkable z6 roof floor over the temple.
--
-- DELTAS vs. a real death (spec §6): no corpse, no death log/broadcast, no
-- blessing consumption, no skill loss -- the 10% reduction is entirely
-- script-computed, exp-only. Modal is OTC-only (ProtocolGame gates
-- sendModalWindow/parseModalWindowAnswer on isOTC); the 120s timeout is the
-- vanilla-client fallback. No DB query is used: the kick's logout save
-- persists the reduced experience and the roof tile as loginPosition.
--
-- Registration: RevScript self-registration, following the
-- banshee_reward_modal.lua precedent (CreatureEvent:type(...):register()
-- plus a login event that registers the per-player events). No events.xml
-- entry: events.xml holds no reference to BansheeRewardModal or PartyIcons
-- either -- files under data/scripts/creaturescripts load on their own.
local ROOF_POS = Position(32100, 32192, 5) -- Jared's TRUE position, verified 2026-10-28, see header
local MODAL_WINDOW_ID = 15044
local BUTTON_OK = 1
local MODAL_TIMEOUT_MS = 120 * 1000

-- [playerGuid] = true while the death modal is shown and unanswered.
-- Cleared on answer, on timeout, and on login completion, so a stale answer
-- can never apply the outcome twice.
local pendingModal = {}

local function showDeathModal(player)
	-- Modal text is implementer-written: the spec fixes the dialogue chain
	-- lines but not the modal wording.
	local window = ModalWindow(MODAL_WINDOW_ID, "Defeat",
		"You have been struck down, but Asralius could not save you in time. Press OK to wake up on the temple roof, where he will tend to your wounds.")
	window:addButton(BUTTON_OK, "OK")
	window:setDefaultEnterButton(BUTTON_OK)
	window:sendToPlayer(player)
end

-- Shared outcome: 10% experience reduction + teleport to the roof tile.
-- Does NOT kick: the modal/timeout paths kick separately below, and the
-- login path must never kick a just-logged-in player.
local function applyDeathOutcome(player)
	local saved = player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission01DeathExp)
	if saved > 0 then
		local target = saved - math.floor(saved * 0.10)
		local current = player:getExperience()
		if current > target then
			player:removeExperience(current - target, false)
		end
	end
	player:teleportTo(ROOF_POS)
	pendingModal[player:getGuid()] = nil
end

local function applyDeathOutcomeAndKick(player)
	applyDeathOutcome(player)
	player:remove()
end

local function onDeathModalTimeout(playerId)
	local player = Player(playerId)
	if not player then
		return
	end
	if pendingModal[player:getGuid()] and player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission01) == 1 then
		applyDeathOutcomeAndKick(player)
	end
end

local prepareDeathEvent = CreatureEvent("AsraliusDeathPrepareDeath")

function prepareDeathEvent.onPrepareDeath(player, killer)
	local mission01 = player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission01)
	if mission01 == 1 then
		-- Sequence already in progress: re-show (sendToPlayer dedups)
		-- and stay unkillable. NEVER return true here.
		-- NOTE: the saved pre-loss experience is NOT re-saved here.
		-- Coordinator fix: mark pending AND re-arm the timeout, so
		-- this path is bounded even after a login-completion cleared
		-- the original pending flag (otherwise a re-shown modal here
		-- could never be answered into an outcome). applyDeathOutcome
		-- is idempotent (current == target after a prior reduction),
		-- so re-applying after login completion reduces nothing.
		showDeathModal(player)
		pendingModal[player:getGuid()] = true
		addEvent(onDeathModalTimeout, MODAL_TIMEOUT_MS, player:getId())
		return false
	end
	if mission01 ~= 0 then
		-- Every other path returns true EXPLICITLY: a nil return also
		-- yields false on this fork and would cancel blows it must not.
		return true
	end
	player:setStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission01DeathExp, player:getExperience())
	showDeathModal(player)
	player:setStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission01, 1)
	pendingModal[player:getGuid()] = true
	addEvent(onDeathModalTimeout, MODAL_TIMEOUT_MS, player:getId())
	return false
end

prepareDeathEvent:type("preparedeath")
prepareDeathEvent:register()

local modalEvent = CreatureEvent("AsraliusDeathModal")

function modalEvent.onModalWindow(player, modalWindowId, buttonId, choiceId)
	if modalWindowId ~= MODAL_WINDOW_ID then
		return true
	end
	if buttonId ~= BUTTON_OK then
		return true
	end
	if not pendingModal[player:getGuid()] then
		-- Already answered, timed out, or login-completed: never re-apply.
		return true
	end
	if player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission01) ~= 1 then
		return true
	end
	applyDeathOutcomeAndKick(player)
	return true
end

modalEvent:type("modalwindow")
modalEvent:register()

local loginEvent = CreatureEvent("AsraliusDeathLogin")

function loginEvent.onLogin(player)
	player:registerEvent("AsraliusDeathPrepareDeath")
	player:registerEvent("AsraliusDeathModal")
	if player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission01) == 1 then
		local saved = player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission01DeathExp)
		local position = player:getPosition()
		local onRoofTile = position.x == ROOF_POS.x and position.y == ROOF_POS.y and position.z == ROOF_POS.z
		if saved > 0 and not onRoofTile then
			-- Logout-with-modal-pending saved the old tile, not the roof:
			-- complete the interrupted sequence (reduction + teleport,
			-- NO kick on login).
			applyDeathOutcome(player)
		end
	end
	return true
end

loginEvent:type("login")
loginEvent:register()
