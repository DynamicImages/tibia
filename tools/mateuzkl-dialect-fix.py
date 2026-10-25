#!/usr/bin/env python3
"""Post-process soul4soul ot-monster-converter RevScriptSys output into the
Mateuzkl 1.8 dialect (see data/scripts/lib/register_monster_type.lua).

Mechanical, verified mappings only. Everything it cannot know is reported
as a WARNING, never silently guessed:
  - summonCost -> manaCost (register reads only manaCost)
  - top-level runHealth -> flags.runHealth (register reads only flags.runHealth)
  - summons "max = N" -> "count = N" (register calls addSummon(name, interval,
    chance, count); a nil count defaults the per-type cap to UINT_MAX)
  - loot "description2 = ..." stripped (register reads text/description only;
    the id already carries the item)
  - loot ids remapped MODERN -> FORK via the converter's own description2
    name (see remap_loot_ids): the description2 name is the modern item
    name, looked up in the FORK's items.xml. NEVER look a modern id up
    directly in the fork's items.xml: the same number is a different item
    there (modern 2148 = gold coin, fork 2148 = spikes; modern 2393 =
    giant sword, fork 2393 = heart pillow). That id-space trap is what
    emptied the first Trial Demon corpse (2026-10-24 proof). Name lookup
    is exact-first, then case-insensitive (angelion sources use Title
    Case; fork items.xml names are lowercase).
  - name-only loot entries (otmc emits id = "Name" for sources whose
    loot carries names but no ids, e.g. angelion-86) resolved to numeric
    fork ids (see resolve_string_loot_ids): the fork loader rejects
    string ids (isInteger check), so unresolved ones would silently drop
    at load; ambiguous/unknown names are warned and kept as strings.
  - ambiguous-name tiebreak: when exactly one fork candidate carries
    attributes and the rest are bare placeholder tags, the attributed
    one wins (same evidence pattern as the orb override: a bare tag
    cannot function as the item). Two attributed candidates stay
    ambiguous and are warned, never guessed.
  - createMonsterType name normalised to monster.name when present
  - non-boss files get flags.rewardBoss = false; boss files are left for
    manual review (boss != rewardBoss)
NOT changed (warned instead): speed scale, canWalkOn* defaults, Bestiary,
raceId, strategiesTarget, loot chances (source-era differences, not
converter bugs). Run: python3 mateuzkl-dialect-fix.py in.lua [out.lua]
"""
import os, re, sys

# Ambiguous fork names resolved from fork evidence (NOT guesses):
#   bag: 235 is Ahmet's quest bag (40kg, no containerSize, description
#     "It contains Ahmet's stolen property"); 2853 is the generic
#     containerSize-8 backpack -> the loot-bag equivalent of modern 1987.
#   orb: 132 is a bare attribute-less tag; live bazir.lua drops id 3060.
#   ring of healing / stealth ring: live monster files drop the BASE
#     forms 3098 / 3049; 3100 / 3086 are the equipped/transformed states
#     (transformEquipTo targets), never loot forms.
LOOT_NAME_OVERRIDES = {
    "bag": 2853,
    "orb": 3060,
    "ring of healing": 3098,
    "stealth ring": 3049,
}

def _fork_items_xml():
    env = os.environ.get("MATEUZKL_ITEMS_XML")
    if env:
        return env
    here = os.path.dirname(os.path.abspath(__file__))
    return os.path.join(here, "..", "mateuzkl-86", "data", "items", "items.xml")

def load_fork_names():
    """name -> sorted unique fork ids, from the fork's items.xml."""
    path = _fork_items_xml()
    names = {}
    try:
        with open(path, encoding="utf-8", errors="replace") as f:
            data = f.read()
    except OSError:
        return None
    for tag in re.findall(r"<item\b[^>]*>", data):
        idm = re.search(r'id="(\d+)"', tag)
        nmm = re.search(r'name="([^"]*)"', tag)
        if idm and nmm:
            names.setdefault(nmm.group(1), set()).add(int(idm.group(1)))
    return {k: sorted(v) for k, v in names.items()}

