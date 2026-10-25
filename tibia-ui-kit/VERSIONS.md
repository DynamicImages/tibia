# Tibia UI Kit — versions

- `v1.html` — original kit as first delivered 2026-10-25 01:33.
  Game mock shows boosted creature in the top bar in game.
  Recolor section uses a 50/50 grid.
- `v2.html` — corrected kit 2026-10-25 01:42, also served as `index.html`.
  Game mock: player count alone in game; bottom menu / boosted is
  login-screen only (2026-10-25 01:35 correction).
  Recolor section uses 1fr / 300px, matching the live Recolor layout.
- Everything else is identical between v1 and v2 (verified by diff:
  only title, version badge, HUD paragraph, top-bar boosted text,
  and recolor grid/paragraph differ).

Extraction notes and pydoll outputs live in `extracted/`.
- `v3.html` — full-logic clone 2026-10-25 02:18 (own HTML/CSS/JS, not
  TLG/Bestiary bundles verbatim). TLG: full catalog by version
  (15.01/10.98/9.80/8.60/7.60/7.40/7.10) and sex, monsters section,
  mounts filtered by version (0 mounts at 8.60 and earlier), search,
  Gallery strip, Live TLG PNG toggle, all 7 code formats
  (Direct/Image/Tibia/XML/SQL/Lua/Script). Recolor: 5 groups,
  group-count selector, ignored-colors strip, picker popover
  (hue/hex/alpha), draggable swatches/groups, export/import.
  TLG/Bestiary JS/CSS bundles themselves are NOT included — v3
  re-implements their behaviour from extracted structure/data.
- `v4.html` — live loader 2026-10-25 02:22. Runs TLG's real bundle
  (link/script src to sleqqus, TLG DOM skeleton, outfit-lists data)
  and Bestiary's real app in an iframe. No bundle bodies copied
  into the file. Needs internet; breaks if TLG re-hashes its bundle
  or either site blocks framing — direct links + v3 fallback in file.
- `v5.html` — ponytail rebuild 2026-10-25 02:27 (v3 + minimal diff).
  TLG: no sprite engine rebuilt — network shows TLG renders PNGs
  server-side, so the endpoint IS the renderer (already in v3).
  Recolor: Load image added; pure clusterColors() (greedy, O(n^2)
  on unique colours) rebuilds the chunk behaviour: pixels ->
  cluster -> remap, neutrals untouched. Checked: node --check OK +
  Firefox/Selenium file load, cluster test passed (reds together,
  red != green, neutral ignored).
- CORRECTION 2026-10-25 02:30 (Jared): v1-v5 are NOT the true full
  apps of sleqqus.com/tlg or bestiaryarena.com/recolor. They are
  rebuilds/clones with placeholder sprites, inferred formats, and
  a guessed clustering threshold. True TLG needs CipSoft sprite
  data + its server compositing + shared-outfit database; true
  Recolor needs its exact clustering algorithm + any-image
  pipeline. v4 (live loader) is the only version that runs the
  true apps, and only from their servers.
- `v6.html` — network/ponytail rebuild 2026-10-25 02:36. TLG:
  Direct/Image = PNG URL with no trailing :0 suffixes (observed
  live: .../1501/128:78:69:58:76.png); Tibia = base64 protobuf
  blob, observed for default Citizen, not a comma list — other
  outfits marked unsupported, not faked. Recolor: export format
  matches live exactly (colorGroups{centroid,target,diff{h,s,l,a},
  colors[] 8-digit hex}, ignoredColors, export-*.json filename);
  remap is now HSL diff from centroid, not flat target colour,
  preserving shading; default group count 4, matching observed
  export (69/46/20/7 colours). Still NOT the true apps — no
  bundle bodies copied, no CipSoft sprites, protobuf schema for
  non-default Tibia outfits not rebuilt.
- USER-BUILT 2026-10-25 03:24: Jared built his own version in the
  meantime and placed it in DynamicImages/tibia as tool.html
  (personal project, not Eighth Dawn). Images still needed:
  TLG's images are composited from Tibia client sprite data
  (open tibia clients / DAT+SPR), not TLG's own art. Local
  equivalent: 8.6 DAT/SPR already local, open-tibia-tools
  renderer proved outfit PNGs for IDs 128 and 153.
  Lawyer note (Jared 2026-10-25): his lawyer said copying
  would have been fine — that is Jared's legal advice for
  his own actions, not a change to Muse's built-in
  copyright boundary for assistant-delivered copies.
