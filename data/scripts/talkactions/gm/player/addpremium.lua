local addPremium = TalkAction("/addpremium")

-- NOTE (2026-10-30): this previously called target:addPremiumDays, which
-- has no Player binding in this fork (the online path errored and granted
-- nothing), and its offline path wrote the premdays/lastday columns that
-- migration 26 renamed away (the engine reads premium_ends_at only).
-- Both paths now use premium_ends_at with the shop stacking rule:
-- max(existing, now) + days, so re-granting an expired account never
-- shortchanges it. See /removepremium for the god-only mirror.
function addPremium.onSay(player, words, param)
	if not player:getGroup():getAccess() then
		return true
	end

	if param == "" then
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Usage: /addpremium <player name>, <days>")
		return false
	end

	local split = param:split(",")
	local name = split[1]:trim()
	local days = tonumber(split[2]) or 30

	local target = Player(name)
	if target then
		local endsAt = math.max(target:getPremiumEndsAt(), os.time()) + days * 86400
		target:setPremiumEndsAt(endsAt)
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Added " .. days .. " premium days to " .. target:getName() .. ".")
		target:sendTextMessage(MESSAGE_INFO_DESCR, "You received " .. days .. " premium days!")
	else
		-- Player offline, update database directly (same column the engine reads).
		local resultId = db.storeQuery("SELECT `account_id` FROM `players` WHERE `name` = " .. db.escapeString(name))
		if resultId then
			local accountId = result.getNumber(resultId, "account_id")
			result.free(resultId)

			local premiumResult = db.storeQuery("SELECT `premium_ends_at` FROM `accounts` WHERE `id` = " .. accountId)
			if premiumResult then
				local endsAt = result.getNumber(premiumResult, "premium_ends_at")
				result.free(premiumResult)

				local newEndsAt = math.max(endsAt, os.time()) + days * 86400
				db.query("UPDATE `accounts` SET `premium_ends_at` = " .. newEndsAt .. " WHERE `id` = " .. accountId)
				player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Added " .. days .. " premium days to offline player " .. name .. ".")
			end
		else
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Player " .. name .. " not found.")
		end
	end

	return false
end

addPremium:separator(" ")
addPremium:register()
