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

---

## Complete Repo Index (All Verified by Reading, 2026-10-08)

### Map Conversion & Tools
- **TibiaDev/TibiaMapConverter** — Converts .otbm item IDs between items.otb tables (e.g., 0.4/classic 8.60 → TFS 1.8/8.60) by anchoring on shared ClientID. USE FOR: Our version converter.
- **mcbisken/tibia-map-converter** — "Convert a Tibia .otbm map's item IDs between items.otb tables by anchoring on shared clientID. Standalone GUI tool." (Python) — Alternative converter with GUI.
- **V0RT4C/ot-otbm** — "Library that can read/write tibia .OTBM files." USE FOR: Building custom map tools.
- **edceds/otbm-render** — Browser .otbm renderer (pixi.js). Reads .otbm + .dat/.spr/.otb, renders in browser. USE FOR: Visual map inspection, no-backend demos.

### Map Data
- **tibiamaps/tibia-map-data** — "Fully explored Tibia maps in human-readable format."
- **tibiamaps/tibia-historical-map-data** — "Historical Tibia maps, explored or edited using official references only." USE FOR: Comparing versions (8.6 vs 7.4 vs 15.x).
- **tibiamaps/tibia-minimap-png** — "Helper to generate PNGs compatible with Tibia 11's minimap."
- **tibiamaps/tibia-map-grammar** — Binary .map file grammar (for Hexinator/Synalyze). Old format, not .otbm.
- **tibiamaps/tibia-count-walkable-tiles** — "Calculate walkable tiles from Tibia 11 pathfinding PNGs." USE FOR: Map validation.

### Wiki Data & APIs
- **Galarzaa90/tibiawiki-sql** — SQLite DB from TibiaWiki API (inspired by Tibialyzer). USE FOR: Structured quest/NPC/item data.
- **giubatt/tibia-graphql-api** — GraphQL API wrapping tibiawiki-sql. USE FOR: If we prefer GraphQL over direct SQL.
- **miltonhit/tibia_mcp** — "Give your AI access to the entire TibiaWiki database" (MCP server). USE FOR: AI integration.
- **s2ward/tibia** — "Advanced NPC transcript and library database." Has `data/npcs/npc_transcript_database.json`. USE FOR: NPC dialogue generation.

### Monster & Item Tools
- **Coldensjo/MONx** — "A monster editor for OpenTibia servers. Open a workspace, pick a monster, edit, save. Supports the most popular engines." (TypeScript) USE FOR: Monster editing — part of the AIO tool vision.
- **gacerioni/tibia_monster_loot_item_id** — "CLI and API to Tibia Items and Monsters." USE FOR: Loot table verification.

### Client Reversing & Protocol
- **supergillis/tibia-hook** — "Shared library injected into Tibia process. Can intercept and fake packets from client and server." USE FOR: Protocol reversing/understanding, NOT botting. Valuable for documenting the 8.6 wire protocol.
- **umago/tibiadevel** — "Reads the Tibia process memory at runtime." (Python) USE FOR: Memory structure research.

### Browser Clients
- **klatoszewski/ts-client** — "An open source alternative Tibia client for modern browsers." Native TypeScript. USE FOR: Evaluate as alternative to WASM/Emscripten approach.
- **Open-Games-Community/Interactive-map** — Interactive map with real_map.html. USE FOR: Web map UI reference.

### Libraries
- **gesior/open-tibia-library** — TypeScript library for OT files (OTB, DAT, SPR, OTBM). USE FOR: Building AIO tool.
- **antedeguemon/PyTibia** — Python bot for official Tibia 10.10 (X11 automation). NOT for OT server — but the automation *technique* informs our test bot design.

### Datapacks
- **otg-br/global-11x** — "OTG, a serious project that aims to provide a stable and good global base." (Lua, 17 stars) — OTG's 11.x datapack. Same org as our 8.6 items.
- **opentibiabr/canary-sprite-pack** — Sprite pack for Canary. USE FOR: 15.x world later.

