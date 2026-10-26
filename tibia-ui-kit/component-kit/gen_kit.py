#!/usr/bin/env python3
"""Generate component-kit/kit.template.html (the add-to source).
Run: python3 gen_kit.py  -> writes kit.template.html
Then: python3 build_kit.py -> embeds assets/fonts -> kit.html (self-contained, the file to view/share).
To ADD a component: add one entry to COMPONENTS below, run both scripts, git commit.
kit.html itself is generated — edit gen_kit.py / kit.template.html, not kit.html.
"""
import html as _h, os
BASE = os.path.dirname(os.path.abspath(__file__))
CSS = open(os.path.join(BASE, "components", "tibia-components.css")).read()
# Kit CSS for the "copy once" card: shared CSS + a note, relative asset paths.
KIT_CSS_CODE = CSS + """
/* Fonts: Tibia UI is a data-URI @font-face in tool.html's inline style.
   Martel / Tibia Small / Tibia Icons / Tibia Game / Tibia Name are in
   tlg-assets/ (woff2/ttf). Add @font-face rules for the ones you use. */"""

def card(name, lane, scope, desc, preview, code, cid):
    return f'''<section class="kit-card" data-name="{name.lower()} {lane.lower()} {scope.lower()}" data-lane="{lane}" data-scope="{scope}">
<h3>{name} <span class="badge {lane}">{lane}</span></h3><p class="desc">{desc}</p>
<div class="preview" id="pv-{cid}">{preview}</div>
<details><summary>Code — copy this</summary><pre id="code-{cid}">{_h.escape(code)}</pre>
<button class="tibia-button" onclick="copyText('code-{cid}')">Copy code</button></details></section>'''

COMPONENTS = []
# 0 Kit CSS
COMPONENTS.append(card("Kit CSS — copy once", "SYSTEM", "System",
    "Every component below needs this stylesheet once. Copy it into your tool, keep tlg-assets/ next to it, and every snippet below just works.",
    '<button class="tibia-button default">Button</button> <input class="tibia-input" value="Input" style="width:120px">',
    KIT_CSS_CODE, "css"))
COMPONENTS.append(card("Page background", "TRUE-TIBIA", "Skins",
    "v7-recolor background, for the PAGE only — not for panels. #191919 + background-dark.png (96x96) tiled.",
    '<div class="bg-recolor-page" style="padding:16px">Page background — dark texture, not a panel</div>',
    '.bg-recolor-page{background:#191919 url(\'recolor-assets/background-dark.95edca67.png\') repeat;color:#dfdfdf}', "bg"))
COMPONENTS.append(card("Tibia window", "TRUE-TIBIA", "Dialogs & Panels",
    "TLG chrome: tbg background, tibia-window border-image 17 4 4, header absolute top -12px, Tibia UI 16px/10px, silver, word-spacing -2px.",
    '<div class="tibia-window"><div class="tibia-window__header">Window title</div><p>Window body. Header sits on the top border.</p></div>',
    '<div class="tibia-window"><div class="tibia-window__header">Window title</div>\n  <p>Window body.</p>\n</div>', "window"))
COMPONENTS.append(card("Tibia button", "TRUE-TIBIA", "Components",
    "20px high, Tibia Small 8px/16px, tbg, pressed = border swap + padding shift. Widths: micro 38, small 43, medium 54, default 58, big 64, huge 72.",
    '<button class="tibia-button micro">Micro</button> <button class="tibia-button small">Small</button> <button class="tibia-button medium">Medium</button> <button class="tibia-button default">Default</button> <button class="tibia-button big">Big</button> <button class="tibia-button huge">Huge</button> <button class="tibia-button default is-selected">Pressed</button>',
    '<button class="tibia-button default">Default</button>\n<button class="tibia-button default is-selected">Pressed</button>', "button"))
COMPONENTS.append(card("Gender buttons", "TRUE-TIBIA", "Pickers",
    "TLG sex selector: tibia-buttons, pressed = is-selected. TLG uses Tibia Icons ti-male U+E0FE / ti-female U+E0FF; Unicode male/female shown here if Icons is not loaded.",
    '<button class="tibia-button default is-selected" onclick="setGender(this)">Male</button> <button class="tibia-button default" onclick="setGender(this)">Female</button>',
    '<button class="tibia-button default is-selected">Male</button>\n<button class="tibia-button default">Female</button>', "gender"))
