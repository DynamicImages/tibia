# Automation Pipeline

## Goal
Build the pipeline once, reuse for every version (7.4, 8.6, 15.x). Never manually port a quest again.

## Quest Pipeline: Scrape → Generate → Verify

### 1. Scrape (TibiaWiki)
- TibiaWiki has structured quest data:
  - Missions and steps
  - Required items and levels
  - NPC names and locations
  - Rewards
  - Lever/door positions (from map data)
- Build a Python scraper (BeautifulSoup) for quest pages
- Output: JSON with quest structure

### 2. Generate (Wiki JSON → Lua)
- Templates for common quest patterns:
  - **Chest quest:** Walk to chest, open, get reward
  - **Lever quest:** Pull lever, spawn monsters, kill, get reward
  - **NPC mission:** Talk to NPC, get mission, return with items
- Generator fills templates with wiki data
- Output: Mateuzkl-compatible Lua scripts
  - `data/actions/scripts/quests/<quest>.lua`
  - `data/XML/quests.xml` entry

### 3. Verify (Protocol Harness)
- Harness runs the generated quest automatically
- Teleport to start, follow steps, verify reward
- If it fails, the generator has a bug (not the quest)
- 100% gate: generated quest must pass harness before commit

## NPC Pipeline

### 1. Scrape
- TibiaWiki NPC pages: keywords, responses, shop lists, locations

### 2. Generate
- NPC XML (name, position, look)
- Dialogue Lua (keyword → response mapping)
- Shop Lua (buy/sell lists)

### 3. Verify
- Harness sends "hi", "mission", "trade" to each NPC
- Verifies responses match wiki data
- Verifies shop transactions work

## Map/Item Converter

### Items (OTB)
- ID mapping tables between versions:
  - 8.6 ↔ 7.4
  - 8.6 ↔ 15.x
- We did this manually for OTG items (ClientID-native)
- Automate: parse both OTBs, generate mapping, convert

### Maps (.otbm)
- .otbm is version-specific (item IDs differ)
- Converter: parse .otbm, remap item IDs using mapping table, write new .otbm
- Verify: load converted map, check for unknown IDs (should be zero)

## Version Matrix

| Component | 8.6 | 7.4 | 15.x |
|-----------|-----|-----|------|
| Engine | Mateuzkl 1.8 ✅ | TBD | Canary |
| Map | otservme/global860 ✅ | Need | Need |
| Items | OTG global860 ✅ | Need mapping | Need mapping |
| Quests | Generate from wiki | Generate from wiki | Generate from wiki |
| NPCs | 785 (verify) | Generate from wiki | Generate from wiki |

## Build Once, Run Everywhere
- Scraper: version parameter (wiki URL changes per version)
- Generator: template parameter (Lua API differs slightly per engine)
- Verifier: protocol parameter (packet structures differ per version)
- Human: reviews the diff, approves the version

## Current Status
- [ ] Wiki scraper (not built)
- [ ] Lua generator (not built)
- [ ] Protocol harness (login probe exists, need to extend)
- [x] Item mapping (done manually for 8.6, need to automate)
- [x] Map (have 8.6, need converter for other versions)
