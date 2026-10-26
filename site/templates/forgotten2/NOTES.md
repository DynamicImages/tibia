# forgotten2 — "Drowned Citadel" (design v2, 2026-10-22)

Evolution of the `forgotten` template. Same MyAAC mechanics (menus,
placeholders, tickers, shop gating); new design language per
`design-v2/DIRECTION.md`: deep teal-slate + candle gold, Marcellus display
type, Alegreya Sans UI text, an art-led landing hero, an on-page login
card, and a config-driven countdown.

## Owner-serviceable bits

- **Rename the server**: the wordmark, hero pitch and crumb read the name
  from the TFS `config.lua` `serverName` — change it there and the whole
  site follows. The emblem has no letters, so nothing else changes.
- **Countdown**: set `$config['launch_datetime']` in this template's
  `config.php` (e.g. `'2026-11-06 18:00:00'`). Empty = no countdown is
  rendered at all. Label is `$config['launch_label']`.
- **Rollback**: set `core.template` back to `forgotten` (v1) — it is
  untouched. Full pre-v2 backup: VPS
  `/volumes/bulk/marketin/tibia/backup-myaac-designv2-2026-10-22/`.

## Assets (all original, no CipSoft/Tibia art)

- `images/hero.jpg` — generated painting: citadel above a teal night sea.
- `images/emblem.svg` — "The Gate": geometric arch + diamond keystone.
- `images/emblem-mono.svg` — one-colour bone variant of the emblem.

## Files

- `template.php` — layout: utility bar, header (emblem/wordmark/nav),
  landing hero + login card (real MyAAC login form), interior status bar.
- `countdown.php` — the countdown component (renders nothing when unset).
- Everything else is carried over from `forgotten` unchanged.