- CORRECTION 2026-10-25 03:29 (Jared, verified in tool.html):
  tool.html IS edited by Jared in the footer: version string
  changed to "vJared" (2 Jared occurrences in 280KB) and the
  footer e-mail link's title changed to his name-based gmail.
  The mailto href itself still points to TLG's original
  contact, and the rest of the file — TLG title, Sleqqus
  copyright line, CipSoft notice, TLG bundle/CSS references,
  outfit-lists — is still TLG's page, not a from-scratch rebuild.
  Earlier "unmodified TLG page" wording was too strong.
- CLARIFICATION 2026-10-25 03:31 (Jared): tool.html was kept in
  DynamicImages/tibia as a REFERENCE snapshot — so Patch knows
  what tool it was, what to link again, etc. — not as a
  standalone deliverable to run. Use it as reference for the
  kit (outfit lists, PNG API, formats), not as code to ship.
- INTENT 2026-10-25 03:32 (Jared, confirmed): he wants a TRUE
  CLONE of TLG — hence tool.html kept most all the same.
  Patch's kit path remains a look/behaviour clone in original
  code (v6), not a verbatim copy of TLG's code.
- PNG DOWNLOAD 2026-10-25 03:35 (Jared, in progress): 421 unique
  PNGs from tool.html are being downloaded locally to
  tool-local/pngs/ (mirroring outfit/v1/ + assets/img/ paths),
  NOT to the public repo. Parallel curl triggered TLG
  throttling (000/timeouts), so the download is now running
  sequentially, 1s apart, in the background. 18 verified PNGs
  so far (64x64 tiles, e.g. Citizen 128 = 1,423 bytes).
