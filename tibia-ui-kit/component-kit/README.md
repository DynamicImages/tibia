# Component kit — saved versions
- tool2-v6-outfit-picker-grid.html (2026-10-25 05:00, saved 2026-10-25 05:10): the version Jared liked — grid outfit picker (64x64 tiles, no names), TLG chrome, Tibia UI fonts, v7 #191919 page background, colour picker (colormap 248x92, border marker, 19x7 grid), tibia-checkbox, Rotate/Walk 58px buttons, title fix (tool2 - NPC Dialog, Verdana digit span). Saved before the picker was changed to TLG's list picker, for reuse in future components.
- Assets it needs next to it: pngs/ and tlg-assets/ (same folders as tool2.html).
- tool2-v6-outfit-picker-grid-with-assets.zip (2026-10-25 05:16): same v6 file + pngs/ (421 outfit PNGs + assets/img) + tlg-assets/ (13 files: window, tbg, container, color_map, checkbox, arrows, fonts). Unzip, then open tool2-v6-outfit-picker-grid.html in a browser — assets sit next to it, so it renders like the screenshots.

## Component system (2026-10-25 06:20)
- `CATALOGUE.md` — design system for EVERYTHING in this chat, not just mini-client: windows, dialogs, buttons, gender buttons, outfit pickers (grid + list), mount picker, colour picker, Skills panel, side-panel buttons, bars, action bar, console, viewport/turning, value-on-right rows, output formats, Recolor palette, backgrounds. Each entry has lane (TRUE-TIBIA / OTCLIENT / KIT), source file, assets/tokens, and snippet.
- `components/tibia-components.css` — shared tokens + classes (tibia-window, tibia-button, tibia-input, tibia-checkbox, colormap, tiles, sidebtn, value-right, kit-window/kit-btn/kit-inp, bg-recolor-page / panel-recolor).
- `components/*.html` — grab-able snippets: gender-buttons, outfit-picker-grid, outfit-picker-list, colour-picker, dialog-npc, value-right-row, panels-bar, recolor-palette.
- Background rule: page = v7-recolor `#191919` + background-dark PNG tiled; panels do NOT use that — panels use TLG tbg (or background-regular for Recolor panels only).
- Git history: see CATALOGUE.md — local repo in tibia-ui-kit/, rollback via git checkout.
