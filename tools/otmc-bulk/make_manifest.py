"""Build tools/otmc-bulk/manifest.json from the absence census.

Batches are sequential in census-key order, 11/11/11/11/11/10.
Source overrides (census path unusable, XML twin found by hand):
  - pink_butterfly: census path is a canary lua; use otserv-archive XML
    (yields monster name "Butterfly" -> collides with existing Butterfly).
  - raid_orc: census path is the tfs12 registry file; the real file is
    raids/orc.xml (yields monster name "orc" -> duplicate of Orc).
Format-blocked (lua only, no XML twin found anywhere on the shelf):
  - example, immune_azerus, regenerating_mass.
"""
import json, os

ROOT = '/home/hatch/workspace/projects/tibia-server'
CENSUS = ROOT + '/client-test/linux-client/readiness/work-absence-census/census.json'
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'manifest.json')

RENAME = {
    'beholder', 'elder_beholder', 'the_black_knight', 'bone_beast',
    'pink_butterfly', 'purple_butterfly', 'tibia_bug', 'world_bug',
    'overcharged_energy_element', 'condensed_sin', 'slime2', 'example',
    'gamemaster', 'human', 'illusion',
}
QUEST_VARIANT = {
    'lonely_deer', 'lonely_polar_bear', 'lonely_rotworm', 'lonely_scorpion',
    'lonely_snake', 'lonely_souleater', 'weak_eclipse_knight',
    'weak_gloombringer', 'weak_harbinger_of_darkness', 'weak_spawn_of_despair',
    'arthei', 'shadow_of_boreth', 'shadow_of_lersatio', 'shadow_of_marziel',
    'immune_azerus', 'somewhat_beatable_dragon', 'house_spider', 'kitty',
    'mad_sheep',
}
OVERRIDES = {
    'pink_butterfly': ('research-inputs/otserv-archive/data/monster/Insects/pink butterfly.xml',
                       'census path is canary lua; substituted otserv-archive XML twin'),
    'raid_orc': ('research-inputs/TFS 1.2 7.4/data/monster/raids/orc.xml',
                 'census path is the tfs12 registry file; real file is raids/orc.xml'),
}
BLOCKED = {
    'example': 'lua template only (angelion lua/#example.lua); no XML twin on shelf',
    'immune_azerus': 'lua only (orts lua/orts/immune_azerus.lua); no XML twin on shelf',
    'regenerating_mass': 'lua only (canary + crystalserver lua); no XML twin on shelf',
}

d = json.load(open(CENSUS))
absent = d['monster']['absent']
port = sorted((k, v) for k, v in absent.items() if v.get('verdict') == 'PORTABLE')
assert len(port) == 65, len(port)
sizes = [11, 11, 11, 11, 11, 10]
manifest = []
idx = 0
for b, size in enumerate(sizes, 1):
    for k, v in port[idx:idx + size]:
        nk = k.lower().replace(' ', '_')
        entry = {
            'key': k, 'display': v['display'], 'batch': b,
            'sources': v.get('sources', []), 'census_looktype': v.get('lookType'),
            'census_path': v.get('path'),
            'census_class': ('rename' if nk in RENAME else
                             'quest_variant' if nk in QUEST_VARIANT else 'unique'),
        }
        if nk in OVERRIDES:
            entry['source_path'], entry['source_note'] = OVERRIDES[nk]
        elif nk in BLOCKED:
            entry['blocked_reason'] = BLOCKED[nk]
        else:
            entry['source_path'] = v.get('path')
        manifest.append(entry)
    idx += size
json.dump(manifest, open(OUT, 'w'), indent=1)
print(f'wrote {OUT}: {len(manifest)} entries')
from collections import Counter
print('batches:', Counter(e['batch'] for e in manifest))
print('classes:', Counter(e['census_class'] for e in manifest))
print('blocked:', [e['key'] for e in manifest if 'blocked_reason' in e])
