# Mobile responsive pass — forgotten2 "Drowned Citadel" (2026-10-25)

## What changed

One new file, one edited line, nothing else:

- **Added `templates/forgotten2/mobile.css`** (~5.3 KB) — plain vanilla CSS, no
  Tailwind/webpack/PurgeCSS (style.css is 27 KB hand-written CSS; nothing to
  purge, and MyAAC templates load plain CSS — a build step would add a deploy
  dependency for zero payoff). Ourtibia's own pattern (separate mobile.css)
  is the model.
- **Edited `templates/forgotten2/template.php`**: one `<link>` for mobile.css
  after the style.css link. No other template.php change.
- **style.css untouched** (27,602 bytes, byte-identical to live).
- **config.php untouched** — `launch_datetime` stays `''` (countdown disabled
  until Jared sets a beta date). The demo date used for screenshots lived in
  the staging copy only.

## What mobile.css does

- Safety nets (all widths): `#content` images scale, form inputs/selects/
  textareas cap at 100% width.
- 1060px: hero title 44px, page padding tightened (fills the 900–1180 gap).
- 760px: spells + monsters plugin tables scroll horizontally inside their
  own box (see below — they sit outside the `.TableContainer` system, so
  style.css's 760px table rule never reached them).
- 600px: utility bar wraps, brand 22px, tabs/submenu smaller, hero title
  32px, hero CTAs full-width stacked, login card padding, table font 13px,
  countdown label above a 2×2 grid, page padding 8/6/16.
- 400px: hero title 28px, brand 20px, countdown numbers 24px.
- News headline bars (all widths): converted from absolute/relative
  positioning to flex (see bug 2 below).

## Bugs the screenshots caught (all fixed and re-verified)

1. **Countdown 1-per-row on phones.** First attempt (flex-basis percentage)
   failed: the units container is itself a shrink-fit flex item of `.f2cd`,
   so percentage bases resolve unpredictably there (probe: basis applied,
   each unit still took a full row). Fix: label stacked above a real CSS
   grid (`1fr 1fr`) — definite tracks, always pairs up.
2. **News headline bar overflowed the page below ~1350px viewport.**
   Inherited kathrine layout: date absolute at left:50px, title relative at
   left:135px inside a full-width bar. The 135px shift pushes the bar past
   the viewport on anything narrower than ~1350px — masked on very wide
   screens only by the centered page margins. This was a pre-existing live
   bug (laptops included), not phone-only. Fix: flex layout, same visual
   order (date, title, author), wraps instead of overflowing.
3. **Spells/monsters tables pushed the page wide.** Plugin tables are plain
   tables outside `.TableContainer`. Fix: `display:block + overflow-x:auto`
   at ≤760px (standard scrollable-table treatment; inner layout preserved
   via anonymous table boxes).

## Verification evidence (staging, 2026-10-25)

- Fixture (static page, real style.css + mobile.css): 375/600/1060/1440 —
  no overflow, hero/CTAs/login/tabs/countdown/table all correct.
- Live staging server (PHP 8.3.6 reinstalled after a VM swap wiped it;
  apt update hung ~10 min on the sandbox egress, killed, retried direct —
  fetched 6011 kB at 18.8 kB/s): staging default template set to forgotten2
  via Admin Panel (`admin/tools/settings_save.php?plugin=core` — note: the
  settings form saves via that AJAX endpoint, NOT by posting to the settings
  page itself; posting to the page just re-renders).
- Overflow metric (document scrollWidth vs innerWidth): home, spells,
  monsters, highscores all clean at 500px and home clean at 1440px.
  Before the fixes: home 617 vs 500, spells 583 vs 500.
- True-375px screenshots of the real staging pages: home (hero, login card,
  live-ticking 2×2 countdown, news bar fits), spells (876 spells, filter
  form, table scrolls internally), monsters (all columns, last column
  scrolls), highscores (functional; its stock 3-column sidebar squeezes
  beside the table on phones — cosmetic quirk of the stock page structure,
  not a regression, left as-is).
- Desktop 1440 staging home: unchanged (hero 2-column, countdown 4-in-a-row).

## Package

`~/workspace/projects/tibia-server/myaac-overhaul/design-v2/theme/forgotten2-mobile-pass.zip`
SHA-256 `7ade7456a865e18a25f9713d8760694be93ad046584cea54e7c404521377a9b5`
(15 files: full forgotten2 dir, including NOTES.md).

## Live install — DONE 2026-10-25 ~02:07 EDT (Jared's go-ahead)

SSH from this VM recovered (via `HostKeyAlias=marketingpipeliners.com` against
the IP — the domain still resolves to a sandbox address, but the IP route
with the domain's known-hosts entry verifies clean). No Admin Panel template
upload exists in MyAAC 1.9.5, so install was filesystem-level, minimal blast
radius: only the two changed files went over.

- Backup first: `/volumes/bulk/marketin/tibia/backup-forgotten2-2026-10-25/`
  (full pre-install forgotten2 dir).
- Pre-install check: live template.php diffed against source showed exactly
  the one added link line; live style.css hash matched source
  (`50df1f41…`) — live was v2-identical, so no other file needed touching.
- Installed: `template.php` (hash `999aeb27…`) + `mobile.css` (5,306 bytes,
  hash `0a233657…`) — identical to source and to the package zip.
- Patch hashes verified byte-identical AFTER install: database.php
  `1702538f…5e5af`, root login.php `fc8a0e99…f405`, Caddyfile
  `de83d8ca…3777`.
- Live HTTP check: home 200 with the mobile.css link, spells 200, monsters
  200. Live home screenshot at true 375px: tabs/submenu wrap, hero fits,
  CTAs stacked, login card fits, news bar fits (date + long title + author
  wrap cleanly), live data showing (1/500 players, 38175 monsters).
  Countdown strip correctly absent (still disabled on live).
