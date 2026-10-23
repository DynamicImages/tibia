# Changelog

## 2026-10-22 — Fonticak client (this fork's working client for the 8.6 OT)

### Fixed — input reliability (keybind/focus audit)
Key dispatch only reaches widgets on the keyboard-focus path, so
panel-bound keys silently died when focus sat on the root window, the
top menu, or a standalone window. Fixes (all Lua, no recompile):
- **Ladder wedge:** using a ladder mid-autowalk left `isAutoWalking()`
  true forever (destination on the old floor never matched); arrow keys
  became cancel-autowalk no-ops and only a mouse click unstuck the
  player. `walk.lua` `onTeleport` now clears stale autowalk.
- **Autowalk stall watchdog:** if the server silently abandons an
  autowalk path mid-route (a creature steps onto the next path tile, a
  door closes), the client waited forever — there is no step timeout
  anywhere in the client. `walk.lua` now polls and clears a dead
  autowalk (autowalking + not stepping + position frozen ≥ 3.5 s).
- **Ctrl+L / Ctrl+Q (logout)** got root-widget fallback bindings
  (guarded by `g_game.isOnline()` so menus can't trigger `exit()`).
- **Character list / server list Up/Down** got root fallbacks (bound on
  show, unbound on hide, focus-chain guard against double-stepping).
- **Action bar combos** and **Keybind-preset hotkeys** now bind on the
  root widget like the classic hotkey manager already did, with
  `canPerformKeyCombo()` chat guards per key.

### Added — client mods (server support via extended opcodes)
- **Hunting Guide** (`mods/game_huntHelper`): hunting-spot
  recommendations by level/vocation, opcode 135, chunked JSON (Lua
  `sendExtendedOpcode` drops buffers over 8192 bytes).
- **Party Icons** (`mods/game_partyIcons`): party vocation/shield
  icons on the minimap, opcode 136.

### Fixed — 8.6 compatibility & Linux build
- DAT loading toggles `GameSpritesU32`/`GameEnhancedAnimations`/
  `GameIdleAnimations` around 860 data; those features stay disabled
  for the 860 protocol session.
- GCC include fixes (`LINUX-PATCH`) so the client builds on Linux.

### Verification
Client regression suite (movement/floor-change invariants, real
XTest keystrokes for the focus matrix, hunting-guide smoke, wander
soak, Lua-error sweep, two-client party test): **19 checks, 0
failures**, local rig, 2026-10-22. Full audit notes live with the
suite (`client-test/regression/AUDIT.md` in the dev workspace).

## 2026-02-04
- Added OTML alias resolution so `.otui` files can declare variables (e.g. `&primaryColor`) and reference them as `$primaryColor`, improving theme consistency and readability.

## 05-12-2023
### Breaking API Changes
- `UIWidget` property `qr-code` & `qr-code-border` replaced with `UIQrCode` properties `code` & `code-border`
- `image-source-base64` replaced with `image-source: base64:/path/to/image`
- `#include "shadermanager.h"` moved to `#include <framework/graphics/shadermanager.h>`
