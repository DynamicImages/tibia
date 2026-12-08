local loginMessage = CreatureEvent("loginMessage")

-- OTGuard Shadow + bot-detector session recording (no-root build, 2026-12-08).
-- ONE shared onLogin hook (otguard-eval/AUDIT.md §6): Shadow enforcement reads
-- the auth.log line; the detector reads behavior_sessions. Neither may ever
-- break a login: everything below runs inside pcall, and the session table
-- must exist before this ships (deploy creates it) or db.query errors land
-- in the server log on every login.
-- Auth log path is live-server; the prover test copy overrides this one line
-- to prover-server/otguard-auth.log (prover tree only, never the branch).
local SHADOW_AUTH_LOG = "/home/marketin/logs/otguard-auth.log"
-- Labels are applied at READ time, not here: prover fixtures (players 22/15)
-- are bots by construction on the prover, Jared/staff are human on live.
-- Writing them here would mislabel live players who happen to share an id,
-- so the hook always records label NULL.
local function recordLoginSession(player)
	pcall(function()
		-- Shadow auth.log line: ts ip name accid level voc os (tab-separated).
		-- Byte order (proven 2026-12-08, was wrong first): getIp() returns
		-- the engine int, which is the sockaddr bytes read as a host int —
		-- LOW byte is the FIRST octet (127.0.0.1 reads as 0x0100007F).
		-- Big-endian conversion prints 1.0.0.127 and bans would never match.
		local client = player:getClient()
		local osCode = (client and client.os) or 0
		local ipInt = player:getIp() or 0
		local ipStr = string.format("%d.%d.%d.%d",
			ipInt & 0xFF,
			(ipInt >> 8) & 0xFF,
			(ipInt >> 16) & 0xFF,
			(ipInt >> 24) & 0xFF)
		local f = io.open(SHADOW_AUTH_LOG, "a")
		if f then
			f:write(string.format("%d\t%s\t%s\t%d\t%d\t%d\t%d\n",
				os.time(),
				ipStr,
				player:getName(),
				player:getAccountId(),
				player:getLevel(),
				player:getVocation():getId(),
				osCode))
			f:close()
		end
		-- Detector session row (behavior_sessions; ints only, no strings).
		-- getGuid() is the DATABASE id (22); getId() is the runtime
		-- creature id (0x10000018) and must never go in this table.
		db.query(string.format(
			"INSERT INTO `behavior_sessions` (`player_id`, `account_id`, `login_ts`, `ip`) VALUES (%d, %d, %d, %d)",
			player:getGuid(), player:getAccountId(), os.time(), ipInt))
	end)
end

function loginMessage.onLogin(player)
    local rewardChest = player:getRewardChest()
    local rewardContainerCount = 0
    for _, item in ipairs(rewardChest:getItems()) do
        if item:getId() == ITEM_REWARD_CONTAINER then
            rewardContainerCount = rewardContainerCount + 1
        end
    end
    if rewardContainerCount > 0 then
        player:sendTextMessage(MESSAGE_STATUS_DEFAULT, string.format("You have %d reward%s in your reward chest.", rewardContainerCount, rewardContainerCount > 1 and "s" or ""))
    end

    local serverName = configManager.getString(configKeys.SERVER_NAME)
    local loginStr = "Welcome to " .. serverName .. "!"
    if player:getLastLoginSaved() <= 0 then
        loginStr = loginStr .. " Please choose your outfit."
        player:sendOutfitWindow()
    else
        loginStr = string.format("Your last visit in %s: %s.", serverName, os.date("%d %b %Y %X", player:getLastLoginSaved()))
    end
    player:sendTextMessage(MESSAGE_STATUS_DEFAULT, loginStr)

    local vocation = player:getVocation()
    local promotion = vocation:getPromotion()
    if player:isPremium() then
        local value = player:getStorageValue(PlayerStorageKeys.promotion)
        if value and value == 1 then
            player:setVocation(promotion)
        end
    elseif not promotion then
        player:setVocation(vocation:getDemotion())
    end

    -- Update Experience Rate Stamina
    player:updateStamina()

    player:registerEvent("logoutMessage")

    player:openChannel(10)

	if configManager.getBoolean(RESET_SYSTEM_ENABLED) then
		if ResetBonusConfig then
			ResetBonusConfig.applyBonuses(player)
		end
	end

    if player:isTokenProtected() then
        player:setTokenLocked(true)
        player:popupFYI("=== TOKEN PROTECTION ===\n\nYour account is protected by TOKEN.\n\nYou cannot move or drop items until you unlock.\n\nType: !token <your_password>\n\nto unlock your character.")
        player:sendTextMessage(MESSAGE_STATUS_CONSOLE_RED, "[Token] You are LOCKED! Type !token <password> to unlock.")
    end

    recordLoginSession(player)

    return true
end
loginMessage:register()

local logoutMessage = CreatureEvent("logoutMessage")
function logoutMessage.onLogout(player)
    local playerId = player:getId()
    nextUseStaminaTime[playerId] = nil
    WorkbenchSessions.clearOwner(playerId, false)
    ImbuingWindow.close(player)
    -- Close the detector session row (no-root build, 2026-12-08). Same
    -- pcall rule as login: a failure here must never break a logout.
    -- NOTE: playerId above is the RUNTIME creature id (correct for the
    -- stamina/workbench maps); the DB row needs getGuid(), not getId().
    pcall(function()
        db.query(string.format(
            "UPDATE `behavior_sessions` SET `logout_ts` = %d WHERE `player_id` = %d AND `logout_ts` IS NULL ORDER BY `login_ts` DESC LIMIT 1",
            os.time(), player:getGuid()))
    end)
    return true
end
logoutMessage:register()
