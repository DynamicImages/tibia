local setSpeed = TalkAction("/setspeed")

-- God-only. Sets a (single, online) character's walk speed to an absolute
-- value via a haste condition with a computed speed delta, the same
-- CONDITION_PARAM_SPEED pattern hireling foods and swift foot use.
-- Re-applying replaces the previous value cleanly (ConditionSpeed merges
-- by replacing speedDelta, it does not stack). Conditions are runtime
-- only: the boost lasts until logout, and /setspeed <name>, off removes
-- it early. Removing the condition also removes a real haste spell, so
-- this is a test-character tool, not something to use on live players.
-- Slowing below base speed (negative delta) is legal here but is a
-- prover-verification item, not yet proven in game.
function setSpeed.onSay(player, words, param)
	if param == "" then
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Usage: /setspeed <player name>, <speed>  (or /setspeed <player name>, off)")
		return false
	end

	local split = param:split(",")
	local name = split[1]:trim()
	local arg = split[2] and split[2]:trim() or ""

	local target = Player(name)
	if not target then
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Player " .. name .. " not found (must be online).")
		return false
	end

	-- Remove any existing haste condition first, mirroring the compat
	-- helper's try-both-ids pattern. This is what makes re-application
	-- replace instead of stack, and what "off" uses. A negative
	-- speedDelta flips the condition's type to PARALYZE
	-- (ConditionSpeed::setParam), so both types must be removed or a
	-- slow is never removed by "off".
	local function removeHaste()
		target:removeCondition(CONDITION_HASTE, CONDITIONID_COMBAT, 0)
		target:removeCondition(CONDITION_HASTE, CONDITIONID_DEFAULT, 0)
		target:removeCondition(CONDITION_PARALYZE, CONDITIONID_COMBAT, 0)
		target:removeCondition(CONDITION_PARALYZE, CONDITIONID_DEFAULT, 0)
	end

	if arg == "off" then
		removeHaste()
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, target:getName() .. "'s speed is back to " .. target:getSpeed() .. ".")
		return false
	end

	local desired = tonumber(arg)
	if not desired or desired <= 0 then
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Usage: /setspeed <player name>, <speed>  (speed must be a positive number, or 'off')")
		return false
	end

	local before = target:getSpeed()
	if desired == before then
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, target:getName() .. " is already at speed " .. before .. ".")
		return false
	end

	removeHaste()
	local delta = desired - target:getSpeed()
	-- A zero delta after removal means the target is already at the
	-- desired speed; adding a condition with speedDelta 0 would make
	-- startCondition roll random formula values instead (a random haste).
	if delta == 0 then
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, target:getName() .. " is already at speed " .. target:getSpeed() .. ".")
		return false
	end
	local condition = Condition(CONDITION_HASTE)
	condition:setParameter(CONDITION_PARAM_SPEED, delta)
	condition:setTicks(-1)
	target:addCondition(condition)

	player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, target:getName() .. "'s speed set from " .. before .. " to " .. target:getSpeed() .. " (lasts until logout; /setspeed " .. target:getName() .. ", off removes it).")
	return false
end

setSpeed:separator(" ")
setSpeed:accountType(6)
setSpeed:access(true)
setSpeed:register()
