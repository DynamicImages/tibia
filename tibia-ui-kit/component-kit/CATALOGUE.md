# Component System — Design System for Everything in This Chat

**Purpose:** every component built in this chat, catalogued in one place,
so you can grab what you want for the next tool without re-deriving it.
Not just the mini-client — tool2, v1–v8, TLG, Recolor, OTClient, all of it.

**How to grab:** copy the snippet from `components/` (it links
`tibia-components.css`, which holds the shared tokens), or copy the
section from the source file listed. Snippets assume the kit folder
layout: `../tlg-assets/` and `../recolor-assets/` next to `component-kit/`.
Fonts: Tibia UI is a data-URI in tool.html / mini-client templates —
copy that `@font-face` block if you need it outside the kit.

**Lanes — do not mix them up:**
- **TRUE-TIBIA** — TLG / tool.html / OTClient chrome. Use for new tools.
- **OTCLIENT** — OTClient's own modules (Lua/OTUI behaviour + PNGs).
- **KIT** — earlier kit rebuilds (v1–v6, v7-tlg). Useful down the road,
  but *not* true Tibia feel (grey #232323 windows, Verdana buttons,
  Bestiary gradient buttons). Kept on purpose, labelled as such.

## Background rule (Jared, 2026-10-25)

- **Page BACKGROUND = v7-recolor:** `#191919` + `recolor-assets/background-dark.95edca67.png`
  (96×96) tiled. Class: `.bg-recolor-page` in `tibia-components.css`.
- **Panels do NOT use that.** Panels use TLG tbg + tibia-window border
  (TRUE-TIBIA), or `#232323` + `background-regular.b0337118.png` tiled
  (Recolor panels only, class `.panel-recolor`).
- Mini-client v6 applies this: page = background-dark texture,
  panels unchanged (tbg).

## Catalogue

### Windows, dialogs, panels
| Component | Lane | Source | Assets / tokens | Snippet |
|---|---|---|---|---|
| Tibia window (TLG) | TRUE-TIBIA | tool.html style, v8-tlg, tool2 v3 | tbg PNG, tibia-window PNG 17 4 4, header absolute top -12px, 16px/10px Tibia UI, word-spacing -2px, silver | `tibia-components.css` `.tibia-window` |
| Popup / modal dialog | TRUE-TIBIA | tool.html `#popup` (popupHeader/popupMessage/popupOk) | tibia-window | in tool2.html |
| MiniWindow (OTClient) + header icons | OTCLIENT | `modules/game_skills/skills.otui`, mini-client v4 | 12×12 topbuttons icons, header icons transparent 11px (`.mw-icon`) | mini-client v4/v5 |
| Panels bar (close/minimise/reopen) | TRUE-TIBIA | mini-client v4 | × closes, – minimises (hide non-header), Panels toggles reopen | `components/panels-bar.html` |
| NPC dialog editor + chat preview | TRUE-TIBIA | tool2 v1–v6, mini-client v3–v5 | NPC name/outfit, greeting, topics (topic\|reply), chat, Export Lua/JSON | `components/dialog-npc.html` |
| Footer / CipSoft notice | TRUE-TIBIA | tool.html `#footer` | kept as reference, not a component to ship blindly | tool2.html |
| Owns / Saved NPCs gallery | TRUE-TIBIA | tool2 v2 (`#owns`, owns-gallery/loader/time) | gallery tiles 64×64 | tool2.html |
| Kit window (grey) | KIT | v1–v6, v7-tlg `.win` | #232323, 1px #000, outline #555, 27px header gradient | `tibia-components.css` `.kit-window` |

