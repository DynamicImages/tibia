-- BehaviorSampler — bot-detector position sampler (observe-only).
-- 5 s tick, Game.getPlayers(), ghost-mode skip, one batched INSERT/tick
-- into behavior_samples (schema: behavior_samples.sql beside this file).
-- Pattern follows this tree's interval globalevents (boosted_display.lua).
--
-- Shadow rules (otguard-shadow/README.md):
--   * pcall everything — a sampler failure must never break gameplay.
--     Errors log once per boot, then stay quiet (no 5 s spam).
--   * label is ALWAYS NULL here. Labels are applied at read time,
--     never in the hook (shared-id mislabel risk).

local sampler = GlobalEvent("BehaviorSampler")

local errorLogged = false

local function sampleTick()
	local players = Game.getPlayers()
	if #players == 0 then
		return
	end
	local ts = os.time()
	local rows = {}
	for _, player in ipairs(players) do
		if not player:isInGhostMode() then
			local pos = player:getPosition()
			local target = player:getTarget()
			rows[#rows + 1] = string.format(
				"(%d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d, NULL)",
				player:getGuid(), ts,
				pos.x, pos.y, pos.z, player:getDirection(),
				player:getHealth(), player:getMana(),
				player:getLevel(), player:getVocation():getId(),
				target and target:getId() or 0)
		end
	end
	if #rows > 0 then
		db.query("INSERT INTO `behavior_samples` (`player_id`, `ts`, `x`, `y`, `z`, `direction`, `health`, `mana`, `level`, `vocation`, `target_id`, `label`) VALUES " .. table.concat(rows, ", "))
	end
end

function sampler.onThink(interval)
	local ok, err = pcall(sampleTick)
	if not ok and not errorLogged then
		errorLogged = true
		print("[BehaviorSampler] tick failed (logging once): " .. tostring(err))
	end
	return true
end

sampler:interval(5000)
sampler:register()
