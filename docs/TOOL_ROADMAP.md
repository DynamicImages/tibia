# Tool Suite Roadmap (Future Goals)

## Vision
An all-in-one (AIO) tool suite for Tibia OT development: items, spells, maps, monsters — with CLI for AI/agents and web UI for humans. Standalone previews without needing the full server.

## Architecture Principles
1. **Keep C++ cores, wrap for AI** — Don't rewrite OTBM parsing, item DBs. Wrap with Python/CLI.
2. **Rewrite GUI-tangled logic** — If the core is buried in GUI code (e.g., Spell Creator C++), rewrite the logic in TypeScript, keep the data format.
3. **AI never touches GUI** — Every tool has CLI/API mode. Web UI is for humans; agents use the API.
4. **Standalone previews** — Render spells/maps without launching the server.

## Tools

### 1. Spell Creator (Web)
- **Source:** Mateuzkl/Spell-Creator-v1.0 (C++ GUI) — rewrite core in TypeScript
- **CLI:** `spell-create --name "Fireball" --damage 50` → generates spell XML/Lua
- **Preview:** Standalone renderer (no server) → GIF of the spell effect
- **Web UI:** Visual spell builder with live preview
- **Status:** Future

### 2. Map Editor (Web)
- **Source:** MME (MIOS) or RME core — web UI, don't port wxWidgets
- **Parser:** ot-otbm (C++) via Python bindings
- **CLI:** `map-edit map.otbm --add-item 2160 --at 32369,32241,7`
- **Preview:** otbm-render (pixi.js) — browser, no server
- **Web UI:** Collaborative, shader-powered (MIOS vision)
- **Status:** Future

### 3. Monster Editor
- **Source:** Coldensjo/MONx (already TypeScript)
- **CLI:** Add Node.js CLI wrapper
- **Web UI:** Already exists (MONx)
- **Status:** Wrap existing

### 4. Item Converter
- **Source:** Nottinghster's Canary→TFS items.xml + TibiaMapConverter
- **CLI:** Already Python — integrate
- **Status:** Integrate existing

### 5. NPC Dialogue Generator
- **Source:** s2ward/tibia transcript DB + tibiawiki-sql
- **CLI:** `npc-generate --name "Aldo" --type shopkeeper`
- **AI:** Uses BYOB LLM to write natural dialogue from template
- **Status:** Future

## AI Integration (BYOB LLM)

### Concept
Users bring their own LLM API key (OpenAI, Anthropic, Ollama). The app calls *their* API, not ours.

### Settings
- Web UI settings page: API key input (stored locally, never sent to us)
- Provider selection: OpenAI / Anthropic / Ollama (local) / Custom endpoint

### AI Features
- **Quest generation:** "Create a quest where player kills 10 rats" → LLM writes the Lua
- **NPC dialogue:** "Shopkeeper who sells swords" → LLM writes the transcript
- **Map description:** Upload .otbm area → LLM describes it
- **Script debugging:** Paste broken Lua → LLM fixes it
- **Balance suggestions:** "Is this monster too strong?" → LLM analyzes stats

### For Agents (me)
- I use the CLI tools directly (no LLM needed for mechanical tasks)
- For creative tasks (quest writing, dialogue), I can call the user's configured LLM
- Or I use my own capabilities (no BYOB needed for me)

## CLI Interface Standard
Every tool MUST support:
```bash
tool-name --help          # Show usage
tool-name --version       # Show version
tool-name input --output  # Basic operation
tool-name --json          # Machine-readable output (for AI)
```

## Preview Standard
Every visual tool MUST support headless preview:
```bash
spell-preview spell.xml --output preview.gif
map-preview map.otbm --at 32369,32241,7 --output preview.png
```

## Priority Order
1. **Map preview** (otbm-render already works — integrate)
2. **Spell preview** (rewrite core in TS, standalone renderer)
3. **Item converter CLI** (integrate existing Python tools)
4. **Monster editor CLI** (wrap MONx)
5. **NPC generator** (transcript DB + BYOB LLM)
6. **Full AIO web UI** (combine all tools)

## Not Goals
- Rewriting OTBM parser (use existing)
- Rewriting item database (use existing)
- Porting wxWidgets to web (build new UI instead)
