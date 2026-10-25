"""Bulk batch driver: stage (comment-inject) -> convert -> post-process ->
luac -> parse -> validate against source loot names.

Usage: python3 run_batch.py N
Outputs under tools/otmc-bulk/batch-N/: in/ (staged sources), raw/, fixed/,
report.json. Never touches the twin or the live tree; twin load-proof is
a separate step.

Why comment injection: otmc's TFS XML reader takes loot description2
from XML COMMENTS after each <item> tag (ReadLootComments), not from
name attributes. Sources with id+name but no comments (orts2) convert
with no description2, so the post-processor's name-basis loot mapping
silently skips them and modern ids pass through into fork space (the
furniture trap: modern 2152 platinum coin == fork 2152 pillar). Injecting
<!-- name --> after each loot <item> tag in the STAGED COPY makes otmc
emit description2, and the existing mapping then works. Sources with
neither names nor comments (avesta id-only) cannot be mapped this way
and are reported loot_unverified.
"""
import importlib.util, json, os, re, shutil, subprocess, sys, xml.etree.ElementTree as ET

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = '/home/hatch/workspace/projects/tibia-server'
TOOLS = ROOT + '/tools'
MANIFEST = json.load(open(HERE + '/manifest.json'))
ITEMS_XML = ROOT + '/mateuzkl-86/data/items/items.xml'
EXISTING = set(x.strip() for x in open(HERE + '/existing_monster_names.txt') if x.strip())
EXISTING_LOWER = {x.lower(): x for x in EXISTING}
OTMC = TOOLS + '/otmc-src/bin/Release/otmc'
POST = TOOLS + '/mateuzkl-dialect-fix.py'
LUAC = '/home/hatch/workspace/local/bin/luac'
ENV = dict(os.environ, DOTNET_ROOT='/home/hatch/workspace/local/dotnet',
           TMPDIR='/home/hatch/workspace/local/tmp')

_spec = importlib.util.spec_from_file_location('dialect_fix', POST)
_mod = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_mod)
OVERRIDES = _mod.LOOT_NAME_OVERRIDES
FORK_NAMES = _mod.load_fork_names()  # name -> sorted fork ids (case-sensitive)
FORK_NAMES_LOWER = {}
for _k, _v in FORK_NAMES.items():
    FORK_NAMES_LOWER.setdefault(_k.lower(), set()).update(_v)
FORK_NAMES_LOWER = {k: sorted(v) for k, v in FORK_NAMES_LOWER.items()}
FORK_IDS_NAMED = set()
for _v in FORK_NAMES.values():
    FORK_IDS_NAMED.update(_v)

def sanitize(name):
    return re.sub(r'[^A-Za-z0-9_.-]+', '_', name)

SOURCE_ITEMS_MAP = [
    ('angelion-86/', 'angelion-86/data/items/items.xml'),
    ('research-inputs/orts2/', 'research-inputs/orts2/data/items/items.xml'),
    ('research-inputs/Avesta/', 'research-inputs/Avesta/data/items/items.xml'),
    ('research-inputs/otserv-archive/', 'research-inputs/otserv-archive/data/items/items.xml'),
    ('research-inputs/extracted-7.4/', 'research-inputs/extracted-7.4/7.4 Full Global tibiaservers.net/data/items/77/items.xml'),
    ('research-inputs/TFS 1.2 7.4/', 'research-inputs/TFS 1.2 7.4/data/items/items.srv'),
]

def source_items_for(source_path):
    for prefix, items in SOURCE_ITEMS_MAP:
        if source_path.startswith(prefix):
            full = f'{ROOT}/{items}'
            return full if os.path.exists(full) else None
    return None

def fork_container_info():
    """id -> (name, is_container) from the fork's items.xml."""
    tree = ET.parse(ITEMS_XML)
    info = {}
    for it in tree.getroot().iter('item'):
        try:
            i = int(it.get('id'))
        except (TypeError, ValueError):
            continue
        keys = {a.get('key') for a in it}
        info[i] = (it.get('name'), 'containerSize' in keys)
    return info

FORK_CONTAINER_INFO = fork_container_info()

_SRC_ITEMS_CACHE = {}

def load_source_items(path):
    """id -> name for a source pack's items file (.xml or .srv), cached."""
    if not path or not os.path.exists(path):
        return None
    if path in _SRC_ITEMS_CACHE:
        return _SRC_ITEMS_CACHE[path]
    out = {}
    try:
        if path.endswith('.srv'):
            cur = None
            with open(path, encoding='utf-8', errors='replace') as f:
                for line in f:
                    line = line.strip()
                    if line.startswith('TypeID'):
                        try:
                            cur = int(line.split('=', 1)[1].strip())
                        except ValueError:
                            cur = None
                    elif line.startswith('Name') and cur is not None:
                        out[cur] = line.split('=', 1)[1].strip().strip('"')
        else:
            tree = ET.parse(path)
            for it in tree.getroot().iter('item'):
                try:
                    out[int(it.get('id'))] = it.get('name')
                except (TypeError, ValueError):
                    continue
    except Exception:
        return None
    _SRC_ITEMS_CACHE[path] = out
    return out