### Other
- **Zawodowiec1532/OTSL** — "OTS based on real Tibia by Leon Zawodowiec. (8.6)" (C++) — Another 8.6 server, reference.

---

## RME/WASM Technical Notes (Jared 2026-10-08)

### The Problem
RME (Remere's Map Editor) relies heavily on **wxWidgets** for its desktop GUI. While wxWidgets has experimental Emscripten/WASM support, mapping its heavy desktop-oriented windowing system into a canvas element is notoriously complex.

### The Solution: RME: Redux
Projects like **RME: Redux** have decoupled the core monolithic codebase and modernized the engine to **OpenGL 4.x**. This modular backend makes it much easier to isolate the core map-parsing logic (OTBM handling) if you want to write a custom WASM wrapper for it.

### Approach Options
1. **Custom WASM wrapper** — Isolate RME: Redux's OTBM parsing, write a minimal WASM module for it, build the UI in HTML/JS (not wxWidgets).
2. **otbm-render** (already exists) — Browser-based renderer using pixi.js. Reads .otbm + .dat/.spr/.otb. Good for visualization, not full editing.
3. **Full RME port** — Not recommended. wxWidgets → WASM is painful.

### For Our AIO Tool
The browser-based map editor should use approach #1 or #2:
- OTBM parsing: RME: Redux core OR otbm-render's parser
- Rendering: pixi.js (like otbm-render) or custom WebGL
- UI: HTML/JS (not wxWidgets)
- File ops: open-tibia-library (TypeScript) for OTB/DAT/SPR manipulation

This gives us a browser-based map editor without fighting wxWidgets.

---

## OTLand Threads & Tools (Jared's finds 2026-10-08, batch 3)

### Item ID Conversion (CRITICAL for AST pipeline)
- **Canary→TFS items.xml:** https://otland.net/threads/items-xml-converted-from-canary-to-tfs-up-to-13-40.289880/ — Nottinghster converted Canary's items.xml to TFS format (3.3MB, up to 13.40). This is the ID mapping we need for the AST downgrade. Download the `sorted_items.xml` attachment.

### Map Editors
- **MIOS Map Editor:** https://otland.net/threads/mios-map-editor-a-modern-collaborative-shader-powered-successor-to-rme.304943/ — Modern, collaborative, shader-powered RME successor.
- **MME (repo):** https://github.com/Mioshiru/MME — "Mio's Map Editor" (C++). The MIOS editor source.
- **OTClientV8 Offline Map Explorer:** https://otland.net/threads/tool-otclientv8-offline-map-explorer-browse-your-otbm-maps-without-a-server.302893/ — Browse OTBM maps without a server. USE FOR: Map verification without running TFS.

### Client DLL
- **Tibia 8.60 Extended Client DLL:** https://otland.net/threads/release-c-tibia-8-60-extended-client-dll-full-open-source-32-bit-alpha-extended-sprites-modern-dat-in-game-market-limit-removals.305562/ — Full open source, 32-bit alpha. Extended sprites, modern .DAT, in-game market, limit removals. USE FOR: Understanding client extensions.

### Spell Tools
- **Mateuzkl/Spell-Creator-v1.0:** https://github.com/Mateuzkl/Spell-Creator-v1.0 — Mateuzkl's spell creator (C++). "Could be converted for browser" (Jared). USE FOR: Basis for browser-based spell editor.

### Packet Tools
- **Tibia 11/12 Packet Sniffer:** https://otland.net/threads/tibia-11-12-packet-sniffer-rl-ot.265799/ — Sniff packets from real Tibia or OT. USE FOR: Protocol reversing.
- **rwxsu/tibianic-dll:** https://github.com/rwxsu/tibianic-dll — Tibia DLL (likely packet/hooks). USE FOR: Research.

### Data Extraction
- **CipSoft files monster DB spawn extractor:** https://otland.net/threads/cipsoft-files-monster-db-spawn-extractor.271437/ — Extract monster DB and spawns from CipSoft files. USE FOR: Getting real spawn data.
