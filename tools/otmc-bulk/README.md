# otmc-bulk — bulk monster conversion (twin only, 2026-10-24/25)

Converts the 65 portable monsters from the 2026-10-23 absence census
(88 absent; 23 DAT-blocked excluded, no exceptions) with the
soul4soul/ot-monster-converter CLI, then post-processes each file into
the Mateuzkl 1.8 fork dialect and verifies it on the local twin.

**Status: NOT DEPLOYED.** Converted files live in `batch-N/fixed/` and
stay here until a deploy decision. See `DEPLOY-REVIEW.md` — only 4 of the
65 are actually needed by live content (Beholder, Elder Beholder, Bone
Beast, Mad Sheep); the rest were catalog completeness.

## Layout

- `run_batch.py` — driver: stages sources (with comment injection, see
  below), runs otmc per file, post-processes, luac-checks, validates,
  writes `batch-N/report.json` (+ `in/`, `raw/`, `fixed/`).
- `mateuzkl-dialect-fix.py` — post-processor (lives one level up, at
  `tools/mateuzkl-dialect-fix.py`): dialect field fixes, name-basis loot
  remapping against the fork items.xml, corpse remapping, the id-only
  loot bridge, string-loot resolution.
- `make_manifest.py` / `manifest.json` — the 65 portable entries in
  census order, 6 batches (11/11/11/11/11/10).
- `twin_db.py` — trial-knight account/player management on the twin DB.
- `spawn_proof.py` — god `/m` spawn proofs (name-matched; the looktype
  fallback is guarded against same-looktype twins).
- `batch_fight.py`, `clear_room.py`, `look_scan.py`, `open_corpse.py` —
  twin fight/cleanup harness (knight pairs via `FIGHT_ACCTS`).
- `batch-N/` — per batch: `report.json`, `SUMMARY.md`, `fixed/` (the
  converted files), `spawn_proof.json`, fight evidence. `in/` and `raw/`
  are regenerable intermediates (staged sources, raw otmc output) and
  are not required to reproduce a batch.
- `existing_monster_names.txt` — fork monster names used for collision
  checks (derived from the live tree at conversion time).
- NOT included: `otmc-src/` (the upstream converter clone — clone
  soul4soul/ot-monster-converter and build it to
  `tools/otmc-src/bin/Release/otmc` to re-run), batch `in/` and `raw/`
  intermediates, `*.pcap` diagnostic captures, and the unreferenced
  `existing_names_a/b.txt` splits.
- Dependencies to run the harness from this tree: the fight/proof
  scripts import `GameClient` from `tools/trial-demon-proof/`
  (committed alongside, stdlib-only) and `twin_db.py` imports pymysql
  (pip package, not committed — `pip install pymysql`). The scripts
  hardcode this VM's absolute tool paths; adjust `sys.path` entries to
  the checkout location when running elsewhere.
- Known gap: batch-1 has `report.json` but no `SUMMARY.md`,
  `spawn_proof.json`, or fight evidence files (its proof was reported in
  chat); batches 2–6 have the full set. `report.json` is authoritative
  for batch-1.

## Key facts (so the next run doesn't relearn them)

- otmc itself was NOT modified: pristine upstream clone, built from
  source. All fixes are in the driver/post-processor above.
- otmc reads loot `description2` from XML COMMENTS after `<item>` tags,
  not from name attributes — the driver injects those comments into the
  staged copies only.
- tfs12 registry XML declares `encoding="UTF - 8"` (with spaces) — the
  driver normalizes it on the staged copy only.
- The fork loader reads `manaCost` (not `summonCost`), `flags.runHealth`,
  summons `count` (not `max`); it ignores loot `description2` and has no
  `rewardBoss`/`Bestiary`/`raceId`/`strategiesTarget` — those need
  live/wiki data and are never invented here.
- Corpse ids are a third unmapped id space (see `remap_corpse_id`).
- Trial knights: use fresh pairs when re-logins start temple-falling
  (ghost-blocked sessions); `set_position` must immediately precede
  every fight (logouts overwrite saved positions).

## Reproducing a batch

The driver and prover scripts assume the twin layout (systemd
`tibia-tfs`/`tibia-mariadb`, MariaDB `forgottenserver`, ports 7171/37609)
and the shelf roots under `~/workspace/projects/tibia-server/`
(angelion-86, research-inputs, canary-src). Batch outputs are kept out of
`data/monsters/` until a deploy decision; the twin proof loop stages them
under `data/monsters/trial-batch-N/` and removes them afterwards.