COMPONENTS.append(card("Tibia input + pill selects", "TRUE-TIBIA", "Components",
    "Input: #363636, border #2b2b2b #747474 #747474 #2b2b2b, 20px. Selects: Size x1/x2/x3, Background Transp./Dark/Light, Version 15.01-7.10.",
    '<input class="tibia-input" value="Billy" style="width:120px"> <select class="tibia-select"><option>x1</option><option selected>x2</option><option>x3</option></select> <select class="tibia-select"><option>Transp.</option><option>Dark</option><option>Light</option></select> <select class="tibia-select"><option>15.01</option><option>10.98</option><option>8.60</option></select>',
    '<input class="tibia-input" value="Billy">\n<select class="tibia-select"><option>x1</option><option selected>x2</option><option>x3</option></select>', "input"))
COMPONENTS.append(card("Tibia checkbox", "TRUE-TIBIA", "Components",
    "12x12, #363636, border #262626/#737373. Checked = checkbox_check.png (10x10). Use for Addon 1/2, Darkness, Mount, etc.",
    '<label class="tibia-checkbox"><input type="checkbox" checked> <span>Addon 1</span></label> <label class="tibia-checkbox"><input type="checkbox"> <span>Addon 2</span></label>',
    '<label class="tibia-checkbox"><input type="checkbox" checked> <span>Addon 1</span></label>', "checkbox"))
COMPONENTS.append(card("Colour picker", "TRUE-TIBIA", "Pickers",
    "Real TLG picker: color_map 248x92, 19 cols x 7 rows = 133 colours (0-132), marker left=col*13+1 top=row*13+1, part tabs, click to pick, arrow keys move +/-1 / +/-19. Live below.",
    '''<div style="display:flex;gap:6px;margin-bottom:8px"><button class="tibia-button is-selected" data-part="head" onclick="kitPart('head',this)">Head</button><button class="tibia-button" data-part="body" onclick="kitPart('body',this)">Body</button><button class="tibia-button" data-part="legs" onclick="kitPart('legs',this)">Legs</button><button class="tibia-button" data-part="feet" onclick="kitPart('feet',this)">Feet</button></div>
<p>Head <input class="tibia-input" id="kcHead" value="78" size="4"> Body <input class="tibia-input" id="kcBody" value="69" size="4"> Legs <input class="tibia-input" id="kcLegs" value="58" size="4"> Feet <input class="tibia-input" id="kcFeet" value="76" size="4"></p>
<div class="colormap" id="kcm" onclick="kitPick(event)"><div class="colormap_border" id="kmk" style="left:27px;top:53px"></div></div>''',
    '''<div class="colormap" id="cm" onclick="pick(event)"><div class="colormap_border" id="mk"></div></div>
<script>let part='head';const map={head:'cHead',body:'cBody',legs:'cLegs',feet:'cFeet'};
function pick(e){const r=document.getElementById('cm').getBoundingClientRect();
const col=Math.max(0,Math.min(18,Math.floor((e.clientX-r.left)/13)));
const row=Math.max(0,Math.min(6,Math.floor((e.clientY-r.top)/13)));
document.getElementById(map[part]).value=Math.min(row*19+col,132);sync()}
function sync(){const c=+document.getElementById(map[part]).value||0;
document.getElementById('mk').style.left=(c%19*13+1)+'px';
document.getElementById('mk').style.top=(Math.floor(c/19)*13+1)+'px'}</script>''', "colour"))
COMPONENTS.append(card("Outfit picker — grid", "TRUE-TIBIA", "Pickers",
    "tool2 v6, the picker Jared liked: 64x64 tiles, click to select. Full catalog (125/125) is in extracted/tlg-outfit-lists.json; first 6 shown.",
    '''<div class="tiles" id="kgrid"></div><p id="ksel" style="color:#ffe9a8">Citizen — 128</p>
<script>const KL=[[128,'Citizen'],[129,'Hunter'],[130,'Mage'],[131,'Knight'],[132,'Nobleman'],[133,'Summoner']];document.getElementById('kgrid').innerHTML=KL.map(o=>`<img src="https://sleqqus.com/tlg/outfit/v1/1501/${o[0]}:78:69:58:76.png" title="${o[1]}" onclick="document.getElementById('ksel').textContent='${o[1]} — ${o[0]}';document.querySelectorAll('#kgrid img').forEach(i=>i.classList.remove('sel'));this.classList.add('sel')">`).join('');</script>''',
    '<div class="tiles" id="tiles"></div>\n<!-- tile: <img src="https://sleqqus.com/tlg/outfit/v1/1501/128:78:69:58:76.png"> -->\n<!-- full catalog: extracted/tlg-outfit-lists.json (125 male, 125 female) -->', "grid"))
