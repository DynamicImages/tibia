# Tibia 8.6 — Roadmap

## Phase 1: Builds (In Progress)
- [x] Linux server (`tfs`) — builds on GitHub Actions ✅
- [ ] Windows 32-bit server (`tfs.exe`) — fixing mingw cross-compile 🔄
- [ ] WASM browser client — building with `-sUSE_ZLIB=1` font fix 🔄
- [ ] Verify WASM fonts render correctly (100% gate)

## Phase 2: Server Testing Infrastructure
- [ ] **Protocol test harness** (`ops/test_harness.py`)
  - Reuse login probe (RSA/XTEA/auth verified)
  - Extend to: move, talk, teleport, spawn
  - 100% automated, no manual clicking
- [ ] **NPC verification** (785 NPCs)
  - For each: send "hi", verify response (not crash)
  - Send "bye", "trade", verify dialogue doesn't soft-lock
  - Catches #1 bug: NPC script errors
- [ ] **Quest regression suite**
  - Scripted bot: login → teleport → NPC dialogue → quest steps → verify reward
  - Run on every datapack change
- [ ] **Death/damage edge cases**
  - God character: set HP to 1, let monster hit, verify death packet + respawn
  - Verify god mode prevents death
  - PvP: two test chars, verify damage + skull system
- [ ] **Lua syntax gate**
  - `luac -p` on all scripts in CI (catches typos before deploy)

## Phase 3: Deployment
- [ ] **Linux server deploy**
  - Download `tfs` artifact from GitHub Actions
  - `DB_SETUP.md` documents MariaDB setup (done ✅)
  - `ops/provision.sh` — make idempotent (currently hangs)
- [ ] **WebSocket bridge** (`ops/server.py`)
  - Proxies browser → TFS (7171/7172)
  - Already works, needs production hardening
- [ ] **World map** (105MB .otbm)
  - NOT in git — download from `otservme/global860` releases
  - Document the exact download + placement steps

## Phase 4: Client Verification
- [ ] **Browser client** (WASM)
  - Load login page (no `isNode` error)
  - Login with account 1/1
  - Character list shows "Patch"
  - Enter world in Thais
  - Verify sprites render (not white blocks)
- [ ] **Desktop client** (OTCv8 Windows .exe)
  - Build via mingw cross-compile (same as server, different target)
  - Test in ReactOS VM
- [ ] **Mobile** (iOS/Android)
  - Requires no-pthreads WASM build (separate workflow)
  - OR native OTCv8 builds (later)

## Phase 5: Content Verification
- [ ] NPC interactions (all 785)
- [ ] Shops (0 warnings achieved ✅, verify transactions work)
- [ ] Quests (main storyline + side quests)
- [ ] Raids and events
- [ ] Houses
- [ ] Monsters and spawns

## Testing Philosophy
- **100% or don't claim it.** Every "verified" means executed in the real path.
- **Automate the boring.** 785 NPCs × manual clicking = insane. Script it.
- **God mode for edge cases.** Death, damage, PvP — use GM commands, not real characters.
- **Regression on every change.** Datapack update → run the full suite.

## Sources
See `README.md` → Sources & Attribution for engine, map, datapack, and client origins.
