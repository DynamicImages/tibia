# Pipeline, Resources & References

## The Pipeline (The Moat)
From `~/workspace/projects/tibia-server/PIPELINE.md` (2026-10-06):

**Thesis:** The servers are products; the PIPELINE is the moat. Server #1 costs 100%. Server #2 should cost ~10%.

### Architecture: Everything as Code
```
pipeline/
├── engines/        # Pinned engine builds (git SHA), never "latest"
│   ├── tfs18-860/  # Mateuzkl — true 8.6 world (server 1)
│   └── canary/     # 15.x world (server 2)
├── datapacks/      # Versioned world content
├── clients/        # OTCv8 desktop + OTCR WASM browser
├── website/        # ONE MyAAC: shared accounts across ALL worlds
├── ops/            # provision.sh, deploy.sh, launch.sh, backup.sh, monitor.sh
├── verification/   # Quest/map/formula audit suite
└── docs/           # Runbooks: deploy, wipe, rollback, DDoS
```

**Rules:**
- A server that can't be rebuilt from script doesn't exist
- New world = compose pinned artifacts + config. Nothing hand-built.
- One account system across all worlds (Tibia's multi-world model)

### Verification Tiers
- **Tier 0 (smoke):** Server boots, map loads, login works, walk/combat/death/loot/NPC work
- **Tier 1 (automated):** Map audit script (check quest chests/doors vs tibia.fandom.com), static quest analysis (every action ID has a script), formula spot-checks
- **Tier 2 (ongoing):** Closed beta on top 20 quests, player-reported fixes

## Server Launch Artifact
- **Artifact:** `tibia-server-launch-plan` (hosted page)
- **Source:** Built from the 2026-10-06 research report
- **Status:** Started, pending completion verification

## URL Resources

### Engines
- **Mateuzkl 1.8 (8.6):** https://github.com/Mateuzkl/forgottenserver-downgrade-1.8-8.60
- **Canary (15.x):** https://github.com/opentibiabr/canary
- **TFS (10.x):** https://github.com/otland/forgottenserver/releases
- **Nekiro downgrades:** https://github.com/nekiro/TFS-1.4-Downgrades

### Clients
- **OTClient Redemption (modern):** https://github.com/opentibiabr/otclient
- **OTCv8 (8.6/10.x):** https://github.com/OTAcademy/otclientv8
- **OTCR fork (mehah):** https://github.com/etrechyp/otclient
- **Patched Tibia client:** https://github.com/dudantas/tibia-client/releases

### Datapacks & Maps
- **OTServBR Global (full RL):** https://github.com/opentibiabr/otservbr-global/issues/584
- **Canary releases (with datapack):** https://github.com/opentibiabr/canary/releases/tag/v3.6.1

### Website/Shop
- **MyAAC v1.9.5:** https://github.com/slawkens/myaac/releases/tag/v1.9.5

### Community
- **OTLand:** https://otland.net/ (Server Gala, support forums)
- **otservlist.org:** Server toplists (paid highlight/featured)

### Reference
- **Tibia Fandom Wiki:** https://tibia.fandom.com/ (quest data, NPC dialogue, item stats)
- **Research report (local):** `~/workspace/research_notes/tibia-otserver-launch-research-20261006-2040/report.md`

### Automation & Data (Jared's finds 2026-10-08)
- **tibiawiki-sql:** https://github.com/Galarzaa90/tibiawiki-sql — Structured TibiaWiki as SQL. USE FOR: Quest/NPC scraper (no HTML parsing needed).
- **otbm-render:** https://github.com/edceds/otbm-render — Render .otbm maps to images. USE FOR: Map verification (visual diff).
- **tibia-map-data:** https://github.com/tibiamaps/tibia-map-data — Community map data. USE FOR: Quest coordinates, spawn verification.
- **open-tibia-library:** https://github.com/gesior/open-tibia-library — Gesior's OT library. USE FOR: Reference implementations.
- **tibia-hook:** https://github.com/supergillis/tibia-hook — Client memory hook. USE FOR: Research (not for production — bot territory).
- **Interactive-map:** https://github.com/Open-Games-Community/Interactive-map — Web-based Tibia map. USE FOR: Reference for our web map.
- **otg-br/global-11x:** https://github.com/otg-br/global-11x — OTG datapack for 11.x. USE FOR: Item mapping reference (we use their 8.6).

### Map Tools & Data (Jared's finds 2026-10-08, batch 2)
- **TibiaMapConverter:** https://github.com/TibiaDev/TibiaMapConverter — USE FOR: Map version conversion pipeline.
- **tibia-map-converter:** https://github.com/mcbisken/tibia-map-converter — Alternative converter.
- **PyTibia:** https://github.com/antedeguemon/PyTibia — Python Tibia library. USE FOR: Scripting, automation.
- **tibia_monster_loot_item_id:** https://github.com/gacerioni/tibia_monster_loot_item_id — Monster loot → item ID mapping. USE FOR: Verifying loot tables.
- **tibia-minimap-png:** https://github.com/tibiamaps/tibia-minimap-png — Minimap images. USE FOR: Visual reference.
- **tibia-map-grammar:** https://github.com/tibiamaps/tibia-map-grammar — Map file parser grammar. USE FOR: Building custom map tools.
- **tibia-historical-map-data:** https://github.com/tibiamaps/tibia-historical-map-data — Historical maps. USE FOR: Version comparison.
- **tibia-count-walkable-tiles:** https://github.com/tibiamaps/tibia-count-walkable-tiles — Walkable tile counter. USE FOR: Map validation.
- **ot-otbm:** https://github.com/V0RT4C/ot-otbm — OTBM handling. USE FOR: Reference.
- **tibiadevel:** https://github.com/umago/tibiadevel — Tibia dev tools. USE FOR: Reference.
- **tibia_mcp:** https://github.com/miltonhit/tibia_mcp — Tibia MCP server. USE FOR: AI integration research.
- **tibia-graphql-api:** https://github.com/giubatt/tibia-graphql-api — GraphQL API. USE FOR: Alternative to tibiawiki-sql if needed.
- **OTSL:** https://github.com/Zawodowiec1532/OTSL — Open Tibia Server List. USE FOR: Toplist integration reference.
- **canary-sprite-pack:** https://github.com/opentibiabr/canary-sprite-pack — Sprite pack for Canary. USE FOR: 15.x world later.