COMPONENTS.append(card("Outfit picker — list", "TRUE-TIBIA", "Pickers",
    "TLG list picker, tool2 v7: 64x64 left, name, ID below, search by name or ID.",
    '''<input class="tibia-input" placeholder="Search..." style="width:100%" oninput="document.querySelectorAll('#klist .tile').forEach(t=>t.style.display=t.dataset.name.includes(this.value.toLowerCase())?'':'none')">
<div class="tile-list" id="klist">
<label class="tile" data-name="citizen"><span class="tile-image"><img src="https://sleqqus.com/tlg/outfit/v1/1501/128:78:69:58:76.png" width="64" height="64"></span><span class="tile-name">Citizen</span><span class="tile-id">128</span></label>
<label class="tile" data-name="hunter"><span class="tile-image"><img src="https://sleqqus.com/tlg/outfit/v1/1501/129:78:69:58:76.png" width="64" height="64"></span><span class="tile-name">Hunter</span><span class="tile-id">129</span></label></div>''',
    '<input class="tibia-input tile-search" placeholder="Search...">\n<div class="tile-list"><label class="tile"><span class="tile-image"><img src="https://sleqqus.com/tlg/outfit/v1/1501/128:78:69:58:76.png" width="64" height="64"></span><span class="tile-name">Citizen</span><span class="tile-id">128</span></label></div>', "list"))
COMPONENTS.append(card("Mount picker", "TRUE-TIBIA", "Pickers",
    "235 mounts at 15.01, 0 at 8.60 and earlier. Click to mount, 'No mount' to clear. Mount URL keeps direction + animate: …:0:2:0:370.png for War Bear.",
    '<div class="tiles"><img src="https://sleqqus.com/tlg/outfit/v1/1501/128:78:69:58:76:0:2:0:370.png" title="War Bear"> <img src="https://sleqqus.com/tlg/outfit/v1/1501/128:78:69:58:76:0:2:0:371.png" title="Horse"></div> <button class="tibia-button" onclick="alert(\'Mount: War Bear (370)\')">Mount: War Bear</button>',
    '<!-- mount tile: outfit URL with mount id at the end, e.g. …:78:69:58:76:0:2:0:370.png -->\n<button class="tibia-button">No mount</button>', "mount"))
COMPONENTS.append(card("Preview inset", "TRUE-TIBIA", "Pickers",
    "TLG main preview: large inset, x1/x2/x3 (128/256/384), Rotate cycles direction, Walk steps forward. Direction: default 2 south, other dirs append :addons:direction to the URL. Live below.",
    '''<div style="text-align:center"><img id="kpv" src="https://sleqqus.com/tlg/outfit/v1/1501/128:78:69:58:76.png" style="width:256px;height:256px;background:#1e1e1e;border:1px solid #000"><div id="kpvlabel">Citizen — 128, facing South</div>
<button class="tibia-button" onclick="kpvSize(128)">x1</button> <button class="tibia-button" onclick="kpvSize(256)">x2</button> <button class="tibia-button" onclick="kpvSize(384)">x3</button> <button class="tibia-button" onclick="kpvRot()">Rotate</button></div>
<script>let kdir=2;const kdirs=['North','East','South','West'];
function kpvUrl(){return kdir===2?'https://sleqqus.com/tlg/outfit/v1/1501/128:78:69:58:76.png':`https://sleqqus.com/tlg/outfit/v1/1501/128:78:69:58:76:0:${kdir}.png`}
function kpvSize(s){const i=document.getElementById('kpv');i.style.width=s+'px';i.style.height=s+'px'}
function kpvRot(){kdir=(kdir+1)%4;document.getElementById('kpv').src=kpvUrl();document.getElementById('kpvlabel').textContent='Citizen — 128, facing '+kdirs[kdir]}</script>''',
    '<img id="preview" src="https://sleqqus.com/tlg/outfit/v1/1501/128:78:69:58:76.png" style="width:256px;height:256px">\n<!-- south = default URL, no suffix; other dirs: …:76:0:0/1/3.png -->\n<button class="tibia-button" onclick="rotate()">Rotate</button>', "preview"))
