"""God look-scan: look at every tile in a rectangle for a sprite id.

Usage: look_scan.py BATCH X0 X1 Y0 Y1 Z SPRITE
Prints tiles where looking at SPRITE yields a name (i.e. the item is there).
"""
import sys
sys.path.insert(0, '/home/hatch/workspace/projects/tibia-server/tools/trial-demon-proof')
from trial_client import GameClient
BATCH = sys.argv[1]
x0, x1, y0, y1, z, sprite = map(int, sys.argv[2:8])
c = GameClient("127.0.0.1", login_port=7171, game_port=37609)
c.login("1", "1", "GmTester")
print("GOD LOGIN:", c.player_pos, flush=True)
c.pump(2.0)
for x in range(x0, x1 + 1):
    for y in range(y0, y1 + 1):
        pos = (x, y, z)
        before = len(c.texts)
        c.look_at(pos, sprite, 0)
        c.pump(0.6)
        for (_, t) in list(c.texts)[before:]:
            print(f"{pos}: {t}", flush=True)
c.close()
