# Extraction notes — analysis only (2026-10-25)

Dev-tools extraction via agent-browser (`ab`, ref snapshots + JS eval).
No verbatim JS/CSS copied into the kit. Structure, class names, asset URLs
and API patterns below are facts observed in the live pages, for rebuild.

## sleqqus.com/tlg — Tibia LookType Generator v4.1
- Single-page app. Bundle: `build/assets/main-xafa2ptE.js`
  (40,816-byte CSS: `build/assets/main-2QU9nFN2.css`)
- Fonts preloaded: `tibia-game-*.woff2`, `tibia-name-*.woff2`,
  `martel-*.ttf`, plus `tibia-small-*.woff2`, `tibia-icons-*.woff2`
- Chrome: `body.tibia-bg.tibia-font-ui`, background `tbg-*.png`,
  window frame `tibia-window-*.png` as border-image (17 4 4)
- DOM skeleton:
  `#stander > #title, #popup.tibia-window, #workspace, #owns.tibia-window, #footer.tibia-window`
  `#workspace > #outfitWindow.tibia-window.tile-window, #mainWindow.tibia-window, #mountWindow.tibia-window.tile-window`
- Classes: `tibia-window`, `tibia-window__header` (absolute, top:-12px,
  centered, #8f8f8f), `tibia-window__content` (padding 10px),
  `tibia-window__footer` (separator line via :before),
  `tibia-button` (height 20px, font 8px/16px Tibia Small, border
  light-top-left / dark-bottom-right, pressed = inverted + 1px shift),
  `tibia-select`, `tibia-input` (#363636 bg, #747474 border),
  `tibia-checkbox` (12px box, check image when checked),
  `tibia-inset`, `tibia-separator`, `tibia-dropdown`
- Button widths: micro 38, small 43, medium 54, default 58, big 64, huge 72
- Tile windows: 240px wide, 600px tall, `.tile-list` thin scrollbar
  (#5a5a5a on #2b2b2b), tile grid 64px + 1fr, checked tile = pressed padding
- Main window internals (observed, in order): `#preview.tibia-inset`
  (tooltip: Zoom [wheel] / Rotate [WASD] / Walk [Space], img 128x128),
  `#sizeSelect` (x2), `#bgSelect` (Transp.), `#outfitName.tibia-inset`,
  `#mountName`, `.body-parts` (Head / Primary / Secondary / Detail radio
  buttons), `.colormap` (+ `.colormap_border` marker), `.preview-options`
  (Rotate, Walk), `.addon-options` (Addon 1/2 checkboxes), `.sex-options`
  (Male/Female icon buttons), `#mainSeparator`, `.output-section`
  (copy button + format dropdown + readonly `.output-code` input),
  `.file-actions` (Share / Save / Load + client-version dropdown, 15.01)
- Outfit image API (the useful pattern, not CipSoft art):
  `https://sleqqus.com/tlg/outfit/v1/<version>/<looktype>:<head>:<body>:<legs>:<feet>[:<addons>][:<mount>].png`
  e.g. default load: `1501/128:78:69:58:76` = Citizen, and gallery URLs
  like `1501/128:114:127:114:0`. Colour data: `build/assets/color_map-*.png`
- Outfit list observed (first page): Citizen 128, Hunter 129, Mage 130,
  Knight 131, Nobleman 132, Summoner 133, Warrior 134, Barbarian 143,
  Druid 144, Wizard 145, Oriental 146, Pirate 151, Assassin 152,
  Beggar 153, Shaman 154, Norseman 251, Nightmare 268, Jester 273,
  Brotherhood 278, Demon Hunter 289, Yalaharian 325, Newly Wed 328,
  Warmaster 335, Wayfarer 367, Afflicted 430, Elementalist 432,
  Deepling 463, Insectoid 465 … (full list in the live app, paged by search)

## bestiaryarena.com/recolor — Bestiary Arena Recolor Tool
- Next.js app. Page chunk: `_next/static/chunks/pages/recolor-*.js`,
  CSS `602a6ec33d7c4cfe.css`, fonts `tibia-outlined.ttf`,
  `tibia-outlined-fill.ttf` at site root.
- Frame assets (9-slice style): `background-dark`, `background-regular`,
  `background-darker`, `4-frame`, `4-frame-top`, `1-frame`,
  `1-frame-pressed`, `context-menu-separator` (all under
  `_next/static/media/`).
- Layout: banner (Bestiary Arena Home link) + main:
  Image preview section (New / Save buttons, canvas 128x32 default,
  clickable), then Color palette editor.
- Recolor controls (exact labels): Group selection (Control) checkbox
  (disabled until an image is loaded), Original image (Shift) checkbox,
  Export, Import (file), Lock checkbox, Ignore neutral (checked),
  Color group count (number, default 3, observed 5 after interaction),
  Filter color (text), Ignored colors (button, disabled until load),
  then per-group blocks: `Group N` button + `Target color:` picker +
  one swatch button per source colour in that group.
- Mechanism (from DOM/behaviour, not copied code): canvas pixel data,
  source colours clustered into N groups (neutral/black/white ignored
  when the box is ticked), each group remapped to a target colour;
  Ctrl-click = select whole group, Shift = preview original.

## OTClient (your own repo, monorepo/client) — ground truth for the kit
- `data/styles/10-buttons.otui`: Button 43x20, text #dfdfdf, pressed clip
  shift 1,1; QtButton 106x23; TabButton 22x23.
- `10-windows.otui`: Window font verdana-11px-antialised, #dfdfdf,
  border 6 / top 27, padding 36/16; NewWindow Verdana Bold-11px #909090,
  border 4 / top 17.
- `10-labels/textedits/scrollbars`: Label #dfdfdf; TextEdit Verdana
  Bold-11px #c0c0c0, selection #808080; TextQtEdit bg #363636.
- Login (client_entergame): Enter Game 280x286, Acc Name / Password,
  Remember password, Forgot password (only when Services.websites set).
- Current client state (2026-10-25, from MEMORY): Manage Account button
  REMOVED from topmenu (it only duplicated Create Account); player-count
  and boosted panels now stay visible in game (previously hidden on
  entry). The kit's game mock reflects that: top bar shows players
  online + boosted, no Manage Account button.

## Browser-task cross-check (2026-10-25, read-only)
- Recolor layout is roughly 80/20, not 50/50: large preview window left,
  narrow palette editor right. No close/minimise buttons on those windows.
- Default palette editor shows 5 groups (not 3): groups 1-4 in a 2-column
  grid, group 5 full-width below, then an Ignored-colors strip.
  Group count control defaults to 5 in the observed state.
- Group colour families observed: blues, greens, yellow-greens/olives,
  a small tan/red/brown set, and teals. Group 1 target in the observed
  state was a blue (#0C6AD6). Ignored colours are grayscale only.
- Modifier checkboxes (Group selection / Original image) start disabled
  until an image is loaded; they describe keyboard modes, not toggles.
- Target-colour picker is a popover with a 2D saturation/value field,
  Color/Hue/Alpha sliders, and an 8-digit hex field. Group cards and
  swatches are draggable between groups. Save = preview image,
  Export = palette; there is no separate Download button.
- Kit gap to close if you want full fidelity: expand the kit recolor
  section from 3 groups / 50-50 to 5 groups / 80-20, add an ignored-
  colors strip and a target picker popover. The kit's current 3-group
  version is a simplified working model, not the full 5-group layout.

## TLG browser-task cross-check (2026-10-25, read-only)
- That browser window could not run JS evaluation, so it asked for a
  user takeover — NOT needed: the local dev-tools extraction above
  already supplied the bundle/CSS URLs, class names, and computed
  styles, so no takeover was done and nothing was changed on TLG
  (Direct / 15.01 left as found, Citizen 128).
- Counts/structure it confirmed: 125 player outfits (Citizen 128 to
  Martial Artist 1837, incl. Retro 962-974) + a Monsters sub-section
  in the same left list (14 entries); 235 mounts (Widow Queen 368 to
  Pearl Locust 1835). Centre column is Select Outfit, then Gallery
  (horizontally scrollable shared outfits), then Footer — the kit
  currently omits Gallery, add it for full fidelity.
- Code-format selector (one control, not separate buttons): Image,
  Direct, Tibia, XML, SQL, Lua, Script. Version selector: 15.01,
  10.98, 9.80, 8.60, 7.60, 7.40, 7.10. Chrome is dark charcoal/gray
  stone, not gold/brown; scrollbars are native, not custom.
- Sprites are server-composited PNGs from the outfit endpoint, not a
  client canvas/spritesheet — Rotate/Walk request different server
  frames. Kit gap: Gallery panel + full format/version lists.
- Eighth Dawn caveat (from your own 8.6 work, not TLG): TLG's 125
  outfits / 235 mounts do NOT map to your live server — 8.6 was
  trimmed to 48 real outfits, and mounts are an 8.7+ feature with no
  8.6 sprites. Treat TLG's full catalog as UI reference only.

## Bestiary browser-task cross-check — takeover also NOT needed
- That browser window also cannot run JS evaluation, so it asked for
  a user takeover. Not needed: local dev-tools extraction already
  gave the real bundle list (Next.js `_next/static/chunks/pages/
  recolor-*.js`, CSS `602a6ec33d7c4cfe.css`), fonts, frame PNGs,
  and a canvas element (128x32). Its accessibility view hides canvas
  internals, which is why it reported no canvas — that is a view
  limit, not proof of no canvas. Its guess that the app is not
  Next.js is contradicted by the local resource list.
- One new verified token from that window: manifest background and
  theme colour are both #191919. No other new data; layout, groups,
  and palette findings stand as in the earlier cross-check.

## Pydoll headed-under-Xvfb cross-check (2026-10-25, independent browser)
- Closed the two stuck platform-browser windows first; this run used
  pydoll headed under Xvfb with fingerprint injection, proxy env
  scrubbed, `--proxy-server=127.0.0.1:18080` (first try failed with
  tunnel error until the proxy env was scrubbed — recorded gotcha).
- TLG confirms ab exactly: same bundle/CSS, body #c0c0c0 / Tibia UI
  16px, button Tibia Small 8px, zero canvases, outfit PNGs from the
  same endpoint, DOM `#stander > #workspace (#outfitWindow,
  #mainWindow, #mountWindow) + #owns + #footer`.
- Recolor confirms ab, plus new structure: body `checkered`,
  header `pixel-font-16`, main grid `1fr 300px` on desktop
  (right palette panel is 300px, not a % split), two 128x32 canvases.
  Script list is the same Next.js set, CSS same file.
- Kit corrections applied from this + MEMORY: recolor grid changed
  to 1fr/300px; game mock no longer shows boosted in game (bottom
  menu / boosted is login-screen only — player count alone stays
  in game, per the 2026-10-25 01:35 correction).

## Selenium proof (2026-10-25 02:25 EDT, portable Firefox 156 + geckodriver 0.36, relay 127.0.0.1:18080, headed under Xvfb, page_load_strategy=none)
- Script: extracted/selenium_recolor.py ; output: extracted/selenium-recolor.json
- https://bestiaryarena.com/recolor loads in 15.4 s, title "Bestiary Arena Recolor Tool", 2 canvases 128x32, 37 Next.js resources, page chunk recolor-9efcf8f01d3edee6.js, CSS 602a6ec33d7c4cfe.css (same hashes as pydoll/ab).
- Live UI text, verbatim from the loaded page: Home / Image preview / New / Save / Group selection (Control) / Original image (Shift) / Color palette editor / Export / Import / Lock / Ignore neutral / Color group count / Group 1-5 each with Target color / Ignored colors.
- This CONFIRMS v3's Recolor model (5 groups + ignored strip) matches the live app. It does NOT add a new code dump: the chunk URLs are in selenium-recolor.json; chunk bodies are Bestiary's code and are not pasted into the kit.

## Network/DevTools findings 2026-10-25 02:36 (behaviour outputs, not code)
- TLG format dropdown is a custom button.tibia-select, options are
  button.tibia-dropdown__option: Image, Direct, Tibia, XML, SQL,
  Lua, Script. Default output (Direct) =
  https://sleqqus.com/tlg/outfit/v1/1501/128:78:69:58:76.png
  (no :0:0 suffix when addons/mount are 0). Image = same PNG URL.
  Tibia = base64 blob decoding to a protobuf-like structure
  (mount/color/detail/head/legs/torso/id/name/outfit fields).
- Bestiary Export (Selenium, clicked Export): downloads
  export-2026-10-25T06_39_49.814Z.json with top keys
  colorGroups + ignoredColors; 4 groups (69/46/20/7 colours),
  each {centroid, target, diff:{h,s,l,a}, colors:[8-digit hex]};
  centroids #0C6AD6FF, #019403FF, #3A9F00FF, #955032FF;
  ignoredColors 26 entries. Target is centroid + HSLA diff,
  which is why shading survives remapping.