COMPONENTS.append(card("Skills panel", "OTCLIENT", "Dialogs & Panels",
    "From skills.otui: Level, XP (green #1bd625), HP, Mana, Soul, Capacity, Speed, Stamina, Offline Training, combat rows with 9x9 icons + 5px bars. Values are plain text on the right, not inputs.",
    '''<div class="value-right"><span class="label">Level</span><span class="value">100</span></div><div class="value-right"><span class="label xp">XP</span><span class="value xp">15,694,800</span></div><div class="pbar"><i style="width:62%"></i></div>
<div class="value-right"><span class="label">Hit Points</span><span class="value">185 / 185</span></div><div class="pbar"><i style="width:100%"></i></div>
<div class="value-right"><span class="label">Stamina</span><span class="value">42:00</span></div><div class="pbar"><i style="width:85%"></i></div>''',
    '<div class="value-right"><span class="label">Level</span><span class="value">100</span></div>\n<div class="value-right"><span class="label xp">XP</span><span class="value xp">15,694,800</span></div>\n<div class="pbar"><i style="width:62%"></i></div>', "skills"))
COMPONENTS.append(card("Side-panel buttons", "OTCLIENT", "Bars & Slots",
    "OTClient: 40x20 file, 20x20 clip, pressed = right half. The BOX is button_empty.png, not just the icon art. Click a button below to toggle it.",
    '<button class="sidebtn" onclick="this.classList.toggle(\'on\')"><img src="__BTN_SKILLS__"></button> <button class="sidebtn" onclick="this.classList.toggle(\'on\')"><img src="__BTN_SPELLS__"></button> <button class="sidebtn" onclick="this.classList.toggle(\'on\')"><img src="__BTN_OPTIONS__"></button> <button class="sidebtn" onclick="this.classList.toggle(\'on\')"><img src="__BTN_LOGOUT__"></button>',
    '<button class="sidebtn"><img src="data/images/options/button_skills.png"></button>\n<!-- .sidebtn img is 40px wide, clipped to 20px; .on shifts it -20px -->', "sidebtn"))
COMPONENTS.append(card("Health / mana bars", "OTCLIENT", "Bars & Slots",
    "OTClient healthmana + bars: filled PNGs, 94x11, with border. CSS version below uses the same sizes/colours; PNGs live in data/images/healthmana/ and data/images/bars/.",
    '<div style="background:#111;border:1px solid #000;width:200px;height:11px"><div style="background:#c00;height:100%;width:82%"></div></div><div style="background:#111;border:1px solid #000;width:200px;height:11px;margin-top:4px"><div style="background:#06c;height:100%;width:65%"></div></div><p>HP 82% / MP 65%</p>',
    '<div style="background:#111;border:1px solid #000;width:200px;height:11px"><div style="background:#c00;height:100%;width:82%"></div></div>', "bars"))
COMPONENTS.append(card("Action bar", "OTCLIENT", "Bars & Slots",
    "12 slots, containerslot PNG (32x33), F-key labels. From data/images/game/actionbar/ and ui/containerslot.png.",
    '<div style="display:flex;gap:2px">' + ''.join(f'<div style="width:32px;height:33px;background-image:url(__SLOT__);display:flex;align-items:flex-end;justify-content:center;color:#c0c0c0;font-size:9px">F{i}</div>' for i in range(1,13)) + '</div>',
    '<!-- slot: 32x33 containerslot.png, F-key label bottom -->\n<div style="width:32px;height:33px;background-image:url(\'data/images/ui/containerslot.png\')">F1</div>', "actionbar"))
