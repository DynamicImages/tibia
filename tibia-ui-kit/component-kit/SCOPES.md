# Scopes — everything together, no scrolling through chat

**One home:** `tibia-ui-kit/component-kit/kit.html` — all components, all skins, searchable + scope-filtered.
**Add to it, don't make a new version:** add an entry to `gen_kit.py` COMPONENTS (with a scope), run `gen_kit.py` + `build_kit.py`, git commit. Old versions live in local git history, not in loose files, and nothing in this folder is deleted.

## Scopes in kit.html
- **System** (1): Kit CSS — copy once. Everything else needs this stylesheet once.
- **Components** (4): Tibia button, Tibia input + pill selects, Tibia checkbox, Value / count on the right.
- **Pickers** (6): Gender buttons, Colour picker, Outfit picker grid, Outfit picker list, Mount picker, Preview inset.
- **Dialogs & Panels** (4): Tibia window, Skills panel, Dialog — NPC editor, Panels bar (close/minimise/reopen).
- **Bars & Slots** (3): Side-panel buttons, Health / mana bars, Action bar.
- **Skins** (4): Page background (Recolor), Recolor palette, Kit lane (grey/gradient), Skins demo — same window + button in TLG / Recolor / OTClient / Kit skins.

## What "skin" means here
Same component HTML, different class/chrome:
- TLG: `tibia-window` (tbg + tibia-window border-image) — true Tibia feel.
- Recolor: `panel-recolor` (#232323 + background-regular texture).
- OTClient / Kit: `kit-window` (#232323 grey, gradient buttons) — useful later, not true Tibia feel.

Page background is always Recolor `background-dark` texture — it is a background, not a panel skin.

## Where the rest of the chat's work lives (not lost, not in chat scrollback)
- `tibia-ui-kit/v1.html`–`v8-tlg.html`, `tool2.html` — kit versions, local git commit `894535e`.
- `tibia-ui-kit/mini-client/mini-client-v1.html`–`v6.html` + templates + builders + `ARCHITECTURE.md` — framework apps.
- `tibia-ui-kit/tlg-assets/` (13 TLG files), `recolor-assets/` (8 Bestiary chrome PNGs), `pngs/` (421 TLG outfit PNGs), `extracted/tlg-outfit-lists.json` (full catalog).
- `tibia-ui-kit/component-kit/CATALOGUE.md` — full catalogue with sources/tokens.
- Local git in `tibia-ui-kit/`: `894535e` pre-catalogue, `f82eb14` catalogue + mini-client v6, `9a45727` true kit, plus the scoped-kit commit after that.

## GitHub mirror — NOT done yet, needs Jared's explicit yes
Proposed (not pushed): branch `tibia-ui-kit` on DynamicImages/Tibia, folder `tibia-ui-kit/component-kit/` only (kit.html, template, gen/build scripts, catalogue, scopes, shared CSS) — NOT `pngs/` (421 TLG outfit PNGs), NOT `tool-local/tool.html`, NOT the full mini-client, and NOT main branch.
Warning: kit.html as-is embeds TLG/Bestiary UI PNGs and fonts as data URIs. Pushing it to a public repo publishes those files publicly. A code-only alternative is possible (template + CSS + code snippets, assets referenced, not embedded) — Jared decides which, if either, before any push.
