#!/usr/bin/env python3
"""Embed assets/fonts into kit.template.html -> kit.html (self-contained).
Run after gen_kit.py. kit.html is the file to view/share; kit.template.html is the add-to source.
"""
import base64, os, re
BASE = os.path.dirname(os.path.abspath(__file__))
KIT = os.path.join(os.path.dirname(BASE), "")  # tibia-ui-kit/
def uri(path, mime="image/png"):
    return f"data:{mime};base64," + base64.b64encode(open(path, "rb").read()).decode()
def font(path, family, fmt):
    ext = "font/woff2" if fmt == "woff2" else "font/ttf"
    return f"@font-face{{font-family:'{family}';src:url(data:{ext};base64,{base64.b64encode(open(path,'rb').read()).decode()}) format('{fmt}');}}"
tlg = os.path.join(KIT, "tlg-assets")
rec = os.path.join(KIT, "recolor-assets")
opt = "/home/hatch/workspace/projects/tibia-server/monorepo/client/data/images"
h = open(os.path.join(BASE, "kit.template.html")).read()
# Tibia UI font-face from tool.html
tool = open("/home/hatch/workspace/projects/tibia-server/tool-local/tool.html", errors="ignore").read()
m = re.search(r"@font-face\{[^}]*font-family:Tibia UI[^}]*\}", tool)
h = h.replace("__FONT_TIBIA_UI__", m.group(0) if m else "")
h = h.replace("__FONT_MARTEL__", font(os.path.join(tlg, "martel-CxvX9NYS.ttf"), "Martel", "truetype"))
h = h.replace("__FONT_SMALL__", font(os.path.join(tlg, "tibia-small-C2SyAoQ4.woff2"), "Tibia Small", "woff2"))
h = h.replace("__FONT_ICONS__", font(os.path.join(tlg, "tibia-icons-CT-78acl.woff2"), "Tibia Icons", "woff2"))
h = h.replace("__FONT_GAME__", font(os.path.join(tlg, "tibia-game-COILUytN.woff2"), "Tibia Game", "woff2"))
h = h.replace("__FONT_NAME__", font(os.path.join(tlg, "tibia-name-Df2RKQNf.woff2"), "Tibia Name", "woff2"))
h = h.replace("__BGDARK__", uri(os.path.join(rec, "background-dark.95edca67.png")))
# Replace the CSS asset references (they were ../tlg-assets/<file> -> __TLG__/<file> in template)
for f in os.listdir(tlg):
    h = h.replace(f"__TLG__/{f}", uri(os.path.join(tlg, f)))
for f in os.listdir(rec):
    h = h.replace(f"__REC__/{f}", uri(os.path.join(rec, f)))
# Any remaining __TLG__/ / __REC__/ are only in a CSS comment — make them readable, not placeholders.
h = h.replace("__TLG__/", "tlg-assets/").replace("__REC__/", "recolor-assets/")
# colormap border data URI: extract from tool2 v6 (its .colormap_border rule)
v6 = open(os.path.join(BASE, "tool2-v6-outfit-picker-grid-self-contained.html"), errors="ignore").read()
mb = re.search(r"\.colormap_border\{[^}]*background-image:url\((data:[^)]+)\)", v6)
h = h.replace("__COLORMAP_BORDER__", mb.group(1) if mb else "")
h = h.replace("__BTN_SKILLS__", uri(os.path.join(opt, "options/button_skills.png")))
h = h.replace("__BTN_SPELLS__", uri(os.path.join(opt, "options/button_spells.png")))
h = h.replace("__BTN_OPTIONS__", uri(os.path.join(opt, "options/button_options.png")))
h = h.replace("__BTN_LOGOUT__", uri(os.path.join(opt, "options/button_logout.png")))
h = h.replace("__SLOT__", uri(os.path.join(opt, "ui/containerslot.png")))
left = re.findall(r"__[A-Za-z_]+__", h)
print("placeholders left:", left)
open(os.path.join(BASE, "kit.html"), "w").write(h)
print("kit.html", len(h))