COMPONENTS.append(card("Dialog — NPC editor", "TRUE-TIBIA", "Dialogs & Panels",
    "tool2: NPC name/outfit, greeting, topics (topic|reply), chat preview, Export Lua/JSON. Live below — type a greeting, hit 'Say hi'.",
    '''<label>NPC name <input class="tibia-input" id="kn" value="Billy" style="width:120px"></label><br><br>
<label>Greeting <input class="tibia-input" id="kg" value="Hello, traveller!" style="width:100%"></label><br><br>
<button class="tibia-button" onclick="document.getElementById('kchat').innerHTML+='<div>'+document.getElementById('kn').value+' says: '+document.getElementById('kg').value+'</div>'">Say hi</button>
<div id="kchat" style="border:1px solid #000;background:#111;padding:8px;margin-top:8px;min-height:50px"></div>''',
    '<label>NPC name <input class="tibia-input" value="Billy"></label>\n<label>Greeting <input class="tibia-input" value="Hello, traveller!"></label>\n<!-- topics: one "topic|reply" per line, chat preview, Export Lua/JSON -->', "dialog"))
COMPONENTS.append(card("Panels bar — close / minimise / reopen", "TRUE-TIBIA", "Dialogs & Panels",
    "mini-client v4: every window gets – (minimise, header stays) and × (close). Panels bar reopens closed windows. Live demo below.",
    '''<div style="display:flex;gap:4px;margin-bottom:8px"><button class="tibia-button is-selected" id="kpt" onclick="kdemo()">Demo Panel</button></div>
<div class="tibia-window" id="kdemo"><div class="tibia-window__header">Demo Panel</div><p>Close me from Panels, reopen me the same way.</p></div>
<script>function kdemo(){const w=document.getElementById('kdemo');const b=document.getElementById('kpt');const hid=w.style.display==='none';w.style.display=hid?'':'none';b.classList.toggle('is-selected',hid)}</script>''',
    '<button class="tibia-button is-selected" onclick="togglePanel(\'skills\')">Skills</button>\n<!-- close: window.style.display=\'none\'; minimise: hide everything except the header -->', "panels"))
COMPONENTS.append(card("Value / count on the right", "TRUE-TIBIA", "Components",
    "The pattern everywhere in this chat: label left, value/count right. Skills rows, Recolor group counts, Owns counts.",
    '<div class="value-right"><span class="label">Level</span><span class="value">100</span></div><div class="value-right"><span class="label">Group 1 colours</span><span class="value">69</span></div><div class="value-right"><span class="label">Saved NPCs</span><span class="value">4</span></div>',
    '<div class="value-right"><span class="label">Group 1 colours</span><span class="value">69</span></div>', "valueright"))
COMPONENTS.append(card("Recolor palette", "TRUE-TIBIA", "Skins",
    "v7-recolor: source colours clustered into groups, each group remapped to one target colour, neutrals ignored. Export: {colorGroups, ignoredColors}, group {centroid, target, diff:{h,s,l,a}, colors:[#RRGGBBAA]}. Panel background here is background-regular — page background is background-dark, do not swap them.",
    '<div class="panel-recolor" style="padding:12px"><b>Group 1</b> — Target <input type="color" value="#0c6ad6"> <span>#0C6AD6FF</span><div>69 colours</div></div>',
    '<div class="panel-recolor"><b>Group 1</b> — Target <input type="color" value="#0c6ad6"> <span>#0C6AD6FF</span><div>69 colours</div></div>', "recolor"))
COMPONENTS.append(card("Kit lane — grey window / gradient button / kit input", "KIT", "Skins",
    "NOT true Tibia feel — kept because it may be useful down the road. v1-v6 / v7-tlg grey windows, Bestiary gradient buttons, Verdana inputs. Use only when you deliberately want kit look, not Tibia look.",
    '<div class="kit-window"><b>Kit window</b><br><button class="kit-btn">Kit button</button> <input class="kit-inp" value="Kit input" style="width:120px"></div>',
    '<div class="kit-window"><button class="kit-btn">Kit button</button> <input class="kit-inp" value="Kit input"></div>', "kitlane"))


