# Launch Plan & Competitive Strategy

## Goal
Launch a viral Tibia private server that grows fast and earns via donations. Built on proven open-source resources — no from-scratch engine/map/client work.

## Competitive Target: Beat Medivia
Medivia is the benchmark — a successful Tibia-like server. Our goal is to compete directly by offering:
- **True 8.6 nostalgia** (not a modern reskin)
- **Browser client** (zero install, plays anywhere — Medivia requires download)
- **All platforms** (Windows, Android, iPhone, Mac via browser)

## Version Strategy (Locked 2026-10-06)
**Server 1 (now): 8.60 nostalgia, mid-rate x50–x300**
- Engine: Mateuzkl 1.8 (true 8.6, 1545 commits)
- Map: 105MB RL 8.6 map (otservme/global860)
- Client: Browser (WASM) + OTCv8 desktop
- Target: Veteran players, highest concurrent potential

**Server 2 (later): Modern 15.x, mid/high-rate x80–150**
- Engine: Canary (tracks current Tibia protocol)
- Second revenue source under same brand/account system
- Real Tibia multi-world model: one account, multiple worlds

## Distro Verdict (Verified 2026-10-06)
| Distro | Verdict |
|--------|---------|
| **Mateuzkl 1.8** | ✅ PICK for 8.6 — true 8.6 protocol, actively maintained |
| Canary | ✅ PICK for 15.x — tracks current protocol, Docker, docs |
| TFS 1.6 | ❌ Wrong protocol for 8.6 (10.x–12.x only) |
| Nekiro downgrades | ❌ Unmaintained |
| OTX | ❌ 10 years old, buggy |

## Donation Philosophy
**Sell:** "Pay to save time" + cosmetics
- Premium coins, outfits, mounts, convenience items

**NEVER** (earns the "Milker" label, kills servers):
- XP boosts that devalue veterans
- Unobtainable items for cash
- Houses for cash
- Gold selling

## Growth Strategy
- **Toplists:** otservlist.org (paid highlight/featured)
- **Community:** otland.net Server Gala (free), Discord
- **Creators:** BR/PL YouTube/TikTok (biggest OT markets)
- **Mechanic:** Fresh-server launches with freebies (dominant growth pattern)

## Hosting
- Start: VPS (OVH)
- Website: Cloudflare
- Game ports 7171/7172: Provider L3/L4 DDoS mitigation
- Scale: Dedicated server past a few hundred concurrent

## Website/Shop
- **MyAAC v1.9.5** + PayPal IPN
- BR market: Add Mercado Pago/Pix if targeting Brazil

## Full Research
See `~/workspace/research_notes/tibia-otserver-launch-research-20261006-2040/report.md` (local) for the complete 2026 scene report with verified live data on distros, clients, maps, and monetization.
