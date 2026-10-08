# Testing Strategy

## Philosophy
**100% or don't claim it.** Every "verified" means executed in the real path, not reasoned about.

## Three Layers

### 1. Syntax (Fast)
- `luac -p script.lua` on all Lua scripts
- Catches syntax errors before they hit the server
- Run in CI on every datapack change
- 785 NPCs + quest scripts checked in seconds

### 2. Protocol Automation (Medium)
- Python harness that speaks the Tibia 8.6 protocol
- Reuses the verified login probe (RSA + XTEA + auth)
- Extends to: move, talk, teleport, spawn, attack

**NPC Verification (785 NPCs):**
- For each NPC: send "hi", verify response (not crash)
- Send "bye", "trade", "mission" — verify dialogue doesn't soft-lock
- Catches the #1 bug: NPC script errors that crash the server

**Quest Regression:**
- Scripted bot: login → teleport → NPC dialogue → quest steps → verify reward
- Example: Annihilator quest
  1. Teleport to quest room
  2. Pull lever, verify demons spawn
  3. Kill demons (god mode), verify reward chest appears
  4. Open chest, verify Demon Armor in inventory
- Run on every datapack change

**Death/Damage Edge Cases:**
- God character: set HP to 1, spawn rat, verify death packet
- Verify respawn at temple (Thais 32369,32241,7)
- Verify god mode prevents death
- PvP: two test characters, verify damage numbers, skull system

### 3. Live Client (Slow)
- Start TFS, connect with WASM browser client
- Manual verification for final confirmation only
- Not for every change — the harness covers regression

## God-Mode Testing
TFS has GM permissions. The test character uses:
- `/t` — teleport
- `/i` — spawn item
- `/m` — spawn monster
- `/ghost` — invincible (for testing without dying)
- Set health to 1 manually for death tests

This is how CipSoft tests: god character, test server, automated regression.

## What We Test
- [ ] All 785 NPCs respond (no crashes)
- [ ] Top 15 quests complete end-to-end
- [ ] Death and respawn work
- [ ] PvP damage and skulls work
- [ ] Shops transact correctly (buy/sell)
- [ ] Raids spawn monsters on schedule

## What We Don't Test Manually
- Never click through 785 NPCs by hand — the harness does it
- Never manually run a quest to verify — the harness does it
- Human only reviews the harness output
