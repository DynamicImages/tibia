# Live plugin deploy (2026-10-24, fenced window, Jared's explicit go-ahead)

Site: http://5.9.29.174:8081/ — MyAAC 1.9.5, Caddy + user php-fpm.
Nothing bought. Start Countdown still off. Nothing else installed.

## Pre-change snapshot (rollback path)

Backup on VPS: `/volumes/bulk/marketin/tibia/backup-plugins-2026-10-24/`
(plugins-before/, config.local.php, database.php, login.php,
Caddyfile, php-fpm.conf.before-lua). Rollback = uninstall both
plugins via Admin Panel, remove the datapack symlink, remove the
php-fpm pool extension line + reload. Not needed — deploy held.

Patch hashes, before AND after (identical):
- system/database.php (mysqlPort patch):
  1702538f451a17b1de08d7f33e0ad8bb97de449bb213957d206b63fa9355e5af
- root login.php (Connection: close + boosted name fields):
  fc8a0e99708efba15207b6c8246a2fc85472b182e7758fc96f756c4cb564e405
  (note: the boosted patch lives in ROOT login.php, not
  system/login.php — system/login.php is stock 1.9.5)
- Caddyfile (@statusApi rule):
  de83d8cacaf340a9d023db4e8494819c24fffaa717e519896bf06476e21a3777

## Spells — LIVE, verified

- RevScript Spells zip (SHA-256 f005ee948ab266c33677f1254191ea6e
  343caf5b8ed71cc38262d13637d6e1c5) installed via live Admin Panel:
  "RevScript Spells plugin has been successfully installed."
- Live /spells: 200, "876 of 876 spells shown", 878 rows, Twig
  filter form present, spot checks present, core .ts_Spells CSS
  absent (plugin page wins). Filters match staging exactly:
  q=adana → 3, type=rune → 32, vocation=druid → 54. Menu link
  renders (index.php/spells). Live spells tree was counted first
  (882 files → 876 player spells, same as staging).

## Lua Monsters — LIVE, verified, with one predicted deviation

Prerequisites, in order:
1. php-lua: VPS has no php-dev headers and no passwordless sudo,
   so on-VPS compile was impossible. The staging-built lua.so
   (VM, PHP API 20230831, NTS, Ubuntu 24.04 — identical to the
   VPS's PHP 8.3.36) was copied to
   `/volumes/bulk/marketin/tibia/php-ext-lua.so` and verified
   under VPS CLI (module loads, eval 40+2 = 42). Enabled for the
   web workers with one line in the user-owned pool config:
   `php_admin_value[extension] = .../php-ext-lua.so`, then
   php-fpm reload (USR2). Live phpinfo (admin tools page) shows
   "Lua 5.4.6". No root, no system ini change.
2. Datapack symlink (only datapack change, reversible):
   `/volumes/bulk/marketin/tibia/mateuzkl-86/data/monster ->
   monsters`. TFS reads data/monsters, unaffected; game ports
   7171/37609 stayed listening throughout.
3. Items cache: live Admin reload-data tool run first (items
   loaded, 1.7 MB cache; monsters.xml/spells.xml missing as
   expected; towns loaded on live).

Install: lua-monsters-1.0.2 zip via live Admin Panel —
"Importing database schema. Lua Monsters plugin has been
successfully installed."

Reload: `GET /monsters?reload=1` as admin → HTTP 200,
**"Loaded 1809 monsters" in 9.62 seconds** (live is faster than
staging's 37.52 s). Exactly one error, the predicted one:
Bonelord Totem, NULL health column.

Why 1809 and not staging's 1810 (deviation, accounted, not a
failure): the live datapack is missing one monster file the VM
copy has — `raids/cublarc_the_plunderer.lua` (Cublarc the
Plunderer). Live files 1811, live createMonsterType files 1810,
minus 1 totem fail = 1809. The count closes exactly.

Spot checks on live: monsters list 200 (Askarak Demon, Tame
Terror Bird present); Dragon detail 200 (Health 1000,
Experience 700); boss list 200 (Apocalypse, Bakragore present);
/spells still 200 with 876 of 876 after the monsters install.
