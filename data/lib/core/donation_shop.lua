-- ============================================================================
-- Donation Shop - Payment Integration Module
-- ============================================================================
-- Jared's Tibia 8.6 OT Server - Donation System
-- Monetization model: "pay to save time + cosmetics, NEVER pay-to-win"
--
-- This module is the SINGLE integration point for real payment processing.
-- Currently uses a PLACEHOLDER that grants coins with an audit log entry.
--
-- TO CONNECT REAL PAYMENTS (Stripe, PayPal, etc.):
--   1. Set up a webhook endpoint on your web server that receives payment
--      confirmations from your payment provider.
--   2. The webhook handler should call:
--        DonationShop.grantCoins(accountId, coinAmount, paymentReference)
--      Where:
--        - accountId: the `id` from the `accounts` table
--        - coinAmount: number of Tibia Coins to credit
--        - paymentReference: your provider's transaction ID (e.g. Stripe pi_xxx)
--   3. The webhook can call this via:
--      Option A: Direct database UPDATE on accounts.tibia_coins + INSERT into
--                shop_history (see grantCoins implementation below for the
--                exact queries).
--      Option B: A small HTTP-to-Lua bridge that executes this module's
--                functions through the server's LuaScriptInterface.
--      Option C: Write pending grants to a `donation_queue` table and have
--                a globalevent poll it every 60 seconds (most robust against
--                web/server being on different machines).
--
-- COIN PACKS (suggested pricing - adjust to your donation page):
--   250 coins  = ~$2.50 USD  (30 days Premium)
--   750 coins  = ~$7.50 USD  (90 days Premium)
--   1500 coins = ~$15 USD    (180 days Premium)
--   3000 coins = ~$30 USD    (360 days Premium)
--
-- STORE CATALOG: data/store/gamestore.xml (8.6-appropriate items only)
-- ============================================================================

DonationShop = {}

-- Maximum coins per account (matches god command limit)
DonationShop.MAX_COINS = 4294967295

--- Grant Tibia Coins to an account after a confirmed payment.
-- This is the function your payment webhook calls.
-- @param accountId number The account `id` from the `accounts` table.
-- @param coinAmount number Number of Tibia Coins to add (must be positive).
-- @param paymentReference string Your payment provider's transaction ID.
--        Use "PAYMENT_PLACEHOLDER" for manual/test grants.
-- @param titleOverride string|nil Optional audit-row title (referral rewards use it).
-- @param playerId number|nil Optional player `id` for the shop_history audit row.
--        shop_history.player is NOT NULL with an FK to players(id), so 0 is
--        rejected and the audit row is lost. When omitted, the account's
--        first player is used; if the account has no players at all, the
--        audit row is skipped (with a warning) instead of erroring.
-- @return boolean success, string message
function DonationShop.grantCoins(accountId, coinAmount, paymentReference, titleOverride, playerId)
    accountId = tonumber(accountId)
    coinAmount = math.floor(tonumber(coinAmount) or 0)
    paymentReference = tostring(paymentReference or "PAYMENT_PLACEHOLDER")

    if not accountId or accountId <= 0 then
        return false, "Invalid account ID."
    end
    if coinAmount <= 0 then
        return false, "Coin amount must be positive."
    end

    -- Get current balance
    local resultId = db.storeQuery(
        "SELECT `tibia_coins` FROM `accounts` WHERE `id` = " .. accountId .. " LIMIT 1")
    if resultId == false then
        return false, "Account not found."
    end
    local currentCoins = result.getDataInt(resultId, "tibia_coins")
    result.free(resultId)

    if currentCoins >= DonationShop.MAX_COINS then
        return false, "Account already at maximum Tibia Coins."
    end

    local newBalance = math.min(currentCoins + coinAmount, DonationShop.MAX_COINS)
    local added = newBalance - currentCoins

    -- Update balance
    if not db.query("UPDATE `accounts` SET `tibia_coins` = " .. newBalance ..
                     " WHERE `id` = " .. accountId) then
        return false, "Database update failed."
    end

    -- Audit log: distinguish payment grants from god commands.
    -- Title prefix "PAYMENT_PLACEHOLDER" marks grants made through this module
    -- before real payment processing is wired up. After Stripe (or other
    -- provider) is connected, the paymentReference will be the real
    -- transaction ID (e.g. "pi_3Ox...") and the title will reflect that.
    local title
    if titleOverride and titleOverride ~= "" then
        title = titleOverride
    elseif paymentReference == "PAYMENT_PLACEHOLDER" then
        title = "PAYMENT_PLACEHOLDER: manual/test coin grant"
    else
        title = "Donation: payment " .. paymentReference
    end

    -- Log to shop_history (account-level grant). shop_history.player is
    -- NOT NULL with an FK to players(id), so 0 is rejected and the audit
    -- row is lost (battle-tested 2026-11-10: both referral grants paid
    -- but their audit INSERTs failed on the FK). Prefer an explicit
    -- player id; otherwise fall back to the account's first player; if
    -- the account has no players at all, skip the row (with a warning)
    -- instead of logging a MySQL error.
    local auditPlayerId = tonumber(playerId) or 0
    if auditPlayerId <= 0 then
        local pidResult = db.storeQuery(
            "SELECT `id` FROM `players` WHERE `account_id` = " .. accountId .. " ORDER BY `id` LIMIT 1")
        if pidResult ~= false then
            auditPlayerId = result.getDataInt(pidResult, "id")
            result.free(pidResult)
        end
    end
    if auditPlayerId > 0 then
        db.query(string.format(
            "INSERT INTO `shop_history` (`account`, `player`, `date`, `title`, `price`, `costSecond`, `count`, `target`) " ..
            "VALUES (%d, %d, NOW(), %s, %d, 0, 1, %s)",
            accountId,
            auditPlayerId,
            db.escapeString(title),
            added,
            db.escapeString(paymentReference)
        ))
    else
        print(string.format("[DonationShop] WARNING: account %d has no players; audit row skipped (ref: %s).",
            accountId, paymentReference))
    end

    -- Notify online players on this account
    for _, player in ipairs(Game.getPlayers()) do
        if player:getAccountId() == accountId then
            player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE,
                string.format("You received %d Tibia Coins. Thank you for supporting the server!", added))
            -- Refresh coin balance on client if the method exists
            if player.setTibiaCoins then
                player:setTibiaCoins(newBalance)
            end
        end
    end

    print(string.format("[DonationShop] Granted %d coins to account %d (ref: %s). New balance: %d",
        added, accountId, paymentReference, newBalance))

    return true, string.format("Granted %d Tibia Coins to account %d.", added, accountId)