def parse_source_corpse(xml_path):
    """Corpse id from the source XML's <look corpse=>, or None."""
    try:
        tree = ET.parse(xml_path)
    except ET.ParseError:
        return None
    look = tree.getroot().find('.//look')
    if look is not None and look.get('corpse') is not None:
        try:
            return int(look.get('corpse'))
        except ValueError:
            return None
    return None

ITEM_TAG = re.compile(r'<item\b[^>]*>')
LOOT_SPAN = re.compile(r'<loot\b[^>]*>.*?</loot>', re.S)

def inject_comments(text):
    """Insert <!-- name --> after loot <item> tags lacking a comment.
    Returns (new_text, n_injected, non_loot_item_tags)."""
    spans = [(m.start(), m.end()) for m in LOOT_SPAN.finditer(text)]
    if not spans:
        return text, 0, len(ITEM_TAG.findall(text))
    def in_loot(pos):
        return any(s <= pos < e for s, e in spans)
    out = []
    last = 0
    n_injected = 0
    non_loot = 0
    for m in ITEM_TAG.finditer(text):
        if not in_loot(m.start()):
            non_loot += 1
            continue
        out.append(text[last:m.end()])
        last = m.end()
        tail = text[m.end():m.end() + 200]
        if re.match(r'\s*<!--', tail):
            continue
        nm = re.search(r'name="([^"]*)"', m.group(0))
        if nm and nm.group(1).strip():
            safe = nm.group(1).replace('--', '- -')
            out.append(f'<!-- {safe} -->')
            n_injected += 1
    out.append(text[last:])
    return ''.join(out), n_injected, non_loot

def parse_source_loot(xml_path):
    """DFS list of (name|None, id|None) for the source <loot> subtree."""
    try:
        tree = ET.parse(xml_path)
    except ET.ParseError as e:
        return None, f'XML parse error: {e}'
    loot = tree.getroot().find('.//loot')
    if loot is None:
        return [], None
    entries = []
    def walk(el):
        for child in el:
            if child.tag == 'item':
                entries.append((child.get('name'), child.get('id')))
                walk(child)
            else:
                walk(child)
    walk(loot)
    return entries, None

def parse_fixed(path):
    """Facts from a post-processed lua file; loot ids in DFS order."""
    txt = open(path, encoding='utf-8', errors='replace').read()
    def one(pat):
        m = re.search(pat, txt)
        return m.group(1) if m else None
    name = one(r'monster\.name\s*=\s*"([^"]+)"') or one(r'createMonsterType\("([^"]+)"')
    def num(pat):
        m = re.search(pat, txt)
        return int(m.group(1)) if m else None
    # lookType lives in the monster.outfit table, not as monster.lookType.
    lt = num(r'lookType\s*=\s*(\d+)')
    ltex = num(r'lookTypeEx\s*=\s*(\d+)')
    corpse = num(r'monster\.corpse\s*=\s*(\d+)')
    loot_ordered = []
    m = re.search(r'monster\.loot\s*=\s*\{', txt)
    if m:
        i = m.end() - 1
        depth = 0
        while i < len(txt):
            ch = txt[i]
            if ch == '{':
                depth += 1
            elif ch == '}':
                depth -= 1
                if depth == 0:
                    break
            elif depth >= 1:
                mm = re.match(r'id\s*=\s*(\d+|"[^"]+")', txt[i:])
                if mm:
                    tok = mm.group(1)
                    loot_ordered.append(int(tok) if tok[0] != '"' else tok[1:-1])
                    i += mm.end() - 1
            i += 1
    return {'name': name, 'looktype': lt, 'looktypeex': ltex, 'corpse': corpse,
            'loot_ordered': loot_ordered}

