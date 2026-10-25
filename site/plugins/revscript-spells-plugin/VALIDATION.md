# Validation — RevScript Spells v1.0.0 (2026-10-24)

Run on this VM with PHP 8.3.6 (cli), against the local datapack copy
(`mateuzkl-86/data/scripts/spells/`). Nothing was installed on live;
there is no staging MyAAC copy, so this is parser + HTML validation,
NOT a MyAAC-integrated render proof (see blocker below).

## Parser vs Python prototype — PASS

`tools/validate-php-parser.php` exit 0:

- Python spells: 876 — PHP spells: 876
- Instant: 844 — Rune: 32
- Field mismatches (type, name, words, level, mana, soul, id, group,
  vocation, compared per file): **0**
- PHP-only files: 0
- Skipped files leaked into PHP output: 0

## Spot checks (by file, exact)

- `conjuring/animate_dead_rune.lua` — instant, group support, id 153,
  "Animate Dead Rune", words "adana mort", level 27, mana 600, soul 5,
  premium true, vocations sorcerer / master sorcerer / druid /
  elder druid.
- `conjuring/explosion_rune.lua` — instant, group support, id 174,
  "Explosion Rune", words "adevo mas hur", level 31, mana 570, soul 4,
  same four vocations.
- `conjuring/ultimate_healing_rune.lua` — instant, id 195,
  "Ultimate Healing Rune", words "adura vita", level 24, mana 400,
  soul 3, vocations druid / elder druid only (vocation-restricted).
- `runes/explosion_rune.lua` — rune, group attack, id 18, runeId 3200,
  "explosion rune", level 31, charges 6, magicLevel 6. Note the two
  Explosion Runes are distinct entries: conjuring/instant id 174 and
  runes/rune id 18. Do not merge them.

## Exclusions — PASS

The 6 non-player files appear in neither output: `#example.lua`
(template), `soulpit/soulpit_intensehex.lua`,
`soulpit/soulpit_opressor.lua`, `soulpit/soulpit_powerless.lua`
(boss-spell effects), `spells_monsters/gaz_functions.lua` (helper),
`support/mentor_other.lua` (removed spell, comment only).

## HTML render — PASS (standalone, not MyAAC)

- `tools/render-spells.php` → `tools/spells-standalone.html`,
  115,237 bytes, 876 data rows, all spot-check names/words present,
  no skipped-file names present.
- Page fallback test: `pages/spells.php` run outside MyAAC with
  `REVSCRIPT_SPELLS_DATAPACK` set → exit 0, 115,203 bytes,
  "876 of 876 spells shown". With a nonexistent datapack path it
  renders a plain configuration error, not a crash.

## Bugs found by this validation, fixed in the package

1. Docblock `/**/*.lua` closed its own comment early (`*/` inside the
   glob) and broke `php -l`. Rewritten to `<category>/*.lua`.
2. The filter used `mb_strtolower`/`mb_strpos`, which a bare php-cli
   (no mbstring) does not have — the page fatal-errored on first
   render. Replaced with `strtolower`/`strpos`; the parser now needs
   no PHP extensions at all.

## Zip

`revscript-spells-v1.0.0.zip` (7.3K) — plugins tree only.
SHA-256: 050b525c4c9b02372c0c2f12029e6a566a6d9291e9a67640aa1302a3985b180e

## Staging render proof — PROVEN 2026-10-24 (supersedes the old blocker)

Staging copy: `myaac-staging/` — MyAAC 1.9.5 (tag v1.9.5, composer
vendor installed), PHP built-in server on 127.0.0.1:8082, own
database `staging_myaac` (TFS schema + MyAAC migrations, admin
account stagingadmin), own datapack copy with staging-only
`config.lua`. No live credentials, no live patches, no live contact.

- Core baseline first: before the plugin, /spells returned 200 with
  the core page and 0 spot-check spell names — empty, as on live.
- Plugin installed through the staging Admin Panel (login +
  zip upload): "RevScript Spells plugin has been successfully
  installed."
- Route: after install, /spells returns the plugin page, not core
  (core `.ts_Spells` CSS absent, "876 of 876 spells shown" present).
  The plugin page wins the /spells route on this install.
- Twig: first render fell back to plain HTML because the page
  referenced the template as
  `plugins/revscript-spells/templates/spells.html.twig`, but MyAAC's
  Twig loader already adds `plugins/` as a search path
  (`system/twig.php`: `$twig_loader->addPath(PLUGINS)`), so the
  correct name is `revscript-spells/templates/spells.html.twig`.
  Fixed in the source package and the staging copy (rebuilt zip
  SHA-256 f005ee948ab266c33677f1254191ea6e343caf5b8ed71cc38262d13637d6e1c5);
  after the fix /spells renders the Twig template with its filter
  form (search, type, vocation selects) — 159,537 bytes.
- Filters in MyAAC: `?q=adana` → 3 shown, `?type=rune` → 32 shown,
  `?vocation=druid` → 54 shown.
- Menu link: a fresh MyAAC install seeds ZERO rows in `myaac_menu`,
  so no menu renders for any page until an admin adds items (the
  kathrine `menus.php` file is not the 1.9.5 menu source; the DB
  is). Via Admin Panel → Menus, a Spells item was saved for the
  kathrine template (category 5 = Library, link `spells`); the
  rendered /spells page then contains
  `href="http://127.0.0.1:8082/index.php/spells"` and menu list
  `['library']`. No plugin menu registration was needed; the
  canonical /spells URL is the menu link.

## Still owed after the spells proof

The Lua Monsters staging Reload test (PECL php-lua build, apt has
no php8.3-lua on Ubuntu 24.04) against the same staging copy.
