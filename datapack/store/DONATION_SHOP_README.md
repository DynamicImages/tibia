# Donation Shop - 8.6 OT Server

**Monetization model:** "Pay to save time + cosmetics, NEVER pay-to-win" (Jared's directive)

## Store Catalog: `gamestore.xml`

59 offers across 7 categories. All items verified 8.6-appropriate.

### Categories

| Category | Offers | Notes |
|----------|--------|-------|
| Premium Time | 4 | 30/90/180/360 days. Classic donation staple. |
| Boosts | 1 | XP Boost (50%, 1hr). "Pay to save time." |
| Blessings | 6 | All 5 + full set. "Pay to save time" (avoid death loss). |
| Potions | 12 | Convenience bundles. Harmless. |
| Extra Services | 2 | Name Change, Sex Change. Account services. |
| Decorations | 30 | 8.6-era trophies, statues, tapestries. Cosmetics. |
| Beds | 4 | 8.6-era beds. Cosmetics. |

### Removed (not 8.6-appropriate or P2W)

- **Battle Pass** — modern system, didn't exist in 8.6
- **Prey Wildcards** — modern system
- **Mounts** — mounts didn't exist in 8.6
- **Hirelings / Hireling Dresses** — modern system
- **Task Hunt** — modern system
- **Outfits** (Elementalist, Deepling, Insectoid, Entrepreneur) — post-8.6 outfits; 8.6 outfits were quest-earned
- **Weapons** (Magic Sword, Fire Axe) — **P2W**, removed. These are strong/quest items.
- **Backpacks** (Feedbag) — post-8.6 item with special stats
- **312 modern decorations** — all had item IDs > 23399 (post-8.6 crystal store items)

### Backup

The original modern catalog is preserved at:
`data/store/gamestore.xml.modern-backup`

## Payment Integration

### Current State: PLACEHOLDER

Real payment processing (Stripe, PayPal, etc.) is **not yet connected**.
Jared's directive: "we can wire in real payments later."

### Integration Point

**File:** `data/lib/core/donation_shop.lua`

**Function:** `DonationShop.grantCoins(accountId, coinAmount, paymentReference)`

This is the SINGLE function your payment webhook calls. It:
1. Validates the account and amount
2. Updates `accounts.tibia_coins`
3. Logs to `shop_history` with the payment reference
4. Notifies online players on the account

### Connecting Stripe (when ready)

1. Create a Stripe webhook endpoint on your web server
2. On `payment_intent.succeeded`, call:
   ```sql
   -- Option A: Direct SQL (simplest)
   UPDATE `accounts` SET `tibia_coins` = `tibia_coins` + <coins>
   WHERE `id` = <accountId>;

   INSERT INTO `shop_history`
     (`account`, `player`, `date`, `title`, `price`, `costSecond`, `count`, `target`)
   VALUES
     (<accountId>, 0, NOW(),
      'Donation: payment <stripe_payment_id>', <coins>, 0, 1, '<stripe_payment_id>');
   ```
   ```lua
   -- Option B: Via Lua (if you have a Lua bridge)
   DonationShop.grantCoins(accountId, coins, "pi_3Ox...")
   ```

3. **Important:** Map the Stripe customer to the game account BEFORE granting.
   Typical flow: donation page → user enters account name → Stripe payment →
   webhook looks up `accounts.id` by name → grants coins.

4. **Idempotency:** Stripe webhooks can fire multiple times. Store processed
   `paymentReference` values and skip duplicates. The `shop_history.target`
   column stores the reference for auditing.

### Testing (God Only)

In-game god command:
```
/donate <player name>, <coins> [, <payment reference>]
```

Examples:
```
/donate Patch, 250
/donate Patch, 250, pi_test123
```

Without a reference, grants are logged as `PAYMENT_PLACEHOLDER` for easy
identification in `shop_history`.

### Suggested Coin Packs

| Coins | ~USD | Buys |
|-------|------|------|
| 250 | $2.50 | 30 days Premium |
| 750 | $7.50 | 90 days Premium |
| 1500 | $15 | 180 days Premium |
| 3000 | $30 | 360 days Premium |

Adjust to your actual donation page pricing.

## Database

Coins are stored in `accounts.tibia_coins` (see `schema.sql`).
Purchase history goes to `shop_history`.
The store system is enabled via `gameStore = true` in `config.lua`.

## Files Changed

- `data/store/gamestore.xml` — rebuilt for 8.6 (59 offers, was 370)
- `data/store/gamestore.xml.modern-backup` — original preserved
- `data/lib/core/donation_shop.lua` — NEW: payment integration module
- `data/lib/core/core.lua` — loads donation_shop.lua
- `data/scripts/talkactions/god/player/donate.lua` — NEW: /donate test command
- `data/store/DONATION_SHOP_README.md` — this file
