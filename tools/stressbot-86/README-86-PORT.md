# StressBotBenchmark, ported to Tibia 8.6 / Mateuzkl

Original: Sorky96/StressBotBenchmark (10.98). This copy changes only what
8.6 requires; everything else (burst launcher, dashboard, metrics, RSA,
XTEA, walk/talk/fight/attack opcodes) is upstream.

Changes in TibiaBot.cs:
- Protocol 1098 -> 860 (Mateuzkl rejects anything else).
- Game-login RSA payload: separate account / character / password strings,
  no auth-token field. Seed accounts use account name == character name.
- Ping: accept server 0x1D or 0x1E, reply 0x1E (Mateuzkl sendPing writes
  0x1E; protocolgame case 0x1E is the client ping).
- BotConfig default port 7172 -> 37609 (Mateuzkl game port; login is 7171).

Configs:
- config.json: 127.0.0.1:37609, 10 bots, walk+spell+attack on, chat off.
- config-loginonly.json: same, all behaviour loops off (login + stay in world).

Safety: TWIN/TEST DATABASE ONLY. Never point at the live server. Seed with
seed_accounts.sql (adjust @bot_count/@prefix to match), run, then delete
the stressbot_* accounts/players. A failed first run can trip the
brute-force limiter (20 IP failures / 300s in protocollogin.h), so start
with --bots 1 if anything is uncertain.

Build (needs .NET 8 SDK; the ported code targets net8.0):
  dotnet build -c Release
Run:
  ./bin/Release/net8.0/StressBotBenchmark --config config-loginonly.json --bots 10

Challenge framing (found by testing, not by reading the README):
- Upstream read the game challenge through the size-framed reader. Mateuzkl
  sends the challenge raw (12 bytes, no size prefix), so bots hung forever
  with 0 packets out, 0 disconnects, 0 in-world. ReadChallengeAsync reads
  exactly 12 bytes; offsets (0x1F at 6, timestamp at 7, random at 11) match
  ProtocolGame::onConnect.

Login packet framing (found by Python probe + server-code read):
- Upstream inserted 7 zero bytes between protocol version and the RSA block
  (newer-protocol client-version/content bytes). Mateuzkl 8.6 expects the
  RSA block immediately after OS+version: remaining length must be exactly
  128 or RSA_decrypt fails and the server closes silently. Removed.
- The 0x00 byte in the outer wrapper is the protocol-ID byte the server
  skips (parsePacket: protocol already exists on the game port).
- Challenge reading reverted to the size-framed reader: the challenge IS
  size-framed ([size u16][checksum u32][length u16][0x1F][ts u32][rand u8],
  14 bytes total); the earlier raw-12-byte read misparsed it.

Ping handling (found by testing):
- Upstream scanned every byte of every server packet for 0x1D/0x1E and sent
  a pingback per hit. On 8.6 the first map packet (~3.3 KB) contains many
  such bytes, so the bot fired >25 packets in its first second and the
  server disconnected it for exceeding maxPacketsPerSecond = 25 (config.lua).
  Symptom was a single server LOGIN line, dashboard In-World stuck at 0,
  and constant reconnects. Fix: only a genuine 1-byte inner message with
  opcode 0x1E (or 0x1D) is a ping; map bytes are never pingbacked.

Localhost socket fix (found by testing, environment-specific):
- Default `new TcpClient()` produced a dual-mode IPv6 socket that this VM's
  egress layer redirected to its proxy (remote endpoint fd8b:...::1:3128,
  immediate EOF, no challenge, no server LOGIN). Python and explicit IPv4
  sockets reach 127.0.0.1 directly. Fix: `new TcpClient(AddressFamily.InterNetwork)`.
  Any future .NET tool that talks to the twin must do the same.
