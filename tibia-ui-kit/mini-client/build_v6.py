#!/usr/bin/env python3
"""Build mini-client-v6.html from mini-client-v6.template.html.

Embeds, as data URIs:
- OTClient PNGs (side buttons, bars, skill icons, container slots) — same MAP as build.py
- TLG/Tibia UI chrome from your_files/tibia-ui-kit/tlg-assets/ (tbg, tibia-window,
  Martel, Tibia Small/Game/Name/Icons) — the real Tibia UI, not the OTClient grey windows.
Tibia UI font itself is already a data URI inside the template (taken from tool.html).
Outfit sprites are NOT bundled: they load from TLG PNG URLs, with direction in the URL
(dir 2 = south = default, omitted; 0 north, 1 east, 3 west — TLG's own mapping).
"""
import base64, os, re
# OTClient map, copied here on purpose: importing build.py would re-run it
# and rewrite v1, and v1 must stay untouched.
MAP = {
    "options_button_options": "options/button_options.png",
    "options_button_skills": "options/button_skills.png",
    "options_button_spells": "options/button_spells.png",
    "options_button_questlog": "options/button_questlog.png",
    "options_button_battlelist": "options/button_battlelist.png",
    "options_button_vip": "options/button_vip.png",
    "options_button_control": "options/button_control.png",
    "options_button_preydialog": "options/button_preydialog.png",
    "options_ButtonBosstiary": "options/ButtonBosstiary.png",
    "options_button_logout": "options/button_logout.png",
    "healthmana_hitpoints_bar_filled": "healthmana/hitpoints_bar_filled.png",
    "healthmana_mana_bar_filled": "healthmana/mana_bar_filled.png",
    "healthmana_hitpoints_manapoints_bar_border": "healthmana/hitpoints_manapoints_bar_border.png",
    "icons_icon_magic": "icons/icon_magic.png",
    "icons_icon_sword": "icons/icon_sword.png",
    "icons_icon_shielding": "icons/icon_shielding.png",
    "icons_icon_fishing": "icons/icon_fishing.png",
    "icons_icon_fist": "icons/icon_fist.png",
    "icons_icon_club": "icons/icon_club.png",
    "icons_icon_axe": "icons/icon_axe.png",
    "icons_icon_distance": "icons/icon_distance.png",
    "ui_containerslot": "ui/containerslot.png",
    "topbuttons_skills": "topbuttons/skills.png",
}
OT = os.path.expanduser("~/workspace/projects/tibia-server/monorepo/client/data/images/")
TLG = os.path.expanduser("~/workspace/your_files/tibia-ui-kit/tlg-assets/")
HERE = os.path.dirname(os.path.abspath(__file__))
html = open(os.path.join(HERE, "mini-client-v6.template.html")).read()
for key, rel in MAP.items():
    data = base64.b64encode(open(os.path.join(OT, rel), "rb").read()).decode()
    html = html.replace(f"__IMG_{key}__", f"data:image/png;base64,{data}")
TLG_MAP = {
    "__TLG_COLORMAP__": ("color_map-RJcvcitd.png", "image/png"),
    "__TLG_CHECKBOX__": ("checkbox_check-BO1ozZ95.png", "image/png"),
    "__TLG_TBG__": ("tbg-DrKcn9CQ.png", "image/png"),
    "__TLG_WINDOW__": ("tibia-window-piZweI8p.png", "image/png"),
    "__TLG_MARTEL__": ("martel-CxvX9NYS.ttf", "font/ttf"),
    "__TLG_SMALL__": ("tibia-small-C2SyAoQ4.woff2", "font/woff2"),
    "__TLG_ICONS__": ("tibia-icons-CT-78acl.woff2", "font/woff2"),
    "__TLG_GAME__": ("tibia-game-COILUytN.woff2", "font/woff2"),
    "__TLG_NAME__": ("tibia-name-Df2RKQNf.woff2", "font/woff2"),
}
for key, (rel, mime) in TLG_MAP.items():
    data = base64.b64encode(open(os.path.join(TLG, rel), "rb").read()).decode()
    html = html.replace(key, f"data:{mime};base64,{data}")
import json as _json
_lists = _json.load(open(os.path.expanduser("~/workspace/your_files/tibia-ui-kit/extracted/tlg-outfit-lists.json")))
html = html.replace("__LISTS_JSON__", _json.dumps(_lists))
import base64 as _b64
_bg = _b64.b64encode(open(os.path.expanduser("~/workspace/your_files/tibia-ui-kit/recolor-assets/background-dark.95edca67.png"), "rb").read()).decode()
html = html.replace("__RECOLOUR_BG__", f"data:image/png;base64,{_bg}")
left = re.findall(r"__[A-Za-z_]+__", html)
assert not left, f"unresolved placeholders: {left}"
out = os.path.join(HERE, "mini-client-v6.html")
open(out, "w").write(html)
print(f"{out}  {len(html)} bytes")
