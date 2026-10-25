#!/usr/bin/env python3
"""Build mini-client-v1.html: template + OTClient PNGs embedded as data URIs.
Re-run after editing the template. Never writes outside mini-client/.
OTClient images come from the user's local OTClient tree (monorepo/client/data/images/).
Game sprites (outfits) are NOT bundled: they load from the live TLG PNG URLs
in the template, and a real build swaps those for a user-supplied DAT/SPR export.
"""
import base64, os, re
BASE = os.path.expanduser("~/workspace/projects/tibia-server/monorepo/client/data/images/")
HERE = os.path.dirname(os.path.abspath(__file__))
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
    "ui_containerslot": "ui/containerslot.png",
    "topbuttons_skills": "topbuttons/skills.png",
}
html = open(os.path.join(HERE, "mini-client-v1.template.html")).read()
for key, rel in MAP.items():
    data = base64.b64encode(open(os.path.join(BASE, rel), "rb").read()).decode()
    html = html.replace(f"__IMG_{key}__", f"data:image/png;base64,{data}")
left = re.findall(r"__IMG_[A-Za-z_]+__", html)
assert not left, f"unresolved placeholders: {left}"
out = os.path.join(HERE, "mini-client-v1.html")
open(out, "w").write(html)
print(f"{out}  {len(html)} bytes")