def validate_loot(src_entries, fixed_ids, src_items_path=None):
    """Compare source loot to fixed loot (ids). Named entries compare
    against fork ids for the name; id-only entries resolve through the
    source pack's items file first (the same bridge the post-processor
    uses), so a bridged id is verifiable, not 'unknown'.
    Returns dict with mismatches, unverifiable, count_ok."""
    res = {'mismatches': [], 'unverifiable': [], 'count_ok': len(src_entries) == len(fixed_ids),
           'src_count': len(src_entries), 'fixed_count': len(fixed_ids)}
    src_items = load_source_items(src_items_path) if src_items_path else None
    for i, (sname, sid) in enumerate(src_entries):
        if i >= len(fixed_ids):
            break
        fid = fixed_ids[i]
        if isinstance(fid, str):
            res['mismatches'].append({'pos': i, 'source_name': sname,
                                     'source_id': sid, 'fixed_id': fid,
                                     'expected_fork_ids': 'unresolved string id'})
            continue
        if not sname and src_items is not None and sid is not None:
            try:
                sname = src_items.get(int(sid))
            except ValueError:
                sname = None
        if sname:
            expected = set(FORK_NAMES_LOWER.get(sname.lower(), []))
            ov = OVERRIDES.get(sname) or OVERRIDES.get(sname.lower())
            if ov is not None:
                expected.add(ov)
            # tfs12 .srv names carry articles the fork doesn't use.
            m_art = re.match(r'(?i)^(a|an|the)\s+(.+)$', sname.strip())
            if m_art:
                stripped = m_art.group(2)
                expected |= set(FORK_NAMES_LOWER.get(stripped.lower(), []))
                ov2 = OVERRIDES.get(stripped) or OVERRIDES.get(stripped.lower())
                if ov2 is not None:
                    expected.add(ov2)
            if fid not in expected:
                res['mismatches'].append({'pos': i, 'source_name': sname,
                                         'source_id': sid, 'fixed_id': fid,
                                         'expected_fork_ids': sorted(expected) if expected else f'no fork item named {sname!r}'})
        else:
            if fid not in FORK_IDS_NAMED:
                res['unverifiable'].append({'pos': i, 'source_id': sid, 'fixed_id': fid,
                                           'reason': 'id-only source entry; id not a named fork item'})
            else:
                res['unverifiable'].append({'pos': i, 'source_id': sid, 'fixed_id': fid,
                                           'reason': 'id-only source entry; kept id, name unknown'})
    return res

