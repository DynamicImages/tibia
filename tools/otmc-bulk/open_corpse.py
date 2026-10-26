"""God-open fallback: open a corpse tile with two sprites, all stackpos.

Usage: open_corpse.py BATCH X Y Z SPRITE1 [SPRITE2] OUT_JSON
God bypasses the corpse-owner check.
"""
import sys, time, json
sys.path.insert(0, '/home/hatch/workspace/projects/tibia-server/tools/trial-demon-proof')
from trial_client import GameClient
BATCH = sys.argv[1]
tile = (int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]))
sprites = [int(sys.argv[5])] + ([int(sys.argv[6])] if len(sys.argv) > 7 else [])
OUT = sys.argv[7] if len(sys.argv) > 7 else sys.argv[6]
HERE = '/home/hatch/workspace/projects/tibia-server/tools/otmc-bulk'
c = GameClient("127.0.0.1", login_port=7171, game_port=37609,
               pcap=f'{HERE}/batch-{BATCH}/open_corpse.pcap')
c.login("1", "1", "GmTester")
print("GOD LOGIN:", c.player_pos, flush=True)
c.pump(2.0)
for sprite in sprites:
    for sp in range(13):
        c.use_at(tile, sprite, sp)
        c.pump(1.2)
        if c.containers:
            print(f"OPENED sprite {sprite} stackpos {sp}:", json.dumps(c.containers, default=str), flush=True)
            json.dump({str(k): v for k, v in c.containers.items()}, open(OUT, 'w'), indent=1, default=str)
            c.close(); sys.exit(0)
print("NOTHING OPENED", flush=True)
c.close()
