# Mini Client v1 — reasoning and architecture

## The choice I made, and why

Don't build one more demo page. Build the **framework layer** first, with a
mini client as its first app — because every use case Jared listed is the
same UI with different data plugged in:

- NPC editor / outfit editor / server tools → same windows, buttons,
  pickers, and chat, with an editor's data model behind them.
- Admin preview / account tools → same MiniWindows, reading a player's
  real values instead of demo values.
- Web client / browser game → same layout, plus a renderer and a
  protocol / local game loop behind the viewport.
- A Tibia CSS framework → the framework layer, published on its own,
  with no game data in it. That piece genuinely doesn't exist yet:
  OTClient's OTUI is Lua-bound, TLG/Bestiary are single apps, and
  nobody has shipped OTClient's windows/buttons/panels as plain
  HTML/CSS/JS components.

So the split is the whole design:

1. **Framework** (`mini-client-v1.html` + template/build): windows,
   side-panel buttons, Skills panel, bars, action bar, console,
   inventory slots, outfit picker, NPC chat. Tokens taken from
   OTClient's own OTUI: Verdana 11px labels, #C0C0C0 text, XP green
   #1bd625, #232323 windows, 1px black border + #555 outline,
   40×20 two-state side buttons, 9×9 skill icons, 5px progress bars.
   This is OTClient chrome, not TLG chrome (TLG uses Tibia UI font
   and tbg/window PNGs — that's why v6 looks different, and why v6
   is kept intact instead of being "fixed" into this).
2. **Game data, user-supplied, never bundled**: DAT/SPR, items.otb,
   OTBM maps, account/player data. The framework loads sprites from
   a URL today (TLG PNG URLs in v1, as a stand-in) and swaps to a
   local export tomorrow. Bundling CipSoft sprites into a public
   framework would poison it for the open-source use case; keeping
   the data seam clean is what makes it publishable.
3. **Libraries, each in its real role**:
   - `open-tibia-library` (gesior): read DAT/SPR/OTB → export
     items/outfits/creatures to PNG. This is the sprite pipeline.
   - `tibia-reader` (Sleqqus, MIT): the same DAT/SPR reading pattern
     already behind the outfit tiles.
   - `OTBM2JSON` (Inconcessus): OTBM map ↔ JSON. Not a sprite tool —
     it's the map layer: a browser map viewer / minimap renders
     tiles from item IDs in that JSON.
   - ObjectBuilder: DAT/SPR editing/export when you need to author
     new things, not just read them.

## What v1 proves, and what it doesn't

Proves: side buttons (10, real OTClient PNGs, pressed state),
Skills panel (Level/XP/HP/MP + combat rows), HP/MP bars, a movable
player in a viewport, action bar, console with `/outfit`, `/npc`,
`/heal`, outfit picker (24 tiles, click changes the player),
NPC editor + chat + Lua export. Firefox-verified: 10 buttons,
24 tiles, 12 action slots, outfit switch 128→129, walk step
208→240, NPC greeting renders.

Doesn't prove yet: a real renderer (canvas tile renderer from
DAT/SPR + OTBM JSON), a protocol client, server auth, or the full
module set (Battle, Spells, VIP, Quest Log are stubs that log).
Those are the next layers, in that order — renderer, then modules,
then network — because each one plugs into a seam v1 already has
(viewport, side buttons, console).

## What I did not touch

- `component-kit/tool2-v6-outfit-picker-grid.html` — untouched,
  48,537 bytes, same as 05:11 EDT.
- `component-kit/tool2-v6-outfit-picker-grid-self-contained.html`
  — untouched.
- `component-kit/tool2-v6-outfit-picker-grid-with-assets.zip`
  — untouched.
- Everything else under `tibia-ui-kit/` — untouched.
- New work lives only in `mini-client/`: this file, the template,
  `build.py`, and `mini-client-v1.html` (83,364 bytes, self-contained:
  all OTClient PNGs embedded as data URIs, so it renders as a
  single file in chat — the lesson from the v6 asset miss).

## v2 correction (2026-10-25 ~05:50 EDT, Jared's call)

v1 used OTClient's grey #232323 windows + Verdana. That is OTClient
chrome, not the real Tibia UI Jared meant — TLG/Bestiary use Tibia UI
font, tbg window fill, tibia-window border image (17px top), Martel
titles, and Tibia Small 8px buttons. v2 switches the whole shell to
those tokens (fonts + tbg + window PNG embedded, 510 KB
self-contained), while keeping OTClient's side buttons and Skills
icons — those two layers were never in conflict, v1 just picked the
wrong one for the shell.

v2 also fixes turning, which v1 got wrong: v1 moved the sprite but
never turned it. TLG's real model, read from tool.html: direction is
a state, default 2 (south); Rotate cycles `(direction+1)%4`; WASD
sets it directly (W=0 north, D=1 east, S=2 south, A=3 west); the PNG
URL carries it as `…:76:0:<direction>.png`, with direction 2 omitted
(the server 301s a `:0:2` URL back to the default). v2 does exactly
that: arrows/WASD turn + move, Rotate cycles, Facing indicator
shows it. Firefox-verified: West → `:0:3`, North → `:0:0`,
East → `:0:1`, South → default URL, Rotate South→West.

v1 is untouched (same file, same hash check as at build).

## v3 correction (2026-10-25 ~06:00 EDT, from Jared's crops)