def _loot_block_span(text):
    """(start, end) of the monster.loot = {...} block, or None."""
    m = re.search(r'monster\.loot\s*=\s*\{', text)
    if not m:
        return None
    i = m.end() - 1
    depth = 0
    while i < len(text):
        if text[i] == '{':
            depth += 1
        elif text[i] == '}':
            depth -= 1
            if depth == 0:
                return (m.start(), i + 1)
        i += 1
    return None

def load_fork_bare():
    """Set of fork item ids whose <item> carries no <attribute> children
    (bare placeholder tags, e.g. the 132 orb, the 5779-5784 arrows).
    A bare tag cannot function as the item; when exactly one candidate
    for a name is attributed, it is the only functional choice."""
    import xml.etree.ElementTree as ET
    try:
        tree = ET.parse(_fork_items_xml())
    except Exception:
        return set()
    bare = set()
    for it in tree.getroot().iter('item'):
        try:
            i = int(it.get('id'))
        except (TypeError, ValueError):
            continue
        if len(list(it)) == 0:
            bare.add(i)
    return bare

def _fork_lower(fork_names):
    lower = {}
    for k, v in fork_names.items():
        lower.setdefault(k.lower(), set()).update(v)
    return {k: sorted(v) for k, v in lower.items()}

def _resolve_name(name, src_id, fork_names, fork_lower, bare, warnings, warned):
    """Fork id for an item name, or None (warned once). Lookup order:
    exact name, case-insensitive, evidence override, single attributed
    candidate (bare tags excluded); ambiguous stays None."""
    cands = fork_names.get(name)
    if not cands:
        cands = fork_lower.get(name.lower())
    if not cands:
        if name not in warned:
            warnings.append(f'loot: no fork item named "{name}"; keeping')
            warned.add(name)
        return None
    if len(cands) == 1:
        return cands[0]
    if src_id is not None and src_id in cands:
        return src_id  # already a valid fork id for this name
    ov = LOOT_NAME_OVERRIDES.get(name) or LOOT_NAME_OVERRIDES.get(name.lower())
    if ov is not None:
        return ov
    attributed = [c for c in cands if c not in bare]
    if len(attributed) == 1:
        return attributed[0]
    if name not in warned:
        warnings.append(f'loot: ambiguous fork name "{name}" (ids {cands}); keeping')
        warned.add(name)
    return None

def remap_loot_ids(text, warnings, fork_names=None, fork_lower=None, bare=None):
    """Rewrite loot entry ids from the modern id space to the fork's,
    using each entry's description2 (modern item name) as the key.
    Runs BEFORE the description2 strip. Returns (text, n_mapped)."""
    if fork_names is None:
        fork_names = load_fork_names()
    if fork_names is None:
        warnings.append("loot ids NOT remapped: fork items.xml not found at "
                        + _fork_items_xml())
        return text, 0
    if fork_lower is None:
        fork_lower = _fork_lower(fork_names)
    if bare is None:
        bare = load_fork_bare()
    mapped = [0]
    warned = set()

    def repl(m):
        src_id = int(m.group(1))
        middle = m.group(2)
        name = m.group(3)
        # tfs12-era names carry articles the fork doesn't use
        # ('a gold coin' vs 'gold coin'); try the bare name when the
        # sourced name has no fork candidates.
        eff = name
        if not (fork_names.get(name) or fork_lower.get(name.lower())):
            stripped = _strip_article(name)
            if stripped != name and (fork_names.get(stripped) or fork_lower.get(stripped.lower())):
                eff = stripped
        new_id = _resolve_name(eff, src_id, fork_names, fork_lower, bare, warnings, warned)
        if new_id is None:
            return m.group(0)
        if new_id != src_id:
            mapped[0] += 1
        return f'id = {new_id}' + middle + f'description2 = "{name}"'

    # Only loot entries carry description2 (top-level and child entries).
    text = re.sub(r'id = (\d+)([^}]*?)description2 = "([^"]+)"', repl, text)
    return text, mapped[0]

