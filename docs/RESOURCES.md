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

### Automation & Data (Jared's finds 2026-10-08, verified by reading)
- **tibiawiki-sql:** https://github.com/Galarzaa90/tibiawiki-sql — SQLite DB generated from TibiaWiki API (inspired by Tibialyzer). USE FOR: Quest/NPC/item structured data — no HTML scraping.
- **otbm-render:** https://github.com/edceds/otbm-render — Browser-based .otbm renderer (pixi.js). Reads .otbm + .dat/.spr/.otb, renders in browser. USE FOR: Visual map inspection (not automated).
- **tibia-map-data:** https://github.com/tibiamaps/tibia-map-data — "Fully explored Tibia maps in human-readable format." USE FOR: Reference data.
- **tibia_mcp:** https://github.com/miltonhit/tibia_mcp — "Give your AI access to the entire TibiaWiki database" (MCP server). USE FOR: AI integration research.
- **PyTibia:** https://github.com/antedeguemon/PyTibia — Python bot for official Tibia 10.10 client (uses wmctrl/xdotool/X11). NOT USEFUL for OT server — wrong client, bot territory.
- **tibia-hook:** https://github.com/supergillis/tibia-hook — Client memory hook. NOT FOR PRODUCTION — research only.
- **otg-br/global-11x:** https://github.com/otg-br/global-11x — OTG datapack for 11.x. USE FOR: Item mapping reference.

### Map Tools & Data (Jared's finds 2026-10-08, batch 2, verified by reading)
- **TibiaMapConverter:** https://github.com/TibiaDev/TibiaMapConverter — Converts maps between ServerID and ClientID (based on OTLand tool). USE FOR: Our map version converter — directly relevant.
- **tibia-map-converter:** https://github.com/mcbisken/tibia-map-converter — Alternative map converter. USE FOR: Compare approaches.
- **tibia_monster_loot_item_id:** https://github.com/gacerioni/tibia_monster_loot_item_id — "CLI and API to Tibia Items and Monsters." USE FOR: Loot table verification.
- **canary-sprite-pack:** https://github.com/opentibiabr/canary-sprite-pack — Sprite pack for Canary. USE FOR: 15.x world later.

### Browser Clients & Tools (verified by reading)
- **ts-client:** https://github.com/klatoszewski/ts-client — "An open source alternative Tibia client for modern browsers." Native TypeScript, NOT WASM. USE FOR: Reference for browser client architecture, or alternative to Emscripten approach.
- **open-tibia-library:** https://github.com/gesior/open-tibia-library — TypeScript library to manipulate OT files (OTB, DAT, SPR, OTBM). USE FOR: Building our AIO tool (items/spells/maps editor).
- **Interactive-map:** https://github.com/Open-Games-Community/Interactive-map — Interactive map for Tibia servers (has real_map.html). USE FOR: Web map reference.
- **s2ward/tibia:** https://github.com/s2ward/tibia — "Advanced NPC transcript and library database." Contains `data/npcs/npc_transcript_database.json` + `npc_metadata.json`. USE FOR: NPC dialogue generation — this is the transcript source.

### Testing & Automation Notes (Jared's corrections 2026-10-08)
- **Bot automation IS useful for testing.** The PyTibia approach (automated client control) can be adapted for OUR server testing — build a bot that drives the OTClient through quests automatically. The technique is valid, even if PyTibia itself targets the official client.
- **otbm-render IS useful for visualization.** As an AI, I can use it to SEE maps in the browser for verification. Also useful for browser-based game demos (real map + sprites, no backend).
- **AIO Tool vision:** Combine open-tibia-library (file manipulation) + otbm-render (visualization) + our automation → single tool for items, spells, maps, monsters. AI features can be integrated (e.g., "generate quest from description").
