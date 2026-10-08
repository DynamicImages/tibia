# Tibia 8.6 Server + Browser Client

A complete Tibia 8.6 private-server stack: game server, datapack, and a
WebAssembly browser client.

## Layout

| Directory | Contents |
|-----------|----------|
| `engine/` | Mateuzkl forgottenserver-downgrade 1.8 (TFS 8.60). Build with `engine/build.sh --non-interactive`. |
| `datapack/` | OTG global860 item definitions (`items.otb` + `items.xml`, ClientID-native). |
| `client/` | OTClient Redemption (browser branch). Builds to WebAssembly via Emscripten. |
| `ops/` | Build scripts (`build-otc-release-o2.sh`, `build-otc-mobile.sh`), server provisioner, and the `server.py` WebSocket bridge. |
| `.github/workflows/` | CI builds: Linux server, Windows 32-bit server, WASM client. |

## Quick start (server)

```bash
cd engine
./build.sh --non-interactive   # builds ./tfs
# import schema.sql into MariaDB, configure config.lua, then run ./tfs
```

See `ops/provision.sh` for the full post-install flow (DB setup, account seed).

## Browser client

The client is served from `client/` build output (`otclient.wasm` / `otclient.js` /
`otclient.data`) plus `ops/server.py`, which bridges `/ws-login` → `7171` and
`/ws-game` → `7172` because browsers cannot open raw TCP sockets.

Build locally (needs Emscripten 3.1.73 + vcpkg):

```bash
./ops/build-otc-release-o2.sh
```

Or use the `Build WASM Client` GitHub Actions workflow — artifacts are attached
to each run.

### Font rendering note

The build **must** link with `-sUSE_ZLIB=1`. OTClient decodes PNG font
textures through a custom APNG loader built on zlib; without the Emscripten
flag, `inflate()` fails silently and every glyph renders as a white block.
The flag is set in `client/src/CMakeLists.txt` and repeated in the CI workflow.

## Excluded from this repo (by design)

- **World map** (`data/world/World.otbm`, ~100MB) — fetch separately; see `datapack/README.md`.
- **CipSoft artwork** (`Tibia.dat` / `Tibia.spr`) — copyrighted; supply your own 8.60 files. The client never bundles them.
- **Build artifacts** (`build*/`, `*.o`, `*.a`) — produced by CI.