COMPONENTS.append(card("Skins — same component, four looks", "TRUE-TIBIA", "Skins",
    "One window + button, four skins. This is what 'skins' means in the kit: same component, different chrome. TLG = true Tibia, Recolor = dark/regular textures, OTClient = grey, Kit = gradient grey. Click a skin to switch the demo below.",
    """<div style="display:flex;gap:6px;margin-bottom:10px"><button class="tibia-button" onclick="setSkin('tlg')">TLG</button><button class="tibia-button" onclick="setSkin('recolor')">Recolor</button><button class="tibia-button" onclick="setSkin('otclient')">OTClient</button><button class="tibia-button" onclick="setSkin('kit')">Kit</button></div>
<div id="skindemo" class="tibia-window"><div class="tibia-window__header">Demo window</div><p>Demo body.</p><button class="tibia-button default" id="skinbtn">Demo button</button></div>
<script>function setSkin(s){const d=document.getElementById('skindemo');
if(s==='tlg'){d.className='tibia-window';d.innerHTML='<div class="tibia-window__header">Demo window</div><p>Demo body.</p><button class="tibia-button default">Demo button</button>'}
if(s==='recolor'){d.className='panel-recolor';d.innerHTML='<b>Demo window</b><p>Demo body.</p><button class="kit-btn">Demo button</button>'}
if(s==='otclient'){d.className='kit-window';d.innerHTML='<b>Demo window</b><p>Demo body.</p><button class="kit-btn">Demo button</button>'}
if(s==='kit'){d.className='kit-window';d.innerHTML='<b>Demo window</b><p>Demo body.</p><button class="kit-btn">Demo button</button>'}}</script>""",
    '<!-- skin = same HTML, different class: tibia-window (TLG) / panel-recolor (Recolor) / kit-window (OTClient/Kit) -->', "skins"))