def resolve_string_loot_ids(text, warnings, fork_names=None, fork_lower=None, bare=None):
    """Resolve name-only loot entries (otmc emits id = "Name" for sources
    whose loot carries names but no ids, e.g. angelion-86) to numeric
    fork ids. The fork loader rejects string ids (isInteger check), so
    unresolved entries would silently drop at load. Returns (text, n).
    Runs BEFORE the description2 strip; scoped to the loot block."""
    if fork_names is None:
        fork_names = load_fork_names()
    if fork_names is None:
        return text, 0
    if fork_lower is None:
        fork_lower = _fork_lower(fork_names)
    if bare is None:
        bare = load_fork_bare()
    span = _loot_block_span(text)
    if not span:
        return text, 0
    head, block, tail = text[:span[0]], text[span[0]:span[1]], text[span[1]:]
    resolved = [0]
    warned = set()

    def repl(m):
        name = m.group(1)
        new_id = _resolve_name(name, None, fork_names, fork_lower, bare, warnings, warned)
        if new_id is None:
            return m.group(0)
        resolved[0] += 1
        return f'id = {new_id}'

    block = re.sub(r'id = "([^"]+)"', repl, block)
    return head + block + tail, resolved[0]

# Census §3 rename pairs (shelf name -> fork monster name). Used only for
# corpse mapping (rule 2): the fork's equivalent monster already carries
# the lineage-correct corpse (Bonelord 5992, Elder Bonelord 6037, ...).
CORPSE_RENAME_EQUIVALENTS = {
    "beholder": "Bonelord",
    "elder beholder": "Elder Bonelord",
    "bone beast": "Bonebeast",
    "the black knight": "Black Knight",
    "tibia bug": "Bug",
    "world bug": "Bug",
    "overcharged energy element": "Overcharged Energy Elemental",
    "condensed sin": "Condensed Sins",
    "pink butterfly": "Butterfly",
    "purple butterfly": "Butterfly",
    "slime2": "Slime",
    "raid orc": "Orc",
    # Lonely Souleater's source corpse is "dissolved souleater" (no fork
    # item); the fork's Souleater uses 11675 "dead souleater" (container).
    "lonely souleater": "Souleater",
}

_SOURCE_ITEMS_CACHE = {}

def _load_source_items(source_items_path):
    """id -> name for a source pack's items file (.xml or .srv), cached.
    The pack's own items file shares its monster XMLs' id space, so this
    is the bridge for id-only loot: source id -> source name -> fork id."""
    if not source_items_path or not os.path.exists(source_items_path):
        return None
    if source_items_path in _SOURCE_ITEMS_CACHE:
        return _SOURCE_ITEMS_CACHE[source_items_path]
    out = {}
    try:
        if source_items_path.endswith('.srv'):
            cur_id = None
            with open(source_items_path, encoding='utf-8', errors='replace') as f:
                for line in f:
                    line = line.strip()
                    if line.startswith('TypeID'):
                        try:
                            cur_id = int(line.split('=', 1)[1].strip())
                        except ValueError:
                            cur_id = None
                    elif line.startswith('Name') and cur_id is not None:
                        out[cur_id] = line.split('=', 1)[1].strip().strip('"')
        else:
            import xml.etree.ElementTree as ET
            tree = ET.parse(source_items_path)
            for it in tree.getroot().iter('item'):
                try:
                    out[int(it.get('id'))] = it.get('name')
                except (TypeError, ValueError):
                    continue
    except Exception:
        return None
    _SOURCE_ITEMS_CACHE[source_items_path] = out
    return out

def _strip_article(name):
    """tfs12 .srv names carry articles ('a gold coin'); the fork's item
    names are bare ('gold coin'). Strip a leading a/an/the for lookup."""
    if name:
        m = re.match(r'(?i)^(a|an|the)\s+(.+)$', name.strip())
        if m:
            return m.group(2)
    return name

