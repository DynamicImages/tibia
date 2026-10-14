-- /donate - Simulate a donation payment (god only, for testing)
-- Usage: /donate <player name>, <coins> [, <payment reference>]
-- Example: /donate Patch, 250
-- Example: /donate Patch, 250, pi_test123
--
-- This exercises the same code path as a real payment webhook:
-- DonationShop.grantCoins(accountId, coins, paymentReference)
-- Grants are logged with "PAYMENT_PLACEHOLDER" unless a reference is given.

local donate = TalkAction("/donate")

function donate.onSay(player, words, param)
    local split = param:splitTrimmed(",")
    if not split[1] or not split[2] then
        player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE,
            "Usage: /donate <player name>, <coins> [, <payment reference>]")
        return false
    end

    local targetName = split[1]
    local coins = math.floor(tonumber(split[2]) or 0)
    local ref = split[3] or "PAYMENT_PLACEHOLDER"

    if coins <= 0 then
        player:sendCancelMessage("Coin amount must be positive.")
        return false
    end

    -- Resolve player -> account
    local resultId = db.storeQuery(
        "SELECT `account_id` FROM `players` WHERE LOWER(`name`) = LOWER(" ..
        db.escapeString(targetName) .. ") LIMIT 1")
    if resultId == false then
        player:sendCancelMessage("Player not found: " .. targetName)
        return false
    end
    local accountId = result.getDataInt(resultId, "account_id")
    result.free(resultId)

    local ok, msg = DonationShop.grantCoins(accountId, coins, ref)
    if ok then
        player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE,
            "[Donate] " .. msg .. " (ref: " .. ref .. ")")
    else
        player:sendCancelMessage("[Donate] Failed: " .. msg)
    end
    return false
end

donate:separator(" ")
donate:accountType(6) -- god only
donate:access(true)
donate:register()