cards = "\n".join(COMPONENTS)
tmpl = f'''<!DOCTYPE html><html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Tibia UI Kit — Components</title>
<style>
__FONT_TIBIA_UI__
__FONT_MARTEL__ __FONT_SMALL__ __FONT_ICONS__ __FONT_GAME__ __FONT_NAME__
body{{margin:0;padding:16px;background:#191919 url('__BGDARK__') repeat;color:#dfdfdf;font-family:Verdana,sans-serif;font-size:11px}}
h1{{color:#fff;font-size:24px;margin:0 0 4px}} h1 span{{color:#e8c878}}
.kit-card{{background:#232323;border:1px solid #000;outline:1px solid #555;padding:16px;margin:16px 0}}
.kit-card h3{{margin:0 0 6px;color:#fff;font-size:16px}} .desc{{color:#b0b0b0;margin:0 0 10px}}
.badge{{font-size:10px;padding:2px 6px;border:1px solid #5a4d2a;background:#2a2415;color:#e8c878}}
.badge.KIT{{background:#3a1f1f;color:#e8a878}} .badge.OTCLIENT{{background:#1f2a3a;color:#a8c8e8}} .badge.SYSTEM{{background:#222;color:#fff}}
.preview{{background:#1e1e1e;border:1px solid #000;padding:12px}}
pre{{background:#111;border:1px solid #333;padding:10px;overflow:auto;white-space:pre-wrap;word-break:break-all;color:#ffe9a8;font-size:11px}}
details summary{{cursor:pointer;color:#e8c878;margin:8px 0}}
#kitSearch{{width:100%;max-width:400px;padding:8px;background:#363636;border:1px solid #555;color:#fff}}
{open(os.path.join(BASE, "components", "tibia-components.css")).read().replace("../tlg-assets/", "__TLG__/").replace("../recolor-assets/", "__REC__/")}
.colormap_border{{background-image:url('__COLORMAP_BORDER__')}}
</style></head><body>
<h1>Tibia UI Kit <span>— Components</span></h1>
<p><b>This is the one file.</b> Every component, live, with its code under it. Copy a component's code, copy the Kit CSS once, keep <code>tlg-assets/</code> next to your tool — or copy this whole file and delete the cards you don't need, it renders on its own anywhere (assets + fonts embedded).</p>
<p><b>How to add a component:</b> add one entry to <code>gen_kit.py</code> COMPONENTS, run <code>python3 gen_kit.py &amp;&amp; python3 build_kit.py</code>, git commit. Do NOT make a new loose version (no v9, v10) — add to this file. Old versions live in git history, not in loose files.</p>
<p><b>Lanes:</b> TRUE-TIBIA = use for new tools. OTCLIENT = OTClient modules. KIT = grey/gradient kit look, useful later, not true Tibia feel.</p>
<p><input id="kitSearch" placeholder="Search components… (e.g. colour, gender, dialog)" oninput="kitFilter()"></p>
<p id="scopebar" style="display:flex;gap:6px;flex-wrap:wrap">
<button class="tibia-button is-selected" data-scopebtn="All" onclick="kitScope='All';kitFilter();document.querySelectorAll('[data-scopebtn]').forEach(b=>b.classList.remove('is-selected'));this.classList.add('is-selected')">All</button>
<button class="tibia-button" data-scopebtn="Components" onclick="kitScope='Components';kitFilter();document.querySelectorAll('[data-scopebtn]').forEach(b=>b.classList.remove('is-selected'));this.classList.add('is-selected')">Components</button>
<button class="tibia-button" data-scopebtn="Pickers" onclick="kitScope='Pickers';kitFilter();document.querySelectorAll('[data-scopebtn]').forEach(b=>b.classList.remove('is-selected'));this.classList.add('is-selected')">Pickers</button>
<button class="tibia-button" data-scopebtn="Dialogs & Panels" onclick="kitScope='Dialogs & Panels';kitFilter();document.querySelectorAll('[data-scopebtn]').forEach(b=>b.classList.remove('is-selected'));this.classList.add('is-selected')">Dialogs & Panels</button>
<button class="tibia-button" data-scopebtn="Bars & Slots" onclick="kitScope='Bars & Slots';kitFilter();document.querySelectorAll('[data-scopebtn]').forEach(b=>b.classList.remove('is-selected'));this.classList.add('is-selected')">Bars & Slots</button>
<button class="tibia-button" data-scopebtn="Skins" onclick="kitScope='Skins';kitFilter();document.querySelectorAll('[data-scopebtn]').forEach(b=>b.classList.remove('is-selected'));this.classList.add('is-selected')">Skins</button>
<button class="tibia-button" data-scopebtn="System" onclick="kitScope='System';kitFilter();document.querySelectorAll('[data-scopebtn]').forEach(b=>b.classList.remove('is-selected'));this.classList.add('is-selected')">System</button>
</p>
{cards}
<script>
let kitScope='All';
function kitFilter(){{const q=document.getElementById('kitSearch').value.toLowerCase();document.querySelectorAll('.kit-card').forEach(c=>{{const okQ=c.dataset.name.includes(q);const okS=kitScope==='All'||c.dataset.scope===kitScope;c.style.display=(okQ&&okS)?'':'none'}})}}
function copyText(id){{const t=document.getElementById(id).textContent;navigator.clipboard.writeText(t).then(()=>alert('Copied.'));}}
let kpart='head';const kmap={{head:'kcHead',body:'kcBody',legs:'kcLegs',feet:'kcFeet'}};
function kitPart(p,el){{kpart=p;document.querySelectorAll('[data-part]').forEach(b=>b.classList.remove('is-selected'));el.classList.add('is-selected');kitSync()}}
function kitSync(){{const c=+document.getElementById(kmap[kpart]).value||0;document.getElementById('kmk').style.left=(c%19*13+1)+'px';document.getElementById('kmk').style.top=(Math.floor(c/19)*13+1)+'px'}}
function kitPick(e){{const r=document.getElementById('kcm').getBoundingClientRect();const col=Math.max(0,Math.min(18,Math.floor((e.clientX-r.left)/13)));const row=Math.max(0,Math.min(6,Math.floor((e.clientY-r.top)/13)));document.getElementById(kmap[kpart]).value=Math.min(row*19+col,132);kitSync()}}
function setGender(el){{document.querySelectorAll('#pv-gender .tibia-button').forEach(b=>b.classList.remove('is-selected'));el.classList.add('is-selected')}}
</script></body></html>'''
open(os.path.join(BASE, "kit.template.html"), "w").write(tmpl)
print("kit.template.html", len(tmpl), "cards", len(COMPONENTS))
