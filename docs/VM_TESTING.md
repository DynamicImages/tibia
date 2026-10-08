# VM Testing Workflow (for agents)

## Environment
- Linux VM, 8GB RAM, no GPU
- Cannot run: Official CipSoft client (Windows, anti-cheat), RME GUI (use headless)

## Memory Budget
| Component | RAM |
|-----------|-----|
| MariaDB | 200MB |
| TFS server | 150MB |
| Protocol harness (Python) | 50MB |
| **Total (headless testing)** | **400MB** |
| Headless Chromium + WASM (when needed) | +800MB |

## Workflow

### 1. Start the Server
```bash
# MariaDB (already set up, see DB_SETUP.md)
sudo service mariadb start

# TFS (download Linux binary from GitHub Actions artifacts)
./tfs
# Listens on 7171 (login), 7172 (game)
```

### 2. Protocol Harness (Primary Testing)
- Python script that speaks Tibia 8.6 protocol directly
- No browser, no GUI, ~50MB RAM
- Reuses verified login probe (RSA + XTEA + auth)
- Capabilities: login, move, talk, attack, teleport (GM), spawn

**Use for:**
- NPC verification (785 NPCs — send "hi", verify response)
- Quest regression (automated playthrough)
- Death/damage tests
- All Tier 1 verification

### 3. WASM Client (Visual Verification Only)
- Only when we need to SEE rendering (fonts, sprites, map)
- Headless Chromium: `chromium --headless --disable-gpu`
- Close other heavy processes first (uses 800MB)
- Do NOT use for logic testing — harness is faster and more reliable

### 4. Packet Capture (Reverse Engineering)
```bash
# Capture between OTClient and TFS
tcpdump -i lo port 7171 -w capture.pcap
# Analyze with Wireshark (has Tibia dissector)
```
- Cannot run official client here — instead, capture our own client↔server traffic
- Implement packet interception in the harness (tibia-hook concepts, but in Python)
- Document the 8.6 wire format from observations

## What We Don't Do Here
- Run official CipSoft client (Windows-only, anti-cheat, needs GPU)
- Run RME GUI (use Xvfb if absolutely needed, or headless tools)
- Run multiple WASM clients simultaneously (memory)
- Manual clicking through quests (harness does it)

## For Agents
- Always use the protocol harness for logic testing
- Only use the browser for visual verification (fonts, sprites)
- Memory is tight — don't start Chromium unless necessary
- The DB is already set up (see DB_SETUP.md in projects/tibia-server/)