def main():
    batch = int(sys.argv[1])
    items = [e for e in MANIFEST if e['batch'] == batch]
    bdir = f'{HERE}/batch-{batch}'
    for sub in ('in', 'raw', 'fixed'):
        os.makedirs(f'{bdir}/{sub}', exist_ok=True)
    report = {'batch': batch, 'items': []}
    for e in items:
        rec = {'key': e['key'], 'display': e['display'], 'census_class': e['census_class'],
               'census_looktype': e['census_looktype']}
        if 'blocked_reason' in e:
            rec['status'] = 'blocked_format'
            rec['detail'] = e['blocked_reason']
            report['items'].append(rec)
            continue
        src = f"{ROOT}/{e['source_path']}"
        if 'source_note' in e:
            rec['source_note'] = e['source_note']
        if not os.path.exists(src):
            rec['status'] = 'missing_source'
            rec['detail'] = f'source not found: {e["source_path"]}'
            report['items'].append(rec)
            continue
        stem = sanitize(os.path.splitext(os.path.basename(src))[0])
        raw_text = open(src, encoding='utf-8', errors='replace').read()
        staged_text, n_inj, non_loot = inject_comments(raw_text)
        rec['comments_injected'] = n_inj
        # tfs12 registry files declare encoding="UTF - 8" (spaces around
        # the hyphen) — invalid, and .NET's XmlReader rejects the file
        # ("error in XML document (1, 31)"). Normalize in the staged
        # copy only; the original is untouched.
        norm_text = re.sub(r'encoding="([^"]*)"',
                           lambda m: 'encoding="' + m.group(1).replace(' ', '') + '"',
                           staged_text, count=1)
        if norm_text != staged_text:
            rec['declaration_normalized'] = True
            staged_text = norm_text
        if non_loot:
            rec['non_loot_item_tags'] = non_loot
        staged = f'{bdir}/in/{stem}.xml'
        open(staged, 'w', encoding='utf-8').write(staged_text)
        single_in = f'{bdir}/in_{stem}'
        os.makedirs(single_in, exist_ok=True)
        shutil.copy(staged, f'{single_in}/{stem}.xml')
        single_out = f'{bdir}/raw_{stem}'
        proc = subprocess.run([OTMC, '-i', single_in, '-o', single_out,
                               '--inputFormat', 'TFS XML',
                               '--outputFormat', 'TFS RevScriptSys',
                               '--itemIdFormat', 'KeepSourceIds'],
                              capture_output=True, text=True, env=ENV, timeout=180)
        rec['converter_log'] = (proc.stdout + proc.stderr).strip()[:1500]
        raws = [f for f in os.listdir(single_out) if f.endswith('.lua')] if os.path.isdir(single_out) else []
        if proc.returncode != 0 or not raws:
            rec['status'] = 'converter_failed'
            rec['detail'] = f'otmc exit {proc.returncode}, outputs: {raws}'
            shutil.rmtree(single_in, ignore_errors=True)
            shutil.rmtree(single_out, ignore_errors=True)
            report['items'].append(rec)
            continue
        raw_copy = f'{bdir}/raw/{stem}.lua'
        shutil.copy(f'{single_out}/{raws[0]}', raw_copy)
        fixed = f'{bdir}/fixed/{stem}.lua'
        pp_env = dict(ENV)
        src_items = source_items_for(e['source_path'])
        if src_items:
            pp_env['MATEUZKL_SOURCE_ITEMS_XML'] = src_items
        else:
            rec['source_items_missing'] = True
        pp = subprocess.run(['python3', POST, raw_copy, fixed],
                            capture_output=True, text=True, timeout=180, env=pp_env)
        shutil.rmtree(single_in, ignore_errors=True)
        shutil.rmtree(single_out, ignore_errors=True)
        rec['postprocessor_log'] = (pp.stdout + pp.stderr).strip()[:1500]
        if pp.returncode != 0 or not os.path.exists(fixed):
            rec['status'] = 'postprocessor_failed'
            rec['detail'] = f'post-processor exit {pp.returncode}'
            report['items'].append(rec)
            continue
        lc = subprocess.run([LUAC, '-p', fixed], capture_output=True, text=True)
        if lc.returncode != 0:
            rec['status'] = 'luac_failed'
            rec['detail'] = lc.stderr.strip()[:500]
            report['items'].append(rec)
            continue
        facts = parse_fixed(fixed)
        rec.update({k: facts[k] for k in ('name', 'looktype', 'looktypeex', 'corpse')})
        _ints = sorted({x for x in facts['loot_ordered'] if isinstance(x, int)})
        _strs = sorted({x for x in facts['loot_ordered'] if isinstance(x, str)})
        rec['loot_ids'] = _ints + _strs
        src_entries, src_err = parse_source_loot(staged)
        if src_err:
            rec['status'] = 'source_parse_failed'
            rec['detail'] = src_err
            report['items'].append(rec)
            continue
        val = validate_loot(src_entries, facts['loot_ordered'], src_items)
        rec['loot_validation'] = val
        nm = facts['name']
        if nm in EXISTING:
            rec['collision'] = 'exact'
        elif nm and nm.lower() in EXISTING_LOWER:
            rec['collision'] = f"case_only_vs_{EXISTING_LOWER[nm.lower()]}"
        else:
            rec['collision'] = None
        src_corpse = parse_source_corpse(staged)
        fx_corpse = facts['corpse']
        fx_name, fx_container = FORK_CONTAINER_INFO.get(fx_corpse, (None, False)) if fx_corpse else (None, False)
        rec['corpse'] = {'source': src_corpse, 'fixed': fx_corpse,
                         'fork_name': fx_name, 'is_container': fx_container,
                         'changed': (src_corpse is not None and fx_corpse != src_corpse)}
        rec['corpse_broken'] = bool(fx_corpse) and not fx_container
        if val['mismatches'] or not val['count_ok']:
            rec['status'] = 'loot_mismatch'
        elif val['unverifiable']:
            rec['status'] = 'loot_unverified'
        elif rec['corpse_broken']:
            rec['status'] = 'corpse_broken'
        elif rec['collision']:
            rec['status'] = 'converted_collision'
        else:
            rec['status'] = 'converted_ok'
        report['items'].append(rec)
    json.dump(report, open(f'{bdir}/report.json', 'w'), indent=1)
    for r in report['items']:
        extra = ''
        if r.get('name'):
            cp = r.get('corpse') if isinstance(r.get('corpse'), dict) else {}
            extra = (f" name={r['name']!r} lt={r.get('looktype')}/{r.get('looktypeex')} "
                     f"corpse={cp.get('source')}->{cp.get('fixed')}({cp.get('fork_name')},container={cp.get('is_container')}) "
                     f"loot={len(r.get('loot_ids', []))}")
        if r.get('collision'):
            extra += f" COLLISION={r['collision']}"
        v = r.get('loot_validation')
        if v:
            if v['mismatches']:
                extra += f" MISMATCH={len(v['mismatches'])}"
            if v['unverifiable']:
                extra += f" UNVERIFIED={len(v['unverifiable'])}"
            if not v['count_ok']:
                extra += f" COUNT src={v['src_count']} fixed={v['fixed_count']}"
        print(f"{r['display']}: {r['status']}{extra}")
    print(f'report: {bdir}/report.json')

if __name__ == '__main__':
    main()