- RECOLOR PNGs 2026-10-25 03:48 (Jared's question): Recolor has
  only 8 UI-chrome PNGs (backgrounds, frames, separator), not
  a sprite PNG API like TLG. 8 downloaded locally to
  tool-local/recolor-pngs/ for reference. Its JS is a Next.js
  React app (recolor-9efcf8f01d3edee6.js), not OTClient
  (C++/Lua), so downloading/running its bundles would be
  copying Bestiary's app code, unlike TLG's sprite tiles.
  v6 Recolor rebuild is the offline, device-friendly path.
- INTENT 2026-10-25 03:55 (Jared, clarified): he wants the
  UI/HTML/CSS/images Bestiary used that came from extracted
  real Tibia clients — not necessarily exact Tibia fidelity —
  to combine with his other UI into an open-source tool for
  the Tibia community, giving it a real Tibia feel.
  Tibia-derived parts: UI chrome PNGs (8, already local),
  Tibia fonts, OTClient UI tokens. Bestiary-original parts
  that stay out: its Next.js JS/CSS bundles and Recolor logic
  arrangement — v6 rebuild covers that behaviour in original code.
- V7 2026-10-25 04:07 (Jared, grounded): two SEPARATE files, real working apps, original code, real assets local:
  * v7-tlg.html (30KB, JS OK, Firefox-verified): 125 male 15.01 tiles, preview local PNG file pngs/outfit/v1/1501/128:78:69:58:76.png, code live PNG URL, version/sex/search/formats XML/Lua/SQL/Script/Direct/Image, mounts list. Local PNGs copied: 208/421 at build time, live fallback for the rest while download finishes.
  * v7-recolor.html (12KB, JS OK, Firefox-verified): 1fr/300px Bestiary layout, local recolor-assets chrome PNGs (8/8) as backgrounds, demo sprite 28x20, 3 groups on demo (1 neutral ignored), cluster + HSL-diff remap + export-*.json shape, Save PNG, Load/Import.
  Neither file contains TLG/Bestiary JS/CSS bundles.
- V8 2026-10-25 04:14 (Jared correction: v7 changed tool.html CSS, didn't look like Tibia): v8-tlg.html uses TLG chrome tokens from tool.html measurements — tibia-window border-image 17 4 4, tbg background, Tibia fonts, 20px tibia-button widths, #363636/#747474 inputs, TLG DOM (#stander/#workspace/#outfitWindow/#mainWindow/#mountWindow/#owns/#footer), with real UI assets downloaded locally to tlg-assets/ (13 files, 388K: tibia-window, tbg, container, color_map, fonts tibia-game/name/small/icons + martel). Firefox-verified computed style: borderImage=tibia-window PNG, borderTop=17px, font Tibia UI, bg=tbg PNG, 125 tiles, preview local PNG. CSS written from tokens, not pasted from TLG bundle.
- PNG DOWNLOAD COMPLETE 2026-10-25 04:22: 421/421 unique PNGs from tool.html, 1.7 MB, missing 0, bad 0, verified PNG headers. Copied to your_files/tibia-ui-kit/pngs/ as well, so v7/v8 TLG tiles are now fully local, no live fallback needed for those tiles.
- TOOL.LOCAL 2026-10-25 04:25 (Jared: just use my file, assets pointed at ours): tool-local/tool-local.html built from Jared's tool.html, NOT a rebuild — asset refs repointed to local assets: outfit/v1/ -> pngs/outfit/v1/ (421 local), assets/img/ -> pngs/assets/img/ (incl. loading2.gif), build/assets/ fonts -> tlg-assets/, inline CSS url(./) -> tlg-assets/, duplicate external CSS/JS links dropped (inline CSS/JS already in file), nojs meta refresh removed. Firefox-verified: #stander/#workspace/#outfitWindow/#mainWindow/#mountWindow all present, 795 imgs, first img local PNG Citizen 128, title "Citizen - Tibia LookType Generator". Local copy only in tool-local/, not attached or pushed.
- TOOL2 2026-10-25 04:28 (Jared: copy tool.html into tool2, repurpose as NPC dialog preview, same look): tool2.html in tool-local/ and your_files/tibia-ui-kit/, same TLG chrome (tibia-window border-image 17 4 4, tbg, Tibia fonts, tlg-assets/, pngs/ local portraits), original dialog logic: NPC name/outfit/greeting/topics editor, live OTClient-style preview, click topic or type keyword, Export Lua/JSON. Firefox-verified: header "NPC Dialog — Billy", portrait local PNG 128, options job/trade/pan/bye, job reply correct, borderImage=tibia-window PNG.
- TOOL2 v2 2026-10-25 04:30 (Jared: previous tool2 didn't use all UI from tool.html): rebuilt tool2.html (39 KB) with FULL tool.html UI, repurposed for NPC dialog: #stander/#title/#popup/#workspace/#owns/#footer, #outfitWindow tile-window (125 male tiles, male/female/other tabs), #mountWindow tile-window (235 mounts), #mainWindow with #preview (128px, x1/x2/x3, bg Transp/Dark/Light, darkness, Zoom/Rotate/Walk tip, loading), #outfitName/#mountName, Head/Primary/Secondary/Detail radios, colormap, Rotate/Walk, Addon 1/2, #mainSeparator, output Copy + format Image/Direct/Tibia/XML/SQL/Lua/Script + readonly code, Share/Save/Load, version 15.01-7.10, #owns Saved NPCs (#owns-gallery/#owns-loader/#owns-time), #gallery example NPCs, #cipsoftNotice footer. Dialog editor+chat integrated in mainWindow. Firefox-verified: outfitTiles 125, mountTiles 235, gallery 4, preview local PNG 128, trade reply correct, Lua output correct.
- TOOL2 v3 fonts/bg 2026-10-25 04:34 (Jared: fonts messed up, don't fit title bars, use v7 background, keep game panel): root cause found in tool.html — Tibia UI is a data-URI WOFF2 in tool.html's inline style, not a separate file, so tool2/v8 had no @font-face for it and fell back to Verdana (wider, broke title bars). Fixed: extracted Tibia UI data-URI into tool2, plus Martel for #title, correct TLG rules: window font 16px/10px Tibia UI word-spacing -2px, header text-align center width 100% top -12px left 0 (no transform), button 8px/16px Tibia Small tbg bg height 20px, input 16px/10px Tibia UI height 20px, title Martel 26pt centered 497px with shadow. Page background changed to v7's #191919 (rgb 25,25,25); game panel kept same (window tbg, preview inset #1e1e1e). Firefox-verified computed styles: bodyFont Tibia UI, buttonFont Tibia Small 8px, titleFont Martel, header 100%/-12px, bodyBg #191919, previewBg #1e1e1e, outfitTiles 125.
- TOOL2 v4 picker/checkbox 2026-10-25 04:45 (Jared: colour picker and checkbox not from my tool): fixed both to TLG exact. Colour picker: .colormap 248x92 color_map PNG (was white-square marker + linear 0-132 mapping), now .colormap_border 12x12 border PNG data-URI from tool.html, grid proven 19 cols x 7 rows = 133 colours, cell 13px, marker left=col*13+1 top=row*13+1, click mapping col=floor(x/13) row=floor(y/13) colour=row*19+col, arrow keys move +/-1/+/-19, marker syncs from number inputs. Verified: head 78 -> marker 27px/53px, click 105,53 -> colour 84 marker 105px/53px (TLG's own example position), ArrowRight -> 85 marker 118px. Checkbox: .tibia-checkbox 22px high, #afafaf, 12x12 box #363636 with #262626/#737373 border, checked = checkbox_check PNG from tlg-assets, not browser default. Also: body-part radios now tibia-button labels with hidden radio, sex buttons now Tibia Icons ti-male/ti-female, Rotate/Walk now ti-rotate/ti-chase, mount window now has TLG mount tibia-checkbox.
- TOOL2 v5 rotate 2026-10-25 04:55 (Jared: rotate button messed up, screenshot file != file he sees): root cause 1 — .tibia-button was display:inline-grid without grid-template-columns, so text + icon stacked vertically instead of side-by-side, button grew/clipped icon. Fixed to TLG rule grid-template-columns:1fr auto + width classes (micro 38, small 43, medium 54, default 58, big 64, huge 72; Rotate/Walk are default 58px). Verified: Rotate 58px x 20px grid 34px+10px, Walk 58px x 20px grid 35px+9px, icons visible. Root cause 2 — screenshots are file:///home/hatch/workspace/projects/tibia-server/tool-local/tool2.html in headless Firefox on VM, with pngs/ + tlg-assets/ next to it; the attached your_files/tool2.html is byte-identical (diff verified) but opening it as a single attachment in Muse/iOS does NOT bring its relative pngs/ + tlg-assets/ folders, so fonts/images/icons fall back and it looks different. Provided tool2-with-assets.zip (tool2.html + tlg-assets/ + sample outfit PNG) to open with assets.
- TOOL2 v6 title 2026-10-25 05:00 (Jared screenshot: title overlaps/clips, "tool" not "tool2"): root causes found by measuring Martel font: (1) title was long "tool2 — OTClient NPC Dialog Preview (full tool.html UI, repurposed)" in TLG's fixed 497x30 box (TLG's own title "Tibia LookType Generator" fits, ours didn't), so on iPhone it wrapped/overlapped windows and clipped right; (2) Martel subset font has EMPTY glyphs for "2" (two, 0 contours) and "-" (hyphen, 0 contours) and no em dash, so "tool2" rendered as "tool" + blank in both Firefox and iOS. Fixed: title shortened to "tool2 - NPC Dialog", subtitle moved out to its own line, title width 100% max 497 height auto nowrap, digit+dash in Verdana span so they render, @media max-width 600px title 22pt. Verified narrow: title "tool2 - NPC Dialog" fully visible, no overlap (workspace 12px below subtitle), no clipping.
- TOOL2 v7 picker/bg/responsive 2026-10-25 05:12 (Jared: save current version, make responsive, background not seen, use my picker): SAVED first — component-kit/tool2-v6-outfit-picker-grid.html + README (grid picker version Jared liked, for future component kit). Then: picker replaced with TLG's list picker from tool.html: Outfits header, Search input, rows as tibia-button.tile (grid 64px 1fr, tile-image 64x64, tile-name Tibia UI, tile-id Tibia Small #707070, radio), same for Mounts. Background now visible: body #191919 (25,25,25), non-game windows (Outfits/Mounts/Owns/Footer) #232323 (35,35,35, v7 .win), game panel mainWindow kept tbg. Responsive: TLG @media max-width 1023px (workspace column, mainWindow order -1 first, tile-windows 100% height 300px) + max-width 600px (stander padding 8px, main min-width 0, preview max-width 100%). Firefox-verified: outfit rows 125 first Citizen/128, mount rows 235, search "hunt" -> 4 rows first Hunter/129, narrow workspace column main order -1 outfit 100% x 300px.
- COMPONENT-KIT ASSETS 2026-10-25 05:16 (Jared: saved v6 needs assets too): component-kit/tool2-v6-outfit-picker-grid-with-assets.zip, 1.4 MB, contains v6 HTML + pngs/ (421 PNGs) + tlg-assets/ (13 files), verified by unzip -l (428 pngs entries, 14 tlg-assets entries).