### Buttons, inputs, selectors
| Component | Lane | Source | Assets / tokens |
|---|---|---|---|
| Tibia button (TLG) | TRUE-TIBIA | tool.html, tool2 v3/v4 | tbg, 20px high, 8px/16px Tibia Small, widths micro 38 / small 43 / medium 54 / default 58 / big 64 / huge 72, pressed = border swap + padding shift |
| Gender buttons (Male/Female) | TRUE-TIBIA | tool2, TLG sex selector | tibia-button + Tibia Icons ti-male U+E0FE / ti-female U+E0FF, pressed = is-selected | `components/gender-buttons.html` |
| OTClient button (43×20) | OTCLIENT | `data/styles/10-buttons.otui` | 43×20, #dfdfdf | in OTClient tree |
| Kit button (gradient) | KIT | v7-recolor `.btn`, v7-tlg `.btn` | linear-gradient #4a4a4a→#262626, 1px #000, outline #5a5a5a, hover brightness 1.25 | `.kit-btn` |
| 9-grid / UI buttons | OTCLIENT | `data/images/ui/button-9grid-*.png`, `buttons*.png` | 9-grid idle/pressed | OTClient tree |
| Tibia input | TRUE-TIBIA | tool.html | #363636, border #2b2b2b #747474 #747474 #2b2b2b, 20px, 16px/10px Tibia UI |
| Pill select (Size / Background / Version) | TRUE-TIBIA | tool2 v2/v6 (`#sizeSelect`, `#bgSelect`, version) | Size x1/x2/x3, Background Transp./Dark/Light, Version 15.01–7.10, Darkness checkbox |
| Tibia checkbox | TRUE-TIBIA | tool2 v4 | 12×12, #363636, border #262626/#737373, checked = checkbox_check PNG (10×10) |
| Kit input | KIT | v7 `.inp` | #363636, 1px #000, outline #3a3a3a, 11px Verdana | `.kit-inp` |
| Scrollbar (thin) | TRUE-TIBIA | TLG tile-list | thumb #5a5a5a on #2b2b2b, 10px |

### Pickers
| Component | Lane | Source | Notes | Snippet |
|---|---|---|---|---|
| Outfit picker — grid | TRUE-TIBIA | tool2 v6 (saved, liked), mini-client v3–v5 | 64×64 tiles, click select, full catalog 125/125 | `components/outfit-picker-grid.html` |
| Outfit picker — list | TRUE-TIBIA | tool.html, tool2 v7 | 64×64 left, name, ID below, search by name/ID | `components/outfit-picker-list.html` |
| Mount picker | TRUE-TIBIA | tool2 v2, mini-client v3+ | 235 mounts at 15.01, 0 at 8.60 and earlier, click to mount/unmount | mini-client v3+ |
| Colour picker (real) | TRUE-TIBIA | tool2 v4, mini-client v3+ | color_map PNG 248×92, 19×7 = 133 colours, marker left=col*13+1 top=row*13+1, part tabs Head/Primary/Secondary/Detail, arrow keys ±1/±19 | `components/colour-picker.html` |
| Colour swatches (kit, guessed) | KIT | v7-tlg `renderSw()` | 60 HSL swatches, NOT the real TLG picker — do not use for true-Tibia builds | v7-tlg.html |
| Recolor palette editor | TRUE-TIBIA* | v7-recolor | *Behaviour rebuilt in original code, chrome PNGs real. Groups, target colour, ignored colours, Export JSON shape {colorGroups, ignoredColors} | `components/recolor-palette.html` |
| Recolor clustering | KIT | v6, v7-recolor | Greedy cluster, HSL-diff remap, neutral ignore — rebuild, not Bestiary's exact algorithm | v7-recolor.html |

