# RevScript Spells — custom MyAAC plugin page (v1.0.0)

A spells library page for MyAAC 1.9.5 that reads the Mateuzkl/TFS 1.x
datapack's RevScript spells directly from `data/scripts/spells/`.

## Why this exists

MyAAC's stock spells loader looks for legacy XML (`data/spells/` /
`spells.xml`). This datapack has neither — it has 882 Lua files under
`data/scripts/spells/` (876 player spells: 844 instant, 32 rune). The
stock page therefore renders empty even though the spells exist. This
plugin parses those Lua files with a pure-PHP regex parser: no
`php-lua` extension, no Lua execution, no third-party loader, no
database tables, no core file changes.

## Package layout (this is what goes in the zip)

```
plugins/
  revscript-spells.json                 # manifest, MyAAC ^1.0, PHP >= 8.1
  revscript-spells/
    install.php                         # no-op + PHP version guard only
    src/RevscriptSpells.php             # pure parser (the testable core)
    src/config.php                      # datapack_path — SET ON STAGING
    pages/spells.php                    # page controller, route /spells
    templates/spells.html.twig          # Twig template (fallback: plain HTML)
tools/                                  # NOT in the zip: validation only
  validate-php-parser.php               # PHP vs Python parser comparison
  render-spells.php                     # standalone HTML render proof
```

## Install — STAGING ONLY

1. Build a MyAAC staging copy first (separate vhost/port, separate DB,
   staging datapack copy, the three live patches reapplied and hashed).
   There is no staging MyAAC copy today — that is the blocker for the
   integrated render proof, not a step to skip.
2. Zip the `plugins/` tree in this package and install it via the
   staging Admin Panel → Plugins (or `php aac plugin:install`).
3. Set `datapack_path` in `plugins/revscript-spells/src/config.php`
   to the STAGING datapack root (the directory containing `data/`).
   Never a live path.
4. Staging checks, in order:
   - Page loads and reports 876 spells (not 882).
   - Spot checks render words/level/mana/soul/vocations:
     Animate Dead Rune (conjuring, id 153, "adana mort", 27, 600, 5,
     sorcerer/master sorcerer/druid/elder druid); Explosion Rune
     (conjuring, id 174, "adevo mas hur", 31, 570, 4); Ultimate Healing
     Rune ("adura vita", 24, 400, 3, druid/elder druid only); and the
     rune-type Explosion Rune (runes/, rune, id 18, runeId 3200, level 31,
     charges 6) renders as a rune.
   - The 6 non-player files are absent: `#example.lua`, the three
     `soulpit/soulpit_*.lua` boss-spell files, `spells_monsters/
     gaz_functions.lua`, `support/mentor_other.lua`.
   - Route check: MyAAC core already ships /spells. Record whether
     this plugin page overrides core or core wins. If core wins, link
     the plugin route by hand — do NOT patch core to force it.
   - Patch hashes (database.php, login.php, Caddyfile) unchanged.
5. Rollback: Admin Panel uninstall deletes the plugin only; the core
   Spells page returns to its empty baseline. No DB to clean up.

## What this plugin does NOT do

- No live install without Jared's explicit go-ahead and a fenced window.
- No changes to database.php (mysqlPort patch), login.php
  (boosted-name patch), or the Caddyfile path rule.
- No Start Countdown (no beta date).
- No backfilled level/mana: 637 of 876 spells have no level and 676
  have no mana in their source files (monster/house/system spells).
  The page shows those as &mdash;, not invented numbers.

## Validation (local, against the local datapack copy)

See `VALIDATION.md` — PASS, 2026-10-24, PHP 8.3.6: 876 PHP spells vs
876 Python spells, 0 field mismatches, 0 skipped-file leaks, all four
spot checks exact, standalone HTML 876 rows. The Python prototype
(`../spells-parser-prototype.py`) is the reference: 882 files in,
876 spells out, 6 skipped, 0 missing names. What VALIDATION.md does
NOT claim: a MyAAC-integrated render — no staging copy exists yet.