Two real bugs in v2's crops, plus the v6 port:

1. **Game header clutter:** v2 put ↑ ↓ ← → Rotate *in* the window
   header, as big tibia-buttons overlapping the 17px top border.
   TLG puts Rotate/Walk *below* the preview, in preview-options.
   v3 moves all movement controls there. Game header is title only
   (0 buttons, verified).
2. **Skills values as boxes:** v2 made Level/XP editable `<input>`s,
   so the crop showed a dark box with "100" in it. Real Skills
   shows plain text values. v3 reverts to text (Level 100,
   XP 15,694,800 as spans, 0 inputs in the panel). Editing is via
   console `/level N` / `/xp N`, not via boxes in the panel.
   Skills header buttons are now plain header icons (`.mw-icon`,
   transparent, 11px), not tibia-buttons.

**v6 ported in:** full 1501 catalog (125 male + 125 female +
235 mounts, from the same `tlg-outfit-lists.json` v6 used), the
real 19×7 colour picker (color_map PNG + 12×12 border marker,
marker for head 78 verified at 27px/53px, exactly TLG's), Head/
Body/Legs/Feet parts + number inputs, sex toggle, search (hunt →
4 rows, as in v7), addons 1/2 (checkbox_check PNG), size x1/x2/x3
for the picker preview, mounts with TLG URL construction
(Hunter on War Bear → `129:78:69:58:76:0:2:0:370`), and a Direct
URL output. Turning still works with colours + mounts
(West + mount → `…:0:3:0:370`).

v1 and v2 are untouched. v3 is `mini-client-v3.html` (545 KB,
self-contained).

## v4 — working window buttons (2026-10-25 ~06:05 EDT)

Jared's crop showed the Skills header's ≡ – ×, which in v3 were
dead glyphs. v4 wires the whole MiniWindow system:

- **× closes** any window (Game, Skills, Outfit, NPC, etc.).
  A **Panels bar** at the top lists all 8 windows as toggles, so
  anything closed can be reopened from there. The Skills side-panel
  button also toggles the Skills panel now, instead of logging a stub.
- **– minimises**: header stays, body hides (`.minimised` class).
- **≡ opens the Skills menu**, taken from `skills.otui`:
  Reset Experience Counter, and show/hide toggles for Level,
  Stamina, Offline Training, Magic, Fist, Club, Sword, Axe,
  Distance, Shielding, Fishing. The panel was expanded to match:
  Stamina (42:00) and Offline Training rows added, combat rows
  expanded from 4 to the full 8, each in its own toggleable group.
- Header buttons for non-Skills windows are added by JS
  (minimise + close, `.mw-icon`, transparent 11px — not
  tibia-buttons, so they read as header icons, not content buttons).

Verified: 8 panel toggles, Game header 2 buttons, Skills header
3 buttons, 8 combat groups, close → `display:none`, reopen →
visible, minimise → class applied, menu toggle hides Stamina,
and v3 still holds (125 outfits, 235 mounts). v1–v3 untouched;
v4 is `mini-client-v4.html` (560 KB, self-contained).

On Claude Code: this one I did directly — a window system in a
single file is faster to do than to hand off and merge back.
The place a separate worker *would* help is the next batch:
Battle, Spell List, VIP, and Quest Log as independent panels,
each from its own OTUI module, in parallel.

## v5 — centre + spacing, not a rebuild (2026-10-25 ~06:10 EDT,
Jared's correction to the v4 picker)

Jared's second crop (mini-client picker) vs the first (tool2 v6)
looked weird mainly for centring/spacing, not missing controls —
so v5 does not re-port v6's pills/NPC fields. It fixes:

- Preview default 128px → 256px (v6's x2; my x1/x2/x3 were
  64/128/192, half TLG's 128/256/384), centred in the panel
  (verified: centre offset 0px, 256×256).
- Colour inputs: TLG's input rule gave them `width:100%`, so
  Head/Body/Legs/Feet wrapped to two rows in v4. v5 pins them
  to 48px, one row, evenly spaced (verified: all 48px, same top).
- Picker restructured: centred preview + controls on top
  (size, parts, colours, colour map, addons, Direct), then
  search/sex, then centred tile grids below — instead of a
  cramped 260px right column squeezing the preview.

v1–v4 untouched; v5 is `mini-client-v5.html` (560 KB,
self-contained). All v4 behaviour preserved (8 panel toggles,
125 outfits, 235 mounts).

## Next steps, in order

1. DAT/SPR → PNG exporter (open-tibia-library pattern) + swap the
   outfit/player URLs to local exports; same for items in inventory.
2. Canvas tile renderer: OTBM JSON (OTBM2JSON) + DAT/SPR tiles,
   walk/animation frames, creature layering.
3. Fill in Battle / Spell List / VIP / Quest Log as real panels
   from OTClient's OTUI + Lua behaviour, not new designs.
4. Then, only then: network (a real web client) or a local
   client-side game loop (a Bestiary-Arena-style game) — both are
   the same viewport + framework, different back ends.

## v6 — Recolor page background (2026-10-25 ~06:22 EDT)

Page background = v7-recolor's background: #191919 + background-dark
PNG (96x96) tiled, embedded as a data URI. Panels unchanged (TLG tbg).
This is the background rule from the component catalogue: background-dark
is for the page, not for panels. v1–v5 untouched; v6 is
`mini-client-v6.html` (567 KB, self-contained).
