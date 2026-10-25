"""Summon every monster in a batch report on the twin and record appearance.

Usage: spawn_proof.py N [DisplayName ...]
Reads batch-N/report.json (fixed files must already be loaded on the twin),
logs in as god, /m's each loadable monster by its converted name (or only
the named displays, when given), and writes batch-N/spawn_proof.json with
the observed (name, looktype, looktypeex, pos) per monster, plus any
summon texts. Appends to an existing spawn_proof.json when filtering.
"""
import json, os, sys, time
sys.path.insert(0, '/home/hatch/workspace/projects/tibia-server/tools/trial-demon-proof')
from trial_client import GameClient

HERE = os.path.dirname(os.path.abspath(__file__))
batch = sys.argv[1]
wanted = set(sys.argv[2:])
rep = json.load(open(f'{HERE}/batch-{batch}/report.json'))
EXCLUDED = {'blocked_format', 'converter_failed', 'luac_failed', 'postprocessor_failed',
            'missing_source', 'source_parse_failed'}
names = []
for it in rep['items']:
    if it['status'] not in EXCLUDED and it.get('name') and (not wanted or it['display'] in wanted):
        names.append((it['display'], it['name'], it.get('looktype'), it.get('looktypeex')))
c = GameClient("127.0.0.1", login_port=7171, game_port=37609,
               pcap=f'{HERE}/batch-{batch}/spawn_proof.pcap')
c.login("1", "1", "GmTester")
print("GOD LOGIN:", c.player_pos, flush=True)
c.pump(2.0)
out = {}
_sp = f'{HERE}/batch-{batch}/spawn_proof.json'
if wanted and os.path.exists(_sp):
    out = json.load(open(_sp))
for display, name, flt, flx in names:
    before_texts = len(c.texts)
    # Cids already showing this looktype BEFORE the summon: the fallback
    # must not claim one of them (same-looktype twin trap: Tibia Bug /
    # World Bug both lt 45 — round 1 "proved" World Bug by matching the
    # already-present Tibia Bug). Only a NEW cid counts.
    before_lt = {cid for cid, v in c.creatures.items()
                 if flt is not None and v.get('looktype') == flt}
    c.say(f"/m {name}")
    c.pump(2.0)
    seen = None
    for cid, v in c.creatures.items():
        if v.get('name') == name:
            seen = {'cid': cid, 'pos': v.get('pos'), 'looktype': v.get('looktype'),
                    'looktypeex': v.get('looktypeex')}
            break
    if seen is None:
        # Known-creature updates carry name=None; fall back to looktype
        # match, but ONLY for a cid that appeared with this summon.
        for cid, v in c.creatures.items():
            if flt is not None and v.get('looktype') == flt and cid not in before_lt:
                seen = {'cid': cid, 'pos': v.get('pos'), 'looktype': v.get('looktype'),
                        'looktypeex': v.get('looktypeex'), 'via': 'looktype_fallback'}
                break
    texts = [t for (_, t) in list(c.texts)[before_texts:]]
    out[display] = {'summon_name': name, 'file_looktype': flt, 'file_looktypeex': flx,
                    'observed': seen, 'texts': texts}
    print(f"{display}: {'APPEARED ' + json.dumps(seen, default=str) if seen else 'NOT SEEN'} texts={texts}", flush=True)
json.dump(out, open(f'{HERE}/batch-{batch}/spawn_proof.json', 'w'), indent=1, default=str)
c.close()