def _source_item_name(source_items_path, item_id):
    """Item name for an id in a source pack's items file (.xml or .srv)."""
    items = _load_source_items(source_items_path)
    return items.get(item_id) if items else None

def resolve_id_only_loot_ids(text, warnings, fork_names=None, fork_lower=None, bare=None):
    """Bridge id-only loot entries (numeric id, no description2 — sources
    like avesta, extracted-7.4, tfs12 whose loot carries ids but no
    names/comments) to fork ids via the source pack's own items file
    (MATEUZKL_SOURCE_ITEMS_XML): source id -> source name -> fork id,
    with the same single-attributed/override rules as the name mapping.
    Entries WITH description2 are left for remap_loot_ids; string ids
    for resolve_string_loot_ids. Runs FIRST, before either. Returns
    (text, n_bridged)."""
    if fork_names is None:
        fork_names = load_fork_names()
    if fork_names is None:
        return text, 0
    if fork_lower is None:
        fork_lower = _fork_lower(fork_names)
    if bare is None:
        bare = load_fork_bare()
    src_items = _load_source_items(os.environ.get('MATEUZKL_SOURCE_ITEMS_XML'))
    if src_items is None:
        warnings.append('loot: id-only bridge skipped (no source items.xml)')
        return text, 0
    span = _loot_block_span(text)
    if not span:
        return text, 0
    head, block, tail = text[:span[0]], text[span[0]:span[1]], text[span[1]:]
    bridged = [0]
    warned = set()

    def fix_line(line):
        if 'description2' in line:
            return line
        m = re.search(r'id = (\d+)', line)
        if not m:
            return line
        src_id = int(m.group(1))
        name = src_items.get(src_id)
        if name is None:
            if src_id not in warned:
                warnings.append(f'loot: id-only entry {src_id} has no name in source items file; keeping')
                warned.add(src_id)
            return line
        # Prefer the bare name when the sourced name carries an article
        # the fork doesn't use (tfs12 .srv: 'a gold coin' vs 'gold coin').
        eff = name
        if not (fork_names.get(name) or fork_lower.get(name.lower())):
            stripped = _strip_article(name)
            if stripped != name and (fork_names.get(stripped) or fork_lower.get(stripped.lower())):
                eff = stripped
        new_id = _resolve_name(eff, src_id, fork_names, fork_lower, bare, warnings, warned)
        if new_id is None or new_id == src_id:
            return line
        bridged[0] += 1
        return line.replace(f'id = {src_id}', f'id = {new_id}', 1)

    block = '\n'.join(fix_line(ln) for ln in block.split('\n'))
    return head + block + tail, bridged[0]

def _fork_monster_corpses():
    """(name -> corpse id, corpse id -> use count) over the fork's monsters."""
    import glob
    name_to_corpse = {}
    usage = {}
    base = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..',
                        'mateuzkl-86', 'data', 'monsters')
    for p in glob.glob(os.path.join(base, '**', '*.lua'), recursive=True):
        if 'trial-batch-' in p:
            continue  # proof staging, not fork content
        try:
            txt = open(p, encoding='utf-8', errors='replace').read()
        except OSError:
            continue
        nm = re.search(r'monster\.name\s*=\s*"([^"]+)"', txt)
        if not nm:
            # New-format files name the type via createMonsterType only.
            nm = re.search(r'createMonsterType\("([^"]+)"\)', txt)
        cp = re.search(r'monster\.corpse\s*=\s*(\d+)', txt)
        if nm and cp:
            cid = int(cp.group(1))
            name_to_corpse[nm.group(1)] = cid
            usage[cid] = usage.get(cid, 0) + 1
    return name_to_corpse, usage

def _fork_decay_map():
    """id -> decayTo id, from the fork's items.xml."""
    import xml.etree.ElementTree as ET
    decay = {}
    try:
        tree = ET.parse(_fork_items_xml())
    except Exception:
        return decay
    for it in tree.getroot().iter('item'):
        try:
            i = int(it.get('id'))
        except (TypeError, ValueError):
            continue
        for a in it:
            if a.get('key') == 'decayTo':
                try:
                    decay[i] = int(a.get('value'))
                except (TypeError, ValueError):
                    pass
    return decay

