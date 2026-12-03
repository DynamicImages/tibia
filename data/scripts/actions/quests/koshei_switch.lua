-- Koshei the Deathless Quest: statue-order switch (Canary action_switch.lua).
-- DEPLOYED LIVE run 238 (2026-11-20) with map 150c829b, which stamps the
-- 162 coffin at (33273, 32458, 8); re-proven 18/18 on the deployed map
-- (manifest koshei:switch-positive, run238). Replaces branch
-- p1p2_koshei.lua's switch block (which checks plants 3697/3698 and a
-- hole 7520 -> 7525 -- none of those are the statues/coffin on our map;
-- see NOTES.md). Do NOT deploy alongside it.
--
-- BINDING ADAPTATION (the one behaviour-neutral change): Canary binds
-- :uid(3070). Uid 3070 is ABSENT from the whole branch map (full-map
-- scan), and the statue-room sundial 7534 at (33281, 32447, 8) -- the
-- item real Tibia has you use ("use the Ancient Sundial") -- carries
-- no uid. The sundial is UNIQUE on the branch map (full-map scan:
-- exactly one 7534 tile), so :id(7534) binds exactly the room's
-- sundial with no map stamp needed. If the window prefers uid
-- fidelity, it must stamp uid 3070 onto the sundial instead -- never
-- both (first-wins shadowing).
--
-- MAP STATE: the deployed map (150c829b) holds the 162 coffin at
-- (33273, 32458, 8), so the positive branch fires: statues in order +
-- sundial use transforms 162 -> 167 ("CLICK"), reverting after 2 min.
-- On the pre-deploy map the coffin already held 167 (OPEN state), so
-- the handler could only say "Nothing happens".
--
-- Statue pattern (Canary verbatim): 2062 at (33276, 32444, 8),
-- (33278, 32450, 8), (33284, 32450, 8); 2063 at (33281, 32442, 8),
-- (33286, 32444, 8). Branch map starts all five at 2063; the serving
-- transforms.lua action toggles 2062 <-> 2063 on use, so the player
-- reaches the pattern by toggling the three 2062 positions.
local config = {
	{ position = Position(33276, 32444, 8), itemId = 2062 },
	{ position = Position(33278, 32450, 8), itemId = 2062 },
	{ position = Position(33284, 32450, 8), itemId = 2062 },
	{ position = Position(33281, 32442, 8), itemId = 2063 },
	{ position = Position(33286, 32444, 8), itemId = 2063 },
}

local coffinPosition = Position(33273, 32458, 8)

local function revertCoffin()
	local coffinItem = Tile(coffinPosition):getItemById(167)
	if coffinItem then
		coffinItem:transform(162)
	end
end

local kosheiSwitch = Action()

function kosheiSwitch.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local statuesInOrder, statueItem = true, true
	for i = 1, #config do
		local statue = config[i]
		statueItem = Tile(statue.position):getItemById(statue.itemId)
		if not statueItem then
			statuesInOrder = false
			break
		end
	end

	if not statuesInOrder or Tile(coffinPosition):getItemById(167) then
		player:say("Nothing happens", TALKTYPE_MONSTER_SAY, false, player, toPosition)
		return true
	end

	local coffinItem = Tile(coffinPosition):getItemById(162)
	if coffinItem then
		coffinItem:transform(167)
		addEvent(revertCoffin, 2 * 60 * 1000)
		player:say("CLICK", TALKTYPE_MONSTER_SAY, false, player, coffinPosition)
	end
	return true
end

kosheiSwitch:id(7534)
kosheiSwitch:register()
