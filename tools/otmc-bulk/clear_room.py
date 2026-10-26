"""Clear named monsters from the room with the trial knights.

Usage: clear_room.py BATCH "Name1" "Name2" ...
Knights log in at their room tiles, attack each target in turn with the
re-attack loop until its kill text arrives, then move to the next.
No corpse handling; leftovers are cleared by the batch-end restart.
"""
import sys, time, json
sys.path.insert(0, '/home/hatch/workspace/projects/tibia-server/tools/trial-demon-proof')
from trial_client import GameClient
BATCH = sys.argv[1]
TARGETS = sys.argv[2:]
HERE = '/home/hatch/workspace/projects/tibia-server/tools/otmc-bulk'
def mk(acct, name):
    c = GameClient("127.0.0.1", login_port=7171, game_port=37609,
                   pcap=f'{HERE}/batch-{BATCH}/clear_room.pcap')
    c.login(acct, acct, name)
    print(f"{name} LOGIN: {c.player_pos} hp {c.health}", flush=True)
    return c
import os
_accts = os.environ.get('FIGHT_ACCTS')
if _accts:
    _a1, _a2 = _accts.split(',')
    k1 = mk(_a1.split(':')[0], _a1.split(':')[1])
    k2 = mk(_a2.split(':')[0], _a2.split(':')[1])
else:
    k1 = mk("trialknight", "TrialKnight")
    k2 = mk("trialknight2", "TrialKnight2")
k1.pump(2.0); k2.pump(2.0)
ROOM = (32098, 32204)
for NAME in TARGETS:
    cid = None
    for c in (k1, k2):
        for k, v in c.creatures.items():
            if v.get("name") == NAME: cid = k
    if cid is None:
        print(f"{NAME}: not present, skipping", flush=True)
        continue
    for c in (k1, k2):
        try: c.attack(cid)
        except Exception: pass
    seen = {id(k1): 0, id(k2): 0}
    t0 = time.time(); killed = False
    while time.time() - t0 < 180:
        for c, nm in ((k1, "K1"), (k2, "K2")):
            c.pump(0.5)
            while seen[id(c)] < len(c.texts):
                mc, txt = c.texts[seen[id(c)]]; seen[id(c)] += 1
                if f"for killing {NAME}" in txt:
                    killed = True
                    print(f"{time.time()-t0:.0f}s KILLED {NAME} on {nm}", flush=True)
            dpos = c.npc_position(NAME); ppos = c.player_pos
            target = dpos if dpos else ROOM
            if ppos and max(abs(target[0]-ppos[0]), abs(target[1]-ppos[1])) > 1:
                dx = target[0]-ppos[0]; dy = target[1]-ppos[1]
                d = "east" if abs(dx) >= abs(dy) and dx > 0 else "west" if abs(dx) >= abs(dy) else "south" if dy > 0 else "north"
                try: c.walk(d)
                except Exception: pass
            elif dpos and ppos:
                try: c.attack(cid)
                except Exception: pass
        if killed: break
    if not killed:
        print(f"{NAME}: NOT KILLED in 180s", flush=True)
k1.close(); k2.close()