def remap_corpse_id(text, warnings):
    """Map monster.corpse from the source id space to the fork's, by the
    source corpse's NAME (via MATEUZKL_SOURCE_ITEMS_XML). Corpse ids pass
    through the converter unchanged, so without this step a converted
    monster's corpse is often a non-container or a missing item in fork
    space (batch-1 proof: Arthei 8937 = fork 'stone carving', no container;
    Arthom 20419 absent from fork items.xml). Rules, in order:
    1. source id already a fork id for the source name -> keep.
    2. fork equivalent monster's corpse (census rename, else same name).
    3. single fork candidate for the source name.
    4. strict-plurality live usage among candidates.
    5. unique decay-chain head among candidates.
    Else warn + keep (broken corpse, flagged for the deploy decision).
    Returns (text, new_id|None, rule)."""
    m = re.search(r'monster\.corpse\s*=\s*(\d+)', text)
    if not m:
        return text, None, 'no_corpse_field'
    src_id = int(m.group(1))
    if src_id == 0:
        return text, 0, 'no_corpse_by_design'
    src_items = os.environ.get('MATEUZKL_SOURCE_ITEMS_XML')
    src_name = _source_item_name(src_items, src_id) if src_items else None
    if not src_name:
        warnings.append(f'corpse: cannot map id {src_id} (no source items.xml or id absent there); keeping')
        return text, src_id, 'unmapped_no_source_name'
    fork_names = load_fork_names()
    _fl2 = _fork_lower(fork_names) if fork_names else {}
    cands = sorted(set(fork_names.get(src_name, []) or
                         _fl2.get(src_name.lower(), []))) if fork_names else []
    if not cands:
        stripped = _strip_article(src_name)
        if stripped != src_name:
            cands = sorted(set(fork_names.get(stripped, []) or
                                 _fl2.get(stripped.lower(), [])))
    if src_id in cands:
        return text, src_id, 'kept_valid'
    mon_name = re.search(r'monster\.name\s*=\s*"([^"]+)"', text)
    mon_name = mon_name.group(1) if mon_name else None
    name_to_corpse, usage = _fork_monster_corpses()
    equiv = None
    if mon_name and mon_name in name_to_corpse:
        equiv = name_to_corpse[mon_name]
    elif mon_name and mon_name.lower() in CORPSE_RENAME_EQUIVALENTS:
        equiv_name = CORPSE_RENAME_EQUIVALENTS[mon_name.lower()]
        equiv = name_to_corpse.get(equiv_name)
    if equiv is not None and equiv != 0:
        text = text.replace(m.group(0), f'monster.corpse = {equiv}', 1)
        return text, equiv, 'equivalent_monster'
    if len(cands) == 1:
        text = text.replace(m.group(0), f'monster.corpse = {cands[0]}', 1)
        return text, cands[0], 'single_candidate'
    if len(cands) > 1:
        ranked = sorted(cands, key=lambda c: -usage.get(c, 0))
        if usage.get(ranked[0], 0) > usage.get(ranked[1], 0):
            text = text.replace(m.group(0), f'monster.corpse = {ranked[0]}', 1)
            return text, ranked[0], 'majority_usage'
        decay = _fork_decay_map()
        targets = {decay[c] for c in cands if c in decay}
        heads = [c for c in cands if c not in targets]
        if len(heads) == 1:
            text = text.replace(m.group(0), f'monster.corpse = {heads[0]}', 1)
            return text, heads[0], 'decay_chain_head'
    warnings.append(f'corpse: no fork mapping for "{src_name}" (source id {src_id}, candidates {cands}); keeping')
    return text, src_id, 'unmapped'