### Game / player UI
| Component | Lane | Source | Notes |
|---|---|---|---|
| Skills panel | OTCLIENT | `modules/game_skills/skills.otui`, mini-client v1–v5 | Level, XP (green #1bd625), HP, Mana, Soul, Capacity, Speed, Stamina, Offline Training, combat rows with 9×9 icons + 5px bars, menu toggles |
| Side-panel buttons | OTCLIENT | `data/images/options/button_*.png`, `modules/game_mainpanel/mainpanel.lua` | 40×20 file, 20×20 clip, pressed = right half, `button_empty` is the box, not the icon |
| Health / mana bars | OTCLIENT | `data/images/healthmana/`, `data/images/bars/` | hitpoints/mana filled PNGs 94×11, border, large/small health/mana/manashield, experience/skill tiny, markers |
| Action bar | OTCLIENT | `data/images/game/actionbar/`, `ui/actionbar_locked/unlocked` | 12 slots, containerslot PNG 32×33, F-key labels |
| Inventory slots | OTCLIENT | `data/images/ui/containerslot.png`, `data/images/inventory/` | 32×33 slot |
| Game viewport + turning | TRUE-TIBIA | mini-client v2–v5, tool.html direction model | Direction state default 2 (south), Rotate (dir+1)%4, WASD W=0 N / D=1 E / S=2 S / A=3 W, PNG URL `…:76:0:<dir>.png` (dir 2 omitted), mount URL `…:0:<dir>:0:<mount>.png` |
| Console | OTCLIENT | `modules/game_console/`, mini-client | Log + input, commands /outfit /mount /level /xp /npc /heal |
| Battle / Spell List / VIP / Quest Log | OTCLIENT | `modules/game_battle/`, `game_spelllist/`, `game_viplist/`, `game_questlog/` | Panels exist in OTClient, stubs in mini-client v4 (side buttons log) — next batch to fill |
| Preview inset | TRUE-TIBIA | tool2 v2/v6 | x1/x2/x3 (TLG sizes 128/256/384), bg Transp./Dark/Light, Darkness, Zoom/Rotate/Walk tip, Rotate/Walk buttons below preview |

### Rows, counts, outputs
| Component | Lane | Source | Notes | Snippet |
|---|---|---|---|---|
| Value / count on the right | TRUE-TIBIA + OTCLIENT | Skills rows, Recolor group counts, Owns | Label left, value/count right, XP green | `components/value-right-row.html` |
| Output formats | TRUE-TIBIA | tool2 v2, v3/v6 | Direct / Image / Tibia / XML / SQL / Lua / Script, code box, Copy, Share/Save/Load. Direct = PNG URL, Tibia = base64 blob (default Citizen only, measured) | tool2.html, v3.html |
| Gallery strip | TRUE-TIBIA | tool.html `#gallery`, tool2 v2 | Example NPCs (Billy/Hunter/Mage/Citizen F) | tool2.html |
| Tooltip | TRUE-TIBIA | tool.html `tibia-tooltip` | e.g. preview tip, button tooltips | tool.html |

## Files in this chat, by role

- **Kit versions (do not overwrite):** `v1.html`–`v8-tlg.html`, `index.html` (=v2), `tool2.html`, `VERSIONS.md`
- **Saved component:** `component-kit/tool2-v6-outfit-picker-grid.html` + `.zip` + self-contained version
- **Mini-client (framework apps):** `mini-client/mini-client-v1.html` … `v6.html` (new), each with `.template.html` + `build*.py`, `ARCHITECTURE.md`
- **Shared assets:** `tlg-assets/` (13 TLG files), `recolor-assets/` (8 Bestiary chrome PNGs), `pngs/` (421 TLG outfit PNGs), `extracted/tlg-outfit-lists.json` (full catalog)
- **This catalogue:** `component-kit/CATALOGUE.md` + `component-kit/components/`

## Git history / rollback

This folder is a local git repo (no remote, nothing pushed):
- Commit 1: all kit work as it stood before this catalogue.
- Commit 2: this catalogue + mini-client v6 (background fix).

Rollback a file: `git log --oneline` → `git checkout <commit> -- <path>`
Rollback everything: `git checkout <commit>`
See what changed: `git show <commit> --stat`

Do not push this repo to GitHub without Jared's explicit go-ahead —
the history here is a safety net, not a publication.

## Superseded by kit.html (2026-10-25 06:30 — do not delete, do not add to)
- `components/*.html` snippets (gender-buttons, outfit-picker-grid, etc.) are
  superseded by `kit.html`. They were not truly copy-pasteable on their own:
  they needed ../tlg-assets/ + a shared CSS, so they did not render in chat.
  Kept for reference, not for new work.
- **Current, single source of truth: `kit.html`** (self-contained, 587 KB,
  21 components, live previews + code + Copy buttons, search).
  Add to it via `gen_kit.py` + `build_kit.py` (see kit.html header).
  No new loose versions — git history holds the old ones.
