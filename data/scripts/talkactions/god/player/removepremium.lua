local removePremium = TalkAction("/removepremium")

-- God-only mirror of /addpremium. Premium is account-wide: this touches the
-- named player's whole account, same as /addpremium does.
-- Uses premium_ends_at (the column the engine actually reads) with the
-- shop stacking rule in reverse: removing from an already-expired account
-- is a no-op; removing more days than remain turns premium fully off (0).
function removePremium.onSay(player, words, param)
	if param == "" then
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Usage: /removepremium <player name>, <days>")
		return false
	end

	local split = param:split(",")
	local name = split[1]:trim()
	local days = tonumber(split[2]) or 30
	if days <= 0 then
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Days must be a positive number.")
		return false
	end

	local now = os.time()
	local target = Player(name)
	if target then
		local endsAt = target:getPremiumEndsAt()
		if endsAt <= now then
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, target:getName() .. " has no premium to remove.")
			return false
		end
		local newEndsAt = endsAt - days * 86400
		if newEndsAt <= now then
			newEndsAt = 0
		end
		target:setPremiumEndsAt(newEndsAt)
		if newEndsAt == 0 then
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Removed all premium from " .. target:getName() .. ".")
			target:sendTextMessage(MESSAGE_INFO_DESCR, "Your premium time has been removed.")
		else
			local left = math.ceil((newEndsAt - now) / 86400)
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Removed " .. days .. " premium days from " .. target:getName() .. " (" .. left .. " days left).")
			target:sendTextMessage(MESSAGE_INFO_DESCR, days .. " premium days were removed from your account.")
		end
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
				if endsAt <= now then
					player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Offline player " .. name .. " has no premium to remove.")
				else
					local newEndsAt = endsAt - days * 86400
					if newEndsAt <= now then
						newEndsAt = 0
					end
					db.query("UPDATE `accounts` SET `premium_ends_at` = " .. newEndsAt .. " WHERE `id` = " .. accountId)
					if newEndsAt == 0 then
						player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Removed all premium from offline player " .. name .. ".")
					else
						local left = math.ceil((newEndsAt - now) / 86400)
						player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Removed " .. days .. " premium days from offline player " .. name .. " (" .. left .. " days left).")
					end
				end
			end
		else
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Player " .. name .. " not found.")
		end
	end

	return false
end

removePremium:separator(" ")
removePremium:accountType(6)
removePremium:access(true)
removePremium:register()