def fix(text, path):
    warnings = []
    # 1. type name from monster.name
    m = re.search(r'monster\.name = "([^"]+)"', text)
    if m:
        text = re.sub(r'Game\.createMonsterType\("[^"]+"\)',
                      f'Game.createMonsterType("{m.group(1)}")', text, count=1)
    # 2. summonCost -> manaCost
    text = text.replace('monster.summonCost = ', 'monster.manaCost = ')
    # 3. top-level runHealth -> flags.runHealth
    rm = re.search(r'^monster\.runHealth = (\d+)\n', text, re.M)
    if rm:
        text = text.replace(rm.group(0), '')
        if 'runHealth' not in text.split('monster.flags = {', 1)[1].split('}', 1)[0]:
            text = re.sub(r'(monster\.flags = \{\n)',
                          r'\1\trunHealth = ' + rm.group(1) + ',\n', text, count=1)
    # 4. rewardBoss for non-bosses
    if '/bosses/' not in path:
        if 'rewardBoss' not in text:
            text = text.replace('\tboss = false,', '\tboss = false,\n\trewardBoss = false,')
    else:
        warnings.append('boss file: set flags.rewardBoss manually (boss != rewardBoss)')
    # 5. summons max -> count (only inside monster.summons block)
    parts = text.split('monster.summons = {', 1)
    if len(parts) == 2:
        head, tail = parts
        # rewrite each summon entry's ", max = N" -> ", count = N" up to the closing "}\n" of the block
        block_end = tail.find('\n}\n')
        block, rest = tail[:block_end], tail[block_end:]
        block = re.sub(r', max = (\d+)', r', count = \1', block)
        text = head + 'monster.summons = {' + block + rest
    # 6. remap loot ids modern -> fork (uses description2, so BEFORE strip)
    _fn = load_fork_names()
    _fl = _fork_lower(_fn) if _fn else None
    _bare = load_fork_bare()
    # 5b. bridge id-only loot ids via the source pack's items file
    # (must run before remap/strings: those steps erase the distinction)
    text, n_bridged = resolve_id_only_loot_ids(text, warnings, _fn, _fl, _bare)
    if n_bridged:
        warnings.append(f'loot: bridged {n_bridged} id-only ids to fork ids via source items file')
    text, n_mapped = remap_loot_ids(text, warnings, _fn, _fl, _bare)
    if n_mapped:
        warnings.append(f'loot: remapped {n_mapped} ids to fork ids (see above for kept/ambiguous)')
    # 6b. resolve name-only loot ids (otmc string ids) to numeric fork ids
    text, n_resolved = resolve_string_loot_ids(text, warnings, _fn, _fl, _bare)
    if n_resolved:
        warnings.append(f'loot: resolved {n_resolved} name-only ids to fork ids')
    # 6c. map corpse id to fork space (source id -> source name -> fork id)
    text, corpse_id, corpse_rule = remap_corpse_id(text, warnings)
    if corpse_id is not None:
        warnings.append(f'corpse: id {corpse_id} via {corpse_rule}')
    # 7. strip loot description2 (id already identifies the item)
    text = re.sub(r', description2 = "[^"]*"', '', text)
    # 7. warnings for things this script must not invent
    for key in ('monster.Bestiary', 'monster.raceId', 'monster.strategiesTarget'):
        if key not in text:
            warnings.append(f'missing {key} (add from live/wiki data, do not invent)')
    if 'canWalkOnEnergy = false' in text:
        warnings.append('canWalkOn* = false is the converter default when the old XML has no walk flags; live demon walks on all three - review per monster')
    if re.search(r'monster\.speed = (\d+)', text):
        warnings.append('speed is source-era value; compare against the live Mateuzkl scale before importing (trial demon: source 280 vs live 128)')
    return text, warnings

if __name__ == '__main__':
    src = sys.argv[1]
    dst = sys.argv[2] if len(sys.argv) > 2 else src
    with open(src) as f:
        text = f.read()
    fixed, warnings = fix(text, src)
    with open(dst, 'w') as f:
        f.write(fixed)
    for w in warnings:
        print('WARNING:', w)
    print(f'wrote {dst}')
