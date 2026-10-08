# Engine Choice: Why Mateuzkl 1.8 for 8.6

## The Question
Why not standard TFS? Why Mateuzkl?

## Standard TFS Does Not Support 8.6
- TFS 1.5/1.6 are built for protocols 10.x–12.x
- The protocol changed completely after 8.6 (packet structures, features)
- You cannot run an 8.6 client against TFS 1.6 — wrong wire protocol

## 8.6 Engine Options

| Engine | Status | Maintained | Notes |
|--------|--------|------------|-------|
| **Mateuzkl 1.8** | ✅ Active | 4 days ago | 1545 commits, best choice |
| nekiro/downgrade | ⚠️ Stale | Months ago | Base that Mateuzkl forked |
| OTX 2/3 | ❌ Dead | 10 years ago | Buggy, crashes |
| TFS 0.4 | ❌ Dead | 2012 | Ancient |

## Why Mateuzkl 1.8
1. **True 8.6 protocol** — Not emulated, real 8.60 wire format
2. **Actively maintained** — Updated 4 days ago (as of 2026-10-08)
3. **1545 commits** — Heavily improved from nekiro's base
4. **ClientID-native** — Works with modern RL maps (no ServerID conversion)
5. **Modern C++** — C++23, Lua 5.4, MariaDB (not ancient dependencies)
6. **Community** — Discord, Wiki, active issues on GitHub

## Version Strategy
- **8.6:** Mateuzkl 1.8 (current)
- **7.4:** TBD (separate world, different engine)
- **15.x:** Canary (modern engine, 8.60 protocol profile — needs item mapper)

Each version is a separate world under one brand/account system (real Tibia multi-world model).

## Sources
- Engine: https://github.com/Mateuzkl/forgottenserver-downgrade-1.8-8.60
- OTLand thread: "What TFS should be used for 8.6 server?" (consensus: nekiro lineage)
