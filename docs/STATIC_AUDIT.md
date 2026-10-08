# Automated Audit: Static Analysis (Tier 1)

## Goal
Catch "quest is silently broken" WITHOUT playing it. Static analysis only.

## 1. Map Audit Script
**Input:** `.otbm` map file + `tibia.fandom.com` known-truth data

**Checks:**
- Parse the .otbm (use V0RT4C/ot-otbm library or RME: Redux core)
- For each known quest location (from fandom):
  - Chest/door exists at correct coordinates?
  - Has correct Action ID?
  - Has correct Unique ID?
- Temple positions correct? (Thais 32369,32241,7 etc.)
- Depot/mailbox positions correct?
- Spawn coverage: are there monsters in hunting areas?

**Output:** Pass/fail per check. Fails the build if a check regresses.

**Known-truth source:** tibia.fandom.com quest pages (coordinates, action IDs)

## 2. Static Quest Analysis
**Input:** `data/actions/scripts/`, `data/movements/scripts/`, `items.otb`

**Checks:**
- Every quest door/chest Action ID referenced in the map MUST have a matching script
  - Parse map → extract all action IDs
  - Parse scripts → extract all registered action IDs
  - Diff: any map action ID without a script = BROKEN QUEST
- Every script's item IDs MUST exist in `items.otb`
  - Parse scripts → extract item ID references
  - Check against items.otb
  - Any unknown ID = BROKEN SCRIPT
- Every NPC referenced in quests MUST exist in `data/npc/`
- Every monster referenced in raids MUST exist in `data/monster/`

**Output:** List of dangling references. Zero tolerance — any dangling = fail.

## 3. Formula Spot-Checks
**Input:** TFS source code, documented 8.6 behavior

**Checks:**
- Exp curve: verify formula matches 8.6 (tibia.fandom.com)
- Loot rolls: verify drop rates are sane
- Combat: verify damage formulas (melee, distance, magic)

**Note:** TFS 1.8 formulas are community consensus (thousands of servers use them). We verify the ones players FEEL (exp, loot), not all of them.

## Implementation
- **Language:** Python (for map parsing, script analysis)
- **Libraries:** 
  - `V0RT4C/ot-otbm` (or RME: Redux core) for .otbm parsing
  - `tibiawiki-sql` for known-truth data
- **CI:** Run on every datapack change (GitHub Actions)
- **Status:** Not built yet — this is the Tier 1 work from PIPELINE.md

## Why This Matters
Manual testing doesn't scale. 785 NPCs × 20 quests × 20 raids = thousands of manual checks.
Static analysis catches 80% of "silently broken" issues in seconds, without running the server.