end

--- Get the current Tibia Coin balance for an account.
-- @param accountId number
-- @return number balance, or nil if account not found
function DonationShop.getBalance(accountId)
    accountId = tonumber(accountId)
    if not accountId then return nil end
    local resultId = db.storeQuery(
        "SELECT `tibia_coins` FROM `accounts` WHERE `id` = " .. accountId .. " LIMIT 1")
    if resultId == false then return nil end
    local balance = result.getDataInt(resultId, "tibia_coins")
    result.free(resultId)
    return balance
end

--- Remove coins from an account (refunds / corrections).
-- @param accountId number
-- @param coinAmount number
-- @param reason string
-- @return boolean success, string message
function DonationShop.removeCoins(accountId, coinAmount, reason)
    accountId = tonumber(accountId)
    coinAmount = math.floor(tonumber(coinAmount) or 0)
    reason = tostring(reason or "correction")
    if not accountId or coinAmount <= 0 then
        return false, "Invalid parameters."
    end
    local balance = DonationShop.getBalance(accountId)
    if not balance then return false, "Account not found." end
    if balance < coinAmount then
        return false, "Insufficient coins."
    end
    local newBalance = balance - coinAmount
    if not db.query("UPDATE `accounts` SET `tibia_coins` = " .. newBalance ..
                     " WHERE `id` = " .. accountId) then
        return false, "Database update failed."
    end
    db.query(string.format(
        "INSERT INTO `shop_history` (`account`, `player`, `date`, `title`, `price`, `costSecond`, `count`, `target`) " ..
        "VALUES (%d, 0, NOW(), %s, %d, 0, 1, %s)",
        accountId,
        db.escapeString("DonationShop: coin removal (" .. reason .. ")"),
        -coinAmount,
        db.escapeString(reason)
    ))
    print(string.format("[DonationShop] Removed %d coins from account %d (reason: %s)",
        coinAmount, accountId, reason))
    return true, string.format("Removed %d Tibia Coins from account %d.", coinAmount, accountId)
end

print("[DonationShop] Payment integration module loaded. Webhook integration point: DonationShop.grantCoins(accountId, coins, paymentReference)")
