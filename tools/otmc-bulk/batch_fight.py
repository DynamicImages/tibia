"""Sample kill for a batch: two knights vs a summoned batch monster.

Usage: batch_fight.py BATCH "Monster Name" CORPSE_ID DECAY_ID OUT_JSON
Re-attack-when-adjacent loop (the fix from the mapped-loot proof).
Corpse scan tries both the corpse sprite and its decay form at the
monster's last known tile, stackpos 0..12.
"""
import sys, time, json
sys.path.insert(0, '/home/hatch/workspace/projects/tibia-server/tools/trial-demon-proof')
from trial_client import GameClient
BATCH, NAME, CORPSE, DECAY, OUT = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
HERE = '/home/hatch/workspace/projects/tibia-server/tools/otmc-bulk'
def mk(acct, name):
    c = GameClient("127.0.0.1", login_port=7171, game_port=37609,
                   pcap=f'{HERE}/batch-{BATCH}/fight_{name}.pcap')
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
cid = None
for c in (k1, k2):
    for k, v in c.creatures.items():
        if v.get("name") == NAME: cid = k
print("monster cid:", cid, flush=True)
if cid is None:
    print("NO MONSTER"); sys.exit(2)
for c in (k1, k2):
    try: c.attack(cid)
    except Exception as e: print("attack err", e, flush=True)
seen = {id(k1): 0, id(k2): 0}
t0 = time.time(); killer = None; loot = {}
ROOM = (32098, 32204)
while time.time() - t0 < 300:
    for c, nm in ((k1, "K1"), (k2, "K2")):
        c.pump(0.5)
        while seen[id(c)] < len(c.texts):
            mc, txt = c.texts[seen[id(c)]]; seen[id(c)] += 1
            if f"for killing {NAME}" in txt:
                killer = c; print(f"{time.time()-t0:.0f}s KILL on {nm}: {txt}", flush=True)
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
    if killer: break
print("FIGHT END killer?", killer is not None, flush=True)
if killer:
    killer.pump(1.0)
    cp = killer.npc_position(NAME)
    print("corpse guess:", cp, "killer pos:", killer.player_pos, flush=True)
    if cp:
        for sprite in (CORPSE, DECAY):
            for sp in range(13):
                killer.use_at(cp, sprite, sp)
                killer.pump(1.2)
                if killer.containers:
                    print(f"OPENED sprite {sprite} stackpos {sp}:", killer.containers, flush=True)
                    loot = {str(k): v for k, v in killer.containers.items()}
                    break
            if loot: break
with open(OUT, "w") as f:
    json.dump({"killer": "K1" if killer is k1 else "K2" if killer is k2 else None, "loot": loot,
               "containers": {str(k): v for k, v in (killer.containers if killer else {}).items()}}, f, indent=1, default=str)
print("LOOT:", loot, flush=True)
k1.close(); k2.close()
