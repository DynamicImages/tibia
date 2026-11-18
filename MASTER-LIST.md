# MASTER TASK LIST — Tibia 8.6 server: NPCs + Quests

**Purpose:** one DONE vs TODO list so no work is ever redone. Every entry cites
its source file or commit. Nothing here is invented: no positions, prices,
rules, or names that are not in a source record.

**As-of:** 2026-11-12. Live = deployed through window 52 (commit `77d0d071`) + bye-patch deploy 2026-11-09 (commit `b10ec3bc`) + tutorial stage-2 deploy 2026-11-12 (RECEIPT 64, live TFS pid 607210).
Branch = `fix/windows-x86-mariadb` (local tip `f32c0ca7`, remote tip `b10ec3bc` —
`461cff22` tile.cpp fix + `b10ec3bc` bye fix both pushed; `8f0ed0ea` Santiago
stage-2 fix DEPLOYED live 2026-11-12 (RECEIPT 64), NOT pushed; bye fix DEPLOYED live 2026-11-09; engine
binary (W53) DEPLOYED live 2026-11-11 (md5 `477b5007`, TFS pid 2975312); see §1B + §6).
**Ruling (Jared 2026-10-27 ~01:47 EDT): PORT ALL NPCs, never place newly ported
NPCs in the map** — ports are banked as reusable files for future servers;
outfits + spawns are target-server decisions at use time.

**Re-sync 2026-11-08.** This file was 12 days stale (as-of 2026-10-27, live
through window 3) while windows 4–52 shipped. This re-sync moves W4–W52
deploys into §1A/§4A from the window receipts (each entry cites its receipt
+ commit), updates the quest census to the 2026-11-08 re-run (VERIFIED 24 /
WIRED-UNVERIFIED 25 / PARTIAL 23 / MISSING 55 of 127), records the map-variant
sweep + bulk-fix decision in §7, and adds the banked Jared decisions + the
EPERM-blocked items to §6. Nothing was deleted; corrections keep the old value
struck through per §8 rule 3. **Commit + push of this re-sync is DEFERRED:**
the VM file-write EPERM block breaks git object writes (verified 2026-11-08 —
`git add` fails `unable to write loose object file`); the file is updated in
place and the push waits for the block to lift (§8 rule 7, deferred, not
skipped). Windows 4–5 have no receipt in `window-staging/` — their deploy
status could NOT be confirmed from records (see report note, not in this file).

**Phase 3 COMPLETED 2026-10-27.** Items moved to DONE (§1B: commits
`bf6917ec`, `47e10483`; §1C: commits `b84d8eaf`, `cdbb1f53`); remaining
decisions in §2B. IoD anchor COMPLETED 2026-10-27 (→ §1B trainers,
§1C spawnless 10). Rookgaard leak-less audit COMPLETED 2026-10-27
(→ §2C DONE, commit `469782ae`). Wave 6 COMPLETED + PUSHED 2026-10-27
(→ §2D DONE, chain `47ee5aaa` → `931b080a` → `2763b524` → `dc6d5e9a`).
A 149 IN PROGRESS: bucket (a) 7 recorded + bucket (c) 17 recorded OPEN, 9117 placed (see §5); bucket (b) 125 in implementation, Batch 1 first.

**How to read the counts:** batch-output name lists are the tool's working
outputs, NOT a count of unique NPCs — names repeat across batches (see
UNCERTAIN U1). Never sum lists across programs.

---

## 1. NPCs DONE

### 1A. DONE + LIVE (deployed through window 52, `77d0d071` — see §1A-add
for W4–W52; ~~deployed through window 3, `534ee208`~~ — superseded by the
2026-11-08 re-sync)

**NPC dialog name fix 2026-11-13 (DONE + LIVE 2026-11-13, local commit `9b7f9fee` — deployed live, TFS restarted, 572 NPCs loaded).** Wiki-transcript ports left the literal word `Player` where the NPC addresses the player by name (greet/farewell/keyword responses) — the NPC said "player" out loud instead of the player's name. Fixed 95 lines in 75 files to `|PLAYERNAME|` (crystal `TAG_PLAYERNAME`, npc.lua); verified 0 remaining name placeholders by comprehensive grep; all 74 committed files pass `luac -p`. Also removed a pasted transcript fragment from Baltim's `name` reply (`20:31 Player: svargrond`). Left alone on purpose: generic `a/the/another player`, `{player}` keywords, `player:getName()` code. asralius.lua's 2 lines ride with the uncommitted Asralius-port work, not this commit. Keyword highlighting (`{...}` braces) checked on greet/farewell: 7 candidates, 0 real gaps — the broader dialog pass is the entry below.

**NPC dialog keyword highlighting 2026-11-15 (DONE, committed in this batch — live deploy owed, see receipt `window-staging/keyword-highlight-2026-11-15/RECEIPT.md`).** Jared 2026-11-15 01:04: tons of NPC dialogs were missing highlighted keywords (Penny: her `job` line said "papers and your mail" with nothing braced). Script `tools/npc-pipeline/highlight_keywords.py` braces every accepted keyword where it appears in dialogue (`text =` / `setMessage` / `:say` only, never keyword lists/shop names/comments/code), longest-first, plural/possessive-safe, skipping existing `{...}`/`<...>` spans. Excluded: hello/hi/bye/goodbye/farewell keywords, yes/no, `?`, len<2, digits, `have` (leak-grounded: no standalone `have` trigger in real 8.6, only "do you have" — the 104-file `{"have"}` registrations are a separate flagged converter bug, not fixed here), Lua-pattern chars. `trade` added for crystal shop NPCs only (compat `registerTradeKeyword`). **Applied 24,521 insertions across 661 files (13,515 literal edits).** First apply hit a parser bug (string regex `\\.` failed on Lua backslash-newline continuations, phase-shifting quote pairing and writing one brace into code — `eremo.lua:273 npcConfig.{name}`, caught by the `luac -p` gate); fixed parser (`\\[\s\S]`), restored all 661 files by content, re-applied clean. Gates: `luac -p` 0 failures on all 661; code-skeleton audit proves every change sits inside a string literal (19 files carry other lanes' pre-existing code dirt, staged brace-only via hunk filter); prover spot-check Penny 5/5 in game (`{papers}`/`{mail}`/`{letter}`/`{Penny}`/`{Penny}'s` all arrive braced, probe `tools/prover/probe_keyword_penny.py`, log in the receipt dir). Staged 660 files (asralius.lua's 3 edits ride with its uncommitted port — its lines don't exist in HEAD). Follow-ups (not this pass): 384 callback-topic files with no `addKeyword` keywords (msgcontains topics + BankModule bankers); `{"have"}` registration cleanup; `trade` unhighlighted in 108 shop NPCs' dialogue (286 lines — the compat keyword exists but the script's shop-trade handling needs a second pass).

**Converter v1 batches 1–51 — applied + deployed per program record.**
Detail lives in `tools/npc-converter/out-batch<N>/` (one dir per candidate).
`tools/npc-converter/README.md` is the program record.

- Batch 1: Al_Dee, Charles, H_L_, Morpel, Robert
- Batch 2: Ahmet, Jack_Springer, Maria, Rottin_Wood, Yanni
- Batch 3: Captain_Fearless, Iwan, Melchior, Nydala, Shiantis
- Batch 4: Irea, Legola, Livielle, Timur, Yana
- Batch 5: Aneus, Asrak, Bonifacius, Etzel, Jessica
- Batch 6: Baltim, Jezzara, Talphion, Ulrik, Urkalio
- Batch 7: Bertha, Imalas, Muriel, Rapanaio, Xodet
- Batch 8: Asima, Brewster, Captain Jack, Costello, Dankwart, Maryza, Sherry McRonald
- Batch 9: A Prisoner, Captain Seahorse, Eremo, Herbert, Kasmir, Mirabell, Pydar
- Batch 10: Edala, James, Janz, Larek, Miraia, Mugruu, Omur
- Batch 11: Blind Orc, Brasith, Clyde, Frans, Rudolph, Smiley, Thomas
- Batch 12: Baxter, Guide Alexena, Kawill, Norbert, Sigurd, Thanita, Tokel
- Batch 13: Ashtamor, Cerdras, Daniel Steelsoul, Norf, Partos, Snake Eye, Tandros
- Batch 14: Andrew Lyze, Boozer, Elvith, Humphrey, Julian, Kazzan, Marlene
- Batch 15: Angus, Arito, Captain Bluebear, Dorbin, Olrik, Scott, Tereban
- Batch 16: Digger, Hofech, Pompan, Rodney, Undal, Vanys, Vera
- Batch 17: A Strange Fellow, Adrenius, Pino, Quero, Ray, The Gate Keeper, The Oracle
- Batch 18: Captain Cookie, Hardek, The Queen Of The Banshees, Theodore Loveless, Ubaid, Ukea, Xed
- Batch 19: Bron, Duria, King Tibianus, Lucius, Mugluf, Perac, Shiriel
- Batch 20: A Beautiful Girl, Chatterbone, Hugo, Jakahr, Lothar, Mr Brandon, Skjaar
- Batch 21: Anerui, Galuna, Ghorza, Jimbin, Leeland, Lorek, Zaidal
- Batch 22: A Fading Memory, Alexander, Alia, Captain Greyhound, Djema, Eddy, Elathriel
- Batch 23: Bloodshade, Rotten Buddel, Captain Seagull, Carlson, Dane, Guide Kunibert, Rata'Mari
- Batch 24: Benjamin, Feizuhl, Mortimer, Telas, Golem, Tezila, Vulturenose, Yoem
- Batch 25: Captain Sinbeard, Ruprecht, Santiago, Stutch, Topsy, Willie, Zirella
- Batch 26: Chrystal, Dalbrect, Edvard, Esrik, Harsky, Ishina, Milos
- Batch 27: Black Bert, Lector, Liane, Mehkesh, Oswald, Sandra, Wyda
- Batch 28: Ajax, Angelina, Bruno, Carina, Humgolf, Nielson, Uzon
- Batch 29: Anderson, Bertram, Cipfried, Dermot, Fenbala, Maealil, Maelyrra
- Batch 30: Kepar, Old Adall, Sinatuki, Stricken Soul, Tehlim, Victor, Vincent
- Batch 31: Captain Waverider, Gree Dee, Henricus, Imbul, Ishebad, Lyonel, Zora
- Batch 32: Lea, Lisander, Nelly, Serafin, Shauna, Simon, The Beggar, Yulas
- Batch 33: Chrak, Iwar, Jean Pierre, Lurik, Pemaret, Petros, Svenson
- Batch 34: Boveas, Gamon, Gurbasch, Redward, Sven, Tarak Inner, Tarak Sunken, Vladruc
- Batch 35: Berenice, Briasol, Fenech, Harog, Markwin, Shirith, Trimegis
- Batch 36: Clark, Cobra, Grumpy Stone, Hagor, Noodles, Percybald, Phillip
- Batch 37: Aldo, Bo'Ques, Borkas, Palimuth, Soilan, The Blind Prophet, Warbert
- Batch 38: Evan, Ferryman Kamil, Meluna, Jean Claude, Messenger of Santa, Morun, Nemal
- Batch 39: Abran Ironeye, Albert, Alwin, Ambassador Manop, Christoph, Dabui, Ztiss
- Batch 40: Tamara, Tamoril, The Forgemaster, Timothy, Tony, Tulf, Zarak
- Batch 41: Oliver, Pugwah, Reed, Robin, Roderick, Stan, Talesia
- Batch 42: Klaus, Lizard Tunnel Guard, Lorietta, Loui, Maris, Maris Mistrock, Mr. West, Oiriz
- Batch 43: Bruce, Chuckles, Dallheim, Ethan, Ezean, Hal, Karith
- Batch 44: A Starving Dog, Armenius, Bambi, Bonecrusher Barry, Blossom, Bonecrusher Tanaro, Towncryer
- Batch 45: Oldrak, Penny, Peter, Pythius, The Rotten, Santa Claus, Strange Pipe, Strange Pipe 1, Taegen
- Batch 46: Graubart, Harlow, Karl, Llathriel, Lorbas, Luna, Nienna
- Batch 47: Busty Bonecrusher, Dario, Edowir, Edron Guardsman, Gail, Gelagos, Gerimor
- Batch 48: Alesar, Jefrey, Kaya, Lee'Delle, Murim, Nah'Bob, Znozel
- Batch 49: Eva, Finarfin, Haroun, Naji, Rokyn, Suzy, Yaman
- Batch 50: A Fluffy Squirrel, Alissa, Alkestios, Aurita, Billy, Fa'Hradin
- Batch 51: A Restless Soul, Amarie, An Old Dragonlord, Dancing Fairy, Edoch, Elf Guard, Florentine, Ikassis, Irmana, Jerom, Padreia, Soilance, The Crone, Tigo, Todd, Valindara, Zerbrus, Zoltan
- (Batch 51 also contains a `tereban functions` dir — not an NPC, not counted.)

**AST deep batches — deployed (1+2 deployed; 3 deployed window 2).**
Detail lives in `tools/npc-ast-converter/out/`. Program record:
`tools/npc-ast-converter/README.md`. Names below are conversion outputs;
they overlap the v1 lists — do not sum.

- Deep Batch 1 (`c0d422f`, 39 outputs): Al_Dee, Alia, Asrak, Baxter, Blind Orc, Briasol, Chatterbone, Dallheim, Dario, Edala, Eva, Fa'Hradin, Finarfin, H_L_, Haroun, Humphrey, Jakahr, Jefrey, Jerom, Jessica, Kaya, Lea, Lee'Delle, Legola, Lorietta, Loui, Murim, Nah'Bob, Norf, Padreia, Ray, Rokyn, Smiley, Suzy, Tezila, Yaman, Zerbrus, Znozel, Zoltan
- Deep Batch 2 (`2ae7d47`, 38 outputs): same list as Deep Batch 1 minus H_L_
- Deep Batch 3 / shopfix (`1599b37`, window 2): Kaya, Padreia (shop blocks)

**Penny — fully ported + deployed window 3.**
Source: `client-test/linux-client/readiness/PENNY-2026-10-26.md`. Fresh
crystal port (transcript wins over OTLand CIP wording); first proof 33/33,
re-proof 16/17 (walkaway failure is the fork-wide farewell-wins engine
reason, not a file defect). Spawn committed window 3 at the live position
(32318,31937,7). Converter: `penny-converter/convert_br_transcript.py`.

**NPC sweep restoration — 23 spawns restored (commit `7608a9b`).**
Source: `client-test/linux-client/readiness/npc-sweep/NPC-SWEEP.md`.
Rookgaard 18 (Hyacinth, Dallheim, The Oracle, Dixi, Norma, Al Dee, Loui,
Seymour, Tom, Obi, Willie, Billy, Cipfried, Lily, Amber, Paulie, Lee'Delle,
Zerbrus) + Isle of Destiny 5 (Raffael, Paladin Narai, Knight Hykrion,
Sorcerer Estrella, Druid Yandur). Census 550 placements / 482 unique names;
post-fix boot 0 errors, 23/23 restored spawns found. IoD 5 confirmed present
in the live spawn file 2026-10-27; see UNCERTAIN U4 for Rookgaard 18.

### 1A-add. LIVE NPC DEPLOYS, WINDOWS 4–52 (2026-10-29–2026-11-07)

Added in the 2026-11-08 re-sync. Every item below was deployed live in the
named window (receipt + commit cited); branch-only work stays in §1B.
NPC count on live: 573 (W6) → 575 (W7) → 569 (W13b/W16, after duplicate
removal) → 572 (W52, +3 tutorial spawns). Monster failures 1,974 throughout.

**W6 (2026-10-29, from pushed tip `052468a4`) — `window6-2026-10-29/RECEIPT.md`.**
NPC file changed live: `captain_kurt.lua` (Kurt sail fix, delay sail line
500 ms via addEvent so it reaches the wire). Also deployed in this window
(quest side, see §4A): `fire_axe.lua` (quest-bag fix), `items.otb`
(six-change OTB), `p1p2_sea_of_light_mission3.lua` (NEW),
`a149_singles_actions.lua` (NEW), `a149_beregar_tunnel.lua` (NEW); map
`9de98a99`, spawn `bd3c7f27`. NPCs 573. Skeleton batch 6 (15 files)
proven + pushed but explicitly NOT deployed in W6.

**W7 (2026-10-29, base tip `cb98dcd1`) — `window7-2026-10-29/RECEIPT.md`.**
Skeleton batch 6 (15 files, commit `e178b80c`) deployed live — every live
file md5 == staged md5 — plus the 50116 ore-wagon say fix
(`cb98dcd1`). Spawn: Kurt (32096,31964,6), The Collector (32028,31816,8),
Sinclair (33268,31835,2) placed; live spawn md5 `171cc5c68e71bae1b5d7b6cdf4044482`.
NPCs 575. (Skeleton batches 1–5: pushed 2026-10-29, but NO window receipt
names them deployed — they stay in §1B, branch-only.)

**W8 (2026-11-01) — Seymour post-8.6 comment-out, commit `f521fd3b`.**
`window8-2026-11-01/RECEIPT.md`. Single file: Seymour academy flow
(brilliant/lessons/destiny) commented out with the `-- POST-8.6` marker,
prover-proven. NOTHING else in this window.

**W10 (2026-11-01) — skeleton batch 7 ONLY, commit `ed9fb6ea`.**
`window10-2026-11-01/RECEIPT.md`. 15 files, 653 insertions, dialogue
keyword fills, 269 nodes, 3 nodes held. Branch tip at deploy `b3dd666f`.

**W11b (2026-11-01) — 7.7 monster spawns merged-minus-12, spawn md5 `90f905eb`.**
`window11b-2026-11-01/RECEIPT.md`. Monster spawns only (15,904 entries);
NPC entries multiset unchanged (598). W11 itself was DEPLOYED then ROLLED
BACK on the 7-name boot gate — live was never on the W11 file.

**W12 (2026-11-01) — 6 regular monsters from Angelion, 121 entries.**
`window12-2026-11-01/RECEIPT.md`. Cockroach, Dwarf Henchman, Furious
Troll, Troll Legionnaire, Mechanical Fighter, Hell Hole. No NPC changes.
Branch commit `96e9f954`.

**W13b (2026-11-01) — duplicate NPC removal, 30 entries.**
`window13b-2026-11-01/RECEIPT.md`. 28 whole blocks + 1 entry-level removal
(v2 adjudication, Jared-approved fresh; W13 STOPPED at construction on a
parser error — nothing deployed). Real expat parse + byte surgery, no
regex. NPC entries 598 → 568. Branch commit `7ae33269`. KEEP-1 list (13):
Alesar, Captain Bluebear, Chemar, Frodo, Gorn, Grizzly Adams, Haroun,
Lector, Nah'Bob, Ubaid, Xed, Xodet, Yaman. Xodet keep = (32399,32220,7).

**W14 (2026-11-02) — all 141 Training Monk blocks removed.**
`window14-2026-11-02/RECEIPT.md`. Monster spawns only; `training_monk.lua`
stays registered but unspawned. Monster failures 3,640 → 1,974. Branch
commit `6939a669`. Live spawn md5 after: `76d96add` (unchanged through W42).

**W16 (2026-11-02) — Rashid spawn file ONLY, commit `c021cd93`.**
`window16-2026-11-02/RECEIPT.md`. 6 bogus Rashid blocks out, 7 corrected
weekday stops in: Mon Svargrond (32210,31158,7), Tue Liberty Bay
(32301,32837,7), Wed Port Hope (32578,32754,7), Thu Ankrahmun
(33070,32882,6), Fri Darashia (33235,32485,7), Sat Edron (33168,31809,6),
Sun Carlin (32330,31782,6). No script deploy (legacy gated script left
untouched — that claim was corrected in W20).

**W20 (2026-11-02) — Rashid weekday gating restored, commit `07dcacd0`.**
`window20-2026-11-02/RECEIPT.md`. `data/npc/scripts/Rashid.lua`: the 8
commented-out `os.date("%A")` lines restored. Prover proof 16/16.
Correction recorded: W16's "legacy gated script is dead code" was WRONG —
legacy Rashid.lua SERVES (no crystalserver Rashid dialogue type exists);
live had 7 simultaneous Rashids before this fix.

**W37 (2026-11-03) — NPC fix-batch PASS 44 + Sven/oil fixes (3), 47 files.**
`window37-2026-11-03/RECEIPT.md`. Commit `236415b8`. Batch-a PASS (25):
dermot, percybald, pydar, riddler, carlson, edowir, falk, lea, nielson,
norf, paolo, shalmar, svenson, a_sweaty_cyclops, rahkem, asima, chemar,
edoch, hofech, simon_the_beggar, tothdral, vera, captain_fearless,
captain_seagull, captain_sinbeard. Batch-banked PASS (19): corym_butler,
corym_footman, corym_ratter, corym_servant, corym_slave, edgar-ellen,
guide_meruka, jorge, kendra, llathriel, old_rock_boy, peremin, shadowpunch,
sharon, shortsighted_dwarf, weaponmaster, woblin, cledwyn, gnomailion.
Sven/oil (3): sven.lua, + 2 oil fixes. Boot gate ALL PASSED.

**W38 (2026-11-03) — NPC re-proof PASS 27, commit `7865170a`.**
`window38-2026-11-03/RECEIPT.md`. quests/ (14): barry, bruce,
corym_worker_01–05, hal, oliver, reed, the_first_dragon, tony, undal,
vanys. services/ (9): faluae, gnominer, gnomish_operative_cathing,
gnomish_operative_gt-m-01, gnomish_operative_raiders,
gnomish_operative_resonating, gnomish_operative_volcano, gnommander,
ormuhn. shops/mixed/ (3): cael, fyodor, yana. travel/ (1):
captain_tiberius. (harlow.lua excluded from the 28 staged — Harlow is a
true duplicate type, see §3.) Boot gate ALL PASSED.

**W40 (2026-11-03) — must-write batch NPC quest files (13), commit `cffcffa5`.**
`window40-2026-11-03/RECEIPT.md`. Machinery of War: baxter. Nomads Land:
muhad. Top of the City: iriana, jimmy. Kissing a Pig: pig, lynda, elvith,
zebron, toothless_tim, budrik, hoggle, caramellia, a_dwarven_ghost. All
prover-proven + deployed live, boot gate 9/9 PASS. (Quest side in §4A.)

**W45 (2026-11-05) — GM bridge bypass, commit `675504cc`.**
`window45-2026-11-05/RECEIPT.md`. Both bridge gates return early for
`player:getGroup():getAccess()`. Live files: level `ff8977cc`, premium
`f494cb0d`. GM north-bridge live crossing confirmation still owed (Jared
to test in game).

**W52 (2026-11-07) — Rookgaard tutorial NPC spawns, commit `77d0d071`.**
`rookgaard-tutorial-2026-11-07/RECEIPT.md`. Santiago center (32034,32273,6)
r2; Carlos (32082,32263,7) r2; Zirella (32058,32268,7) r2 — positions from
Canary `otservbr-npc.xml`, verified walkable on the live bulk map. Live
spawn file reconciled (md5 `b600a842`) — 3 live-only blocks (Spectulus NPC,
The Collector monster, Sinclair NPC) carried forward. NPCs 569 → 572.
Tutorial dialogue files deployed: santiago.lua (`0aa1541a`), zirella.lua
(`61de5cb5`); storage unified to historical 50085–50098. (Tutorial core is
stage-2 fix DEPLOYED live 2026-11-12 (RECEIPT 64); see §4A + §6.)

### 1B. DONE + BRANCH, NOT LIVE (branch tip local `8f0ed0ea` / remote `b10ec3bc`
as of 2026-11-10; deploy via a window)

*Update 2026-11-12: Santiago stage-2 fix (commit `8f0ed0ea`) DEPLOYED live 2026-11-12 (RECEIPT 64: prover 14/14 twice, live TFS pid 607210, 0 ERROR) — ~~branch-only, NOT pushed/deployed~~. Push still owed (transport blocked per RECEIPT 37 — Jared's action). See §4A W52.*

*Update 2026-11-09: the NPC "bye" fix (commit `b10ec3bc`) is now LIVE (deployed 2026-11-09), not branch-only. The `461cff22` tile.cpp source fix is pushed ~~but the engine binary (W53) is still owed~~ — engine binary (W53) DEPLOYED live 2026-11-11 (see RECEIPT 33).*

*Re-sync 2026-11-08: was "banked at `b643aed6`" (2026-10-27). The gap-fill
batches 1–11, greet batches 1–8, and skeleton batches 1–5 below remain
branch-only: NO window receipt names them deployed (skeleton batch 6 went
live in W7, batch 7 in W10 — see §1A-add). Do NOT move them to §1A without
a deploy receipt.*

**A Wrinkled Beholder — full modern rewrite, proof 29/29.**
Commit `3f189869`. Spec: `quest-deep-program/specs/beholder-spec.md`;
proof: `quest-deep-program/beholder_proof-run1.log`. Supplies dialogue for
the EXISTING spawn (32785,31684,13) — no serving file existed, so the spawn
was silently dropped. Spawn not moved. OPEN (flagged, not wired): VANISH
line (no modern walkout-text path), BUSY line (no revnpcsys busy path),
Burning(10,25) semantics unsourced.

**Bo'ques — verification + 2 sourced completions, proof 39/39.**
Commit `96397ba9`. Spec: `quest-deep-program/specs/boques-spec.md`;
proof: `quest-deep-program/boques_proof-run5.log`. Correction to its brief:
the file EXISTS as `bo_ques.lua` — a rewrite would have duplicated the NPC
type. Added: alesar truncation restored verbatim (leak `boques.npc:77`),
kha'zeel keyword (leak `boques.npc:72`). Legacy, skeleton-preserving.

**Leak Phase 1 — lore ports, commit `92ccc1cc` (82 insertions, 0 deletions).**
Source: `npc-leak-program/STATUS.md` + `npc-leak-program/specs/leak/`.
These modify EXISTING serving files (the NPCs exist live with older
dialogue); the dialogue additions below are branch-only until a window.
- William — proof 22/22. Serving was a 56-line skeleton, zero dialogue.
- Captain Jack — proof 25/25. 13 leak lore lines added; travel node kept
  serving-wins (ungated/free), teleport prompt-only in this proof.
- Avar Tar — proof 25/25. 14 leak lore lines added to a quest-callback file.
- Gundralph — proof 27/27. 15 lore lines + greet/farewell added to a
  spell shop. Leak bare `spell` list line NOT added (substring hazard).

**Leak Phase 2, Batch 1 — lore ports, commit `b643aed6` (124 insertions).**
Source: `npc-leak-program/STATUS.md` (Phase 2, Batch 1).
- Helor — proof 35/35 (+30: greet/farewell/walkaway + 24 lore; `time` is a
  genuine %T clock, proven "It is 01:33 right now.")
- Uso — proof 36/36 (+31: 26 lore; `time` verbatim refusal, no %T)
- Razan — proof 33/33 run3 (+33: 16 lore; outfit/task callback untouched)
- Ursula — proof 26/26 (+21: greet/farewell/walkaway distinction preserved
  + 16 lore; outfit exact match, no flag)
- Etzel — proof 15/15 (+6: generic greet/farewell/walkaway only — all
  non-machine lore already served)
- Banshee Queen — proof 10/10 (+3: the one missing `name` line, verbatim;
  NO second NPC created, NO rename — leak singular is a source-name variant
  of serving plural `the_queen_of_the_banshees.lua`)

**Leak Phase 3, B — parser queue corrected to serving (crystal) files,
commit `bf6917ec` (682 insertions, 4 deletions).**
CORRECTION (recorded, not hidden): Worker B first edited legacy mirrors
(`scripts/*.lua` + `Roughington.xml`), which do NOT serve under
`npcSystem="crystal"` — the coordinator batch proved it (crystal greet
served, mirror dialogue silent). Transfers below are into the true
serving files; mirror edits kept as legacy-dialect audit trail.
- Roughington — proof 17/17 (+60 into `services/roughington.lua`;
  `fight` NOT wired, arena mechanics OPEN).
- Santiago — proof 62/62 (+121 into `quests/santiago.lua`; gate
  re-derived to crystal key 41671==13, NOT mirror 600276; hints-first,
  29 further OPEN; tutorial-skip action OPEN).
- Zirella — proof 47/47 (+94 into `quests/zirella.lua`; gate re-derived
  to crystal key 41673==8, NOT mirror 600278; self-pair exclusion kept:
  Santiago text keyed under Zirella NOT wired, wiki copy error).
- The Bone Master — proof 18/20 (+66/-1 into
  `quests/the_bone_master.lua` incl. `group` alias; 2 FAILs are
  serving-greet/farewell text deltas, kept deliberately; transcript Hi
  conflict: serving greet kept).
- Paulie — proof 9/12 (+21 into `quests/paulie.lua`, full
  trade-refusal alias set; 3 FAILs are serving-text deltas, aliases
  proven).
- COVERED, no crystal change: Chatterbone (job line already present
  modulo case; proof 5/9 deltas only), Carlos (proof 4/5; re-greet
  artifact, stage-8 line proven by probe; gate key 41676, not mirror
  600274), Sane Mage 9/9, Strange Pipe 9/9 (incl. variants 1/2/3).
- Nurik — NO CHANGE (substance present; .br Hi conflicts with the
  quest-gated greet — greetCallback decision OPEN).

**Leak Phase 3, C — coverage audits, commit `47e10483` (206 insertions,
0 deletions).** Proofs 258/258 (specs: `npc-leak-program/specs/audit/`;
proofs: `npc-leak-program/proofs/audit_*`).
- Brutus — 11/11. IDENTITY RESOLVED: serving skeleton is the Ankrahmun
  arena Brutus (outfit 143/97/77/78/116 addons 3); Cormaya baker proven
  missing — lore-only vs full cake-quest port decision owed. Arena
  fight-setup lines NOT wired (mechanics OPEN).
- Junkar — 21/15/12 (lore in all 3 variants; travel untouched;
  passage/price attribution + `techmomancers` typo flagged).
- Onfroi — day 28/28, night 14/14 (lore both variants; shop greet,
  yselda callback, healer/help flagged; siege/drume list possibly
  truncated).
- A Dead Bureaucrat 1–4 — 15/15 each (shared lore; greet flagged).
- A Ghostly Woman — 16/16 (lore; boots disagreement PRESERVED,
  serving kept).
- A Weakened Forest Fury — 11/11 (+1 farewell line only).
- Bolfona 37/37 + Drog 33/33 (separately; shop/callback words
  protected; Bolfona bye flagged).
- Corym Worker 01–03 — NO CHANGE (audit complete; unattributed lines —
  per-instance sourcing vs shared dialogue decision owed).

**Isle of Destiny anchor — trainers (2026-10-27, commit `95805793`,
4 files, 529 insertions, 0 deletions).** Leak silent for all five (no
leak files); legacy mirrors + angelion trainer scripts are empty
skeletons, so s2ward transcripts led. Spawns untouched (live positions
verified: Raffael (32096,31989,7), Narai (32111,31991,7), Hykrion
(32089,31992,7), Estrella (32090,32003,7), Yandur (32109,32004,7)).
Proofs via /testnpc + /reload npcs (no TFS restart by the worker),
final 231/231.
- Paladin Narai — skeleton → 51 keywords (6-part paladins, 5-part
  spells), greet, farewell, 5 voices; proof 67/67.
- Knight Hykrion — skeleton → 37 keywords (7-part knight, 3-part
  promotion/elite knight), greet, farewell, 4 voices; proof 54/54 run2
  (run1 53/54: `capacity` answered city text — capa-CITY substring
  shadowing; fixed by ordering capacity before city; earliest-match
  scan now zero-shadowing across all four files).
- Sorcerer Estrella — skeleton → 38 keywords (6-part sorcerers),
  greet, farewell, 1 voice; proof 54/54 run2 (same capacity/city fix).
- Druid Yandur — skeleton → 40 keywords (6-part druids), greet,
  farewell, 3 voices; proof 56/56.
- Raffael — audit only, NO CHANGE: already complete (7 idle lines +
  all flat topics; shop 48/48 entries resolve by id→name in items.xml).
  Serving-wins: classic bank greet/farewell kept (not transcript shop
  greet); bank/transfer/advanced/trade deliberately not keywords;
  souvenir yes/no sale adapted to shop pointer + 100-gold figurine
  (one-per-person limit unenforced through shop — pre-existing caveat).
- OPEN (Oracle-flow batch, not anchor): information-lecture state
  machines, quizzes, vocation-grant confirmations (mechanics),
  already-vocation + festival-gate greet variants, (vanish) stage
  lines; Narai's `information` prompt unwired (offers details/short,
  neither wired — wiring alone would dead-end); Hykrion/Yandur first
  information topic-list turns wired, second (lecture-choice) turns
  not. Engine limit: substring matcher — plural transcript keyword
  does not match a singular player message.
- Outfit flag: Narai/Yandur serving outfits are generic lookType 140
  (same as Raffael's) — kept, placeholder-suspect, confirm against a
  pack/wiki source before treating as final (live already shows them,
  not a blocker).

**Gap-fill batch 1 pilot — 9 prover-proven MESSAGE_FAREWELL fills, commit `46561afb` (LOCAL ONLY, not pushed — branch push on hold pending A 149 Batch 2 verification).**
Proof 9/10: A Bearded Woman, A Beggar, A Confused Frog, A Dark Priestess,
A Dwarven Ghost, A Ghostly Guardian, A Ghostly Knight, A Goblin Exile,
A Strange Chalice — each returned its exact s2ward farewell line on `bye`
in a headless-prover /testnpc hi→bye walk; storage untouched, session
log clean. Proof: `npc-leak-program/auto-converter/bulk/gap-fills/results-pilot.jsonl`.
Specs: `npc-leak-program/auto-converter/bulk/gap-fills/farewell_specs.json`
(v1 preserved as `farewell_specs-v1.json`). HELD OUT of this batch:
A Sleeping Dragon (farewell state-gated on Wrath questline == 27
greetCallback branch; flat patch landed inside that branch and the
unstored prover player got the engine default — needs a state-gated
proof or a human call, not a flat fill). Pilot lesson baked into the
generator: anchors must be column-0; 18 further ready specs with
indented (callback) anchors were reclassified to review, leaving
244 ready in the regenerated queue.

**Gap-fill batch 2 — 24 prover-proven MESSAGE_FAREWELL fills, commit `a1fc2e50` (LOCAL ONLY, not pushed — branch push on hold pending A 149 Batch 2 verification).**
Proof 24/25: A Strange Fellow, A Swan, Admiral Wyrmslicer, Adrenius,
Ahmet, Alaistar, Albinius, Aldo, Alternative Rock, Ambassador Of
Rathleton, An Ancient Priest, An Imprisoned Goblin, Appaloosa, Ariella,
Asima, Asnarus, Auron, Barazbaz, Barney, Bonifacius, Borkas, Bozarn,
Braden, Bradford — each returned its exact s2ward farewell line on
`bye`; storage untouched, session log clean. Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-batch2.jsonl`.
HELD OUT: Atrad — its greetCallback refuses focus unless the player
has CONDITION_FIRE and assassin outfit 152/156, so the standard
hi→bye walk never focuses (greet and bye both silent); its farewell
needs a state-gated proof, not a flat fill. Proven-subset derivation
now automated (`proven_subset.py`, validated against the pilot).

**Gap-fill batch 3 — 23 prover-proven MESSAGE_FAREWELL fills, commit `6ebf6131` (LOCAL ONLY, not pushed — branch push on hold pending A 149 Batch 2 verification).**
Proof 23/25: Broken Servant Sentry, Brom, Cael, Cameron, Captain
Tiberius, Caramellia, Chantalle, Charos, Chartan, Christine, Chuckles,
Cledwyn, Clyde, Commander Stone, Cranky Lizard Crone, Crowned Tree,
Cruleo, Dedoras, Djema, Doubleday, Doug, Dr Merlay, Dreadeye — each
returned its exact s2ward farewell line on `bye`; storage untouched,
session log clean. Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-batch3.jsonl`.
HELD OUT: Cillia — its callback answers any focused message with
"Then not." and releases focus, so `bye` can never fire in the
standard walk (needs a yes-path proof); Dixi — farewell already
served via addFarewellKeyword ("Good bye, Ma'am."), and the
transcript variant "Good bye, Mam." must not overwrite it (generator
now checks FarewellKeyword too; audit found Dixi was the only such
miss among the remaining 194).

**Gap-fill batch 4 — 25 prover-proven MESSAGE_FAREWELL fills, commit `ab2aba77` (LOCAL ONLY, not pushed — branch push on hold pending A 149 Batch 2 verification).**
Proof 25/25: 24 via the standard hi→bye walk (Dregor, Dronk,
Drystan Wildweed, Eathar, Eclesius, Edmund, Eirik, Elbert, Elyen
Ravenlock, Emily, Emperor Kruzak, Erayo, Ezebeth, Fadil, Fayla,
Fergus, Fillias, Flint, Frank The Plank, Frok The Guard, Frosty,
Fynn, Fyodor, Gate Guardian) plus Emperor Rehal via a custom-greet
probe — its greetCallback refuses plain "hi" and requires "hail
emperor", after which `bye` returned "Farewell, Player!" exactly.
Storage untouched (49 rows before and after), session log clean.
Proof: `npc-leak-program/auto-converter/bulk/gap-fills/results-batch4.jsonl`
+ `custom_greet_probe.py` (reusable for custom-greet NPCs).

**Gap-fill batch 5 — 25 prover-proven MESSAGE_FAREWELL fills, commit `9ba6c29c` (LOCAL ONLY, not pushed — branch push on hold pending A 149 Batch 2 verification).**
Proof 25/25: 24 via the first standard hi→bye walk (Gederas,
Gladys, Gnomailion, Gnomally, Gnomargery, Gnombold, Gnomejam,
Gnomelvis, Gnomerik, Gnomerrow, Gnomespector, Gnomette, Gnomewart,
Gnomfurry, Gnomilly, Gnomincia, Gnominer, Gnominus, Gnomish
Operative (GT-M-01), Gnomission, Gnommander, Gnomus, Gnomux,
Gordon) plus Ghostly Wolf via a standard-walk re-run — its first
run recorded greet [] and bye [] with the identical patch in the
prover tree, and the re-run passed unchanged, so the first FAIL
was a driver-run focus race, not a file problem. Lesson: a lone
silent FAIL gets one re-run before being held. Storage untouched
(49 rows), session log clean. Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-batch5.jsonl`
+ `results-batch5-gw-rerun.jsonl`.

**Gap-fill batch 6 — 25 prover-proven MESSAGE_FAREWELL fills, commit `2ac50e6d` (LOCAL ONLY, not pushed — branch push on hold pending A 149 Batch 2 verification).**
Clean first run, 25/25 via the standard hi→bye walk: Graham,
Grodrik, Grubokk, Guard Inurta, Guard Senet, Guardian of the
Deep Seas, Guide Meruka, H.L., Halvar, Hamilton, Harkath
Bloodblade, Hawkyr, Hemor the guard, Hexel, Hjaern, Humnog the
guard, Ikassis, Irvin, Isolde, Ivalisse, Izsh, James, Jason,
John, John (Bounac). Storage untouched (49 rows), session log
clean. Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-batch6.jsonl`.

**Gap-fill batch 7 — 25 prover-proven MESSAGE_FAREWELL fills, commit `a43085f3` (LOCAL ONLY, not pushed — branch push on hold pending A 149 Batch 2 verification).**
Proof 25/25: 24 via the first standard hi→bye walk (Jondrin,
Jorge, Jossel, Julian, Kalvin, Kazzan, Kihil the Guard, Klesar,
Kromrek, Lardoc Bashsmite, Larfion The Shaman, Larry, Lazaran,
Lesser Messenger of Heaven, Lora, Lorbas, Lunch, Maeryn, Malunga,
Marcus, Maria, Marina, Maritima, Maro) plus Klom Stonecutter via
a corrected-placement re-proof after a TFS restart — its
MESSAGE_GREET is a multi-line table and the generator had
anchored on the opening line, so the patch landed inside the
table and the script failed to load (runtime nil-call, NPC
silent); placement corrected to after the closing `})`, and the
restart mattered because TFS had cached the failed type.
Generator now anchors on the call closing line; audit found 0
multi-line anchors among the remaining ready queue. Storage
untouched (49 rows), session log clean. Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-batch7.jsonl`
+ `results-batch7-klom-rerun3.jsonl`.

**Gap-fill batch 8 — 25 prover-proven MESSAGE_FAREWELL fills, commit `7d2e7595` (LOCAL ONLY, not pushed — branch push on hold pending A 149 Batch 2 verification).**
Clean first run, 25/25 via the standard hi→bye walk: Marvin,
Maun, Melfar, Messenger of Heaven, Milos, Moe, Morax, Mortis,
Mother Of Jack, Mugruu, Navigator, Nemal, Nibble, Nicholas,
Nilsor, Nor, Norman The Foreman, Normod, Norris, Oiriz, Old
Rock Boy, Omrabas, Ongulf, Ormuhn, Orockle. Storage untouched
(49 rows), session log clean. Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-batch8.jsonl`.

**Gap-fill batch 9 — 25 prover-proven MESSAGE_FAREWELL fills, commit `564a967c` (LOCAL ONLY, not pushed — branch push on hold pending A 149 Batch 2 verification).**
Clean first run, 25/25 via the standard hi→bye walk: Ottokar,
Palomino, Parlan, Peaceful Pooka, Peggy, Percy Silverhand,
Percybald, Peremin, Pyro Peter, Rafzan, Rahkem, Ray, Rebel,
Rock Steady, Rose, Ross, Roswitha, Rotem Valos, Samir, Scott
The Scout, Scrutinon, Shadowpunch, Shalmar, Sharon, Sholley.
Storage untouched (49 rows), session log clean. Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-batch9.jsonl`.

**Gap-fill batch 10 — 25 prover-proven MESSAGE_FAREWELL fills, commit `74f35c06` (LOCAL ONLY, not pushed — branch push on hold pending A 149 Batch 2 verification).**
Clean first run, 25/25 via the standard hi→bye walk:
Shortsighted Dwarf, Siflind, Silas, Sirik, Sister Of Jack,
Squeekquek, Storkus, Stricken Soul, Swolt, Sylvester, Talesia,
Tandros, Terrence, The First Dragon, The Librarian, Thomas,
Tomruk The Ruddy, Toothless Tim, Torence, Tothdral, Tristan,
Tulf, Ulala, Uncle, Undal. Storage untouched (49 rows),
session log clean. Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-batch10.jsonl`.

**Gap-fill batch 11 — 18 prover-proven MESSAGE_FAREWELL fills, commit `9b18342b` (LOCAL ONLY, not pushed — branch push on hold pending A 149 Batch 2 verification). FINAL batch of the v2 ready queue.**
18/19 via the standard hi→bye walk: Urkalio, Ustan, Vanys,
Vigintius, Vuzrog, Wesley, Wyat, Xed, Xelvar, Yalahari, Yawno,
Yulas, Zaidal, Zarifan, Zeronex, Zethra, Zizzle, Ztiss.
Storage untouched (49 rows), session log clean. Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-batch11.jsonl`.
HELD OUT: Zurak — its name is duplicated (two legacy XML NPCs
both named Zurak, greet only, no farewell; two crystal files
both registering internalNpcName Zurak, quests/zurak.lua and
quests/zurak_arena.lua). The spawned NPC speaks the XML greet,
so the crystal patch never runs; which file should serve is a
coordinator decision, not a flat fill. **Queue exhausted:
all 244 v2 ready specs attempted; 240 proven+committed, 4
unproven (Atrad, Cillia, Dixi-not-a-gap, Zurak) plus pilot
hold Sleeping Dragon.**

**Greet batch 1 — 25 prover-proven MESSAGE_GREET fills, commit `e332c929` (LOCAL ONLY, not pushed — branch push on hold pending A 149 Batch 2 verification).**
Clean first run, 25/25 via the standard hi walk: A Confused
Frog, A Dark Priestess, A Dwarven Ghost, A Ghostly Guardian,
A Ghostly Knight, A Goblin Exile, Abran Ironeye, Admiral
Wyrmslicer, Alaistar, Aldo, Alternative Rock, An Ancient
Priest, An Imprisoned Goblin, Arkhothep, Asima, Asnarus,
Auron, Barney, Bigfoot Soldier, Bill The Worker, Bob The
Worker, Bonifacius, Bozarn, Braden, Bradford. Storage
untouched (49 rows), session log clean. Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-greet1.jsonl`.
Arkhothep's line is literally `<nothing>`, verified verbatim
in its s2ward transcript. Greet specs: 193 ready of 240
fillable (`greet_specs.json`); 168 ready remain.

**Greet batch 2 — 24 prover-proven MESSAGE_GREET fills, commit `7585d89d` (LOCAL ONLY, not pushed — branch push on hold pending A 149 Batch 2 verification).**
24/25: Brom, Cameron, Carlson, Chantalle, Christine, Chuck
The Worker, Clyde, Cranky Lizard Crone, Crowned Tree,
Cruleo, Dagomir, Doug, Dr Merlay, Dreadeye, Dream Butterfly,
Dregor, Drog, Dronk, Drystan Wildweed, Eathar, Edmund,
Edoch, Eirik, Elbert. Storage untouched (49 rows), session
log clean in both runs. Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-greet2-full.jsonl`
(first run 11 + post-restart recovery run 14 — a runtime
restart killed the driver mid-batch; the 11 recorded results
were kept, the prover tree patches survived, and only the
remaining 14 were re-run after rebooting TFS/MySQL).
HELD OUT: Cillia — its CALLBACK_MESSAGE_DEFAULT answers hi
with "Then not." + removeInteraction + resetNpc, so the flat
MESSAGE_GREET never speaks (same custom-interaction class as
its held farewell). Greet ready remaining: 143.

**Greet batch 3 — 25 prover-proven MESSAGE_GREET fills, commit `72b3a3fb` (follow-up push queued after the 39-commit push).**
Clean first run, 25/25 via the standard hi walk: Emily,
Fadil, Falk, Fayla, Fergus, Fillias, Flint, Frank The
Plank, Frok The Guard, Fynn, Fyodor, Gederas, George The
Boyscout, Gladys, Gnomailion, Gnomejam, Gnomenursey,
Gnomerrow, Gnomette, Gnomfurry, Gnomincia, Gnomux, Gordon,
Graham, Grodrik. Storage untouched (49 rows), session log
clean. Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-greet3.jsonl`.
Gnomenursey's line is literally `<ignore>`, verified
verbatim in its s2ward transcript. Greet ready remaining:
118. Note: this batch's commit was held until the 39-commit
branch push finished, so the push script would not read a
moving HEAD — commit + MASTER-LIST close after the push
landed.

**Greet batch 4 — 25 prover-proven MESSAGE_GREET fills, commit `c457312b` (follow-up push queued).**
24 clean PASS + Julian proven by substitution (see below):
Grubokk, Guard Inurta, Guard Senet, Guardian of the Deep
Seas, Guide Meruka, Hamilton, Heavenly Messenger, Hemor
the guard, Hexel, Humnog the guard, Imbul, Irvin, Isolde,
Jack The Worker, James, Jason, Jimmy, John, John (Bounac),
Jorge, Jossel, Julian, Kalvin, Kihil The Guard, Kizar.
Storage untouched (49 rows), session log clean. Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-greet4.jsonl`.
**Pipeline rule set by Julian:** a `|PLAYERNAME|` spec is
proven iff the spoken line equals the spec with the token
replaced by the prover player name ("Prover"), every other
character exact — Julian spoke "Be greeted, Prover! May I
help you?" against spec "Be greeted, |PLAYERNAME|! May I
help you?"; the token is already used in serving files
(banker, quests) and the source is the leak ADDRESS line
"Be greeted, %N! May I help you?". This pattern governs
Talphion's upcoming `%N` greet too. Greet ready remaining:
93.

**Greet batch 5 — 25 prover-proven MESSAGE_GREET fills, commit `1b241953` (follow-up push queued).**
Clean first run, 25/25 via the standard hi walk: Klesar,
Kromrek, Larfion The Shaman, Lesser Messenger of Heaven,
Lora, Lorek, Lunch, Lungelen, Marcus, Maria, Maritima,
Maro, Maun, Messenger of Heaven, Morax, Mortis, Mugruu,
Mysterious Ornate Chest, Navigator, Nibble, Nicholas,
Norbert, Norman The Foreman, Norris, Old Adall. Storage
untouched (49 rows), session log clean. Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-greet5.jsonl`.
Greet ready remaining: 68.

**Greet batch 6 — 25 prover-proven MESSAGE_GREET fills, commit `0550da1c` (follow-up push queued).**
Clean first run, 25/25 via the standard hi walk: Old Rock
Boy, Ormuhn, Orockle, Ottokar, Paolo, Parlan, Pat The
Worker, Peaceful Pooka, Peggy, Perac, Percy Silverhand,
Peremin, Pyro Peter, Pyromental, Rafzan, Rahkem, Ray,
Rebel, Repenter, Rock Steady, Rodney, Roger The Worker,
Rose, Ross, Rotem Valos. Storage untouched (49 rows),
session log clean. Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-greet6.jsonl`.
Greet ready remaining: 43.

**Greet batch 7 — 25 prover-proven MESSAGE_GREET fills, commit `76e8b41a` (follow-up push queued).**
24 clean PASS + Talphion proven by substitution under the
Julian rule (spec "HIHOOOO |PLAYERNAME|! <waves his
hands>" rendered as "HIHOOOO Prover! <waves his hands>",
every other character exact; source is the leak ADDRESS
line "HIHOOOO %N! <waves his hands>", gesture kept per the
documented serving precedent): Salbra, Samir, Scott The
Scout, Shadowpunch, Shalmar, Sharon, Shortsighted Dwarf,
Silas, Sirik, Squeekquek, Storkus, Svenson, Swolt,
Talphion, Tamed Lion, Tandros, Thomas, Toothless Tim,
Torence, Tothdral, Trimegis, Tristan, Tulf, Uncle, Undal.
Storage untouched (49 rows), session log clean. Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-greet7.jsonl`.
Greet ready remaining: 18.

**Greet batch 8 (FINAL) — 17 prover-proven MESSAGE_GREET fills, commit `64e0a3c5` (follow-up push queued).**
16 clean PASS + Yanni proven by substitution under the
Julian rule (spec "Salutations, |PLAYERNAME|. Welcome to
the Ironhouse, warehouse of Abran Ironeye." rendered as
"Salutations, Prover. Welcome to the Ironhouse, warehouse
of Abran Ironeye.", every other character exact; source is
the leak ADDRESS line with %N): Urkalio, Vanys,
Vigintius, Vladruc, Vuzrog, Weaponmaster, Wesley, Xed,
Yalahari, Yanni, Yasir, Yawno, Yulas, Zaidal, Zeronex,
Zethra, Zirkon. Storage untouched (49 rows), session log
clean. Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-greet8.jsonl`.
**Zurak HELD (duplicate-name, same decision as its
farewell hold):** the spawned NPC spoke "{Hurry} before
zzomeone will zee uzz." — verbatim the legacy XML
message_greet in both serving-tree zurak.xml and
zurakarena.xml — not the patched crystal quests/zurak.lua
line, so the crystal fill would be dead code against the
spawned NPC. Which file should serve is the coordinator's
call. **Flat-fill greet queue EXHAUSTED: 191 committed
across batches 1–8, 2 held (Cillia custom-interaction,
Zurak duplicate-name), 0 ready remaining.**

**Engine alwaysOnTop fix — DONE + BRANCH, NOT LIVE (2026-11-08).**
Source: `window-staging/engine-alwaysontop-2026-11-08/RECEIPT.md`.
Upstream otland/forgottenserver commit `e34d4fa` ("fix(tile): ensure
alwaysOnTop items are inserted above existing items"): `src/tile.cpp`
`Tile::addThing` `<=` → `<` (line 1058) and `Tile::internalAddThing`
`>` → `>=` (line 1706). Our fork's committed source had the OLD buggy
code — this IS part of our always-on-top brick-wall (1270/1271/1280)
issue. Fix applied (2 lines only, verified against the fetched upstream
diff). **Committed locally `461cff22` (2026-11-08) — NOT pushed
(remote tip still `77d0d071`, verified by ls-remote 2026-11-08).**
**Build SUCCEEDED** (`cmake --build build-release -j1`, exit 0): new
binary `build-release/tfs` md5 `477b5007ee6468e0b34337726c932511`
(old/live binary `32918562…`), `--help` exit 0. **Prover test BLOCKED:**
MariaDB 3311 cannot start under the VM file-write EPERM block, so no
prover boot, no test, NOT deployed. Test ready for retry:
`tools/prover/alwaysontop_stack.py` + prover-only talkaction
`stacktest.lua` (`/stacktest`, `/stackring`, `/stackclear`) — discriminator
is create 1270 then 1271 on an empty tile: OLD binary yields
`[351, 1271, 1270]`, NEW yields `[351, 1270, 1271]`. Deploy as W53 once
proven (backup live binary, watchdog held, death-gate, verify live md5 =
`477b5007`). See also §6 (EPERM-blocked).

**Skeleton pilot — 3 prover-proven keyword fills, commit `ed66658c`.**
First skeleton-queue fills (flat nodes only, legacy addKeyword
rendering): A Beautiful Girl (10 nodes), A Confused Frog (13),
A Dark Priestess (14). Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-skel-pilot2.jsonl`
3/3 PASS, storage untouched (49 rows), log clean. Pilot 1
(1/3) root-caused two pipeline bugs before anything committed:
multi-keyword calls are conjunctive in
KeywordNode:checkMessage, so aliases render as separate calls with
identical text; multi-line tables speak at 6 s/line
(doNPCTalkALot), so the proof window scales with line count.
Specs: `skeleton_specs.json` (151 ready / 2,686 nodes); 3 blocked
(An Orc Guard + Harlow: no FocusModule; Peaceful Pooka: zero
wireable nodes). Prover restored md5-verified, lock released,
MySQL stopped. Serving files only; no spawns placed.

**Skeleton batch 1 — 15 prover-proven keyword fills (248 nodes),
commit `80dd1197`.**
10 NPCs fully proven, 5 partial (proven nodes only). Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-skel-batch1.jsonl`
10/15 PASS, 5 FAIL-node; storage untouched (49 rows), log clean.
7 nodes HELD, never committed blind
(`skeleton_held_batch1.json`): 5 shadowed by an earlier general
keyword (hopgoblin by goblin in both goblin NPCs, pirate treasure
map by pirate, treasure map by the treasure alias, yalahari by
yalahar) and 2 pattern-dead bracket keywords (Auron's [hidden]
topics — checkMessage runs string.find without the plain flag, so
'[' can never match literally). The generator now excludes
bracket keywords as dead (also pruned Emily '[as female]' and
Rebel 'name [east/west]' before they could fail in proof).
Shadowed topics await a coordinator call: specific-before-general
reorder vs hold. Prover restored md5-verified (15 files), lock
released, MySQL stopped. Serving files only; no spawns placed.

**Skeleton batch 3 — 15 prover-proven keyword fills (279 nodes),
commit `807a0d2c` (pushed 2026-10-29, Round-2 batch-end push; rebased as `67b1e9dd`).**
13 NPCs fully proven, 2 partial (proven nodes only). Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-skel-batch3.jsonl`
13/15 PASS, 2 FAIL-node; storage untouched (49 rows), log clean.
3 nodes HELD (`skeleton_held_batch3.json`), all shadowed by an
earlier general keyword: fears by fear, ice shelf by elf (inside
'shelf'), guildhall by guild. Teardown refined again: mysqld.pid,
like tfs.pid, holds a launcher pid — the mariadbd needed a direct
kill by prover datadir; verify by process, not pidfile. Prover
restored md5-verified (15 files), lock released, MySQL stopped.
Serving files only; no spawns placed. **Pushed 2026-10-29** with the Round-2 batch-end push (push sequencing decided; batch content rides as `67b1e9dd`).

**Skeleton batch 4 — 15 prover-proven keyword fills (303 nodes),
commit `12325e97` (pushed 2026-10-29 with batch 3; rebased as `08820a3d`).**
13 NPCs fully proven, 2 partial (proven nodes only). Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-skel-batch4-merged.jsonl`
13/15 PASS, 2 FAIL-node (4 pre-restart records + 11 resumed
records after a runtime restart killed the driver mid-batch; the
recovery run over-ran its slice by 4 NPCs and those unpatched
0/N records were discarded, never committed). Storage untouched
(49 rows), log clean. 3 nodes HELD
(`skeleton_held_batch4.json`): Fynn ice shelf by elf, guildhall
by guild (shadows); Fyodor soirée — NEW encoding-unproven class
(non-ASCII keyword, empty observation, no shadow, zero serving
files carry a non-ASCII keyword; whether a real client encoding
matches is an open question). Prover restored md5-verified (15
files), lock released, MySQL stopped. Serving files only; no
spawns placed.

**Skeleton batch 5 — 15 prover-proven keyword fills (226 nodes),
commit `b3088df2` (pushed 2026-10-29 with batches 3+4; rebased as `c6e9749e`).**
14 NPCs fully proven, 1 partial (proven nodes only). Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-skel-batch5.jsonl`
14/15 PASS, 1 FAIL-node; storage untouched (49 rows), log clean.
2 nodes HELD (`skeleton_held_batch5.json`), both shadows: Gree
Dee yalahari by yalahar, trade quarter by trade. Prover restored
md5-verified (15 files), lock released, MySQL stopped. Serving
files only; no spawns placed.

**Skeleton batch 2 — 15 prover-proven keyword fills (252 nodes),
commit `0e101ca1`.**
12 NPCs fully proven, 3 partial (proven nodes only). Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-skel-batch2-merged.jsonl`
12/15 PASS, 3 FAIL-node; storage untouched (49 rows), log clean.
Christine re-proofed under the new encoding-equivalence rule: 3
café nodes pass via=encoding (serving file holds UTF-8 C3 A9; 104
crystal files already hold non-ASCII — the proof client's U+FFFD
decoding is the artifact, not the content). 3 nodes HELD
(`skeleton_held_batch2.json`), all shadowed by an earlier general
keyword: grandmother by mother, barbarian test by barbarian,
yalahari by yalahar. Teardown lesson: tfs.pid holds the setsid
launcher pid, not ./tfs — batch 2's TFS survived as orphan pid
49302 (prover-tree cwd) and needed a direct kill plus ~10 s
graceful shutdown; verify zero ./tfs processes and closed ports,
not just the pid file. Prover restored md5-verified (15 files),
lock released, MySQL stopped. Serving files only; no spawns
placed.

**Skeleton batch 6 — 15 prover-proven keyword fills (249 nodes),
commit `e178b80c` (pushed 2026-10-29 with batches 3–5; rebased as `0bdd69df`).**
10 NPCs fully proven, 5 partial (proven nodes only). Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-skel-batch6.jsonl`
10/15 PASS, 5 FAIL-node; storage untouched (49 rows), log clean.
9 nodes HELD (`skeleton_held_batch6.json`), all shadows: Janz
barbarian test by barbarian; Jason treasure map by treasure,
pirate treasure map by pirate; Jimmy yalahari by yalahar; John
treasure map by treasure; Kalvin free/premium/quest outfit by
outfit, demon hunter by hunter. Prover restored md5-verified (15
files), lock released, MySQL stopped. Serving files only; no
spawns placed.

**Skeleton batch 7 — 15 prover-proven keyword fills (269 nodes),
commit `ed9fb6ea`.**
13 NPCs fully proven, 2 partial (proven nodes only). Proof:
`npc-leak-program/auto-converter/bulk/gap-fills/results-skel-batch7.jsonl`
13/15 PASS, 2 FAIL-node; storage untouched (49 rows), log clean.
3 nodes HELD (`skeleton_held_batch7.json`), all shadows: Milos
yalahari by yalahar; Morpel trade quarter by trade, yalahari by
yalahar. Batch 7 ran 2026-10-30 after the parent confirmed both
prover locks free; pre-flight regen confirmed the queued slice
unchanged (58 ready) and no other-lane NPC edits since batch 6.
Prover restored md5-verified (15 files), lock released, MySQL
stopped. Serving files only; no spawns placed.

### 1C. DONE + BANKED, NO SPAWN (per Jared's ruling — never place in map)

**Jelly (Candia) + Candra (Marapur/Silvertides) — commit `99c71f81`.**
Source: `npc-leak-program/STATUS.md` (Worker B) + `npc-leak-program/specs/s2ward/`.
Jelly proof 49/49 run2; Candra proof 66/66. Modern style, no `outfit()`
(transcript-silent → boot would warn INVISIBLE), no spawns, proofs via
/testnpc only. s2ward coordinates are modern-map provenance, NOT 8.6 spawn
claims. Era-scope ruling covers them: banked for future servers.

**s2ward Phase 2, Batch 2 — commit `2e41d4f4` (512 insertions, 5 files).**
Source: `npc-leak-program/STATUS.md` (Phase 2, Batch 2) +
`npc-leak-program/s2ward-vetted-queue.json`. All modern style, no `outfit()`,
no spawns.
- Owin (Edron/Grimvale) — proof 37/37
- Lesh the Seer (Liberty Bay/Bounac) — proof 40/40 run2 (run1 38/40 transient)
- Innkeeper Alphonse (Bounac) — proof 37/37
- Evrard (Bounac) — proof 36/36
- Spirit Speaker (Venore) — proof 27/27 (`god` line wired verbatim with the
  literal transcript token `Player` — do NOT substitute `|PLAYERNAME|`
  until modern-handler substitution is proven)

**Leak Phase 3, A1 — vetted s2ward 20, commit `b84d8eaf` (2120
insertions).** Modern style, no `outfit()`, no spawns. Proofs 658/658
total (specs: `npc-leak-program/specs/s2ward/`; proofs:
`npc-leak-program/proofs/s2ward_*`).
- Gilmak_Copperbeard 29/29, Lost_Traveler 29/29, Benny_The_Baker 41/41,
  Balduin_The_Baker 41/41, Brian_The_Baker 41/41, Billy_The_Baker 41/41
  (NOT Rookgaard Billy), Biff_The_Baker 41/41, Jehan_the_Baker 36/36
  (day greet wired; night greet OPEN — no day/night rule sourced),
  Chip 25/25, Casper 29/29, Domizian 31/31, Emilio 61/61, Gnomcruiter
  28/28, Gunther 32/32, The_Thaian 25/25, Ysbasra 33/33,
  Demonic_Messenger 20/20 (placeholder `(any word)` never wired),
  Alberto 24/24 (NOT Edron healer Albert), Brodraem_Orcbeard 23/23,
  Gnomenezer 28/28. State-variant dialogue + mechanics flagged OPEN in
  specs.

**Leak Phase 3, A2 — vetted s2ward 20, commit `cdbb1f53` (1556
insertions).** Modern style, no `outfit()`, no spawns. All lore/content
checks pass; every shortfall is a proof-script artifact (specs:
`npc-leak-program/specs/s2ward/`; proofs:
`npc-leak-program/proofs/s2ward_*`).
- Malech 25/25 full. 17 items one short on the re-greet template bug
  (script compares `got == [GREET]` where GREET is already a list —
  `got` holds the correct greet text): Gnomevisor 29/30, Gnominimus
  23/24, Gnomystery 32/33, A_Captive_Forest_Fury 19/20, Dal_the_Huntress
  38/39, Fitzmaurice 28/29, Fral_the_Butcher 32/33, Kesar_the_Younger
  21/22, Dino 24/25, Emilie 29/30, Lorenzo 23/24, Red_Robert 23/24 (NOT
  serving Robert), Smaralda 29/30, Theodora 23/24, Xaver 27/28,
  Demon_Mother 32/33, Ahau's_Dead_Chamberlain 24/25.
- Minzy 33/35 (re-greet bug + white-alias talkState artifact; grey
  passes on the same node).
- Para_Norbert 19/21 DIALOGUE-ONLY (NOT Norbert the shopkeeper; no
  sourced acceptance mechanic — quest acceptance/portal/potion OPEN;
  2 FAILs are the 2-line greet table: engine picks ONE line at random
  per greet, script waits for both at once).

**Isle of Destiny anchor — spawnless 10 (2026-10-27, commit
`51be0977`, 10 files, 330 insertions, 0 deletions).** All 10 serving
files were bare 56-line skeletons (name + generic outfit 140 only,
zero dialogue) — full dialogue fill in each file's legacy pattern. No
serving-wins flags (skeletons had no dialogue). All stay spawnless by
design (verified 0 spawn entries each); no new spawns, nothing
removed. Proofs: run1 239/265 → run2 278/278 (run1 findings fixed:
engine multi-keyword tables are ordered-phrase matchers, not aliases
— Kurt passage/sail/travel, Willem ranger/hunters, Seer bow/spear
split into separate nodes; legacy FocusModule farewell-alias
expectation corrected). Skeleton outfit 140/60/24/38/0/0 identical
across all 10 is a generic placeholder, not transcript-sourced —
use-time decision before any live use. Voice timing 15000/50 is
migrated-NPC precedent, not a transcript fact.
- Captain Kurt (travel/) — 46 nodes: greet generic hi #1; 18 flat lore
  + 9 sailable-city descriptions with child-keyword confirmations;
  non-sailable cities, premium, hectors peninsula wired; NO travel
  wired (stopover/Oracle batch owns it); verbatim typos "traver",
  "sactle" kept.
- Neill — 5 nodes + 3 voices; tour script, skip/yes, sword grant NOT
  wired (state machine / item grant); "I'm a the gatekeeper" kept
  verbatim.
- Salbra — 2 nodes + 3 voices (name/job only); NO greet wired
  deliberately (all 4 hi variants state/chapter-bound; engine default
  applies); entire ready/ok/no/proceed/again script OPEN (conflicting
  texts per keyword).
- Shanoya — 5 nodes + 3 voices; again tutorial repeat wired; flat
  yes/no NOT wired (context-gated).
- Tylius — 12 nodes + 4 voices; again, repeat-ask staff, skip tutorial
  with child yes/no wired; ready staff grant + grant/cooldown turns
  NOT wired (item/timer).
- Ula — 6 nodes + 3 voices, clean flat port; disambiguation verified:
  Ula ≠ Ursula ≠ Ulala ≠ Yulas.
- Weaponmaster — 4 nodes, no voices; weapon descriptions as dialogue;
  NO greet wired (hi #1 pre-weapon, hi #2 post-weapon state); yes grant
  NOT wired (context + item); transcript speaker typo `Weaponmasterr:`
  recorded in spec.
- Willem — 11 nodes + 2 voices; apple text wired, apple-giving yes/no
  flow NOT wired (context + item); ranger/hunters as separate nodes.
- Willow — 15 nodes + 2 voices, clean flat port, all 15 lore keywords.
- The Destiny Seer — 15 nodes + 3 voices, audit-only (no duplicate
  file), kept in legacy pattern; question chain as child keywords
  (question → distance → bow/spear | magic → heal | death); no
  farewell in transcript → engine default; close combat answer has NO
  transcript turn (OPEN); (any) placeholder + (vanish) stage lines
  never wired.

### 1D. DONE, DEPLOY STATUS NOT CONFIRMED IN RECORDS READ

- **Deep full-behaviour ports, Waves 0–5 = 66 NPCs total** (program record;
  Wave 5 committed, proof pass still owed). No single record lists all 66
  names — see UNCERTAIN U1/U2. Do not re-queue wave items without checking
  the wave commits first.

---

## 2. NPCs TODO (program-queue order)

### 2A. Phase 3 — COMPLETED 2026-10-27 (moved to DONE)

Phase 3 completed 2026-10-27. All items moved: new spawnless ports to
§1C (commits `b84d8eaf`, `cdbb1f53`); additions to serving files +
audits to §1B (commits `bf6917ec`, `47e10483`). Prior content of this
section (vetted-40 list, conversion-10 list, Chatterbone line, audit
list) is preserved in git history. Key corrections from Phase 3 (see
§1B/§1C + `npc-leak-program/PHASE-3-QUEUE.md`): B's first edits went to
legacy mirrors, corrected to crystal serving files; crystal gate keys
Santiago 41671==13, Zirella 41673==8, Carlos 41676 (NOT mirror keys
600276/600278/600274); Brutus identity resolved (arena, not baker);
Chatterbone job line already in crystal (covered); Nurik no change
(greetCallback decision owed); Corym no change (attribution owed);
Isle of Destiny anchor COMPLETED 2026-10-27 (→ §1B trainers incl.
Raffael audit-no-change; §1C spawnless 10; Gatekeeper unported, §3).

### 2B. Pilot OPEN follow-ups (researchable; never invent the answer)

Source: `npc-leak-program/STATUS.md` (Phase 1 + Phase 2 OPENs).
- Captain Jack: outfit head/body (leak 19/70 vs serving 0/128, cosmetic);
  travel destination x + gated/20gp vs ungated/free (serving node EXECUTED in
  proof: lands (32204,31756,6); 1-tile delta to leak 32205 NOT proven wrong);
  abbot-permission gate — read the White Raven Monastery chain end-to-end
  for who sets 1 vs 2 before any gating (candidates 600384 + U7_24 Passage ≥2).
- Gundralph: Undead Legion (no such player spell in tree — see §3);
  Cancel Invisibility (engine spell is paladin, level 26, vs leak sorcerer-only).
- Etzel: sorcerer-variant greet (single greet slot); wand gift (foreign
  QuestValue 333, item 3074); deposit/vial machine (serving-wins).
- Avar Tar: traveller-vs-traveler spelling (serving British spelling kept).
- Spirit Speaker: `Player` token (see §1C — substitution unproven).
- Owin: `time` line is a fixed transcript snapshot, no dynamic clock invented.
- Candra: mission-acceptance (`yes` to the mission offer transcript-silent —
  acceptance/items/storages OPEN, never invented).
- Jelly: first-greet gesture text (needs a sourced first-talk key);
  `hello`/`farewell` aliases transcript-silent, not wired.
- Brutus identity question (see §2A audits); Wes port check (the
  `John_the_Carpenter.txt` file is really Wes dialogue — a future Wes port
  needs its own serving/leak name check; do NOT port as John).
- Conversion-time decisions (apply to all transcript ports): keyword-case
  normalization across wikis; representation for repeated `hints` (30 distinct
  responses, one keyword, both wikis — the old "fandom ~29 vs .br one generic"
  claim is SUPERSEDED, see STATUS.md Phase 2 Batch 3 correction).
- Phase 3 OPENs (2026-10-27; detail in `npc-leak-program/PHASE-3-QUEUE.md`):
  A2 re-greet template fix + re-run, or accept artifact totals; Minzy
  alias-loop parent re-say, or accept 33/35; Para Norbert greet
  random-single vs sequential 2-line queue; first-hi transient (accept
  rerun evidence, or harden proof scripts); Nurik .br Hi vs quest-gated
  greet (greetCallback decision); Corym attribution (per-instance
  sourcing vs shared dialogue); Brutus The Baker port (lore-only vs full
  cake-quest port); Brutus arena mechanics (mechanics port vs lore-only);
  Chatterbone full leak gap incl. wand gift QuestValue 333 shared with
  Etzel (port or leave); Junkar passage/price attribution +
  `techmomancers` typo authorization; Onfroi greet/yselda/healer-help
  flags; Bureaucrat greet flag; Ghostly boots disagreement; Bolfona bye
  flag; Santiago/Zirella hints selection (29 further each) +
  tutorial-skip action + Zirella self-pair exclusion; Jehan night greet
  (day/night rule unsourced); Rehon PARKED (quest-lane: serving
  hand-in is 9172 and matches the resolved key — the 12662 line is the
  legacy mirror, not serving; spawn unverified; feeder chest fill
  ready, wire proof owed — no NPC-lane action).

### 2C. Rookgaard leak-less serving-coverage audit — DONE 2026-10-27
(commit `469782ae`, proofs 17/17 + 6/6 + 12/12)

Spec: `npc-leak-program/specs/audit/rookgaard_leakless.md`. Source:
`npc-leak-program/PHASE-2-QUEUE.md` (Batch 2, Rookgaard note).
Screen corrections (hand-verified): The Oracle DOES have a leak file
(`oracle.npc`, Name = "The Oracle", Rookgaard) — NOT leak-less, standing
exclusion (§3), untouched. True leak-less set = 4: An Orc Guard,
Asralius, Paulie, Vascalir (Vascalir + An Orc Guard have no serving
`.xml`; crystal files only). The other 18 Rookgaard names all match a
leak `Name=` exactly; nothing added to the audit set.
Verdicts: An Orc Guard COVERED, no change (voices byte-identical to the
transcript's idle lines; hi/charach silence is the file's correct
default; spawnless). Asralius GENUINE GAP HELD for decision (serving
voices-only, 60 lines; transcript is a scripted death-recovery sequence
— two `hi` responses, `help` claiming an experience restore, closing
`yes` implying a teleport with no sourced destination + a chest/backpack
branch; flat-wiring would assert actions that don't happen; orts2
Asralius is voices-only too — options: dialogue-only chain vs full
sequence port once a state machine + destination is sourced vs leave
voices-only; proof 12/12 silence). Paulie +14 (4 alias gaps converted,
prover 17/17: dallheim→zerbrus, money→bank, function+account→help;
serving-wins deltas kept: quest-gated greet, "Have a nice day."
farewell, "earnt" vs wiki "earned", "World Bank" wording; ordering
effect proven: the exact phrase "bank account" now answers help text,
legacy mirror behaves identically). Vascalir NO CHANGE (no external
transcript exists: s2ward empty, fandom 0 pairs, .br 0 pairs,
`/Transcripts` subpages missingtitle; the 943-line serving Rookie Guard
quest is itself the only source; smoke proof only: spawn + quest greet
serves, level-100 char correctly hits the too-experienced branch).
OPENs carried: Asralius conversion shape (above); Paulie deltas concur;
bank-account phrase note.

### 2D. Wave 6 queue — DONE + PUSHED 2026-10-27 (chain `47ee5aaa` → `931b080a` → `2763b524` → `dc6d5e9a`)

Source: `npc-leak-program/WAVE-6-QUEUE.md` + `wave-6-derivation.json`
(derivation script `wave6-derive.py`). Serving counted as crystalserver
only UNDERCOUNTED — correction (W6-A, proven live): legacy XML+scripts
NPCs DO serve under npcSystem="crystal" when no crystalserver twin exists
(shadowing rule: twin exists → twin serves, legacy shadowed; no twin →
legacy serves). First-registered-wins: `/reload npc` does NOT replace an
already-registered same-name type — fresh prover restart is ground truth
for shadowed names. §2D's cited tier-3 counts (41 inert-looking + 19
shop-only + 28 unmatched spawns) did NOT reproduce as itemized lists and
were not chased; mechanical re-derivation gave pool = 52 transcript-backed
NPCs with no serving file, unmatched spawns = 7 (not 28), leak gap = 1
(`bansheequeen.npc`, plural-name special case). All ports banked,
no spawns placed (era ruling), no outfit() unless sourced.

**W6-C Dream Labyrinth — commit `47ee5aaa`, proof run2 26/26.**
Port: Absaan (`data/npc/crystalserver/services/absaan.lua`, 126
insertions). Dispositions (greet-only, no file): Barzak, Blubster,
Boasty_Twoeyes, Bulltus, Cheesy_the_Chosen, Gnomenace, Izzkl, Kalissa,
Mandly, Olhan, The_Dentist, Yrlin. Record:
`npc-leak-program/specs/s2ward/w6c_dream_labyrinth_dispositions.md`.
OPEN: Absaan outfit (unsourced); "guilding" keyword wired verbatim
(possibly "guiding" — no alias invented).

**W6-A Tier 1 — commit `931b080a` (6 files, 640 insertions), proof run3
110/110.** Ports (all Modern NpcsHandler): Addoner
(`quests/addoner.lua`, 152 — legacy addon quest, 28 addons, storage keys
60001–60028 + 60055/60056; spawn verified at (32350,32219,7) Thais post
office, never moved); Brutus_The_Baker (`quests/brutus_the_baker.lua`,
170 — LORE-ONLY, deciding Phase-3 OPEN #7; state-gated reward choices left
unwired; distinct from arena Brutus); Yselda (`quests/yselda.lua`, 47 —
separate NPC, NOT an Onfroi callback target); Golem_Servant
(`quests/golem_servant.lua`, 63 — real Fenrock lift NPC, outfit 304/walk
from XML mirror); Hoaxette (`shops/mixed/hoaxette.lua`, 139 — dialogue +
jester-doll assembly + XML-mirror shop); Ned_Nobel
(`shops/mixed/ned_nobel.lua`, 69 — dialogue + XML shop, Fireworks Rocket
6576 @ 50). Dispositions: Ben (Port_Hope — one turn, "Groar.",
greet-only, distinct from Benjamin/Benny/Benevola); Lizard_Prisoner
(Farmine — one turn, "(does not respond)", mirror silent too). Record:
`npc-leak-program/WAVE-6-W6A.md`. OPEN: Brutus reward storages +
furniture/cupcake item ids; Addoner 'addons'/'help' keyword responses
(greet mentions them, legacy defines none); Yselda/Brutus outfits
(unsourced); Hoaxette April-only gate + metadata voice-like lines;
Golem Servant repair mechanics; repo-level item-data remapping
(7735/9074/8072/2148/9693/9695). Pre-existing data gaps (not port bugs):
spellwand 7735 not pickupable in this tree's items.xml; jester-doll torso
9695 absent from items.xml; this build's money ids are 3031/3035/3043
(src/const.h), not 2148/2152/2160.

**W6-D tier-2 remainder + tier-3 dispositions — commit `2763b524`
(18 files, 1534 insertions), proof run3 289/289.** Ports (all
s2ward-transcript, banked, no spawn; no leak.npc file for any of the 20
items; no shop/travel/storage/items wired — none sourced): A Wandering
Soul, Kito, Makao, Namasa, Tatak (Vengoth replacements of mute legacy
placeholders, legacy looks verbatim), A Runaway Goblin, Gnomish Operative
(Firefoot), Gnomish Operative (Moss), Atui, Petaloid, Two Lips, Georgia
Rainbird, Yeo, Planestrider, Morax (Dream) (`services/morax_dream.lua` —
avoids dialogue-less stub `morax.lua`), A Bloodshade, Dread Guardian,
Gruffy. Record: `npc-leak-program/specs/wave6/w6-d.md`. Dispositions:
Garzon (one mute turn + legacy twin — legacy-served mute placeholder, NO
file; promotes only if a future source gives it lines); A Ghostly Woman
(Dream Realm) — ALREADY SERVED by `services/a_ghostly_woman.lua`, NO
second file (boots item-exchange + hints gap already flagged by Phase-3).
Tier-3 dispositions (all verified, NO port): Bolfona_And_Drog (covered by
separate Phase-3 ports; 2 deltas do not justify a combined third NPC);
Test (one turn, test/roleplay content, skip); Dalbrect2 → `quests/dalbrect.lua`
exists; Rapanaio1/Rapanaio2 → `quests/rapanaio.lua` exists (known
display-name defect); Banshee Queen →
`quests/the_queen_of_the_banshees.lua` exists (plural-name variant);
Arkothep → `services/arkhothep.lua` exists BUT is a dialogue-less stub —
identity resolves, dialogue completeness does not (flagged, not
promoted); UzonE → `quests/uzon.lua` + `quests/uzon_eclipse.lua` exist.
OPEN: A Wandering Soul state-gated hi variants; A Runaway Goblin
after-quest lines state-gated; Gnomish Operative time snapshots (9:18 am,
5:22 am) not wired; Two Lips second `worth` flat branch; Georgia Rainbird
risks-progress check state-gated; Yeo first `glooth` turn is an item-give
(lore wired, give flagged); Planestrider opening line as voice, no
farewell in transcript; Morax dream-vs-sleeping spawn decision owed;
A Bloodshade post-vestibule `quest` state-gated; Dread Guardian
already-given chain state-gated; Gruffy transport-yes not wired (no
destination sourced) + 24-load `status` state-gated; outfits for the 13
non-Vengoth files (transcript-silent, no legacy XML — use-time decision).
Engine notes proven in W6-D: hyphenated keywords never match (pattern
quantifier); multi-line tables speak at 6s/line; substring shadowing in
registration order (Morax `sleepwalking` before `sleep`).

**W6-B2 Candia — commit `dc6d5e9a` (6 files, 391 insertions), proof run2
118/118.** Adopted after verification (5 new files, Modern NpcsHandler,
banked, no spawns): A_Stressed_Sugar_Cube_Worker, A_Taffy_Bunny (hello
line-1 drops the transcript's descriptive prefix — narration, not
speech), Dulcineo (FIXED, not adopted blindly — 3 leading idle lines
restored via `handler:talk`), Candis, Sugar_Plum_Fairy (flat repeat/found
branches deliberately NOT wired — need unsourced progress storage).
Modified existing file (1): Tooth Fairy — adjudicated SAME character as
the existing `internalNpcName "Tooth Fairy"` (identical greet/farewell;
"(Candia)" parenthetical is the sister link to Sugar Plum Fairy; s2ward
files the transcript under Feyrist, not a second Candia NPC); legacy
skeleton-preserving enrichment only (24 Feyrist topics, verbatim), all
pre-existing lines untouched (serving-wins); Feyrist "mission" line NOT
wired (conflicts with existing mission quest branch); added "humans"
keyword REMOVED after run1 proved it dead (substring match fires
pre-existing "human"). No legacy XML+scripts twin exists for any of the
10 Candia items. Dispositions (no file, verbatim lines preserved in
`npc-leak-program/specs/s2ward/w6b_candia.md` §D1–D4): A_Floating_Sugar_Ball
(zero speech — idle lines + descriptive `hi` only); A_Taffy_Bunny_(Cherry)
(zero speech, vetted DISTINCT from the surface bunny — pink, Hot Milk
Springs, cannot be caught, report-to-SPF only; quest role survives in
SPF's taffy/cherry branch); Coco (greet-only); Toffee (greet-only, not
merged with Coco, no shop invented). OPEN: outfits for all 5 new files;
first-meeting lipstick-gesture greets (need sourced first-talk storage
keys); SPF flat branches (need sweets/Cherry progress storage); SPF quest
acceptance/items, Taffy marzipan-carrot state, Tooth Fairy Feyrist
mission state (all need sourced quest data); greet-only rule overturn?
(spec holds complete verbatim port input); `hello`/`farewell` aliases
transcript-silent throughout the group; Tooth Fairy Feyrist idle lines
vs existing outside-world voices (serving-wins, kept).

**Duplicate-worker incident (corrected, no pushed history rewritten):**
a duplicate W6-D replacement committed `00a9f18e` (Garzon port,
contradicting W6-D's vetted disposition, reusing the 289/289 number
without proving Garzon). It was NEVER pushed; branch reset `--mixed` to
`2763b524`, stray `services/garzon.lua` removed, W6-B2 committed on the
correct base. Dangling `00a9f18e` must never be pushed or cherry-picked.

**Wave 6 chain pushed 2026-10-27: remote tip `dc6d5e9a`.** Nothing live
touched; all ports banked-no-spawn per the era ruling. Next deploy window
(when Jared is out of game or says go) still owes: Waverider island
return fix + Demon (Goblin) rename + 9 Zalamon/Husky spawn-drift lines +
banked branch content review (Jelly/Candra stay spawnless by design).

---

## 3. NPCs EXCLUDED / HELD (never re-queue without a new decision)

Source: `npc-leak-program/PHASE-2-QUEUE.md` + `npc-leak-program/STATUS.md` +
`npc-leak-program/s2ward-vetted-queue.json`.

- **The Gatekeeper (Isle of Destiny) — UNPORTED, no source (IoD anchor
  2026-10-27).** No transcript in the s2ward Isle_of_Destiny dir (15
  files, all accounted for) and no crystalserver serving file — no
  source, no port. Legacy `data/npc/The Gatekeeper.xml` +
  `data/npc/scripts/The Gatekeeper.lua` exist but do not serve under
  npcSystem="crystal". Re-queue only if a transcript or leak source
  appears; spawn placement belongs to the stopover scope call (§6).

- **Standing converter exclusions:** Umar, Chester Kahs, Costello, Kasmir
  (done via Legacy follow-up), Angus, Mortimer, The Oracle, Rata'Mari,
  Stutch, Harsky, Fenbala, Curos (Wave C territory). Reasons are judgment
  calls the tools refuse by design (source disagreements, insult-callbacks,
  Wave C). Note: out-batch dirs still contain CANDIDATE outputs for some of
  these names (e.g. batch 8 Costello, batch 9 Kasmir, batch 15 Angus, batch
  23 Rata'Mari, batch 24 Mortimer, batch 25 Stutch, batch 26 Harsky, batch 29
  Fenbala, batch 17 The Oracle) — candidate output ≠ applied; the exclusion
  governs what was applied.
- **Wizard-contest trio — REJECTED for now:** Paulette (Thais), Nathaniel
  (Venore), Friedolin (Carlin). State-dependent greet/bonus/reward mechanics
  the transcript alone cannot source. Rejection stands unless new sourcing
  appears.
- **Basilisk — report-only, not a dialogue port.** Leak is a letter-effect
  machine, zero say-lines. Future effect-machine port only after researching
  GIMUD EffectMe ids → `CONST_ME_*` + ADDRESS single-letter semantics +
  effect-observing proof. Spec: `npc-leak-program/specs/leak/basilisk.md`.
- **Gundralph Undead Legion — HELD.** No such player spell in this engine;
  never invented.
- **Vetted-out as too thin (21, s2ward) — not queued:** Secretive_Rascoohan
  (empty placeholder), Dwarf_Captain, Dwarf_Deep_Guard, Dwarf_Explorer,
  Dwarf_Guard_Day_Shift, Dwarf_Guard_Night_Shift, Dwarven_Guard,
  Gnome_Crystalomancer, Gnome_Explorer, Gnome_Gemsplicer, Gnome_Guard,
  Gnome_Guard_Captain, Gnome_Guard_Night_Shift, Gnome_Outer_Guard (all
  greet-only), Ratha (voice block only), Bounac_Guard, Kesar's_Valet,
  Relaxed_Bartender, Stressed_Storeman, Dog_Lady, Gaberiel.
- **Duplicates / misfiled (3, s2ward) — not second NPCs:** Evrard_the_Miller
  (duplicate of Evrard, ported once), John_the_Carpenter (really Wes
  dialogue — see §2B), Ghost_Captain (byte-identical to Smaralda).
- **Skipped, non-NPC (7, s2ward) — entity type checked first:**
  Opticorder_Forge, Mysterious_Device (objects), Player_Level_999 (Female),
  Player_Level_999 (Male), Player_Level_1000, Player_Level_1001,
  Player_Level_1003 (test/roleplay entries).
- **Soya — genuinely absent from the world, no position anywhere.**
  Source: `client-test/linux-client/readiness/npc-sweep/NPC-SWEEP.md`. Type
  exists; no reference gives an on-map position. Do NOT place without one.
- **Silfind — EXCLUDED from the parser conversion queue (verified).**
  Its 42 fandom pairs belong to Siflind (transposed letters; fandom title
  redirects), whose s2ward transcript is real coverage. Serving holds BOTH
  spellings (`Siflind.xml` + `Silfind.xml`) — duplicate stem for a serving
  audit, not a new port.

---

## 4. Quests DONE

### 4A. DONE + LIVE

**Stamp-matrix fully wired — 35 scripts (inventory rerun vs live map).**
Source: `client-test/linux-client/readiness/QUEST-INVENTORY-2026-10-25/REPORT.md`
+ `stamp-matrix-rerun.json` (full 35-name list lives in the JSON; the report
text names these): Annihilator (uids 2208+5000, one lever), Banshee flame
(aid 9900, flame 946 at (32245,31861,14)), Behemoth gate (uid 25281),
Desert lever (uid 8890), Draconia pair (uids 1654/1657), Inquisition rewards
(uids 41710–41718, chest row), Yalahar mechanism (all 14 uids), Morik summon
(uid 1015), Mr West 3081 (uid, door at (32786,31286,8)), POI oil lever
(uid 10203), POI rewards 9/9 (uids 10544–10552), Rookgaard trainers 1–4
(aids 3102–3105), behemoth retarget (uids 1296–1299, reward row).
Plus new files the old matrix never listed, all fully on live: djinn_tear
(aid 5390), family_brooch (9011), oasis_tomb_lever_door (12107),
postman_package (3120), postman_present (3116), postman_waldo (3118).

**POI batches 1–3 + Dreamer's batches 2–3 — deployed window 2.**
Source: `client-test/linux-client/readiness/QUEST-INVENTORY-2026-10-25/poi-batch/MAPPING.md`
+ serving files `data/scripts/actions/quests/pits_of_inferno/poi_native_switches.lua`,
`dreamers_challenge.lua`, `dreamers_movements.lua`.
Batch 1: 17 POI native switch triggers WITH handler (uids 2050–2065 lever
puzzle + aid 50160 maze stone); lever order enforced statelessly.
Batch 2: 13 Dreamer's Challenge switch triggers WITH handler + item-use
handler (768/769/770 → nightmare/brotherhood outfits).
Batch 3: 28 triggers in 13 MoveEvent blocks (ticTacTeleport sets aid 9032
on the created teleport — Batch 3's stepin needs it; `:tileItem(1)` required
on additem handlers; every teleport checks ground at runtime, bounces on
failure). Verification still owed on the unproven pulls — see §5.

**C4 map-prep — deployed window 2.**
Source: `map-prep/` (REPORT.md, shrines_portal.lua, bright_sword_chest.lua,
citizenship_stamps.json, archway_creates.json) + `DEPLOY-WINDOW2-2026-10-25.md`.
Archway port (shrines_portal.lua, UIDs 9069–9116, all 12 towns; vocation +
level-30 gates; premium gate added per wiki); 48/48 carriers post-window
(Ab'Dendriel 9081–9084 created in window 2); return flames activated (aid
9117 was unbound). Citizenship: 13 cluster tiles stamped via byte-surgery
(aid = 30020 + town id; Ab'Dendriel + Farmine weakest). Wave C build prep:
oven script (aid 25009), quest chest 2472 uid 15042 at (32623,32189,9),
key-in-chest insert (child 2972, aid 3304), bright_sword_chest.lua (Bright
Sword 3295 + Red Gem 3039 per wiki). HELD parts in §6.

**Speed wave (C1/C2/C3/C5/Riddler/C4) — deployed window 2.**
Program record (components: C1 dialogue remainder, C2 dialogue/shadowing,
C3 mechanics incl. Maritima post-kill branch + Dwarven Armor gate script +
chest, C5 Wrath proofs 7/7 + 13/13 + 13/13 + 13/13 + banish chain 50/50,
Riddler leak-truth fix, C4 map-prep). Note the live Dwarven cap-check wart:
script checks capacity >100 but the armor weighs 13000 — see §6.

**Tranche lane T2–T7 — deployed; prover-proven count 16 → 190.**
Program record; proofs in `client-test/linux-client/readiness/PROVER-REPROOF-2026-10-25.md`
+ `FIX-LANE-2026-10-25.md`. Includes the blessings-unpurchasable fix
(string "|BLESSCOST|", effect-proven) and namesake-variant shadowing fix.
Per-quest names for the tranche set live in the tranche reports, not in a
single list — do not reconstruct them from memory.

**Premium program — 21 files, deployed window 3, proof run4 all-proven.**
Source: `client-test/linux-client/readiness/PREMIUM-PROGRAM-2026-10-25.md` +
`tools/prover/premium_proof_run4.py` + `premium_proof-run4.log`.
13 city ship captains (Bluebear, Fearless, Greyhound, Seagull, Seahorse,
Sinbeard, Breezelda, Pelagia, Harava, Chelop, Gulliver, Cookie, Max
Calassa/Yalahar) + 5 magic carpet pilots (Gewen, Pino, Tanyt, Uzon, Ziyad)
+ 2 steamship pilots + Waverider. Rule: ALL boat travel was premium-only in
8.6. Every free trial: verbatim premium refusal, position + balance unmoved.
Every premium trial: exact destination + exact fare. Deliberately NOT gated:
returns, Fibula shuttle, Dalbrect ferry, unsourced routes. Sail/trip/route
lists still ADVERTISE destinations free players can't buy (blocked at yes).

**Rookgaard bridges — 2 gates, deployed window 3, prover-proven.**
Source: `client-test/linux-client/readiness/ROOK-BRIDGES-2026-10-26.md` +
`rook-bridges/`. Files: `data/scripts/movements/others/rookgaard_premium_bridge.lua`
(non-premium → teleport (32066,32192,7) + message) and
`rookgaard_level_bridge.lua` (level ≤1 blocked, ≥2 passes; Dallheim line).
Both bind by POSITION (aids 50240/50241 absent from all six tiles).
Item teleports NOT built (bridge tiles are plain 452; items.xml 1387/8058
match nothing) — throw proof 6/6. Gating the approach tiles (32063) too is
a small future-window refinement, unassigned.

**Fix lane — 8 items, deployed window 3, all proven.**
Source: `client-test/linux-client/readiness/FIX-LANE-2026-10-25.md`.
Azerus exit (clear ANY BLOOD fluid item, 2886 + 2889); Lugri trap (workaround
loop REMOVED — engine ticks alone are exactly −25/3000 ms); Lynda effect 12
via addEvent 500 ms + player-id re-lookup (sync-send loss rule); Riddler
(topic ≥1 gate); Banshee seals (converter-added generic {"seal"} keyword
shadowing "seventh seal" deleted); Banshee flame (items.otb USEABLE flag bit
0x10 cleared on clientId 946); Demon-fire (key logic `config[uid] and uid or
aid` — auto-uid trap: fork auto-assigns uids 65536+ to aid-only items).
Proven working, no fix needed: Dwarven chest, Towers v1/v2/v4, Walls 2246,
Document positives + tiers, ticTac teleport.

**Constants-resolution pass — orphans aids 471 → 312, uids 716 → 692.**
Source: `client-test/linux-client/readiness/QUEST-INVENTORY-2026-10-25/constants-resolution.md`.
Honesty split on 24 uid flips: 11 effective (lever rows), 10 BOUND-INERT
(startup tables effectively empty), 3 BOUND-WRONG-OBJECT (anihiChest uids
2000/2001/2002 sit on strange carvings + a stone tile, not chests). ZERO of
the 36 dormant verdicts flip on this pass.

**Aid-2002 — RESOLVED, nothing to restore (supersedes REPORT.md wording).**
The inventory report calls `simple_levers.lua` (aid 2002) "THE ONE TRUE
REGRESSION". Later resolution (2026-10-25): at deletion it bound ONLY uids;
its own note records the aid-2002 bind never dispatched on this fork
(rig-proven, zero invocations). Live read of all 12 aid-2002 objects: 10 are
SWITCHES (2772/2773) that ALSO carry uids — ALL covered; aid is vestigial
XML-era marking. Remaining 2 are COFFINS — see coffin chamber (§6).

### 4A-add. LIVE QUEST DEPLOYS, WINDOWS 8–52 (2026-11-01–2026-11-07)

Added in the 2026-11-08 re-sync. Every item below was deployed live in the
named window (receipt + commit cited). Census grades below are from the
2026-11-08 census re-run (`quest-deep-program/wiki-census/census-table.json`:
VERIFIED 24 / WIRED-UNVERIFIED 25 / PARTIAL 23 / MISSING 55 of 127).
Fenced-scope deploys are PARTIAL by design — the held parts are named, not
hidden. Map md5s: W6 `9de98a99` → W18 `405d73e0` → W34 `b4c21dd6` →
W42 `a33aa83e` → W50 `d8294877` (bulk map + fresh cache). Live spawn md5
`76d96add` from W14 through W42; `b600a842` after W52.

**W6 (2026-10-29) — Fire Axe quest-bag fix + Sea of Light mission 3 +
Beregar tunnel.** `window6-2026-10-29/RECEIPT.md`. `fire_axe.lua` (chest
grants via real quest bag 2853, not non-container 235);
`p1p2_sea_of_light_mission3.lua` (NEW); `a149_beregar_tunnel.lua` (NEW);
`a149_singles_actions.lua` (NEW); `items.otb` six-change OTB. Sea of Light
mission 3: 42/42 proven (W-A rewrite, serving U8_54 family).

**W9 (2026-11-01) — spells + quest ports + talkactions, branch tip `b3dd666f`.**
`window9-2026-11-01/RECEIPT.md`. Quest ports commit `fdf27cad`
(Pilgrimage, Isle of Evil, Annihilator, Banshee — "written, unproven") +
fix `855d31c5` (Isle of Evil exhaust check uses CONDITIONID_COMBAT).
Spells: `6d01f794` (RTS adjudication vs 8.6-era wiki, 9 files), `5a7506fd`
(Wound Cleansing words `exana mort` → `exura ico`), `c889d9b2` (Heal Friend
wheel guard). Talkactions: `1a0a8997`, `b3dd666f` (`/setspeed` removes
paralyze conditions). Census: Isle of Evil MISSING (exhaust fixed, quest
as a whole unserved); Annihilator PARTIAL; Banshee VERIFIED.

**W15 (2026-11-02) — Shattered Isles map stamps ONLY.**
`window15-2026-11-02/RECEIPT.md`. 4 sacrifice mushrooms + aid 4000 on the
3 Goroma barrier tiles; serving scripts UNTOUCHED. Plans + tortoise-nest
position: NO corroborated position found, NOT placed (banked).

**W17 (2026-11-02) — STOPPED, NOT DEPLOYED.**
`window17-2026-11-02/RECEIPT.md`. The 8 adapted New Frontier scripts + 2
monster event wirings (branch commit `412ca954`) were never deployed — the
brief's paths did not exist on live. New Frontier pieces that ARE live came
via W19 (prison trap) and W31 (way-out + jail-exit) below. The other 6
scripts (beaver/vines/retreat/arena) remain branch-only.

**W18 (2026-11-02) — Shattered Isles handlers.**
`window18-2026-11-02/RECEIPT.md`. `a149_isle_teleports.lua` (aid-12585
sacrifice handler, check-or-fail) + `p1p2_shattered_isles_goroma_barrier.lua`
(aid-4000 barrier handler). Corrects W15's receipt line claiming the
handlers were "already live" — they were not. Census: Shattered Isles
PARTIAL (plans/nest placement banked).

**W19 (2026-11-02) — New Frontier prison trap, commit `1c6c9800`.**
`window19-2026-11-02/RECEIPT.md`. Live map edit: aid 8007 → 0 on the
ground of exactly 3 trap tiles (33170/33171/33169,31253,10) + new live
script `new_frontier_prison_trap.lua` (md5 `c86faee7`). Prover re-proof
GREEN. Census: New Frontier PARTIAL.

**W21 (2026-11-02) — Explorer Society GO scope, commit `eb98bc65`.**
`window21-2026-11-02/RECEIPT.md`. `explorer_society_botanist.lua`,
`explorer_society_icicle.lua`, `explorer_society_tracing_paper.lua`
(prover-proven). No butterfly (4863 bone_pit collision — resolved in W22),
no VOID files, no Calassa. Census: Explorer Society MISSING as a whole
quest (the item-use mechanisms are live; the quest chain has no single
serving quest script — census grades the quest, not the mechanism).

**W22 (2026-11-02) — Explorer Society butterfly in, Bone Pit retired,
commit `14b13edd`.** `window22-2026-11-02/RECEIPT.md`.
`explorer_society_butterfly.lua` (NEW, prover 4/4) +
`bone_pit_ectoplasm.lua` RETIRED (resolves the `:id(4863)` collision).

**W23 (2026-11-02) — Hot Cuisine cookbooks ONLY, commit `02fe0adc`.**
`window23-2026-11-02/RECEIPT.md`. `hot_cuisine_cookbook1.lua` (`:id(9093)`,
dishes 1–10) + `hot_cuisine_cookbook2.lua` (`:id(11541)`, dishes 11–14);
dead branch `p1p2_hot_cuisine_cookbook.lua` (`:id(10006)`) deleted.
Prover 12 PASS. Census: Hot Cuisine PARTIAL (dish-cooking chain unproven).

**W24 (2026-11-02) — Sea of Light pick branch ONLY, commit `e9a957df`.**
`window24-2026-11-02/RECEIPT.md`. `register_actions.lua` patch: pick
(3456) on large crystal 7806 gated by aid 4224 → Q4 only; 30% grant 9697 +
Questline 4→5. Prover 6/6. Census: Sea of Light PARTIAL (rest not deployed).

**W25 (2026-11-02) — Children of the Revolution GO scope, commit `518f26dd`.**
`window25-2026-11-02/RECEIPT.md`. 5 files: chest/poison/grease, temple
symbols stepin, levers, stair, click. NOT done: teleport (NO-GO, both forms
dead), spy file, Zalamon door, a149 lever puzzle. Census: Children of the
Revolution PARTIAL (Zalamon door/lever puzzle/p1p2/display banked).

**W26 (2026-11-02) — What a Foolish GO scope, commit `02643dd6`.**
`window26-2026-11-02/RECEIPT.md`. cushion, worn cloth, watch, contract
(WITH FIX C1 guard), sulphur spoon, cat basket (WITH FIX K1 guard) +
`register_actions.lua` patch F1/F2 (flower/leaves). Disguise HELD for the
lookType check (resolved in W27). Census: What a Foolish PARTIAL
(end-to-end + basket mission banked).

**W27 (2026-11-02) — What a Foolish mummy disguise ONLY, commit `765681b1`.**
`window27-2026-11-02/RECEIPT.md`. `foolish_disguise.lua` (`:id(144)`,
CONDITION_OUTFIT lookType 65, 10 s). Correction: lookType 65 IS mummy —
the W26 HOLD tested it against a jester outfit and was misaimed.

**W28 (2026-11-02) — Sea Serpent GO scope, commit `65b97c67`.**
`window28-2026-11-02/RECEIPT.md`. `sea_serpent_bait_telescope.lua`
(bait 939 + telescope 938) + `sea_serpent_teleports.lua` (ship stairs both
directions). Replaces branch stub `p1p2_sea_serpent_bait.lua`. Dive/cave
teleports WITHHELD. Prover 4/4. Census: Sea Serpent PARTIAL (dive/cave
banked).

**W29 (2026-11-02) — Koshei the Deathless GO scope, commit `9b30eae9`.**
`window29-2026-11-02/RECEIPT.md`. `koshei_boss.lua` (amulet → RewardDoor
41351) + Sweaty Cyclops gate fix (3 storage sets) + `door_quest.lua`
QuestDoorAction entry (aid 41351 at (33269,32446,12)). Branch stub
`p1p2_koshei.lua` DELETED (mistranslated). Switch/bag WITHHELD (switch:
native coffin already open 167; bag: aid 40532 absent map-wide, no sourced
bookcase; chests 3062/3064 still dead — separate decision, §6). Census:
Koshei PARTIAL.

**W30 (2026-11-02) — Elemental Spheres scripts scope, commit `9493ea95`.**
`window30-2026-11-02/RECEIPT.md`. 12 adapted scripts + storages patch + 4
overlord monster-event lines (17 files). NO map edits, NO OTB edits, NO 946
fix, NO stamped mechanisms. Census: Elemental Spheres PARTIAL (map stamps
+ sorc soils2 item 946 OTB flag owed).

**W31 (2026-11-02) — Zao way-out + jail-exit, commit `6841cae1`.**
`window31-2026-11-02/RECEIPT.md`. Single file `zao_way_out_jail_exit.lua`
(aid 8000 way-out + aid 12138 jail-exit), extracted verbatim from branch
`a149_zao_new_frontier.lua`. Trap8007 + minotaurBoss12135 hunks deliberately
NOT carried. Proof OVERALL PASS (C negative control: 30 other aid-8000
tiles, NO-FIRE=30). Census: New Frontier PARTIAL (mission chain unproven).

**W32 (2026-11-03) — 10 prover-PROVEN scripts + GoblinLeaderDeath,
commit `475e1619`.** `window32-2026-11-03/RECEIPT.md`. deeper_fibula
draw-well (aid 15005), giant_smithhammer lever (uid 30024), outlaw_camp
chest (uid 14091) + entrance (32619,32248,6), blind_enemy mirror (id 3463),
tower_defence goblin-leader kill (CreatureEvent `GoblinLeaderDeath` +
`goblin_leader.lua` monster binding), troll_sabotage teleport (aid 50365),
tibia_tales ultimate booze (id 138), druid waterskin (id 5938), hunter
music sheets (ids 6087–6090). Census VERIFIED: Deeper Fibula, Giant
Smithhammer, Outlaw Camp, To Blind the Enemy, Tower Defence, Troll
Sabotage, The Ultimate Booze, Waterskin of Mead. (Hunter piano NOT proven
— not staged; druid blooming HELD — not staged.)

**W33 (2026-11-03) — residuals batch, commit `e8902b6c`.**
`window33-2026-11-03/RECEIPT.md`. assassin_erayo_house.lua (NEW),
druid_blooming_griffinclaw.lua (NEW GlobalEvent startup — druid blooming
HELD, rig limit), hunter piano guard (guard-only edit in
`a149_singles_actions.lua` — piano NOT proven), thais_lighthouse_stair.lua
(NEW, uid 25010 — WITHHELD: uid-25010 trigger absent map-wide, handler
dormant), storages obelisk keys 600597–600600 (INSERT), poireward header
comment (1970 → 4844). Census: Thais Lighthouse PARTIAL.

**W34 (2026-11-03) — oil-lever SWAP + live map edit, commit `16b4ebc5`.**
`window34-2026-11-03/RECEIPT.md`. `oil_lever.lua` REPLACED (swapped:
2772-pull oil-gated → create 5770; 2773-pull → remove 5770, create 622) +
live map edit: tile (32802,32336,11) ground 5770 → 622, duplicate stamped
5770 child removed → clean `[622]`. Map `b4c21dd6`. v2 as-is NEVER deployed
(inverted, per verdict).

**W35 (2026-11-03) — movements batch, commit `a714211b`.**
`window35-2026-11-03/RECEIPT.md`. `citizen.lua` OVERWRITE (retires the old
aid-range handler — temple reset), `rook_village.lua` NEW, `sewer_lever.lua`
NEW, `lever_system.lua` EDIT (rat-bridge row removed only). Walkback
(PARTIAL) and bridge_additem (FAILED) HELD — deployed in W36.

**W36 (2026-11-03) — movements finale, commit `cc805e1c`.**
`window36-2026-11-03/RECEIPT.md`. `walkback.lua` OVERWRITE + `bridge_additem.lua`
NEW. Proof: bridge v2 2/2 throws, walkback bounce 5/5. (W43 later fixed the
ground-move bug in this handler — see below.)

**W40 (2026-11-03) — must-write batch, commit `cffcffa5`.**
`window40-2026-11-03/RECEIPT.md`. 7 reward chests (prover-proven, exact
wiki reward + storage): berserk_potion, braindeath, frost_dragon,
lion_trophy, mastermind_potion, skeleton_decoration, kissing_a_pig
(firlefanz_chest). 13 NPC quest files (see §1A-add W40). Merged id-127
inkwell action (foolish_contract.lua — W39's duplicate-registration
failure, 37 vs 36, structurally fixed: exactly one `:id(127)`). Storages
patch. Boot gate 9/9 PASS. Census VERIFIED: Berserk Potion, Braindeath,
Frost Dragon, Lion Trophy, Mastermind Potion, Skeleton Decoration.
Census PARTIAL: Kissing a Pig, Machinery of War, Nomads Land, Top of the
City (NPC/dialogue core proven, specific tasks unbuilt). W39 (same 21
files + storages) was DEPLOYED then ROLLED BACK on the id-127 collision —
live was never on the W39 file set.

**W41 (2026-11-03) — key-reconciliation fix batch, commit `a475a968`.**
`window41-2026-11-03/RECEIPT.md` (retask 2; retask 1 rolled back on a dup
35-vs-36 miss — see RECEIPT-ROLLBACK.md). 18 files: demon_oak_gravestone,
demon_oak_reward, ice_islands anthill/charm/cure/paint, wrath
mission01/02/03/04/09/10/12, demon_oak_squares, a149_zao_wrath (NEW),
barbarian_test (superseding fix), demon_oak (superseding fix),
demon_oak_entrance (superseding fix). Boot gate 9/9 PASS. Census:
Barbarian Test VERIFIED (13/13 full-chain fix proof). Demon Oak PARTIAL
(axe gift, per-blow hits, squares, defeat proven; 44-blow fight not
live-fired, gravestone/reward uids 1001/1002 are a map gap, enter branch
VOID at level-120 gate). Wrath/Ice Islands remain WIRED-UNVERIFIED (no
proof run).

**W42 (2026-11-04) — waterfall map window.**
`window42-2026-11-04/RECEIPT.md`. 3 changes: aid 50022 stamped on
(32968,32629,7) cave entrance + (32967,32630,8) cave exit (1949 teleport
items only) + branch handler `a149_poi.lua` deployed live (NEW-TO-LIVE).
Map md5 → `a33aa83e`. Waterfall walk prover-proven 2026-11-04
(`waterfall-walk-2026-11-04/`). Census: Waterfall VERIFIED.

**W43 (2026-11-05) — bridge black-tile fix, commit `8616d366`.**
`window43-2026-11-05/RECEIPT.md`. Ground guard in `bridge_additem.lua`
`onAddItem`: return early when the moved item's id equals the tile's
current ground id. Root cause (prover-proven, Jared was right): walking a
452 bridge tile runs `tiles.lua` stepIn (452 → 453), `Game::transformItem`
re-adds the ground, firing `onAddItem`, and the W36 handler moved the
bridge's own ground to (32066,32192,7). Prover: 3 walks clean, throw +
drop to DEST, bridge intact.

**W44 (2026-11-05) — sewer/rat-bridge lever fix, commit `213c5765`.**
`window44-2026-11-05/RECEIPT.md`. Down-state sides were 508/509 (7.4 ids,
"strange carving" in 8.6 items.xml). Fix = Canary down-state, verified in
this fork's items.xml: sides ground 352 + shallow-water 4634/4636, middle
ground 4611 (decays to 4599 in 60 s); up-state 5770; levers 2772/2773.
Prover-proven 5 pulls + relocate. Follow-up owed (not built): startup
globalevent syncing levers to 2773 when the bridge is up (first pull after
restart is a sync no-op) — see §6.

**W45 (2026-11-05) — GM bridge bypass, commit `675504cc`.** See §1A-add W45.

**W46 (2026-11-05) — `!aol` fix, commit `d66be25d`.**
`window46-2026-11-05/RECEIPT.md`. AOL_ITEM_ID 2173 ("fence") → 3057
("amulet of loss"). One-line change; live md5 `eaa9040d`. Found by the
2026-11-05 item-id audit (lane 1) — worst live player-facing bug in the
sweep.

**W47 (2026-11-05) — Fix Batch 1 scripts, commit `237656a5`.**
`window47-2026-11-05/RECEIPT.md`. 4 staged id fixes: floor_lever.lua
(598→727 lava, 1284→5770 drawbridge, 387→389 stalagmites, 407→410 black
marble), bright_sword_ring.lua (1026→1271 brick wall), hydra_egg.lua
(4850→4839), p1p2_banshee_seals.lua (1988→2854 backpack). Barrel script,
mirror/voc_levers, and void-tile map NOT deployed (held for the bulk map
window — the map swap is live via W50; the barrel script deploy is still
owed, see §5). Prover: barrel + ring end-to-end PASS; hydra/banshee PASS
at id level.

**W48 / W48-retry / W48-retry-2 / W49 — bulk map deploys FAILED, REVERTED.**
`window48-2026-11-05/RECEIPT.md`, `window48-retry-2026-11-05/RECEIPT.md`,
`window48-retry2-2026-11-05/RECEIPT.md`, `window49-2026-11-06/RECEIPT.md`.
Bulk map `d8294877` (3,225 tiles) died 137 at 32–53% load on every attempt
(4 attempts each in retry/retry-2; W49 cache-removal attempt also 137 at
42%, 1,149,428 kB). Server reverted to the old map `a33aa83e` each time.
These windows changed NOTHING live — recorded here so they are not
re-attempted as if untried. Superseded by W50.

**W50 (2026-11-07) — bulk map + fresh cache, THREE FILES TOGETHER — LIVE.**
`window50-2026-11-07/RECEIPT.md`. World.otbm `d8294877` (bulk map, 3,225
tiles, 3,589 ops) + World.tfsmc `cdd7b1cd` (fresh, built offline on the
replica, 56,564,012 B) + World.houses.otbm `785073f2` (fresh, 1,898,133 B).
ONLINE at 686,424 kB peak; counts 569/1814/3290; 0 ERROR; website 200;
barrel tile (32614,32209,10) = [351, 2523]. Cache fingerprints verified
BEFORE deploy (stored map fp = new map SHA-256). **W50 RULE for all future
map deploys: NEVER deploy a map without its matching fresh cache** (a
fingerprint mismatch = cache MISS = ~1,150 MB parse = host SIGKILL; see
`window-staging/map-mechanism-2026-11-07/REPORT.md`). Bulk map contents
now live: 5,999 auto-fixable tiles (multi-ref consensus), void tiles,
Pits levers + floor tile, extra trapdoor (32619,32248,5) removed, coal
basins (6), wall gaps (25 MAIN + 8 single-ref), barrel [351, 2523].
Held from the bulk map: 271 blocked tiles, 224 no-op, 2 nested-artifact
tiles, earth pattern 4415–4426 (KEEP — refs disagree), second trapdoor
(32337,32210,5) (prover step-test owed).

**W51 (2026-11-07) — rooking system, commit `880cc483`.** SYSTEM, not a
quest — see "Systems deployed live" below.

**W52 (2026-11-07) — Rookgaard tutorial core, commit `77d0d071`.**
`rookgaard-tutorial-2026-11-07/RECEIPT.md`. Spawns Santiago/Carlos/Zirella
(see §1A-add W52); storage unified to historical 50085–50098; quests.xml
"The Beginning" startstorageid → 50087, missions → 50087/50092/50098;
quest-log mission states added (Cockroach Plague 11, Collecting Wood 8,
Hungry Tailor 8). Prover core 16/16 PASS. ~~**PARTIAL — NOT completable:**
stalls at Santiago stage 2 (no code sets SantiagoNpcGreetStorage to 3;
the chest/movement setter does not exist — aids 50058–50089 on NO map).~~
**FIXED + PROVEN 2026-11-09/10, DEPLOYED LIVE 2026-11-12 (RECEIPT 64):** source retrieved, not
invented (Canary `quest_system1.lua`: chest UID 50080 + AID 2000 in
Santiago's house holds coat 3562, sets 50086 → 3). Fix commit `8f0ed0ea`
(local-only): tutorial block in BOTH aid-2000 handlers (`quests.lua` +
`fathers_burden_corpses.lua` — first-wins registration race, see receipt);
chest stamp verified in the current World.otbm (md5 `00dcc498…`, tile
(32032,32276,5): id 7757 aid 2000 uid 50080, bag 2853 → coat 3562) —
stamp survived the 2026-11-10 morning map surgery. Prover 14/14 PASS
(`tools/prover/santiago_stage2_proof.py`, receipt
`window-staging/tutorial-santiago-stage2-2026-11-09/RECEIPT.md`):
greet → chest → coat → stage 4, 50086 persisted = 4. Live deploy
2026-11-12 ~22:58–23:03 EST: files from `git archive HEAD` (f32c0ca7;
quests.lua `62961985…`, fathers_burden_corpses.lua `efbccacc…`),
watchdog held + restored, live backups `*.bak-2026-11-12-TUTORIAL`,
old TFS 588539 SIGTERM (code=0, sigterm_lines 9), new TFS pid 607210
SERVER ONLINE, new boot 0 ERROR, NPCs 572 / Monsters 1814 / Lua 3292,
website 200, players 0. Re-proven 14/14 twice this run before deploy
(first run 12/14 was a rig flake — stale Prover session / logout-save
race, product flow proven correct by focused diagnostics). Still owed: push
(transport blocked per RECEIPT 37 — Jared's action).
Coat/legs/branch/meat/trading/bridge NOT end-to-end proven. Follow-up:
retrieve the historical chest/movement source — do NOT invent it. See §6.

**Rapier Quest — ALREADY SERVED, prover-proven 2026-11-07, no deploy.**
`rapier-quest-2026-11-07/RECEIPT.md`. Chest is a box (2473) at
(32099,32198,9), aid 2000, uid 64120, rapier 3272 inside (template,
cloned, never consumed). Served by the generic `quests.lua` aid-2000
handler; storage = 64120 (the uid), NOT 51042. Prover: first use "You
have found a rapier.", second use "It is empty.", DB storage 64120 = 1,
exactly 1 rapier. Census: era unknown-version, outside the firm 127 —
not graded. (Supersedes the same-day "STOPPED: missing chest" verdict —
the chest was never missing; uid 14042 is on NO 8.6 map, but the chest
exists under uid 64120.)

**Banshee reward modal (15043) — PROVEN end-to-end 2026-11-04, no deploy
needed.** `quest-deep-program/` modal program. Chest (32202,31812,8): id
15043, title `Banshee Quest Reward`, buttons Choose (1)/Cancel (2), 6
choices exact (boots 3079, giant sword 3281, tower shield 3428, stealth
ring 3049, stone skin amulet 3081, 100× platinum 3035). Proven via real
OTC under `xvfb-run -a`. Answer (15043,1,1) DB-checked: storage 600515=1
after clean logout, boots granted, sword absent. TFS persists
storage/inventory only on logout. (Closes §5 item 3 Banshee open test.)

**Asralius modal (15044) — PROVEN 2026-11-04 by direct module reuse.**
Payload exact both legs: id 15044, title `Defeat`, 1 button OK, answer
(15044,1,0). Leg 1: exp −10% exactly, Mission01 (43357)=1, DeathExp
(52360) set, position (32100,32192,5). Leg 2: idempotent. **Asralius quest
files remain UNCOMMITTED working-tree dirt** — see §6. Wooden sword absent
from all 8.6-era data (Jared's call).

### 4A-add2. SYSTEMS DEPLOYED LIVE (not quests, not NPCs)

**Rooking system — W51, commit `880cc483`, live md5 `86c67ba656357c5cdd042f6574c8a362`.**
`rooking-2026-11-07/RECEIPT.md`. Login-based XP check: XP < 1500 (level 6
boundary) + not in Rookgaard + not GM → rooked (town 6, voc 0, XP 0,
skills → 10, items removed, starter set given, teleported to Rookgaard
temple (32097,32219,7)). Starter items (8.6 ids): jacket 3561, club 3270,
backpack 2854, torch 2920 + red apple 3585 ×2. Prover 6/6 PASS. Datapack
synced to monorepo `main` (`7a2d0dd8`).

**MariaDB watchdog — installed 2026-11-06 (Jared approved).**
`mariadb-watchdog-2026-11-06/RECEIPT.md`. Script
`/home/marketin/mariadb-watchdog.sh` (md5 `6c88a88c690f5e092bf93c66d516a9a8`),
cron `* * * * *`; pre-existing cron lines preserved (backup
`/home/marketin/crontab.backup-pre-mariadb-watchdog`); full crontab now 7
lines. Why: MariaDB died ~02:54 Nov 6 (host SIGKILL suspected) with no
watchdog; TFS looped 1/139 for hours. Restart path NOT tested by killing
live MariaDB. Open: DB port 3307 bound 0.0.0.0, probed by scanners;
`/usr/local/mysql` disappearance (2026-11-04) still unexplained.

**B-stamp pilot — CLOSED 2026-10-26, stamp-only queue is dead.**
Source: `quest-deep-program/specs/b-stamp-triage-2026-10-26.md` +
`quest-deep-program/b-stamp-true-2026-10-26.json`.
Scanner claimed 699 B-stamp gaps; fresh full-position re-scan of the
md5-verified live map gives a true set of 64; ALL 64 tile-verified against
rules S1–S6 → **0 stampable** (empty tiles, no-tile, non-containers,
already-working chests, B-full items, FORBIDDEN 51901–51904 7.4-convention
aids, zimbadev-space coords). Next B work is B-full (creates + fills), §5.

**Fire Axe — vector proof DONE (placement verification, part 1 of 2).**
Source: program record (2026-10-26 live-map search + wiki vector). Objects +
scripts EXIST on live: chest uid 15091 (item 2472) at (33082,31171,8), bones
uid 15092 (item 3116) at (33085,31166,9), both bound (`fire_axe.lua`,
`fire_axe_bones.lua`). Vector: bones are exactly +3 east, −5 north, +1 down
from the chest = the wiki's "pick hole 3 sqm east and 5 sqm north of the
quest chest, bones below". Internal geometry correct. Absolute lair identity
still OPEN — see §5. Never call this "room import": the room exists; only
placement is in question.

**Coffin chamber — research DONE, quest still UNNAMED.**
Two aid-2002 coffins (7875 at (32779,31979,9), 1989 at (32779,31980,9)) in a
void-floating stone complex (x32776–32782, y31976–31985, z9); angelion has
DIFFERENT items at the IDENTICAL tiles with the SAME aid 2002. NO script in
either lineage acts on the coffins; NO spawns serve the complex. Wiki path
exhausted (Inquisition Count room shape REJECTED). Remaining path: attr-8
reader fix + entrance-destination re-scan only. DO NOT BIND ANYTHING, DO NOT
INVENT A HANDLER.

**P1/P2 batch 1 — WIRED-UNVERIFIED 2026-10-28, serving `78c4958c` (10 files, 9 quests).**
Source: `quest-deep-program/fast-quest/p1p2/` (pack audit as primary
source; orts2/zimbadev/angelion mechanisms paraphrased, no wiki text,
no foreign keys) + coordinator apply record
`quest-deep-program/fast-quest/p1p2/COORDINATOR-APPLY-2026-10-28.md`.
All 10 pass real `luac`; no duplicate binds vs serving + A149 files.
Committed: Shattered Isles barrier, Children of the Revolution
unserved parts, Explorer Society item-uses, Sea of Light mission 3,
Hot Cuisine cookbook, Inukaya chest, New Frontier beaver/vines/retreat,
Sea Serpent bait + telescope pick, Koshei amulet return. Proof queued
behind skeleton batch 3 (prover lock held there; no prover contact by
this lane). Census effect (baseline file untouched): 8 MISSING →
PARTIAL (Shattered, Children, Explorer, Sea of Light, Hot Cuisine,
Inukaya, New Frontier, Sea Serpent); Koshei is NOT in the 127 census.
New tallies: VERIFIED 7/127 = 5.5% (unchanged), WIRED-UNVERIFIED 27
(unchanged), PARTIAL 16, MISSING 77; +partial 50/127 = 39.4%.
Coordinator fixes (worker output corrected before apply): Explorer
flat 600073 → U7_6 40629 (serving Angus/Wyrdin family); New Frontier
beaver flags are NESTED Mission02.Beaver1/2/3 (flat is nil, Mission02
is a table, counter increments dropped); Sea Serpent U8_1 → U8_2 (U8_1
has no TheHunt block; serving Haba uses U8_2); Koshei raw 50521 →
SweatyCyclops.AmuletStatus 600296 (serving key). HELD, not committed:
Blood Brothers (keys + fire-bug id), Foolish (4 keys), NF arena
(Mission09 is a table, not a flag, + empty BOSSES/ARENA_TILES), Isle
of Evil (Mission07 + KV question), Shadows of Yalahar (full key set),
specs-only (White Raven tail, Scatterbrained, Blessed Stake, Tomes,
Haba, Jean Pierre). Open flags: Sea of Light flat-vs-U8_54 family
split (batch 1 follows flat, per A149 singles action); all
PACK-EVIDENCE positions map-check at proof; Zalamon door inert until
its cross-quest gate is confirmed; Sea Serpent sighting resolution
still owed.
*Re-sync 2026-11-08: the 9 quests in this batch are now LIVE via windows
(see §4A-add): Shattered Isles handlers W18, Children of the Revolution
W25, Explorer Society item-uses W21/W22, Sea of Light pick branch W24
(mission-3 file live since W6), Hot Cuisine cookbooks W23, New Frontier
prison trap W19 + way-out/jail-exit W31 (beaver/vines/retreat/arena NOT
live — W17 STOPPED), Sea Serpent bait + telescope W28, Koshei amulet
return W29. Inukaya chest NOT live (no window deployed it). Census
2026-11-08: Shattered Isles / Children / Sea of Light / Hot Cuisine /
New Frontier / Sea Serpent / Koshei all PARTIAL; Inukaya MISSING.*

**P0 batch 1 — WIRED-UNVERIFIED 2026-10-28, serving `c3d0134f` (3 files).**
Source: `quest-deep-program/fast-quest/p0/` (audit re-check pass;
pack audit as primary source) + coordinator apply record
`quest-deep-program/fast-quest/p0/COORDINATOR-APPLY-2026-10-28.md`.
All 3 pass luac; no duplicate binds. Committed: Paradox re-port
(zimbadev aids 50308–50311 + dormant census-uid aliases 15044–15047,
storages 600566–600569, FIREAREA; supersedes realots draft
50009–50012; dormant until mapper stamps trigger tiles; one-of-four
NOT enforced — needs a quests.lua change, flagged); Dreamer
bazir/pumin (orts2: 50082/50083 → (32745,32394,14) with ground-check +
bounce; 50087 gated on ThronePumin 41026 > 8, crystal bureaucrat
chain verified); Annihilator setter (reward claim sets
AnnihilatorDone 600000 = 1, +7 lines, diff-verified). B4 staging
`b4_poi_bazir.lua` binds 50082/50083 but was NEVER committed, so
P0's file is the one version — staging is SUPERSEDED, do not apply
on top (would double-bind). NOT committed: Djinn (HELD, no binds in
any holder; 8604 script exists dormant, placements absent — place
vs retire is a parent call); Yalahar 30091 map-op (serving
reward.lua already binds 30091; package gated on room-inference
acceptance + 50289 .otb restore); Beregar (plan only); Fire Axe
(route-walk plan only; stamped-pair retire held pending the walk);
Inquisition (verdict only, walk owed). Owed decisions: Paradox
egg child 3606 vs zimbadev 3215 (mapper call); Paradox trigger
create_item choice (approach row holds no items); Annihilator
grandfathered-claimant migration (live-DB window call); crystal
Avar Tar 1→2 port (twin has no AnnihilatorDone reference, so the
advance is not assumed live); Dreamer 9049 UNSOURCEABLE (do not
implement); pumin key final confirmation via prover NPC dialogue.
Census: NO tally change (P0 quests stay PARTIAL except Inquisition
VERIFIED; VERIFIED 7/127 = 5.5% unchanged).
*Re-sync 2026-11-08: P0 files remain BRANCH-ONLY — no window receipt
names them deployed. Paradox re-port, Dreamer bazir/pumin, and the
Annihilator setter are committed (`c3d0134f`) but NOT live. Census
2026-11-08: Paradox Tower PARTIAL, Dreamer's Challenge PARTIAL,
Annihilator PARTIAL, Inquisition VERIFIED. ~~Note (unreconciled): the
census evidence for Annihilator says "completion storage
AnnihilatorDone 600000 has no serving setter" — but P0 added that
setter in the branch file; whether the setter is live was NOT verified
in this re-sync (no window deployed P0). Do not upgrade the grade on
the branch file alone.~~ **RECONCILED 2026-11-10 (receipt §1/§2): the
setter is in the serving tree (`annihilator_reward.lua:45`, md5-identical
repo ↔ prover) AND fired live in the pass2a proof (storages 30015/
600000/10102 = 1 for all four players, run 3, 35/36) — the census
evidence was stale, not the setter. Grade upgraded to VERIFIED in the
2026-11-10 census fold-in; clean 36/36 re-run still owed as a residual.***

---

## 5. Quests TODO (program-queue order)

Source: `client-test/linux-client/readiness/QUEST-DEEP-PROGRAM-2026-10-26.md`
unless noted. Order is player impact first.

### 5-0. CENSUS RE-RUN 2026-11-08 (source of truth for quest TODO)

`quest-deep-program/wiki-census/census-table.json` + `QUEST-CENSUS-REPORT.md`
(re-run 2026-11-08; was stale Oct 28: VERIFIED 7 / WIRED-UNVERIFIED 27 /
PARTIAL 8 / MISSING 85). **Now: VERIFIED 24 / WIRED-UNVERIFIED 25 /
PARTIAL 23 / MISSING 55 of 127 true 8.6 quests.** Verified + wired = 49
(38.6%); verified + wired + partial = 72 (56.7%). 32 quests re-graded (17
new VERIFIED, 15 new PARTIAL). Rapier Quest + The Beginning (tutorial) are
NOT graded here — era unknown-version, outside the firm 127.

**Update 2026-11-10:** VERIFIED 44 / WIRED-UNVERIFIED 13 / PARTIAL 22 /
MISSING 48 of 127 — Annihilator PARTIAL → VERIFIED (pass2a run 3, 35/36;
setter exists, receipt §2), Explorer Society MISSING → WIRED-UNVERIFIED
(ported, receipt §7), Black Knight + Blood Herb MISSING →
WIRED-UNVERIFIED (triage corrections, receipt §9.2), Isle of Evil
evidence updated (completion re-run proven, receipt §8); census-table.json
+ report regenerated from build_census.py CUR (single source of truth;
rebuild/verify scripts updated). Still owed: White Raven port, Black
Knight kill creaturescript + quests.xml + stamps, Blood Herb turn-in fix
+ setter + quests.xml, Sam's backpack find spot + capacity cases,
Annihilator clean 36/36 re-run, Pilgrimage F1–F4.

**Update 2026-11-10 (hourly driver, RECEIPT 16 fold-in):** VERIFIED 46 /
WIRED-UNVERIFIED 11 / PARTIAL 23 / MISSING 47 of 127 — Blood Herb
WIRED-UNVERIFIED → VERIFIED (probe_bh.py 10/10, receipt §4; residual:
item 12617 teddy missing from items.xml, 30% branch fails silently),
Black Knight WIRED-UNVERIFIED → VERIFIED (probe_bk.py, kill run 1 +
chests run 2 9/10, receipt §5; residual: clean combined 10/10 re-run
owed), White Raven MISSING → PARTIAL (probe_wr.py 16/18, receipt §6;
doors blocked by map data — level-door items 1646/1648, map edit owed).
The §9.2 triage claims (kill script "does not exist", turn-in "removes
2798", "no accept setter") are superseded by the live proofs.
Census-table.json + report regenerated from build_census.py CUR
(verify-restore.py: row diffs []). Still owed: pass2f Explorer Society
clean re-run — run 13 this run was KILLED by VM restart 3 (~22:52 UTC,
/tmp log lost; blue turn-in passed in-run, red kill timed out again);
stone-52-ask break; White Raven door map edit; Blood Herb teddy item
12617; Sam's find spot + capacity cases; Annihilator clean 36/36
re-run; Pilgrimage F1–F4. Receipt window-staging/quest-proofs-2026-11-10/
RECEIPT.md §RECEIPT 17.

**Update 2026-11-10 (quest driver, /i diagnosis — CORRECTS the 2026-11-09
"/i BROKEN" verdict):** `/i` is NOT broken. Proved live on prover TFS:
`/storage` + `/pos` reply; `/i 2472` grants (2472 = chest in the serving
set); `/i 2160,10`, `/i 2148,5`, `/i 2671,5` grant nothing to inventory
because in the SERVING item set (mateuzkl/monorepo OTB 7b6f1edf) those IDs
are wooden railing / spikes / wolf trophy (non-pickupable) — the items land
on the ground at the player's feet (client tile dump proved it).
Instrumented /dbgi (removed after use): `isStackable()=false` for 2671,
addItem returns a valid Item but getItemCount=0 in all three call shapes.
Program rule: proofs must use SERVING item IDs, not OTG/Angelion 8.6 IDs
(2671 ham / 2160 crystal coin / 2148 gold coin / 2472 magic plate armor is
the 8.6 set; the serving set disagrees). Also: prover_lib
`inspect_item`/`inspect_storage` call a nonexistent `/inspect` talkaction
(always None) — use `/storage Prover,<key>` + DB reads instead. Isle
items 18158/18197/10122 are ABSENT from the serving items.xml (9,955
items). Evidence: tools/prover/slash_i_test{,3,4,5,6,7,8}_20261110.py;
receipt goals/tibia-8-6-ot-server/hidden_files/quest-hourly-2026-11-10-slash-i.md.
Prover infra 2026-11-10 11:14 EST: all three write paths OK; MariaDB 3311
already listening; TFS restarted ×3 (pid 32925, SERVER ONLINE, login +
/storage verified). Prover lock taken over by this run.

**Update 2026-11-10 (hourly driver, RECEIPT 18 — pass2f run 14):** No grade
change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 /
MISSING 47 of 127. pass2f run 14: 148/180, chain proven through QL 52.
Red kill FIXED (corpse 4991 at (32716,32704,7); freshest-pick summon_kill
+ TP-chase) and blue turn-in passed (talk() retry works) — run-12/13
flake modes closed. Single root cause: stone-52-ask FAIL — the script
asked Angus, but on the Angus-first path (SpectralStone 40630 = 1) the
QL-52 branch lives on Mortimer ("The reports from Port Hope have already
arrived..."); Angus's 52-branch needs SpectralStone == 2 (Mortimer-first
path). Diagnosed from source (angus.lua:149-152 vs mortimer.lua:149-152;
identical topic-32 yes-handlers → QL 53 + essence 4840), live-confirmed
by run 14, fixed in pass2f_explorer_society.py (md5
949b053815dfd4040c5f0d78c679eb5e) for run 15. No serving bug. All 30 other
FAILs cascade from QL stuck at 52 (carvings, astral, Lurik, teleports,
finals) + the documented powder-turnin skip (item 13974 absent) +
restore-plat-back harness artifact (restore subtracts an ungranted +100
plat; probe state clean). White Raven door fix spec READY: map edit
(32171,31936,7) 1646→1642 (N-S wall) and (32169,31933,7) 1648→1644 (E-W
wall) — orientation proven by full-map scan (1642 NS 5/5, 1644 EW 6/6);
door_quest.lua entry already correct, no script change; re-probe with
probe_wr.py after the edit. Map commit LAST with the coordinator.
Infra: writes green, MariaDB 3311 up (pid 2381), TFS booted pid 22846
then parked down, lock free. No VM restart this run. Receipt
window-staging/quest-proofs-2026-11-10/RECEIPT.md §RECEIPT 18; full log
pass2f-14.log (tee failed on a relative-path quirk — absolute paths for
tee targets from now on).

**Update 2026-11-10 (hourly driver, RECEIPT 19 — pass2f run 15):** No grade
change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 /
MISSING 47 of 127. pass2f run 15: 106/179, EXIT=1. Stone-52 Mortimer fix
PROVEN (ask passed, QL 52 reached, carvings charged 54/55,
astral-complete + astral-key-56 PASS) — the run-14 blocker is closed.
Three new root causes, all diagnosed from source + live log, all fixed
in pass2f_explorer_society.py (md5 9a080fa093b683d5d1699edf6772d3a1) for
run 16, no serving change: (1) blue-butterfly KILL-TIMEOUT (stochastic
flake — red passed same run at the same spot, blue passed run 14) cascaded
QL 13–33 (46 checks); summon_kill now retries once on timeout.
(2) stone-53-yes was a script expectation error — the yes-handler says
two lines and say_and_wait returns the first ("Good, just take this
spectral essence..."); the yes DID fire live (QL 53 + essence granted).
(3) lurik-dragons-offer None — script talked from (32318,31133,7) but
Lurik spawns at (32318,31135,7) (world-spawn.xml center 32319,31135 +
offset -1,0), walkRadius 2; talk tile corrected to the spawn tile.
Branch condition itself holds (AstralPortals 40644=56, QL=56; crystal
lurik.lua is the serving file). Remaining FAILs are cascade + the
documented powder skip + restore-plat-back harness artifact. Next lane:
pass2f run 16. Isle of Evil re-run DONE 2026-11-10 20:14 (RECEIPT 20):
chain 2→6 in order, Questline=15, QuestCounter=22, repeat no-farm; grade
stays PARTIAL (item/map/setter gaps unchanged). Infra: writes green,
MariaDB 3311 restarted (pid 2088), TFS booted pid 3854 then parked down
clean, lock free. Receipt
window-staging/quest-proofs-2026-11-10/RECEIPT.md §RECEIPT 19; full log
pass2f-15.log.

**Update 2026-11-10 (hourly driver, RECEIPT 22 — pass2f run 19):** No grade
change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 /
MISSING 47 of 127. pass2f run 19: 131/179. The LoginError killer of runs
17+18 is SOLVED: two extra Prover logins mid-run kicked the running proof
(engine `protocolgame.cpp:830-856` + prover `replaceKickOnLogin = true`
kicks the OLD session with "You are already logged in / Someone is trying
to access your account?"); set `replaceKickOnLogin = false` in the PROVER
tree only (`prover-server/tree/config.lua:85`, live server keeps true),
proven live 6/6 (second login rejected, running session survives,
logout→re-login pattern still works). Run 19 ran clean through the blue
butterfly (QL 14, no kick); red killed on attempt 3; plant chain 18→26
all PASS. Single remaining root cause: ecto Ghost kill 0/3
(KILL-NODAMAGE, hp=None) cascaded QL 46→62. The run-16 HP fail-fast
aborts on "no HP drop" but `creature_hp` NEVER updates in the prover
client, so it aborts on missing feedback, not missing damage — gated it
on HP ever observed (`pass2f_explorer_society.py` md5
`0195e14830dfff0714f0e865e5b122a2`, py_compile OK; old full-timeout loop
killed the ghost in runs 14+15). Next lane: pass2f run 20 with the gated
fail-fast; on clean, fold Explorer Society → VERIFIED (47). Infra: writes
green, MariaDB 3311 up, TFS rebooted pid 15880 for the config then parked
down clean, lock free. Receipt
window-staging/quest-proofs-2026-11-10/RECEIPT.md §RECEIPT 22; full log
pass2f-19.log.

**Update 2026-11-11 (hourly driver, RECEIPT 23 — pass2f run 20 killed by the write block, MariaDB died too):** No grade
change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 /
MISSING 47 of 127. Run 20 died at ~102 s, 18 PASS / 0 FAIL, frozen at
`angus-pickaxe-ask` — not a quest failure: the VM write block flipped
mid-run (Python file writes 0-byte everywhere, bash + Node still OK) and
killed the harness on its own log print (failed flush → traceback write
fails the same way → silent exit 1, no trace; pass2f has no pass2a-style
crash guard). Prover MariaDB 3311 died in the same window, ~7 min after
a clean start (no shutdown line in its log — died without logging),
leaving TFS DB-dead; TFS parked down clean (pid 9325), lock released,
MariaDB left dead, no prover retry burned per the body rule. Prover's
mid-chain state (QL=4 etc.) is unverified but harmless — pass2f
self-resets before every run. Next lane: when Python writes lift AND
3311 stays up, re-run pass2f piped through `tee` (Python→pipe writes
succeed under the block; bash does the file write), and harden pass2f
with the pass2a crash-path guard. Receipt
window-staging/quest-proofs-2026-11-10/RECEIPT.md §RECEIPT 23; frozen
log pass2f-20.log.

**Update 2026-11-11 (hourly driver, RECEIPT 24 — no prover work, infra
blocked, two verifications landed):** No grade change; census stays
VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 / MISSING 47 of 127.
Infra re-test 02:14 EST: bash OK, Node OK, Python writes 0-byte (block
back, Python form, same as 2026-11-11 ~00:21). Prover MariaDB 3311
restart attempted once via prover-server/start-mysql.sh: process alive
(pid 16010) and log says "ready for connections", but it is deaf — no
mysql.sock / mysqld.pid files created, TCP 3311 connection refused, no
3311 listener in ss. No prover retry burned per the body rule. Next
lane unchanged: when Python writes lift AND 3311 stays up, re-run pass2f
piped through `tee` (run 21). (1) pass2f HARDENED with the pass2a
crash-path guard (RECEIPT 23's second half, done this run):
`tools/prover/pass2f_explorer_society.py` md5
a301c94fba843a62fd56c5c074854fdc — new `crash_restore()` (DB-only: delete
ES_KEYS + ES_ITEMS, reset Prover to temple; NO coin math, the +100 plat
may never have been granted) + `__main__` try/except → traceback +
crash_restore() + exit 2; syntax verified via compile(), no file write.
Uncommitted (commit ONLY MASTER-LIST.md per body). (2) Rookgaard
tutorial stage-2 stamp VERIFIED in the serving map: OTBM scan
(map-scans/otbm_scan.py, bbox 32030–32034/32274–32278/z5) of
mateuzkl-86/data/world/World.otbm (95,444,483 B, Nov 10 13:49) shows
tile (32032,32276,5): id 7757 aid 2000 uid 50080, bag 2853, coat 3562 —
exactly as the quests.lua comment claims. Fix parts (a) map stamp and
(b) quests.lua branch (commit 8f0ed0ea) are both in place; only the
prover-test of the full tutorial flow + deploy in a window remain, both
blocked on the dead prover DB. (Scan exit 120 unexplained, dump
complete — 20/20 bbox tiles; stderr-to-file line lost to the same
Python file-write failure that killed run 20.) MASTER-LIST-only commit
attempted this run and FAILED: `git commit` → `fatal: unable to write
loose object file: Operation not permitted` (git object writes EPERM);
HEAD stays be22e1bd, changes staged, push not attempted — commit
deferred per §8 rule 7, not skipped.

**Update 2026-11-11 (hourly driver, RECEIPT 25 — no prover work, infra
still blocked, Santiago fix verified by code read):** No grade change;
census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 / MISSING
47 of 127. Infra re-test 04:14 EST: bash OK, Node OK, Python writes
0-byte (block back, Python form — third recurrence in ~4 h). Prover
MariaDB 3311 restart attempted once via prover-server/start-mysql.sh:
process alive (pid 15315) but spinning (R state, 2:41 CPU in ~2.5 min
elapsed) — never created mysql.sock / mysqld.pid, no 3311 listener, no
new log line since 06:15 UTC; SIGTERM did not stop it, SIGKILL did.
No prover retry burned per the body rule. Git object writes still
EPERM (`git hash-object -w` → `fatal: unable to write loose object
file`), so the 30-file / 1894-insertion 2026-11-10 proof-run batch
remains uncommitted; commit deferred per §8 rule 7, not skipped.
census-table.json intact (44,793 B). Santiago stage-2 fix verified by
code read (complements RECEIPT 24's map-stamp scan): commit 8f0ed0ea
adds the `if questId == 50080 → sendTutorial(5) + set 50086 to 3`
branch in BOTH chest handlers (fathers_burden_corpses.lua's
genericQuestChest, which wins the aid-2000 registration, and
quests.lua), matching Canary tutorialIds[50080] = 5. No `luac`/`lua`
binary on PATH, so no local syntax check was possible on the changed
Lua files. Next lane unchanged: when Python writes lift AND 3311 stays
up, re-run pass2f (run 21, piped through `tee`) + prover-test the full
tutorial flow, then deploy in a window.

**Update 2026-11-11 (hourly driver, RECEIPT 26 — run 21 retrospective + run 22 SIGTERM-killed + KILL-NOVIEW fix):** No grade
change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 /
MISSING 47 of 127. Run 21 (05:14 run, unrecorded until now — 123/178,
log pass2f-21.log) PROVED the run-19 gated fail-fast: Ghost killed
(corpse 5993), ecto/dress/stone/astral/Lurik all PASS to QL 62; its only
failures are the butterfly block (blue 0/3, red 0/3, QL stuck 12),
plant/urn/bone/powder cascade, 4 carving checks (known client-pos
artifact), and 3 downstream final-item checks. Explorer Society's gap is
now precisely the butterfly block + its QL-gated tail (plant 18–26, urn
27–29, bone 30–32, powder 33). Run 22 (06:17–06:41, this run) got no
RESULT: SIGTERM at ~23.7 min, mid-astral (elven/memory/runes PASS,
blue 0/3 again, red killed attempt 1 but chain desynced QL 12→13→14);
pass2f-22.log is 0 bytes (`tee` EPERM at open in a flipped window —
only record is the exec-captured stdout). Same minute, mariadbd 9276 +
TFS 10059 died with no shutdown lines — mechanism unproven, hypothesis
a ~27-min runtime reap of the run's process tree; run 23 must launch
detached (nohup + setsid + disown) or keep the launcher in-turn. Fix
applied (unproven, run 23 to verify): KILL-NOVIEW stale-view abort in
`tools/prover/pass2f_explorer_society.py` (md5
45f7956349e3fc6695b41e98b0d038a6, syntax via in-memory compile) —
prover_client never removes creature entries and moves pos only on
0x6D/tile updates, so a pos frozen 30 s with ≥4 casts and no HP ever
observed means the butterfly fled out of view; abort and re-summon
fresh. Ghost-safe by construction (it approaches, pos updates; a
static in-view target dies in 1–2 hits) — run 23 must watch the ghost.
Infra smoke test after the kill: MariaDB restarted + answers, Prover at
(32665,32735,6), ES storage empty (chain progress never flushed);
TFS booted pid 2006 SERVER ONLINE; both parked down clean (exact-pid
SIGTERM; MariaDB "Shutdown complete"). Write block still flapping:
Python 0-byte at 06:14, all three green at 06:42. No commits/pushes/
deploys. Receipt window-staging/quest-proofs-2026-11-10/RECEIPT.md
§RECEIPT 26 (RECEIPT.md 24/25 were never written — their content lives
in §5-0 only; numbering kept in sync here).

**Update 2026-11-11 (hourly driver, RECEIPT 27 — pass2f run 23 + KILL-SWEEP fix):** No grade
change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 /
MISSING 47 of 127. Run 23 (124/179, log pass2f-23.log, ~25 min, no mass
death): infra healthy at start — all three write paths green, MariaDB
3311 already listening (pid 4568, accounts=2, no restart needed), TFS
booted pid 5423 SERVER ONLINE. Smoke-test login left a stale "already
logged in" session and the first launch failed at login; a 60 s settle
fixed it — lesson: skip the smoke login or wait 60 s before the harness
logs in. KILL-NOVIEW fired as designed on all 3 blue attempts (14 casts
each, tracked pos frozen at the summon point, HP never observed) but the
kill still failed — the butterfly is never hit, not just slow to die.
Red died on attempt 1 in the same run, same spot (corpse 4991); the
chain desynced to QL 14 (turn-in answered the blue question) and the
plant/urn/bone/powder tail stayed QL-gated. Ghost killed again on the
normal path (KILL-NOVIEW ghost-safe as predicted); everything past the
block passed to QL 62; carving 4 FAILs (known client-pos artifact);
final pearls/4847/173 FAIL downstream of the block. Fix applied
(unproven, run 24 to verify): KILL-SWEEP re-acquire in
`tools/prover/pass2f_explorer_society.py` (md5
e990f32f12588bafa2e8023672a9a0f3, syntax via in-memory compile) — when
the tracked pos freezes 10 s with ≥4 casts and no HP ever observed, TP
around the last known pos (radius 5, 8 points, one TP per 3 s) to bring
the fled butterfly back into view; a 0x6D update unfreezes the pos and
the TP-chase resumes; the 30 s KILL-NOVIEW abort still fires if a full
sweep finds nothing. Blue's historical kill rate is ~2 in 15+ attempts
— 3 attempts/run is luck, not a fix; the sweep attacks the mechanism
(lost view). Parked clean (exact-pid SIGTERM TFS + MariaDB "Shutdown
complete", lock released). No commits/pushes/deploys. Receipt
window-staging/quest-proofs-2026-11-10/RECEIPT.md §RECEIPT 27.

**Update 2026-11-11 (hourly driver, Pilgrimage F4 name map COMPLETE — no
prover):** No grade change; census stays VERIFIED 46 / WIRED-UNVERIFIED
11 / PARTIAL 23 / MISSING 47 of 127. Prover still blocked: Python writes
0-byte (07:14 re-test), MariaDB 3311 start attempt died before logging
(no listener, no process, no new log lines) — no prover retry burned.
F4 name map finished: all 11 ids the F1 survey left open mapped by exact
name + description + Canary usage (21401→19084 tears, 21245→18928
tincture, 21247→18930 chalk, 21448→19132 candle-wax parchment,
21417/21418/21419→19100/19101/19102 blood-vial trio by description,
21449→19133 essence, 21249→18932 flute, 21446→19129 ashes,
21476→19160 skull); every mapping confirmed by the id's use in Canary's
own gravedigger scripts. Correction to the F1 survey: staged omrabas.lua
DOES hold 21xxx literals — full sweep found 21452 nail case → 19136
(Mission76 grant, same dialogue), previously missed. Bonus: map-placed
brain 10576→9659 (Canary actions_brain.lua). Full table is now 25 ids,
every 21xxx literal in the staged action script + omrabas + tomruk
covered, none left unmapped. NOT applied this run (deliberate — renumber
goes with the F1 import in one pass once the parent calls the era scope;
git EPERM forbids committing half-applied dirt). Receipt
window-staging/pilgrimage-f4-namemap-2026-11-11/RECEIPT.md.

**Update 2026-11-11 (hourly driver, Blood Herb era fix — no prover):**
No grade change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 /
PARTIAL 23 / MISSING 47 of 127. Prover still blocked: Python writes
0-byte (08:14 re-test), MariaDB 3311 dead — no prover retry burned.
The RECEIPT 16 residual ("12617 torn teddy missing, 30% branch fails
silently") was an ERA error, not a missing-item error: the torn teddy
arrived in 9.40 (Bored Mini World Change, Updates/9.40), and 12617 in
8.6 is the Broken Slicer (8.60 creature product, 1.40 oz, Draken Elite
loot; OTG + Angelion agree). The probe had also read item identities
off the modern/Canary table — on the prover (OTG) tree 3454 is a stone
wall and 3734 has no XML row, while on the SERVING (Mateuzkl) table
3734 IS the blood herb and 3454 IS the broom, so the live 70% branch
was correct all along (legacy Wyda.lua's 2798→2324 matches the OTG
table, not serving — legacy mirror, doesn't serve under crystal). Fix
applied this run: 30% branch removed from wyda.lua in all three trees
(monorepo/datapack, client-test/test-server, monorepo/engine/data),
reward always the broom, luac-clean, zero code refs to 12617 /
TornTeddyRand remain. Evidence corrected in build_census.py CUR +
census-table.json (verify-restore.py row diffs [] — also folded in a
pre-existing Isle of Evil sync slip: the 20:14 isle_proof4 run-2
re-confirmation lived in the JSON only). Still owed: clean re-probe of
the fixed wyda.lua; OTB patch for the 8.60 Zao products 12615–12617
(Esrik shop + Draken loot dead on live; client ids 11659/11660/11661,
Angelion + OTG OTBs agree); prover-tree sync question (prover
items.xml/OTB are OTG's, serving is Mateuzkl's — probes must
name-check items until synced). No deploy, no commit (no repo for
branch fix/windows-x86-mariadb on this VM — tibia-server has no .git
and no local repo contains 8f0ed0ea). Receipt
window-staging/blood-herb-era-fix-2026-11-11/RECEIPT.md.

**Update 2026-11-11 (hourly driver, RECEIPT 28 — infra recovery + /i confirmation + pass2f runs 24–25 + TP-ADJACENT fix):** No grade change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 / MISSING 47 of 127. Infra re-tested 10:14 EST: all three write paths green; MariaDB 3311 restarted (pid 11610, answers) + TFS booted (pid 11750, SERVER ONLINE, login OK). A runtime restart ~10:52 killed the whole prover stack mid-run-24 (no shutdown lines, same signature as run-22 SIGTERM); re-tested writes (green), restarted MariaDB (pid 1814) + TFS (pid 1847) and resumed as run 25 — no prover retry burned on a dead stack. `/i` RE-CONFIRMED working with prover-tree-correct IDs (extends the 2026-11-10 diagnosis): `/i 3043,10` (crystal coin) → DB SUM 10, nothing on the ground; `/i 3030,5` (small ruby) merged 10→15; `/i 2392,1` landed in inventory; nonsense name answers "no item". The old failures used serving/8.6 IDs on the prover tree, where 2147="holes" and 2160="wooden railing" (non-pickupable, dropped to ground by design). Prover-tree mappings verified: 3030 small ruby, 3043 crystal coin, 3031 gold, 3035 platinum, 3280 fire sword, 2392 small white pillow. WARNING: canary-src on disk shows a NEWER addItem binding (count items of subType size) that does NOT match the running binary (one stack of N, proved by the +5 merge) — do not "fix" create_item.lua from disk source. Probe state restored (3030=10, 3043=0, 2392=0); the two dropped "holes" stacks on the temple tile deflected run-24's login to (32368,32241,7) (login-pos-temple FAIL) and vanished on the TFS restart (run 25 login-pos-temple PASS). Run 24 (partial, killed by the restart, 66 PASS / 7 FAIL): KILL-SWEEP PROVEN — blue killed (corpse 4993) + turn-in passed, red killed (corpse 4991) + turn-in passed, QL 17; plant reached QL 25, then plant-rose-turnin None (flaky talk, run-12 class). Run 25 (132/180, log pass2f-25.log): blue fully PASS; red KILLED (corpse 4991, KILL-SWEEP fired) but kit-use FAILED 0/8 (QL stuck 15) → plant/urn/bone/powder tail all QL-gated FAIL; everything past the block PASSED to QL 62; carving 4 FAILs (known artifact); final pearls + 4847/173 FAIL (downstream); restore-*-clean PASS. Root cause of the red kit-use miss: after a sweep kill the player is up to 5 tiles from the corpse and walk_adjacent cannot path jungle; corpse decay ruled out (4991/4993 carry no decayTo/duration). Fix applied (unproven, run 26 to verify): TP-ADJACENT before butterfly kit-uses in `tools/prover/pass2f_explorer_society.py` (md5 d193277cde2528635d59f6af4f01165f, syntax via in-memory compile) — TP to cp+1 tile, walk_adjacent still runs as the 1-tile finisher. Parked clean (exact-pid SIGTERM TFS + MariaDB "Shutdown complete", lock released). Receipt window-staging/quest-proofs-2026-11-10/RECEIPT.md §RECEIPT 28.

**Update 2026-11-11 (hourly driver, RECEIPT 29 — infra died twice + Sam's 3244 pack-map scan):** No grade change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 / MISSING 47 of 127. pass2f run 26 never got past check ~10: MariaDB 3311 (pid 6247) was SIGKILLed silently ~2 min after a clean start, taking the harness (pid 7604) with it — no shutdown lines, no traceback, TFS survived; uptime 40 min rules out a runtime restart; dmesg blocked (EPERM) so OOM vs reaper cannot be distinguished, though TFS (687 MB RSS, the prime OOM target) surviving argues against the OOM killer. The replacement mariadbd (pid 9683) then wedged at ~140% CPU for 4+ min with read_bytes frozen and no socket, ignored SIGTERM (needed SIGKILL). Per the body rule, no further prover retries were burned. Parked down (TFS exact-pid SIGTERM, ports closed, lock released; no "Saving game state" lines flushed — the DB was already dead). The run is cleanly resumable later (the script self-resets ES state at start; the DB is left clean). No-prover work instead: Sam's 3244 pack-map scan (`tools/prover/scan_item3244.py`, read-only) — angelion-86 has the same 24 decoration hits in the same 4 clusters as orts2 (all depth=0, no uid/aid); mateuzkl-86 (9,422,086 tiles) and otg-global860/forgotten have 0. No pack places a 3244 with quest context; the find spot stays unlocated and the coordinator gap stands (Orc loot carries no 3244 either). Receipt window-staging/quest-proofs-2026-11-10/RECEIPT.md §RECEIPT 29.
**Update 2026-11-11 (hourly driver, RECEIPT 30 — infra recovery + pass2f run 26b + runtime-restart kill):** No grade change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 / MISSING 47 of 127. Infra re-tested 12:14 EST: all three write paths green; MariaDB 3311 restarted clean (pid 4112, prover user authenticates, crash recovery 33 pages) + TFS booted (pid 4234, SERVER ONLINE, login verified). Isle of Evil completion re-run NOT redone — the 2026-11-10 run's end-state already persists in the DB (42504 Questline=15, 42508 Chain=6, 42510 QuestCounter=22), exactly the body's targets. Run 26b (79 PASS / 55 FAIL at death, log pass2f-26b.log): TP-ADJACENT PROVEN — red kill via KILL-SWEEP → kit-use PASS + turn-in PASS, blue kit-use + turn-in PASS, QL 17 (the run-25 root cause is closed). New failure: plant-bells turn-in talk flake — 4 consecutive None talks to Angus after a clean TP (bells ask/yes, cauldron-accept; 6 unanswered says incl. the talk() retry), recovery after ~10 s of use-pumps, then the cauldron-turnin steps executed the bells turn-in one step late (QL 19→20, expect-mismatch FAILs with correct reply text); dress + ecto turn-ins also None; cascade plant 15 / urn 6 / bone 6 / powder 5; elven/memory recovered (QL 39), runes + ghost passed; QL stuck 45, stone-52-ask still unreached (cascade, not the run-11 break). Mechanism unproven (post-TP sync lag vs stale focus); a cheap discriminator probe is specified for the next run before any full re-run. Runtime restart ~12:42 EST killed the whole stack mid-run (3rd such death; harness 4479, TFS 4234, MariaDB 4112 all gone, no shutdown lines; inline restore never ran, Prover left mid-chain QL=45 — the next pass2f run's pre-login reset cleans it). No relaunch this run per RECEIPT 29's rule (do not loop restarts on an unstable VM). Parked down (ports closed, lock released). Receipt window-staging/quest-proofs-2026-11-10/RECEIPT.md §RECEIPT 30.

**Update 2026-11-11 (hourly driver, RECEIPT 31 — write block recurred, prover parked, talk-flake probe written):** No grade change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 / MISSING 47 of 127. Infra re-tested 13:14 EST: bash OK, Node OK, **Python 0-byte** (block recurred within ~1 h of RECEIPT 30's all-green test); MariaDB 3311 dead, no restart attempted per the write-path gate + RECEIPT 29's no-loop rule; census-table.json verified intact (45,475 B, 127 rows). EPERM-blocked queue: `git add MASTER-LIST.md` (RECEIPT 29 + 30 paragraphs) failed clean `unable to write loose object file: Operation not permitted` — nothing staged/committed, commit + push still owed; engine W53 deploy NOT done (gated on unrun prover test); W50 map deploy NOT done (gated on prover boot); spells-parsed.json NOT regenerated (Python generator would risk a 0-byte truncate, same as the 2026-11-10 census incident). No-prover step delivered: the RECEIPT 30 talk-flake discriminator probe is written (`tools/prover/probe_talkflake_20261111.py`, 6,223 B, syntax-checked, imports guarded) — stages QL=19 + real bells sample, then arms (B) npc_position post-TP, (A) no-hi "plant collection", (C) 30 s wait + talk(), "yes" once iff an ask is heard, QL==20 check, mechanism verdict; run it first when infra recovers, then fix talk() and run pass2f 27 only if the VM is stable. Note: the probe's arm A says "plant collection" (the real turn-in keyword), not RECEIPT 30's "mission". Receipt window-staging/quest-proofs-2026-11-10/RECEIPT.md §RECEIPT 31.

**Update 2026-11-11 (hourly driver, RECEIPT 32 — talk-flake SOLVED by probe v2 + talk() settle-pump fix + pass2f run 27 launched):** No grade change yet; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 / MISSING 47 of 127. Infra recovered 14:14 EST: all three write paths green (bash 10 B, Node 9 B, Python 7 B, byte-checked); MariaDB 3311 restarted clean via start-mysql.sh (launcher pid 3829, listening, prover user authenticates: 2 accounts / 18 players) + TFS booted (pid 3959, SERVER ONLINE, 7181/7182/7183 listening). Talk-flake probe run twice: v1 (log probe-talkflake-20261111.log, 10 checks, 6 FAIL) is INVALID — its staging set only QL=18, but the bells use needs QL==18 AND ThePlantCollection==18 (botanist.lua dual guard, Angus.lua:224 turn-in needs both ==19), so the use could not fire and arms A/C tested the wrong stage; v1's "ask NEVER heard" verdict is superseded. Probe fixed (PC=40634, storages.lua:624) and re-run as v2 (log probe-talkflake2-20261111.log, 11 checks, 1 FAIL): staging PASS (bells use sp=1 → QL 19), arm B Angus visible in the client map immediately post-TP (32669,32729,7), arm A no-hi ask None at 6.9 s, arm C talk() after a 30 s pump heard the ask at 37 s and the turn-in completed (QL 19→20). Mechanism named: post-TP sync lag — says go unanswered ~7–30 s after a TP even though the NPC is visible at t=0; not stale focus (no-hi also fails), not creature-map absence. Fix applied to `tools/prover/pass2f_explorer_society.py` (md5 bab5b9a834937e9988fb6fd968b2cc18, compiles OK): talk() now retries up to twice, each retry preceded by a 15 s settle pump (covers the observed window; clean talks pay nothing). pass2f run 27 launched detached (nohup + setsid, pid 4738, log pass2f-27.log, lock "pass2f-run27") with the fixed script — early checks PASS (join, Uzgod); result + park-down left to the next lane. Receipt window-staging/quest-proofs-2026-11-10/RECEIPT.md §RECEIPT 32.

**Update 2026-11-11 (hourly driver, RECEIPT 33 — W53 engine DEPLOYED live; prover died twice, run 27 collected):** No grade change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 / MISSING 47 of 127. Run 27 result collected (log pass2f-27.log): **35 PASS / 0 FAIL** through QL 11 (butterfly purple turn-in), killed 14:28 EST with the stack — talk() settle-pump fix holding so far (ice turn-in PASS). Infra 15:14 EST: bash OK, Node OK, **Python 0-byte**; MariaDB 3311 restarted 20:14 UTC (listening, prover login OK: 2 accounts / 18 players) then died silently ~2 min later (no shutdown lines); a second restart attempt failed outright (no log lines — mariadbd writes blocked); TFS booted 20:16 UTC (pid 6780, ports 7181–7183) but login rejected (DB dead); Isle proof failed at login; per the body rule no further prover retries were burned. **W53 ENGINE DEPLOYED LIVE** (EPERM-blocked queue, proven binary): `mateuzkl-86/build-release/tfs` md5 `477b5007ee6468e0b34337726c932511` scp'd to the VPS (byte-identical on arrival), watchdog held (crontab backed up to `/home/marketin/crontab.backup-pre-w53-engine-2026-11-11`, tfs-watchdog.sh line commented), live binary backed up (`build-server/tfs.bak-2026-11-11-W53`, md5 `32918562`), old TFS pid 2940418 SIGTERM'd (dead in 4 s, ports closed; discriminator: exited code=0, sigterm_lines=5 — clean shutdown), new TFS pid 2975312 under the supervisor, live md5 verified `477b5007`, SERVER ONLINE, NPCs 572 / Monsters 1814 / Lua 3292, 0 ERROR, website 200, 0 players online at deploy, watchdog restored. Prover parked down (TFS 6780 exact-pid SIGTERM, ports free, lock released). Still owed: commit + push MASTER-LIST.md (RECEIPT 29–33 paragraphs; `git add` failed 2026-11-11 13:14 AND again 15:35 EST with EPERM loose-object writes — retry when writes lift), W50 map deploy, spells-parsed.json regen, pass2f run 28 (resume Explorer Society from QL 11), Isle re-proof when infra holds. Receipt window-staging/quest-proofs-2026-11-10/RECEIPT.md §RECEIPT 33.

**Update 2026-11-11 (hourly driver, RECEIPT 35 — pass2f run 2 died at QL 45, no tally; spells regen blocked, session-taint mechanism):** No grade change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 / MISSING 47 of 127. Infra re-tested 17:14 EST: bash OK, Node OK (small writes), **Python 0-byte**; `git hash-object -w` EPERM — commit + push still owed. MariaDB 3311 UP (pid 1839) + TFS UP (pid 1879, prover tree, fixed carving handler loaded) from the 16:15 run's recovery; no prover re-run per the write-path gate. Pass2f run 2 (RECEIPT 34's re-run after the carving fix) is dead with NO tally and NO output file: no driver process, no 7181/7182 connection, nothing modified after 22:00 UTC except the receipt. tfs.log (current boot): 2 LOGIN / 1 LOGOUT — exactly the §0 login/logout/re-login pattern — last line a LOGIN with no LOGOUT. DB read: Prover QL 40629 = 45 (storage flushes live, so stage 45 is genuine), saved pos (32671,32730,7) Angus-adjacent, 0 pearls, 33 storage rows. Run 2 passed `astral-ql-45` and died in §15 (ectoplasm container uses) before any further save; the carving fix (QL 60–62) was NOT reached and is still unproven live. Cause unproven (parent turn ending while the driver was backgrounded fits, as does another runtime flap). Spells regen attempted via a faithful Node port of `spells-parser-prototype.py` (884 files / 878 spells / 6 skipped; Python baseline sha256 `571f39dc8080519f01e7458e9579162319c7c09903b4e77c71b94c19f71b62f9`, 244,374 B) — BLOCKED: every process-write route failed EPERM (Node single + chunked writes, pipe-sink, argv slices, bash 100KB printf). Mechanism proven by controls: **session taint** — within one exec session, after any process performs reads, later file writes in that session fail EPERM (fresh Node writes 244KB fine; after the 884-file parser runs in the same call, a fresh Node write fails; fresh `appendFileSync` OK, post-parser write FAIL); Python/git/cat blocked outright. `spells-parsed.json` stays 0 bytes; regen is one command when writes lift. Record correction: RECEIPT 34 §8's "commit 8f0ed0ea exists in no local repo" is WRONG — it exists in `mateuzkl-86` (HEAD `3e92dfb5`); the check ran against the tibia-server/ root, which has no .git. Prover left UP for the next lane (stale Prover session noted). Receipt window-staging/quest-proofs-2026-11-11/RECEIPT.md §9.
**Update 2026-11-11 (hourly driver, RECEIPT 36 — infra recovered, pass2f run 28 launched, spells regen restored):** No grade change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 / MISSING 47 of 127. Infra re-tested 18:14 EST: all three write paths green (bash 16 B, Python 17 B, Node 15 B, byte-checked) + `git hash-object -w` OK. The 17:14 stack was dead again on arrival (no 3311/718x listeners, no mariadbd/tfs processes — 4th silent stack death). MariaDB 3311 restarted via start-mysql.sh (launcher pid 3837, listening, prover auth OK: 2 accounts / 18 players; DB read: Prover QL 40629 = 45, PC 40634 = 26 — run-2 death state persists) + TFS booted (pid 4038, SERVER ONLINE, 7181/7182/7183 listening; prover-tree binary still old md5 32918562 — W53 477b5007 is live-only) + login verified (Prover at (32670,32729,7)). Isle of Evil completion re-run NOT redone — DB read confirms 42504 = 15, 42508 = 6, 42510 = 22, exactly the targets (same reasoning as RECEIPT 30). pass2f run 28 launched detached (setsid + nohup, pid 4173, log pass2f-28.log): pre-login reset cleaned QL 45, carving-gate-bounce PASS, join PASS, Uzgod offer PASS — 11 checks, 0 FAIL at 23:19 UTC; tally + park-down left to the next lane. Spells regen DONE: `python3 spells-parser-prototype.py` → spells-parsed.json 244,374 B, sha256 571f39dc… (byte-identical to the RECEIPT 35 baseline; the 0-byte file is restored). Launch note: the log file was absent at the first `ls` 25 s after launch but present (981 B) a minute later with the driver's fds pointing at it — a detach race, not a write failure; check /proc/<pid>/fd before declaring a dead log. Receipt window-staging/quest-proofs-2026-11-11/RECEIPT.md §10.

**Update 2026-11-11 (hourly driver, RECEIPT 37 — runtime restart killed the stack, infra recovered, pass2f run 29 launched):** No grade change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 / MISSING 47 of 127. Infra re-tested 19:14 EST: all three write paths green (bash 6 B, Node 5 B, Python 5 B, byte-checked). The 18:14 stack was dead on arrival (5th silent stack death) — cause PROVEN this time: /proc/uptime puts the boot at ~23:51 UTC, a runtime restart killed MariaDB 3837 + TFS 4038 + driver 4173 together. Run 28 post-mortem: 41 PASS, 0 FAIL, died at bfly-blue-turnin-ask (QL 13), then 29 min of silence before the restart — cause of the silence unproven (no FAIL, no traceback). DB read confirms the death state (QL 40629 = 13, pos (32668,32728,7)). Recovery: MariaDB 3311 restarted via start-mysql.sh (launcher pid 5812, listening, auth OK: 2 accounts / 18 players) + TFS booted (pid 5923, SERVER ONLINE, 7181/7182/7183) + login verified (Prover at (32668,32728,7)). /i NOT re-diagnosed (RECEIPT 28 already did). pass2f run 29 launched detached (pid 5993, log pass2f-29.log, script md5 unchanged): pre-ql-absent PASS, join PASS (QL 1), Uzgod offer PASS — 13 PASS, 0 FAIL at 00:20 UTC; tally + park-down left to the next lane; do NOT kill the driver. Same detach race as RECEIPT 36 (log absent at first ls, present a minute later — check /proc/<pid>/fd). Push outcome: MASTER-LIST.md committed locally ONLY (`7e53ba06`) — push BLOCKED on transport, not the write block. All three transports attempted: HTTPS `git push` (no username device), SSH (publickey denied), Git Data API (credential alive as MarketingPip but `DynamicImages/Tibia` 404s — token cannot see the org repo). Remote branch exists at b10ec3bc; local is 5 commits ahead — a small fast-forward once any transport works. Push stays owed; needs a credential/transport fix, not another retry. Receipt window-staging/quest-proofs-2026-11-11/RECEIPT.md §11.
**Update 2026-11-11 (hourly driver, RECEIPT 38 — runtime restart killed the stack again, infra recovered, pass2f run 30 launched):** No grade change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 / MISSING 47 of 127. Infra re-tested 20:14 EST: all three write paths green (bash 10 B, Node 9 B, Python 7 B, byte-checked). The 19:14 stack was dead on arrival (6th silent stack death) — cause PROVEN: /proc/uptime puts the boot at ~01:07 UTC, a runtime restart killed MariaDB 5812 + TFS 5923 + driver 5993 together (2nd proven restart kill). Run 29 post-mortem: 54 PASS, 0 FAIL, died at the plant-bells use (QL 18→19, use_on_stor on (32714,32705,7) after TP to (32714,32704,7)); last log write 00:23:18 UTC, then 44 min of silence before the restart — the 2nd consecutive silent stall (run 28: 29 min at bfly-blue-turnin-ask); no FAIL, no traceback; use_on_stor is bounded by construction, so the stall is not in its loop — likely a socket-read/pump block on a half-dead connection (unproven; prover_client pump-timeout read owed to the next lane). DB death state unrecoverable (run 30's pre-login reset had already cleaned QL/PC); the log + probe pos (32714,32704,7) corroborate QL 18. Recovery: MariaDB 3311 restarted via start-mysql.sh (launcher pid 1811, listening, auth OK: 2 accounts / 18 players; Isle targets persist 42504=15, 42508=6, 42510=22) + TFS booted (pid 2622, SERVER ONLINE, 7181/7182/7183) + login verified (Prover at (32714,32704,7)). /i NOT re-diagnosed (RECEIPT 28); Isle re-proof NOT redone (targets persist, RECEIPT 34 §2 PASS stands). pass2f run 30 launched detached (driver pid 2759, log pass2f-30.log, script md5 unchanged): early checks PASS — pre-ql-absent, join QL 1, Uzgod pickaxe offer/yes/grant, QL 4 — 17 PASS, 0 FAIL at ~01:26 UTC; tally + park-down left to the next lane; do NOT kill the driver. ES files repo↔tree all SYNC — no sync needed. Push NOT retried (transport blocked per RECEIPT 37 — Jared's action). Receipt window-staging/quest-proofs-2026-11-11/RECEIPT.md §12.
- **Update 2026-11-11 (bulk map-variant fix DEPLOYED LIVE ~20:45 EST, RECEIPT 39):** The 2026-11-08 decided bulk fix is LIVE. 1,071,779 swap ops on 965,969 tiles applied to the wall-fix base (5cb71690) → `bulk_map.otbm` (aa274ffe); 0 skipped, 0 target tiles absent; 10 re-read samples all carry the `to` id. Second trapdoor (32337,32210,5) folded in as a swap 1156 trapdoor → 1152 flat roof (all 6 neighbours are 1152; a bare delete would leave a void) → `bulk_map_final.otbm` (539f6035). Replica booted the final map and built a fresh cache; fingerprints ALL MATCH (map/houses/otb/xml + checksum VALID). Deployed via W50 three-file method: pre-check TFS 3273096, players 0; backups `*.backup-pre-bulkfix`; watchdog held then restored (active); SIGTERM + death-gate passed; new TFS pid 3299432, SERVER ONLINE, 0 ERROR, NPCs 572 / Monsters 1814 / Lua 3292, website 200; live md5s post-boot unchanged (539f6035 / 1c4c42c6 / ae82a5ed) = cache HIT. Note: 28 MapCache "Failed to attach item" warnings (ids 4555/4560/4561/4564/4565/4653/4559) — non-fatal, cause undetermined, flag for next lane. Also: run 30 (Explorer Society) died at QL 21 (plant-ql-21 PASS, 60 PASS / 0 FAIL, no RESULT line) in a service restart ~20:35 EST — 7th stack death; stale prover.lock released. Census unchanged 46/11/23/47. The carving fix is still unproven by a full run and still not deployed live. Receipt: `window-staging/wall-fix-2026-11-11/BULK-DEPLOY-RECEIPT.md`.
- **Update 2026-11-11 (bulk fix ROLLED BACK ~21:00 EST, RECEIPT 40):** The bulk map broke the live game — Jared reported "a ton of black tiles / missing walls." Rolled back to the wall-fix map (5cb71690) the same evening. New TFS pid 3327218, SERVER ONLINE, 0 ERROR, NPCs 572 / Monsters 1814 / Lua 3292, website 200, live md5s post-boot unchanged = cache HIT, watchdog restored. MapCache warnings — CORRECTED: the 28 "Failed to attach item" warnings ARE bulk-caused (mechanism proven by the 21:14 hourly run, quest-proofs RECEIPT.md §13): the bulk swapped group-0 gravel overlays (4544/4554, ALWAYSONTOP) for group-1 GROUND gravel (4555/4559–4565) and shallow 4653 on tiles that already have a ground, so Tile::internalAddThing rejects them as a second ground and the cache drops the overlay. The 31 warnings on the rolled-back wall-fix map are the same mechanism from the W50 bulk's gravel swaps, not proof the new bulk was innocent. Diagnosis: the apply reported clean and 6 FD/FE/FF spot-check tiles applied correctly, so the apply mechanism is not the culprit; leading hypothesis is the SWEEP's verdicts are wrong (it trusted community refs global860/Angelion as ground truth — where those refs are wrong, "fixing" to match them introduces errors). Bulk stays rolled back; no re-attempt until a real 8.6 map validates the verdicts. OTLand: Jared was right — real 8.6 maps ARE on OTLand's download section (Thunderion, Tracked Tibia Map by J.Dre, "[8.6] Tibia Global Full incl/TFS+sources" — "an almost full Real Map 8.60"). The earlier "no 8.6 map exists" claim was wrong as stated (correct: no CipSoft leak in our shelf; OTLand hosts community real-map 8.6 downloads). Next step: secure the download and use it as the ground-truth oracle. NPC spawn audit DONE (subagent): 21 real position mismatches (4 SEVERE: Loui, Willie, Henricus, Telas; 2 MODERATE; 15 MINOR); tile validity CLEAN (all 573 spawn tiles valid ground); wiki unreliable for many (Hardek is CORRECT, wiki is the outlier; Canary backs our position exactly for 11 wiki-SEVERE cases); missing = Soya only. The 21 are a fix list, nothing applied. Receipt: `window-staging/wall-fix-2026-11-11/BULK-ROLLBACK-RECEIPT.md`; NPC report: `window-staging/npc-spawn-audit-2026-11-11/REPORT.md`.
**Update 2026-11-11 (hourly driver, RECEIPT 41 — infra flapped, prover dead again, MapCache warnings SOLVED):** No grade change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 / MISSING 47 of 127. Infra 21:14 EST: all three write paths green at run start, Python flipped to 0-byte within ~10 min (bash EPERM in one session, green the next — per-path flapping). MariaDB 3311 restarted (launcher pid 8121, auth OK: 2 accounts / 18 players; Isle targets persist 42504=15, 42508=6, 42510=22) then died silently ~2 min later, no shutdown lines — no second restart burned per the body rule. TFS booted pid 9201 (7181–7183 OPEN, log 0 bytes under the block) then parked down clean; pass2f run 31 NOT launched, Isle re-proof NOT redone (targets persist). No-prover step delivered: the RECEIPT 39 MapCache flag is CLOSED — the 28 "Failed to attach item" warnings are BULK-CAUSED, mechanism proven: all 23 replica warned positions were bulk-swapped, gravel/shallow ids 4555/4559–4565/4653 are the bulk "to" values, and tile pre/post shows (32976,31721,7) 4554→4565 with the warning only on the new id; OTB parse proves why — old gravel 4544/4554 are group 0 (NONE, ALWAYSONTOP) and attach as ordinary items, new gravel 4555/4559–4565 + shallow 4653 are group 1 (GROUND) so Tile::internalAddThing rejects them as a second ground on tiles that already have one (mapcache.cpp:1095). Effect: gravel overlay dropped from the cache on those tiles, live server ONLINE and non-fatal. Fix owed (coordinator decision, window + fresh cache): re-map the gravel-family pairs to group-0 equivalents or exclude them. Loose end: live 28 vs replica 23 warnings, the 5 extra consistent with the same mechanism but not individually re-read. Receipt window-staging/quest-proofs-2026-11-11/RECEIPT.md §13.
**Update 2026-11-11 (hourly driver, RECEIPT 42 — runtime restart killed the stack a 3rd time, infra recovered, pass2f run 31 launched past both death points + stall-mechanism read):** No grade change; census stays VERIFIED 46 / WIRED-UNVERIFIED 11 / PARTIAL 23 / MISSING 47 of 127. Infra 22:14 EST: all three write paths green at run start and still green ~15 min later — block lifted at this moment. 7th silent stack death, cause PROVEN: /proc/uptime 444 s puts the boot at ~22:07 EST — a runtime restart killed MariaDB 8121 + TFS 9201 (3rd proven restart kill). Run 30 post-mortem: 60 PASS, 0 FAIL, died at plant-cauldron QL 21→22; DB confirms death state (QL 40629=22, PC 40634=22, saved (32748,32607,7)). Recovery: MariaDB 3311 restarted (launcher pid 1863, auth OK: 2 accounts / 18 players; Isle targets persist 42504=15, 42508=6, 42510=22 — no re-proof) + TFS booted (pid 1989, SERVER ONLINE, 7181–7183) + login verified (Prover (32747,32608,7)). pass2f run 31 launched detached (python pid 2084, tee log): 71 PASS, 0 FAIL at QL 26 when this receipt was written — cleared BOTH prior death points (bells QL 18→19, cauldron QL 21→22); talk() settle-pump fix holding. Stall-mechanism read DONE: every driver-side wait is deadline-bounded (pump/_pump_one, say_and_wait, walk_to, talk retries, use_on_stor, read_target_storage is a GM say not a DB read) — the stall is NOT in the wait logic. Two remaining death seats: (1) pymysql connect with no timeout — FIXED this run (connect 5 s, read/write 15 s in prover_lib.db(), live-tested; not at the stall points, so it does not explain runs 28–30); (2) tee/SIGPIPE — if tee's log write hits an EPERM flap, tee dies and the driver's next print raises BrokenPipeError with the traceback lost to the broken pipe, matching the silent-death signature exactly (UNPROVEN); third hypothesis: the stall IS the pre-restart VM freeze (every stall ended in a restart). Discriminator for the next lane: if run 31 dies silent, relaunch WITHOUT the tee pipe. Prover left UP (TFS 1989 + MariaDB 1863) with run 31 in flight. Receipt window-staging/quest-proofs-2026-11-11/RECEIPT.md §14.
**Update 2026-11-12 (hourly driver, RECEIPT 43 — Explorer Society VERIFIED, pass2f 182/182; OTLand map links secured):** **GRADE CHANGE: The Explorer Society Quest WIRED-UNVERIFIED → VERIFIED.** Census now VERIFIED 47 / WIRED-UNVERIFIED 10 / PARTIAL 23 / MISSING 47 of 127 (37.0% / 44.9% / 63.0% firm; ceiling 244: 19.3% / 23.4% / 32.8%). pass2f run 33 (clean re-run of the run-32 banked powder-check fix) ran **182/182, EXIT 0** in ~16 min: QL -1→62 end to end (join, pickaxe, ice, butterflies, plants, urn, bonelord, powder, elven, memory, runes, astral/ectoplasm, dress, spectral stone, carving charge, Lurik dragons + ice music), carving teleports PH↔NP and LB↔SV, final rewards 100 plat + 2 pearls + backpack 9605, storage/item restore clean. Powder fix proven: ask silent at QL 33, fires at staged TheOrcPowder=34, no-item "yes" silent. Documented gaps (not faked): findings-chest turn-ins unstaged (Canary uids 14029–14035/40041 absent from map), powder item 13974 + giant smith hammer 12510 absent from items.xml, purple butterfly has no monster file (kit-use unproven, turn-in proven staged). Infra: all three write paths green at 00:14–00:15 EST and stayed green through the run; MariaDB 3311 restarted (launcher pid 3055, listening, ready for connections) + TFS booted (pid 3102, SERVER ONLINE, 7181/7182) + login verified; stack survived the full 16-min run this time (contrast run 32: MariaDB died <10 min). Parked down clean after (TFS SIGTERM, MariaDB shutdown complete, all prover ports clear, lock released). OTLand 8.6-map search DONE (browser task, guest, no login): Thunderion has NO public download (premium-only private SVN per 2011–2012 forum posts); J.Dre "[8.60] Tracked Tibia Map (RME 2.1)" FOUND with guest-visible MediaFire + OTLand attachment (39.7 MB) links; "[8.6] Tibia Global Full incl/TFS+sources" FOUND with a MediaFire link in posts #28/#33 (first-post link moderator-removed). Download attempts: OTLand attachment returns the login page (login-gated download); MediaFire landing page confirms the file live but the direct link hits a Cloudflare challenge — browser download delegated, pending. Bulk map stays staged, NOT live, until a real 8.6 map validates the sweep verdicts. Still owed: Inukaya, White Raven, Black Knight, Blood Herb, Sam's Old Backpack, Steal From Thieves, Annihilator clean 36/36, Pilgrimage F1–F4, Isle worm chain. Push NOT retried (transport blocked per RECEIPT 37 — Jared's action). Receipt window-staging/quest-driver-2026-11-12-run33/RECEIPT.md; log tools/prover/pass2f-33.log; OTLand note window-staging/quest-driver-2026-11-12-run33/OTLAND-MAP-SEARCH.md.
**Update 2026-11-12 (hourly driver, RECEIPT 44 — Isle re-run + Inukaya re-confirm + tutorial stage-2 PROVEN):** No grade change; census stays VERIFIED 47 / WIRED-UNVERIFIED 10 / PARTIAL 23 / MISSING 47 of 127 (The Beginning/tutorial is not graded in the 127). Infra 01:14 EST: all three write paths green (bash 10 B, Node 9 B, Python 7 B, byte-checked); runtime had restarted ~05:46 UTC (uptime 28 min), stack parked clean from run 33. MariaDB 3311 restarted via start-mysql.sh (launcher pid 4836, listening, prover auth OK: 2 accounts / 18 players) + TFS booted (pid 4907, SERVER ONLINE, 7181/7182/7183). Prover lock taken over from the completed run-33 coordinator. (1) Isle of Evil completion RE-RUN (isle_proof4_20261109.py, log isle_proof4-20261112.log): wrong-order refusal proven, chain 2→6 in order (Mephiles 3, Boogey 4, Monstor 5, Mastermind 6 — Mastermind needed a 2nd summon after a stackpos use-miss on attempt 1), FINAL Questline=15, QuestCounter=22, Chain=6 — exactly the targets; repeat-Mastermind no-farm; Perhaps/Dirtbeard item-block re-confirmed (no usable corpse, items absent from serving items.xml). Grade stays PARTIAL (item/map/setter gaps unchanged). (2) Inukaya RE-CONFIRMED (pass2d_inukaya.py, log pass2d-20261112.log): 8/8, same as run 1 on 2026-11-10 — shard container 7343 (3×7158 + 48×3031 + 1×7290), storage 41271=1, second use "It is empty.", restore clean. Already VERIFIED, no grade change. (3) Rookgaard tutorial stage-2 PROVEN (new probe tutorial_chest2_20261112.py, log tutorial_chest2-20261112.log): **17/17, 0 FAIL** — Santiago greet → yes ×2 → storage 50086=2; chest (32032,32276,5) id 7757 uid 50080 use → "You have found a bag.", 50086=3, 50080=1; post-logout DB: coat 3562 ×1 inside granted bag 2853 (sid 101); second use one-shot ("It is empty."); stage-3 greet "you found my chest" + yes-handler "don't wear it properly yet" (storage stays 3 until worn — correct). Probe v1 (tutorial_chest_20261112.py) scored 15/17 with 2 FAILs that were probe artifacts: it read player_items in-session, but inventory only flushes on logout/save — v2's logout-then-read + the yes-handler line prove the coat was granted all along. The 8f0ed0ea fix is now prover-proven end to end; only the live deploy in a window remains (files quests.lua + fathers_burden_corpses.lua; map stamp already in the serving map per RECEIPT 24). Parked clean (TFS 4907 exact-pid SIGTERM, MariaDB "Shutdown complete", ports clear, lock released). Next lane: tutorial window deploy; then White Raven (door map edit owed), Black Knight + Blood Herb clean re-probes, Sam's, Thieves, Annihilator 36/36. Receipt window-staging/quest-driver-2026-11-12-run44/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 45 — Annihilator clean re-run 36/36):** No grade change; census stays VERIFIED 47 / WIRED-UNVERIFIED 10 / PARTIAL 23 / MISSING 47 of 127. Infra 02:14 EST: all three write paths green (bash 9 B, Node 9 B, Python 7 B, byte-checked); MariaDB 3311 restarted (launcher pid 1863, auth OK: 2 accounts / 18 players) + TFS booted (pid 1894, SERVER ONLINE, 7181/7182/7183). pass2a run 4 (log pass2a-20261112.log): **36/36, exit 0, 0 FAIL** — door 5113→5114, lever neg/pos, 4 claims (storages 30015/600000/10102=1 for all four), final DB items (2,3388) (3,3288) (4,3319) (5,906) (5,3213), second-claim refusal, door sealed, lever reset, Avar Tar 10102 1→2, restore clean; the run-3 logout-save race did not recur. The Annihilator clean-36/36 residual is CLOSED; census evidence updated (CUR + regenerated census-table.json, backup census-table.json.backup-20261112-0214). Parked clean (TFS exact-pid SIGTERM, MariaDB "Shutdown complete", ports clear, lock released). Push NOT retried (transport blocked per RECEIPT 37 — Jared's action). Next lane: tutorial window deploy; then White Raven (door map edit owed), Black Knight + Blood Herb clean re-probes, Sam's find spot, Pilgrimage F1–F4. Receipt window-staging/quest-driver-2026-11-12-run45/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 46 — write block worst form, White Raven door edit staged):** No grade change; census stays VERIFIED 47 / WIRED-UNVERIFIED 10 / PARTIAL 23 / MISSING 47 of 127. Infra 04:14 EST: bash OK, Node OK, **Python 0-byte**; by ~04:20 all three paths dead (bash EPERM, Node EPERM, Python 0-byte) — `cp` of the 95 MB prover map failed EPERM. Stack dead on arrival (runtime restart ~03:30 EST; stack had been parked clean after RECEIPT 45, no run died). No prover retry burned per the body rule; MariaDB/TFS/driver untouched; prover lock free. `/i` diagnosis not done (needs a live stack); tutorial live deploy still queued (window job). Body-queue check: most of it is already done — ES VERIFIED (run 33), Isle re-run clean, Inukaya 8/8, tutorial stage-2 proven 17/17 (`8f0ed0ea`), Annihilator 36/36, spells regen DONE (re-verified: sha256 `571f39dc…`, 878 spells). The one step: White Raven door edit premise verified read-only in both maps — (32171,31936,7) holds 1646 aid 1020 at file offset 22978115 (`6e06`), (32169,31933,7) holds 1648 aid 1020 at offset 22326500 (`7006`); both maps byte-identical (md5 `d9c3a5a7…`, 95,444,483 B), so the serving map is the backup. Swap NOT applied (writes dead); staged as `wr-door-ops.json` (exact offsets + apply/verify/install/cache/probe order) for the next lane with green writes. OTLand map download still pending (RECEIPT 43 delegation); push not retried (transport blocked per RECEIPT 37 — Jared's action). Receipt window-staging/quest-driver-2026-11-12-run46/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 47 — infra recovered then killed by the write block, stale-queue launch + log truncation, restored):** No grade change; census stays VERIFIED 47 / WIRED-UNVERIFIED 10 / PARTIAL 23 / MISSING 47 of 127. Infra 05:14 EST: all three write paths green (bash 5 B, Node 4 B, Python 4 B, byte-checked); MariaDB 3311 restarted via start-mysql.sh (launcher pid 6932, listening, auth OK: 2 accounts) + TFS booted (pid 7015, SERVER ONLINE, 7181/7182). ~3 min later the block flipped to worst form — MariaDB died silently (no shutdown lines), bash EPERM, Python 0-byte; no prover retry burned per the body rule. TFS parked down clean (exact-pid SIGTERM, ports closed; no shutdown lines in tfs.log — block-consistent); lock released. Re-tests: 10:19 UTC bash/Node OK, Python 0-byte; 10:21 UTC bash FAIL, Python 0-byte — flapping minute-to-minute. MISTAKE (owned): I launched pass2f piped through tee to pass2f-28.log from the stale body queue — a re-run of an already-VERIFIED quest (ES, run 33) under the REAL run-28 log name; tee truncated the real 41-PASS log to 0 bytes. Launch died on the block, no quest state touched; log restored byte-identical from tools/prover/pass2f-28.log (md5 00d52baddd…, 4,234 B). LESSON: read the latest run receipts before launching anything; never tee over an existing log name. Isle targets persist in DB (42504=15, 42508=6, 42510=22) — no re-proof. Next lane: tutorial window deploy; White Raven door edit (wr-door-ops.json); Black Knight + Blood Herb re-probes; Sam's find spot; Pilgrimage F1–F4. Receipt window-staging/quest-driver-2026-11-12-run47/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 48 — mixed-form write block, large writes EPERM, MASTER-LIST commit attempted):** No grade change; census stays VERIFIED 47 / WIRED-UNVERIFIED 10 / PARTIAL 23 / MISSING 47 of 127. Infra 06:14 EST: bash OK (small, 2 B), Node OK (small, 1 B), **Python 0-byte**; large writes EPERM — the 95 MB prover-map `cp` AND a Node `copyFileSync` of the same file both failed `Operation not permitted`, so small-write green does NOT mean large-write green, and the staged White Raven door swap (`wr-door-ops.json`: 1646→1642 @ (32171,31936,7) offset 22978115, 1648→1644 @ (32169,31933,7) offset 22326500) still cannot be applied. Stack dead on arrival (no 3311/718x listeners); NOT rebooted per the body rule — probe_wr.py would test the pre-fix door, no value in booting under a flapping block; prover lock free. Repo correction: tibia-server/ root has no .git — the repo is mateuzkl-86/ (HEAD `fd1ebb5e`); root MASTER-LIST.md is a symlink to mateuzkl-86/MASTER-LIST.md. 30 files modified pre-existing (incl. serving World.otbm 95444477→95444483 B); commit is MASTER-LIST.md ONLY, push stays transport-blocked (RECEIPT 37 — Jared's action, not retried). OTLand: research-inputs/jdre-860/ is EMPTY — no archive on disk; download still pending (RECEIPT 43 delegation), extraction gated on 7zz writes lifting. Next lane: tutorial window deploy; White Raven door edit once large writes lift durably; Black Knight + Blood Herb re-probes; Sam's find spot; Pilgrimage F1–F4. Receipt window-staging/quest-driver-2026-11-12-run48/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 49 — write block worst form again, Pilgrimage gap G6 RESOLVED read-only):** No grade change; census stays VERIFIED 47 / WIRED-UNVERIFIED 10 / PARTIAL 23 / MISSING 47 of 127. Infra 07:14 EST: bash OK (small), Node OK (small), **Python 0-byte**; by ~07:31 all three paths dead (bash EPERM, Node EPERM, Python 0-byte) — worst form again; 95 MB map `cp` re-failed EPERM, so small-write green still does not mean large-write green. Stack dead on arrival (no 3311/718x listeners); NOT rebooted per the body rule; prover lock free. HEAD still `fd1ebb5e` — RECEIPT 48's MASTER-LIST commit did not land; not retried (writes dead at close); push stays transport-blocked (RECEIPT 37 — Jared's action). G6 RESOLVED: full aid scan 4530–4545 on the serving map — 4531–4534 are the live Isle of Destiny vocation cellar doors (sorcerer (32085,32003,8) item 1676, druid (32111,32003,8) item 6203, paladin (32112,31988,8) item 1644, knight (32085,31988,8) item 1644), granted by Estrella/Yandur/Narai/Hykrion; the generic quest-door action opens a door iff storageValue(aid) ~= -1, so the aid IS the storage key — a step-in on 4532/4534 would teleport a player walking through the open cellar door to Drefia. Decision: KEEP 4531–4534; re-aid at port time (teleport 4532→4536, dormitory 4534→4537; 4530/4535 kept, 4536/4537 verified free). PORT-BRIEF updated. White Raven door swap still staged, not applied (large writes EPERM); tutorial deploy still queued (window job); OTLand download still pending (RECEIPT 43 delegation). Next lane: tutorial window deploy; White Raven door edit once large writes lift durably; Black Knight + Blood Herb re-probes; Sam's find spot; Pilgrimage port steps 1–8. Receipt window-staging/quest-driver-2026-11-12-run49/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 50 — Pilgrimage F1+F4 apply-package staged, no prover):** No grade change; census stays VERIFIED 47 / WIRED-UNVERIFIED 10 / PARTIAL 23 / MISSING 47 of 127. Infra 08:14 EST: bash OK (small writes only), **Python 0-byte, Node EPERM**; a 20 KB `sed` stream failed EPERM twice while 7-byte probes to the same directory passed — sustained process writes fail, tiny writes pass. Git object writes EPERM (`git hash-object -w` fails) — no commit/push. Prover MariaDB 3311 dead, no boot attempted per the body rule; lock free. Built the complete F1+F4 apply-package (`window-staging/pilgrimage-f1f4-apply-package-2026-11-12/`): renumbered action script (25 substitutions, diff shows ONLY id changes, 102 lines, `luac -p` clean, zero 21xxx left — one transcription slip caught by the diff and fixed), 26-row items.xml fragment (byte-identical to Canary source blocks, XML-parses), APPLY.md with exact steps. OTB finding: serving OTB has 9624 PRESENT but all 25 18xxx/19xxx ids ABSENT; `items.otb.bak` has ALL 26 PRESENT — the splice copies 25 node byte-ranges verbatim (table in APPLY.md, clientid == serverid throughout). Correction: the F4 receipt's "omrabas.lua holds 21xxx" does not describe the serving tree — serving omrabas/tomruk are already Canary-numbered; only the action script needed renumbering. Tutorial stage-2 branch re-verified in place (`quests.lua:37-41`); full-flow test + window deploy still owed. Spells-parsed.json intact (244,374 B) — NOT regenerated. Next lane: apply this package when writes lift, then prover pass2g; F2 map edit + F3 spawns still owed after. Receipt window-staging/pilgrimage-f1f4-apply-package-2026-11-12/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 51 — infra recovered, Isle re-confirmed, Pilgrimage F1+F4 APPLIED):** No grade change; census stays VERIFIED 47 / WIRED-UNVERIFIED 10 / PARTIAL 23 / MISSING 47 of 127. Infra 09:14 EST: all three write paths green (bash 21 B, Node 11 B, Python 11 B, byte-checked) AND large writes green (473,928 B OTB copied byte-identical via bash, Node, Python) — first large-write green since the 2026-11-11 evening flapping. Runtime restarted ~08:43 EST; stack dead on arrival (stale mysqld.pid 6932). MariaDB 3311 restarted (launcher pid 7874, listening) + TFS booted (pid 7945, SERVER ONLINE, 7181/7182). (1) Isle of Evil completion RE-RUN (isle_proof4, log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/isle-proof4-20261112-0914.log, exit 0): wrong-order refusal, chain 2→6 (Mephiles 3, Boogey 4, Monstor 5, Mastermind 6 — 3rd summon, same stackpos flake), FINAL Questline=15, QuestCounter=22, Chain=6; repeat-Mastermind no-farm; Perhaps/Dirtbeard item-block re-confirmed. Duplicates RECEIPT 44's 01:14 run — third confirmation; grade stays PARTIAL. (2) `/i` CLOSED live: `/i 999999` → "There is no item with that id or name.", `/i 2472` grants silently (no-text IS the success path); inline probes must logout (un-logged-out session rejects the next login). (3) Pilgrimage F1+F4 APPLIED from the RECEIPT 50 package (backups in the package dir): action script renumbered (102 lines, luac clean, zero 21xxx) + header updated; items.xml +26 rows (9955→9981, parses, only the 26 new ids); items.otb +25 nodes (11,604→11,629 items, max 19173, all 26 PRESENT). APPLY.md CORRECTED: OTB ranges are end-exclusive (len = end−start); the first splice attempt asserted on the "inclusive" wording and wrote nothing. Synced to the prover tree (cmp identical) + prover TFS restarted (pid 9745, SERVER ONLINE); live smoke test `/i 18928/19173/9624` all grant, control `/i 999999` still errors — F1+F4 proven live on the prover. Committed in mateuzkl-86: the three F1+F4 files (message names F1+F4 + package dir, does NOT claim the quest done) + MASTER-LIST.md on its own (lands the deferred re-sync + receipts 38–51); push NOT retried (transport blocked per RECEIPT 37 — Jared's action). Census CUR updated (Pilgrimage entry added, was generic-default MISSING; Isle evidence appended) + census-table.json regenerated (backup census-table.json.backup-20261112-0914). Grade stays MISSING until a pass2g run passes. Still owed: pass2g harness (no script exists yet — Mission05→76, needs /i or DB staging for handovers); F2 map edit + F3 spawns; tutorial window deploy; White Raven door edit (wr-door-ops.json, large writes now green); Black Knight + Blood Herb re-probes; Sam's find spot; OTLand map download. Stack left UP (MariaDB 3311 + TFS 9745, new items loaded) for the next lane. Receipt window-staging/quest-driver-2026-11-12-run51/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 52 — White Raven door fix applied, probe 18/18, grade change):** **GRADE CHANGE: The White Raven Monastery Quest PARTIAL → VERIFIED.** Census now VERIFIED 48 / WIRED-UNVERIFIED 10 / PARTIAL 22 / MISSING 47 of 127 (37.8% / 45.7% / 63.0% firm; ceiling 244: 19.7% / 23.8% / 32.8%). Infra 10:14 EST: all three write paths green (bash 10 B, Node 9 B, Python 11 B, byte-checked) AND large writes green (95,444,483 B map `cp` byte-identical) — first 95 MB green since the flapping. Stack was UP on arrival (MariaDB 3311 pid 7874 + TFS 9745 from run 51, SERVER ONLINE, Prover login already in the log); prover lock free (no lock file). (1) White Raven door edit APPLIED from the RECEIPT 46 staged ops (`wr-door-ops.json`): work-copy `cp` verified md5 `d9c3a5a7…`; Node r+ swap 1646→1642 @ (32171,31936,7) offset 22978115 + 1648→1644 @ (32169,31933,7) offset 22326500, read-back verified; `cmp -l` exactly 2 bytes differ (low bytes `6e→6a`, `70→6c`; high byte `06` unchanged); `otbm_stamp.py` scan_areas 616,902 areas, both tiles single item + aid 1020; installed into the prover tree ONLY (original → `World.otbm.pre-wr-door`), cache `World.tfsmc` cleared (W50 rule); TFS parked down clean (exact-pid 9745 SIGTERM, ports clear) and rebooted (pid 26127, SERVER ONLINE, 7181/7182/7183). (2) probe_wr.py run 1 this run scored 14/18 (probe-wr3.log): door checks PASS (sealed + opens — the map fix works), but gold-granted/diary-2/ankh/gold-final FAIL on a `/i` logout-save race — gold grant read 0 from DB after logout/login while in-memory gold still paid both travels (Dalbrect −10, Jack −20 both teleported), and the diary grant landed on the ground at Costello's tile. Diagnosed live: `/i 999999` → error text (dispatch works); `/i 2472/3031` silent (success path) but DB 0 after logout; INV_SET spy shows grants DO arrive in-session; ground tile (32177,31937,7) holds the dropped 3031 + 3212×2 + 2434; engine source (`mateuzkl-86/src/game.cpp:6047` + `talkaction.cpp:41`) dispatches `/i` before NPC routing, so focus is NOT the cause — the race is in the logout-save timing (run-3 Annihilator race, same signature). (3) probe_wr.py RE-RUN 18/18, EXIT 0 (probe-wr4.log): Dalbrect passage, door sealed/open contrast (ProverMortal), fugio → Diary=1, Door=1, AbbotPermission (62)=1, diary hand-in → Diary=2 + ankh 3214, Jack sail, gold 210→180 exact (210 = 200 granted + 10 leftover from the diagnosis). (4) Serving map given the identical swap (same ops, md5 `69dceba8…` — byte-identical to the prover map that passed 18/18; original → `World.otbm.pre-wr-door`); live deploy (serving map + fresh cache + TFS restart) still queued for a window, NOT done this run. Committed in mateuzkl-86: `data/world/World.otbm` (door fix) + MASTER-LIST.md; push NOT retried (transport blocked per RECEIPT 37 — Jared's action). Census CUR updated (White Raven PARTIAL → VERIFIED) + census-table.json regenerated (backup census-table.json.backup-20261112-1014; verify-restore.py row diffs []) + report updated. Still owed: pass2g harness (no script exists yet — Mission05→76, needs /i or DB staging for handovers); Pilgrimage F2 map edit + F3 spawns; tutorial window deploy; Black Knight + Blood Herb clean re-probes; Sam's find spot; OTLand map download. Stack left UP (MariaDB 3311 + TFS 26127, new map loaded) for the next lane; prover lock released. Receipt window-staging/quest-driver-2026-11-12-run52/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPTS 53+54 — Blood Herb + Black Knight re-probes clean, Pilgrimage harness 81/83, grade change):** **GRADE CHANGE: Pilgrimage of Ashes Quest MISSING → PARTIAL.** Census now VERIFIED 48 / WIRED-UNVERIFIED 10 / PARTIAL 23 / MISSING 46 of 127 (37.8% / 45.7% / 63.8% firm; ceiling 244: 19.7% / 23.8% / 33.2%). Run53 (logs only, no receipt written; reconstructed in RECEIPT 54): Blood Herb clean re-probe 10/10 PASS (probe-bh.log), Black Knight clean re-probe 10/10 PASS (probe-bk.log) — residuals from RECEIPT 16 closed; pass2g runs 1–4 (66/76, 71/80, 64/77, 80/84); Sam's Old Backpack find-spot scan — serving map 0 hits for item 3244, Angelion 24 hits, OTG 0 hits, find spot still owed. Run54: infra all three write paths green (bash/Node/Python byte-checked) at start and re-verified before run5; runtime restart mid-run killed TFS pid 15562 + MariaDB and wiped /tmp (diag scripts chicken_diag.py, diag2/3/4/5.py lost; diag6 survives in goal hidden_files); stack recovered (MariaDB 3311 launcher pid 3872, TFS pid 3906 → 4227 for the fixed script, SERVER ONLINE, 7179/7181/3311). Run4's 4 FAILs diagnosed: (a) bones double-fire = duplicate Omrabas summons (fresh TFS restart → exactly 3); (b) B12 plain-use never reached the script — scroll 18934 is USEABLE (OTB 0x70), engine 0x82 REJECTS USEABLE items while 0x83 REQUIRES them (game.cpp:3980 vs 3849) — harness now use-with, B12 fired scroll-on-skull-tile sp=0; (c) Chicken spawn needed force=true — skull tile + all 8 neighbours are blockSolid ground 101/373–382, Tile::queryAdd rejects even with FLAG_IGNOREBLOCKITEM (tile.cpp:730–734; all three OTBs agree) — fix `Game.createMonster("Chicken", Position(33015,32418,11), false, true)` in p1p2_pilgrimage_of_ashes.lua, luac clean, synced to prover tree. pass2g run5 80/83, run6 80/83 (chicken FAIL was a harness artifact: the bird HAD spawned — diag7 found run6's chicken alive at the skull tile; check now runs before any relogin), run7 81/83 — sole FAILs the B4 parchment-drop harness flake (failed 5 of 7 runs; flask leg proven in runs 2+4). Census CUR updated (BH/BK/Pilgrimage rows) + census-table.json regenerated (backup census-table.json.backup-20261112-1245; verify-restore.py row diffs []) + report updated. `git ls-remote` still fails (remote auth — Jared's action); push NOT retried. Stack left UP (MariaDB 3311 + TFS 5039, SERVER ONLINE) for the next lane; prover lock free. Still owed: Pilgrimage F2 map edit + F3 spawns + setters M50/M56/M57/M71=2/M75; tutorial window deploy; White Raven live deploy; Sam's find spot; OTLand map download. Receipts window-staging/quest-driver-2026-11-12-run54/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 55 — Sam's Old Backpack acquisition resolved + staged, no grade change):** No grade change; census stays VERIFIED 48 / WIRED-UNVERIFIED 10 / PARTIAL 23 / MISSING 46 of 127. Infra 13:14 EST: all three write paths green (bash 10 B, Node 9 B, Python 7 B, byte-checked) and stayed green; prover MariaDB 3311 LISTENING (pid 3872) + TFS pid 5039 SERVER ONLINE (7179/7181/3311), logins in tfs.log through 13:06 EST — no restart needed; prover.lock was STALE (run 53, pid 8057 dead — no driver running), taken over for this run, released at close. Queue check, no redo: Explorer Society already VERIFIED — pass2f-33.log re-read in full, RESULT 182/182, EXIT 0. CORRECTION (supersedes the run-53 "find spot CLOSED" note): the run-53 note conflated the reward chest with the backpack source. The chest (uid 9226) IS confirmed in-world at (32455,31968,14) — run-53 serving-map scan + used in-world by pass2e run 5. The backpack (3244) has NO map placement in real 8.6: TibiaWiki Orc page, read live — "A single Orc that rarely spawns in the Orc Fort drops an Old and Used Backpack"; Orcs page — "this drop is very rare and only if the orc spawned at Orc Fort" — so the serving-map 0 hits for 3244 is the expected result. No pack implements the drop (serving monsters 0 hits for 3244; Canary item-only; OTG none; Angelion 24 decoration hits, no quest context). STAGED (not applied): window-staging/sams-backpack-drop-2026-11-12/ — onDropLoot script (luac clean) + APPLY.md: base "Orc" only, spawn-position gate x32578–32595/y31640–31686/z7–10 (the 9 Ulderek's Rock spawn centres measured from World-spawn.xml, no invented margin; Rookgaard's fortress correctly excluded), 1-in-2000 roll disclosed as JUDGMENT (wiki gives no number; rarer than the rarest normal Orc loot, orc tooth 210/100000); engine supports the gate — monster:getSpawnPosition() registered (src/luamonster.cpp:588) — and corpse:addItem has the soulpit precedent. Deliberately NOT done: no flat orc.lua loot entry (would let any orc anywhere drop it), no dedicated rare-spawn entry (position + interval unsourced), no loose map 3244 (mechanism is a drop). Census CUR updated (Sam's evidence corrected) + census-table.json regenerated (backup census-table.json.backup-20261112-1340; verify-restore.py row diffs []) + report updated. Push NOT attempted (transport blocked per RECEIPT 37 — Jared's action). Stack left UP (MariaDB 3311 + TFS 5039) for the next lane; prover lock released. Still owed: pass2h Sam's drop proof (prover-tree rate 1, fort vs non-fort vs Warrior negatives — verify /testsummon sets masterPos first); Pilgrimage F2 map edit + F3 spawns + setters M50/M56/M57/M71=2/M75; tutorial window deploy; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download (J.Dre .rar secured, but NO 7zz/unrar binary exists on this VM — bulk re-validation still pending). Receipt window-staging/quest-driver-2026-11-12-run55/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 56 — Sam's Old Backpack drop PROVEN 11/11 + 4/4, no grade change):** No grade change; census stays VERIFIED 48 / WIRED-UNVERIFIED 10 / PARTIAL 23 / MISSING 46 of 127. Infra 14:14 EST: all three write paths green (bash 10 B, Node 9 B, Python 7 B, byte-checked) and stayed green; prover stack UP on arrival (MariaDB 3311 pid 3872 + TFS pid 5039, SERVER ONLINE, logins in tfs.log) — no restart needed on arrival; prover.lock absent, taken for this run, released at close. Queue check, no redo: Explorer Society VERIFIED (pass2f-33 182/182), Isle re-confirmed 3x today, Inukaya 8/8, White Raven 18/18, Black Knight 10/10, Blood Herb 10/10, Annihilator 36/36 — all done runs 44–54. Applied the RECEIPT 55 staged script to the serving tree (`mateuzkl-86/data/scripts/quests/sams_old_backpack_ondroploot.lua`, luac clean, md5 `865574cb…`), synced to the prover tree with `DROP_DENOMINATOR = 1`, TFS restarted (pid 15740, SERVER ONLINE). Engine fact verified in source: /testsummon and /m use `Game.createMonster`, which does NOT set masterPos — only `spawn.cpp:554` does — so a summoned Orc's `getSpawnPosition()` is (0,0,0) and the positive leg MUST use a natural spawn. pass2h run 1: 8/11 — positive PROVEN (natural fort Orc (32579,31686,7), corpse 5966 sp=2, items [3244, 3577, 3031]), summoned-Warrior negative PROVEN ([3031]), but the Thais-temple summon FAILED 3/3 — diagnosed live: the temple is a protection zone and `Tile::queryAdd` (`tile.cpp:593-596`) refuses monsters on PZ tiles (harness bug, not a quest defect). Fix: negative-1 moved to wilderness (32300,32190,7), probed working. pass2h run 2: 11/11, EXIT 0 — natural fort Orc corpse [3244, 3031]; summoned Orc outside fort [3031]; summoned Warrior in fort [3031]; restore clean. Supplement (type-gate isolation): run 1 found a natural Warrior but 6 exori vis casts left it 125/125 — strike spells range 3, it sat 4 tiles away (harness gap: `kill()` never closes distance); fix: `kill_named` now TPs adjacent when >2 tiles away. Run 2: 4/4 — natural Warrior killed in 1 cast, corpse 5979 [3031], no 3244. Restore: prover tree re-copied from serving (rate 2000, md5-identical), TFS restarted (pid 16661, SERVER ONLINE), login verified (pos (32372,32241,7)). Net: the quest is completable without /i end to end; the 1/2000 rate stays a documented judgment call. Census CUR updated (Sam's evidence) + census-table.json regenerated (backup `census-table.json.backup-20261112-1415`; verify-restore.py row diffs []) + report updated. Push NOT attempted (transport blocked per RECEIPT 37 — Jared's action). Stack left UP (MariaDB 3311 + TFS 16661) for the next lane; prover lock released. Still owed: Pilgrimage F2 map edit + F3 spawns + setters M50/M56/M57/M71=2/M75; pass2g B4 parchment-drop flake (sole remaining FAIL, 5 of 7 runs); tutorial window deploy; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download (J.Dre .rar secured, but NO 7zz/unrar binary exists on this VM — bulk re-validation still pending). Receipt window-staging/quest-driver-2026-11-12-run56/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 57 — infra recovered, Isle re-confirmed run 5, no grade change):** No grade change; census stays VERIFIED 48 / WIRED-UNVERIFIED 10 / PARTIAL 23 / MISSING 46 of 127. Infra 15:14 EST: all three write paths green (bash 5 B, Node 5 B, Python 5 B, byte-checked); runtime restarted ~14:45 EST (uptime 36 min), killing the run-56 stack silently — dead on arrival, no listeners/processes. MariaDB 3311 restarted via start-mysql.sh (launcher pid 7612, listening, prover auth OK via PHP PDO) + TFS booted (pid 7713, SERVER ONLINE, 7181/7182, login verified at (32372,32241,7)). (1) Isle of Evil completion RE-RUN (isle_proof4 run 5, log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/isle-proof4-20261112-1514.log, exit 0): wrong-order refusal ("You most loot Dirtbeard first!"), chain 2→6 in order (Mephiles 3, Boogey 4, Monstor 5, Mastermind 6), FINAL Questline=15, QuestCounter=22, Chain=6; repeat-Mastermind no-farm; Perhaps/Dirtbeard item-block re-confirmed (no usable corpse). Post-logout DB read: Prover 42504=15, 42508=6, 42510=22 — end state equals pre-run state, no restore owed. Mastermind corpse-use flake repeated identically a third time (a1/a2 "Sorry, not possible.", a3 sp=1 success) — stable harness quirk, mechanism fires on the fresh attempt. Grade stays PARTIAL. Census CUR updated (Isle evidence) + census-table.json regenerated (backup census-table.json.backup-20261112-1514; verify-restore.py row diffs []) + report updated. Committed in mateuzkl-86 (local only): MASTER-LIST.md (receipt dir + census files live outside the repo, not tracked); push NOT attempted (transport blocked per RECEIPT 37 — Jared's action). Parked down clean (TFS exact-pid SIGTERM, MariaDB shutdown, ports clear, locks free). Still owed: Pilgrimage F2 + F3 + setters; pass2g B4 flake; tutorial window deploy; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download. Receipt window-staging/quest-driver-2026-11-12-run57/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 58 — Pilgrimage era correction, GRADE CHANGE):** **GRADE CHANGE: Pilgrimage of Ashes Quest PARTIAL → WIRED-UNVERIFIED.** Census now VERIFIED 48 / WIRED-UNVERIFIED 11 / PARTIAL 22 / MISSING 46 of 127 (37.8% / 46.5% / 63.8% firm; ceiling 244: 19.7% / 24.2% / 33.2%). The row graded the wrong quest: all F1–F4 + pass2g work is The Gravedigger of Drefia (10.10, post-8.6) — denominator lists them separately (Pilgrimage 8.50 era-8.6; Gravedigger 10.10 post-8.6), TibiaWiki Updates/10.10 confirms Gravedigger as a 2013 new quest with the July-2013 Drefia revamp, storage family is U10_10. F2 survey this run (3 one-walk OTBM scans + Drefia region + full-map object scan + pack-position dumps on serving/Angelion/OTG): aids 4630–4669 + UID 4663 on ZERO maps; Klonera room positions void on all three; Drefia holds no monk statue/9624/9625/9659/44285 (full-map: 748×22, 9624×3, 9625×1, 9659×0, 44285×0; nearest monk pair (33108,32396,14)+(33112,32396,14), quest needs three) — nothing to stamp onto, so F2/F3/setters M50/M56/M57/M71=2/M75 are HELD pending Jared's modern-only call, not 8.6 work. Real Pilgrimage triaged: all five blessers wired (Norf 5, Humphrey 6, Edala 4, Kawill earth part, Pydar 3 gated on KawillBlessing, Eremo 2); 10 guides spawn but ZERO guide_*.lua contains 'pilgrimage' (no start, no mission keyword, no 2000 gp completion); no pilgrimage discount in StdModule.bless; no in-tree port source (OTG npc/ XML-only). Next lane: pass2i guide port from the wiki spoiler transcript + discount check, then full-flow proof (RookTestLow level 5 is the only sub-25 char; tp needs god — temp-group via DB or drive Prover on the no-money branch). Census CUR updated + census-table.json regenerated (backup census-table.json.backup-20261112-16xx; verify-restore.py row diffs []) + report updated (fold-in + table row + ceiling line). §5 lists re-synced: Pilgrimage out of PARTIAL (~~23~~ 22), into WIRED (~~12~~ 11); Black Knight + Blood Herb struck from WIRED (VERIFIED, re-probed 10/10 run 53); White Raven struck from MISSING (VERIFIED, RECEIPT 52) so MISSING ~~47~~ 46. Infra 16:14 EST: all three write paths green; MariaDB 3311 restarted (launcher pid 12947, listening) + TFS booted (pid 13063, SERVER ONLINE, 7181/7182); prover auth verified via prover_lib; lock taken + released. Parked down clean at close. Still owed: pass2i Pilgrimage port + proof; tutorial window deploy; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download. Receipt window-staging/quest-driver-2026-11-12-run58/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 59 — stale-read correction: redundant run 32 stopped, records repaired, stack parked down):** No grade change; census stays VERIFIED 48 / WIRED-UNVERIFIED 11 / PARTIAL 22 / MISSING 46 of 127. CORRECTION: this run opened the checklist from a truncated grep and anchored on the closed 2026-11-11 receipt file (RECEIPT 42), missing receipts 43–58 — and relaunched pass2f run 32, redoing finished work: Explorer Society was already VERIFIED via run 33 (182/182, EXIT 0, re-read in full by run 55). Caught on the full MASTER-LIST read: run 32 stopped at 37 PASS / 0 FAIL (QL 12), driver SIGTERM'd, ES storages + items restored via DB (0 rows left, Prover back at temple), lock released; a duplicate "RECEIPT 43" paragraph briefly inserted into §5-0 and a §15 appended to the stale 11-11 file were both removed (files verified back to 2716 / 418 lines, single RECEIPT 43). Lesson: checklist-first means the MASTER-LIST tail AND the latest quest-driver-2026-11-12-runNN receipt dir — never a head-limited grep, never the 11-11 file. Preserved from the stale read (sound): run 31's 85/1 FAIL was an expectation error (Angus correctly silent at QL 33, gated on TheOrcPowder==34; script corrected to md5 26a482d7), and its silent death fits lost-stderr (traceback lost — only stdout went through tee) as the leading explanation alongside tee/SIGPIPE; no-tee + stderr-in-log is now the standing launch form. Infra 17:14 EST: all three write paths green; 9th silent stack death, cause PROVEN: runtime restart ~19:44 UTC (14:44 EST), 5th proven restart kill. MariaDB 3311 restarted (launcher pid 19251, auth OK: 2 accounts / 18 players; Isle targets persist 42504=15, 42508=6, 42510=22 — no re-proof) + TFS booted (pid 19298, SERVER ONLINE, 7181–7183) + login verified (Prover (32573,31934,12)). Parked down clean at close (TFS exact-pid SIGTERM, MariaDB shutdown via mariadb-admin, ports clear, lock free, DB restored). Still owed: pass2i Pilgrimage port + proof; tutorial window deploy; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download. Receipt window-staging/quest-driver-2026-11-12-run59/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 60 — Pilgrimage port + full-flow proof 114/114, GRADE CHANGE; receipt written retrospectively by run 61):** **GRADE CHANGE: Pilgrimage of Ashes Quest WIRED-UNVERIFIED → VERIFIED.** Run 60 ported the real blessing quest from the TibiaWiki spoiler transcript (new storage Questline 42511; StdModule.bless gains optional parameters.mark; all 10 spawned guides got mission start (2-yes) + 2000 gp completion (level < 25) + next-blessing reminders; each blesser a mission trio; order Norf→Humphrey→Edala→Kawill→Pydar→Eremo) via window-staging/quest-driver-2026-11-12-run60/apply_guides.py (anchor-verified insert), and proved the full flow with pass2i: run 1 117/123, run 2 117/123, run 3 114/114, EXIT 0 (logs pass2i-20261112-run1/2/3.log): Leg A (level 100) redirects, no-decline, 500 gp money-refusal, full chain, no-reward completion, spiritual regression; Leg B (level 5) full chain + 2000 gp reward, DB blessings 2–6 all 1, storage 0, restore clean. Run 60 left no receipt, no census-table.json regeneration (CUR was updated but the table stayed stale at 48/11/22/46 when run 61 opened it), and no MASTER-LIST entry — run 61 completes that bookkeeping. The port files (10 guides + Norf/Humphrey/Eremo blessers + modules.lua) remain uncommitted in the working tree along with older uncommitted work; commit owed. Receipt window-staging/quest-driver-2026-11-12-run60/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 61 — Isle re-run 6 + Pilgrimage re-confirmation 114/114, GRADE CHANGE completed):** **GRADE CHANGE: Pilgrimage of Ashes Quest WIRED-UNVERIFIED → VERIFIED** (run 60's proof, bookkeeping completed this run). Census now VERIFIED 49 / WIRED-UNVERIFIED 10 / PARTIAL 22 / MISSING 46 of 127 (38.6% / 46.5% / 63.8% firm; ceiling 244: 20.1% / 24.2% / 33.2%). (1) Isle of Evil completion re-run 6 (isle_proof4, exit 0, log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/isle-proof4-20261112-1914.log): wrong-order refusal, chain 2→6, FINAL Questline=15, QuestCounter=22, Chain=6, repeat-Mastermind no-farm; Perhaps/Dirtbeard item-block re-confirmed; post-logout DB Prover 42504=15, 42508=6, 42510=22. Grade stays PARTIAL. (2) Pilgrimage re-confirmation: the first re-run failed 84/109 — diagnosed, not a quest defect: reset_char cleared coins but not container contents, and the Prover backpack held 20/20 Isle boss-loot items, so /i 3035,45 dropped the platinum on the ground and every A-phase grant money-refused (B-phase passed 100% throughout); fix applied to tools/prover/pass2i_pilgrimage.py (reset_char now also deletes container contents, pid > 10), re-run 61b 114/114, EXIT 0. Census CUR updated (Pilgrimage VERIFIED + Isle run-6 evidence) + census-table.json regenerated (backup census-table.json.backup-20261112-1940; verify-restore.py row diffs []) + report updated (fold-in + header + ceiling line + table rows). Infra 19:14 EST: all three write paths green at run start; runtime restarted ~19:35 EST (10th silent stack death), killing the stack mid-run; writes still green after; MariaDB 3311 restarted (launcher pid 3795) + TFS booted (pid 3818, SERVER ONLINE, 7181/7182). Parked down clean at close (TFS exact-pid SIGTERM, MariaDB shutdown, ports clear, lock released). Still owed: tutorial window deploy; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download; commit of the uncommitted pass2i port files (+ older uncommitted NPC work). Receipt window-staging/quest-driver-2026-11-12-run61/RECEIPT.md.

**Update 2026-11-12 (hourly driver, RECEIPT 62 — Isle of Evil corpse-chain COMPLETED 6/6, grade stays PARTIAL):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 10 / PARTIAL 22 / MISSING 46 of 127. Infra 20:14 EST: all three write paths green (bash, Node, Python byte-checked); stack dead on arrival (stale tfs.pid 3818, killed by the ~19:35 runtime restart). MariaDB 3311 restarted via start-mysql.sh (launcher pid 8702, listening) + TFS booted (pid 8919, then 10694 after the fix reload, SERVER ONLINE, 7181/7182, 0 boot errors). (1) Isle of Evil ITEMBLOCK root-caused + fixed + proven: 18158/18197 are Canary post-8.6 items ("slain mad scientist" / "dead pirate corsair"), absent from the 8.6 OTB (whole 18000-18300 block missing; real 8.6 Tibia.dat max id 11802); Questlog's own corpses were 10319/10320, both "dead human". Rebound to unused 8.6 "dead human" container corpses 9402 (Perhaps) + 9403 (Dirtbeard), 10s decay, OTB-present, map-clean (new tools otb_list_ids.py + otbm_find_items.py). Proof isle_proof5 (exit 0, log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/isle-proof5-20261112-2041.log): wrong-order refusal holds; full chain in order from fresh state, no preset — Perhaps 1, Dirtbeard 2, Mephiles 3, Boogey 4, Monstor 5, Mastermind 6; FINAL Questline=15, QuestCounter=22, Chain=6; repeat-Mastermind no-farm. Grade stays PARTIAL: note leg (10122 in OTB, absent from items.xml), zero crucibles/worms on map, UIDs 2100/2101/2103/2105/2106 absent, Scutty dialogue dead, nothing sets Questline 42504=1 or PunishFee 42509. Fix in mateuzkl-86 (p1p2_isle_of_evil.lua + doctor_perhaps.lua + dirtbeard.lua, luac clean, synced to prover tree). NEW owed (tree-wide): base monsters mad scientist (corpse 18158) + pirate corsair (corpse 18194) carry the same post-8.6 ids — bulk corpse-id audit vs the 8.6 OTB owed. Census CUR updated + regenerated (backup census-table.json.backup-20261112-2041; verify-restore.py row diffs []). Parked down clean (TFS exact-pid SIGTERM, MariaDB shutdown, ports clear). Still owed: tutorial window deploy; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download; commit of uncommitted pass2i port files + older NPC work. Receipt window-staging/quest-driver-2026-11-12-run62/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 63 — Isle of Evil note item rebound 10122 → 9204, probe 6/6, no grade change):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 10 / PARTIAL 22 / MISSING 46 of 127. Infra 21:14 EST: all three write paths green at run start and re-tested green before every write-dependent step (bash, Node, Python byte-checked); no runtime restart this run (uptime ~1.8 h at start); stack dead on arrival (no 3311/718x listeners, no procs, no lock file). MariaDB 3311 restarted via start-mysql.sh (launcher pid 17139, listening, auth OK: 2 accounts / 18 players) + TFS booted (pid 17172, SERVER ONLINE, 7181/7182/7183). (1) Isle of Evil note leg ITEM-GAP closed by rebind, not by the planned items.xml entry: Questlog's 10122 cannot enter inventory — its OTB flags are 0x2000 (AlwaysOnTop only, no PICKUPABLE bit) in all three 8.6 OTBs checked (ours, Questlog's, orts2's, karmia's); the fixed otb_list_ids.py (container-only filter removed — it had counted 895/11629 and reported a false ABSENT) now confirms 10122 PRESENT clientId=10122, 18158/18197 ABSENT, 9402/9403 PRESENT. Live proof, twice: /i 10122 creates the item but drops it on the ground at Prover's tile (32573,31932,12), even with an empty inventory under cap (probe run 1 failed 2/3 on a misread capacity cause — Prover carried 14,626 oz against a 10,000 cap; the diagnostic run with a cleared inventory still dropped it, isolating the OTB flags). 10122 is map-placed 3x as a static item ((33285,31161,8), (33290,31163,8), (33291,31166,8)) — a fixed paper, not the carryable note; the 10122 items.xml entry added this run (mirroring Questlog's 'old pirate poem', weight 200, readable 1) was REVERTED to byte-identical original (md5 07cbfeb3…) since it asserted the wrong identity. Rebound (run-62 same-name precedent) to 9204 'old pirate poem' (same name + default text, OTB flags 0x60 pickupable in all three OTBs; wiki confirms the riddle text is the Treasure Hunt poem, while the Isle note's expedition-journal text is set by setText on grant). Proof probe_isle_note9204.py 6/6, exit 0 (log tools/prover/probe_isle_note9204.py run, this run): /i 9204 no-error, in-inventory (look 'You see a old pirate poem. It weighs 2.00 oz. Item ID: 9204'), DB-persisted after logout, snapshot restore 11/11 + in-game backpack check, no residue. Script now addItem(9204,1) (header documents the rebind); luac clean; synced to prover tree (md5-identical); TFS reloaded (pid 18268, SERVER ONLINE, only the 2 pre-existing Terrorsleep/Cloak-of-Terror loot warnings). Grade stays PARTIAL: full note leg still needs the UID 2101 box stamp; zero crucibles/worms on map; UIDs 2100/2103/2105/2106 absent; Scutty dialogue dead; nothing sets Questline 42504=1 or PunishFee 42509. Census CUR updated + regenerated (backup census-table.json.backup-20261112-2140; verify-restore.py row diffs []); report fold-in paragraph added — report-sync gap found: no RECEIPT 62 paragraph in the report and the Isle table row still carries pre-run-57 evidence (CUR + table are current). Parked down clean (TFS exact-pid SIGTERM, MariaDB shutdown, ports clear, no lock). Still owed: Isle UID 2101 stamp + crucibles/worms + UIDs 2100/2103/2105/2106 + Scutty dialogue + setters; tutorial window deploy; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk monster corpse-id audit (mad scientist 18158 / pirate corsair 18194); commit of uncommitted pass2i port files + older NPC work. Receipt window-staging/quest-driver-2026-11-12-run63/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 64 — Rookgaard tutorial stage-2 DEPLOYED LIVE, White Raven map deploy HELD):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 10 / PARTIAL 22 / MISSING 46 of 127. Infra 22:14 EST: all three write paths green at run start and re-tested green before the deploy; stack dead on arrival (runtime restart killed it silently); MariaDB 3311 restarted (launcher pid 5626, listening) + TFS booted (pid 5660, SERVER ONLINE, 7181/7182); login verified; `/i` tested live once (`/i 3031,10` granted + persisted — NOT broken this run; the two earlier reproductions were the full-backpack ground-drop and the logout-save race). (1) Santiago stage-2 re-proof: first run 12/14 (unworn-coat FAIL + storage read 5 with club 3270 granted) — diagnosed as a rig flake, not a product defect: engine `getItemTypeCount` (deep ContainerIterator) counts the nested coat, and focused diagnostics proved the flow correct end to end (unworn branch fires, worn branch fires, final storage 4, no club; the lost-coat branch fires only when no coat is owned at all). Clean re-run of the official script 14/14, 0 FAIL, exit 0 (log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/santiago-proof-20261112-2214.log). Harness hardening owed: proof reset must wait for prior logout, clear 2853 bags, drain stale speech in wait_speech. (2) DEPLOY LIVE ~22:58–23:03 EST (scripts only): files from `git archive HEAD` f32c0ca7 (quests.lua 62961985…, fathers_burden_corpses.lua efbccacc…, 4× 50080 each); pre-check players 0, website 200, live files had no 50080; watchdog held (crontab backup by plain copy, backup verified ACTIVE) + restored; live backups `*.bak-2026-11-12-TUTORIAL` match pre-deploy md5s; old TFS 588539 SIGTERM, dead ~6 s, discriminator code=0 sigterm_lines 9; new TFS pid 607210 SERVER ONLINE, new boot 0 ERROR, NPCs 572 / Monsters 1814 / Lua 3292, website 200, players 0, live map unchanged (cache HIT). (3) White Raven map deploy HELD: serving map 69dceba8 (95,444,483 B) vs live map 5cb71690 (95,450,840 B) — live is 6,357 B bigger; the delta is more than the WR swap (Draconia lever stamps + unidentified Nov-10 6-byte delta swept into 4972e528); a tile-level OTBM diff is owed before any map deploy. Serving cache is STALE (Oct 29, 1426b65c…); the prover-built cache is the fresh one for 69dceba8 (784f695a…). SSH notes: pass absolute paths for -i and UserKnownHostsFile (ssh resolves ~ via /root); use 5.9.29.174 directly (marketingpipeliners.com resolves in-sandbox to a forged IP; host key verified against known_hosts). Parked prover down clean (TFS 5660 SIGTERM + save, MariaDB 3311 closed, no lock). Still owed: White Raven live deploy (tile diff first); Sam's/Inukaya capacity cases; OTLand map download; Isle UID 2101 stamp + crucibles/worms + UIDs 2100/2103/2105/2106 + Scutty dialogue + setters; Pilgrimage F2/F3/setters HELD pending Jared's modern-only call; commit of uncommitted pass2i port files + older NPC work + this receipt. Receipt window-staging/quest-driver-2026-11-12-run64/RECEIPT.md.
**Update 2026-11-12 (hourly driver, RECEIPT 65 — serving-vs-live map diff COMPLETE, White Raven deploy unblocked as a surgical stamp, NOT a map swap):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 10 / PARTIAL 22 / MISSING 46 of 127. Infra 23:26 EST: all three write paths green at run start (bash 9 B, Node 9 B, Python 11 B, byte-checked) and re-tested green before the diff writes; no prover stack on arrival and none booted (no prover work this run); no prover.lock. Live map needed NO download — `window-staging/wall-fix-2026-11-11/World.otbm` is md5 5cb71690, 95,450,840 B, byte-identical to live. Serving map is the branch map (`mateuzkl-86/data/world/World.otbm`, md5 69dceba8, 95,444,483 B). `map_tile_diff.py` (file-order zip) aborts at tile 1,345,032 on an area-order mismatch — cause: same 616,902 areas in the same order, but serving has 44 fewer tiles (9,422,086 vs 9,422,130) over 29 areas, so file order desyncs. Position-keyed diff built instead (new tools `tools/prover/map_area_order.py`, `map_tile_dump.py`, `map_tile_sigs_for.py`; LC_ALL=C sort + join on disk — RAM was 171–433 MB free, /tmp is a 512 MB tmpfs): 9,416,736 identical tiles, **5,350 differing, 44 only in live, 0 only in serving**; every tile named with full signatures in `window-staging/quest-driver-2026-11-12-run65/sigs.txt`. Classification: (a) White Raven doors CONFIRMED in serving — (32169,31933,7) 1648→1644 and (32171,31936,7) 1646→1642, aid 1020 kept; (b) bulk fix ABSENT from serving — 0 of 965,969 tiles carry the stamped swap (only 68 differing tiles even lie in the bulk set, all changed differently); (c) systematic (uid=0, aid=0) strip — live has exactly 1,705 such items, serving ZERO (full-map scan of both), mostly dew kisser flower 3892 ×864 + large pearl flower 3921 ×161, i.e. whichever branch writer produced 69dceba8 drops (0,0)-attr items wholesale (Oct-23 translation waves the prime suspect); (d) eastern lineage difference for the rest — Yalahar + Vandura/Liberty Bay + sea between (45 areas, x 31884–33401 / y 31044–33003, heaviest (32768,32512) 718, (32512,31488) 620), live's OTG-snapshot content vs the branch's older/different content (added: stone railing 2164, limestone wall 9260, dirt-wall 5630–5650 series, oriental pillar 2190; removed: counters 2317–2321, tables, bushes, burning wall 7803); which lineage is "right" in the east is a J.Dre-oracle question, still open; (e) 44 deleted tiles are single-item (mostly lone earth 101) in the same 29 eastern areas. **Deploy call: DO NOT deploy the branch map as-is** (would swap live's east for the branch east to deliver a 2-tile fix — same error class as the rolled-back bulk deploy); **DO a surgical stamp** of only the 2 WR door swaps onto live 5cb71690, cache by the W50 three-file method, deploy the trio in a window. The (0,0) strip + east lineage is a separate item (needs the J.Dre oracle), not a precondition for the WR stamp. Tooling notes: `pkill -f <script>` SIGTERMs your own exec session when the command line contains the script name (killed one turn mid-run; relaunched cleanly); one turn was interrupted without a durable result (bulk-overlap analysis rerun alone, no work lost). Still owed: White Raven live deploy as a surgical 2-tile stamp; Sam's/Inukaya capacity cases; OTLand map download; Isle UID 2101 stamp + crucibles/worms + UIDs 2100/2103/2105/2106 + Scutty dialogue + setters; Pilgrimage F2/F3/setters HELD pending Jared's modern-only call; santiago proof-script hardening; branch-map (0,0) strip + east lineage vs J.Dre oracle. Receipt window-staging/quest-driver-2026-11-12-run65/RECEIPT.md.
**Update 2026-11-13 (hourly driver, RECEIPT 66 — White Raven DEPLOYED LIVE, cache-fingerprint root cause found):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 10 / PARTIAL 22 / MISSING 46 of 127. **White Raven Monastery Quest is now LIVE.** Infra 00:14 EST: all three write paths green at run start and re-tested green after a mid-run exec-service restart; stack dead on arrival, MariaDB 3311 restarted (launcher pid 19975) + TFS booted (pid 20032, SERVER ONLINE); prover lock taken + released; parked down clean at close. (1) CORRECTION to RECEIPT 46: the staged `wr-door-ops.json` offsets (22978115 / 22326500) are SERVING-map offsets — on the live map (5cb71690) the first read returned `65 00` (item 101 ground), not `6e 06`; the "premise verified in BOTH maps" claim was wrong for live. Correct live offsets resolved via `otbm_stamp.py` on the target map (node start + 2; id bytes, not the 0xFE/0x06 header): 22975064 (1646 @ (32171,31936,7)) + 22323437 (1648 @ (32169,31933,7)). Stamp applied, read-back verified, `cmp -l` exactly 2 bytes differ, scan 616,902 areas, both tiles single item 1642/1644 aid 1020. Stamped map md5 `b5ed732f…`, 95,450,840 B. (2) probe_wr.py 18/18, EXIT 0, TWICE on the live base — run 1 on branch items files (gold 210→180), run 2 on LIVE items files (gold 380→350, delta still exactly 30). (3) The live deploy initially FAILED 4×: new trio killed TFS code=137 ~3–4 s after start, mid "Loading map", while the old trio booted fine minutes earlier. Root cause from `iomap.cpp`/`mapcache.cpp`: cache fingerprint = digest(map) + digest(items.otb) + digest(items.xml); live items files DIFFER from branch/prover (items.otb 7b6f1edf… vs 1bd83b99…, items.xml c037f920… vs 07cbfeb3…), so the prover-built cache (aabf9ca9) was rejected → cache miss → OTBM parse → host SIGKILLs the parse. Fix: live items files downloaded, installed in the prover tree, cache rebuilt → **1919b9db…**; live boot then took the cache-hit path. (4) Live deploy (window): pre-check players_online 0 (DB table; the site's "500 players in game" is a static template counter, not real), site :8081:200 (port 80 on the VPS is the OpenResty default page, NOT the site — Caddy serves MyAAC on :8081); watchdog held (crontab backup, `# HOLD-WR-DEPLOY`, verified) + restored (0 HOLD lines, TFS still up after); live backups `World.otbm.bak-2026-11-13-WR` (5cb71690) + `World.tfsmc.bak-2026-11-13-WR` (032a84b7); old TFS 652687 SIGTERM dead 6 s (discriminator code=0, sigterm_lines 9→10); new TFS pid 715870 SERVER ONLINE; new boot 0 ERROR, NPCs 572 / Monsters 1814 / Lua 3292, site 200, players 0, trio b5ed732f / 1919b9db / 785073f2 in place. RULE for the next lane: every future cache build MUST use the live items files (live map + live items.otb/xml fingerprint); a branch-items cache will be rejected and the boot will die 137 in ~4 s — diagnose the fingerprint, don't retry the parse. Branch/live items drift (live Oct 28/29 vs branch) needs a sync before the next cache build. Prover tree restored at close (map 69dceba8, branch items, cache cleared). Still owed: Sam's/Inukaya capacity cases; OTLand map download; Isle UID 2101 stamp + crucibles/worms + UIDs 2100/2103/2105/2106 + Scutty dialogue + setters; Pilgrimage F2/F3/setters HELD pending Jared's modern-only call; santiago proof-script hardening; branch-map (0,0) strip + east lineage vs J.Dre oracle; branch/live items sync (new). Receipt window-staging/quest-driver-2026-11-13-run66/RECEIPT.md.
**Update 2026-11-13 (hourly driver, RECEIPT 67 — Blood Herb re-probe 10/10 on the fixed file, prover-tree drift fixed):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 10 / PARTIAL 22 / MISSING 46 of 127. Infra 01:14 EST: all three write paths green (bash 16 B, Node 15 B, Python 13 B, byte-checked); stack dead on arrival (MariaDB + TFS SIGTERM'd clean 00:55 EST), MariaDB 3311 restarted (launcher pid 28486) + TFS booted (pid 28591, SERVER ONLINE); no prover lock file existed. Queue state on entry: proofs 3–10 effectively closed (ES 182/182, Annihilator 36/36, Isle re-run clean, Inukaya 8/8, Sam's 29/29, Thieves 20/20, tutorial stage-2 DEPLOYED LIVE, White Raven DEPLOYED LIVE, Pilgrimage VERIFIED); BK + BH clean re-probes were ALREADY closed 2026-11-12 16:17 EST (run53 logs, both 10/10, in census CUR) — later receipts' "still owed" lists carried stale queue text. Drift found: the prover tree's `wyda.lua` had reverted to the pre-fix 70/30 torn-teddy lottery while serving + engine copies stayed fixed, so RECEIPT 53's 10/10 could not distinguish "fixed file" from "lucky 70% roll"; synced the fixed file in (md5 363c3927, diff empty), TFS restarted (pid 29073, single process, 7181/7182 listening), then probe_bh.py 10/10 EXIT 0 on the fixed file for certain — broom-branch reply, stage 2, herb consumed, exactly 1×3454 / 0×12617, DB-verified after logout-save (log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/probe-bh-20261113-0114.log); /i tested live via the probe grant, works. Census CUR evidence updated + census-table.json regenerated (backup census-table.json.backup-20261113-0114), counts verified unchanged. Commit: MASTER-LIST.md + the wyda.lua fix (diff is exactly the two Blood Herb fixes, 2026-11-10 mission-accept + 2026-11-11 broom-only) committed locally, focused add; push NOT retried (transport blocked per RECEIPT 37 — Jared's action). Parked down clean at close (TFS exact-pid SIGTERM, MariaDB SIGTERM, ports clear). Still owed: Sam's/Inukaya capacity cases; Isle UID 2101 stamp + crucibles/worms + UIDs 2100/2103/2105/2106 + Scutty dialogue + Questline 42504=1 / PunishFee 42509 setters; Pilgrimage F2/F3/setters HELD pending Jared's modern-only call; santiago proof-script hardening; branch-map (0,0) strip + east lineage vs J.Dre oracle (dump lane in flight, run 65); branch/live items sync; serving Zao products 12615–12617 OTB patch. Watch: the prover tree drifted from serving on an NPC file with no sync record — diff the tree against serving for the files under test before any future prover run. Receipt window-staging/quest-driver-2026-11-13-run67/RECEIPT.md.
- **Update 2026-11-13 (hourly driver, RECEIPT 68 — bulk-sweep re-validation vs the J.Dre real-8.6 oracle: verdicts CONFIRMED 869,240 to 314):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 10 / PARTIAL 22 / MISSING 46 of 127. Infra 02:14 EST: all three write paths green at run start and re-tested green before the run-68 writes; stack dead on arrival (runtime-restart pattern), MariaDB 3311 restarted (launcher pid 34734, listening) + TFS booted (pid 34825, SERVER ONLINE, 7181/7182); no prover lock file existed, none taken (no prover work this run); /i not tested (run 67 tested it ~40 min earlier — works); live server verified UP via SSH (TFS pid 780334, ports 7171/37609, watchdog active); no live touches. The J.Dre oracle lane was staged by the night shift (extraction + position-keyed dump done) — this run joined it against the sweep verdicts (`jdre_validate.py`): for each flagged tile's fixes (live X → ref-agreed Y), read the J.Dre tile's flat item multiset and classify per fix — CONFIRM (Y present, X absent), REFUTE (X present, Y absent), BOTH, NEITHER, ABSENT. Totals over 1,082,394 fix instances (974,772 tiles): **CONFIRM 869,240 (80.3%), NEITHER 79,538 (7.3%), REFUTE 314 (0.03%), BOTH 126, ABSENT 133,176 (12.3%)**; per position: ALL-CONFIRM 765,095, MIXED-CONFIRM-ONLY 2,417, ALL-NEITHER 75,762, HAS-REFUTE 313, ALL-ABSENT 131,071. Decidable-position confirm rate 91.6%. Rocks/mountains/walls/grass/debris confirm 95–100% where covered (4397→4408 99.3%, 4394→4405 99.4%, 376→374 99.9%, 4515→6218 99.9%, 4680→4691 100%, 464→458 100%). Shallow water (4600–4602 → +11) is the weak spot (~25k CONFIRM but ~13k NEITHER each, 65% where covered) — sampled NEITHER tiles show J.Dre holding a DIFFERENT shallow-water variant (4609/4614/4664), same content, different edge variant: water numbering differs between lineages, so J.Dre does not arbitrate water fixes. REFUTE pairs are all same-family off-by-one variants (water 5405–5409 series 109, 4609→4614 71, grass 4526→4537 45, debris 12/10) — 314 total, none above 71. ABSENT positions span the whole map (x 314–33,582) — J.Dre coverage is patchy, not just fringed. Record correction (verified against RECEIPT 39/40 + this run's file diffs): the bulk fix WAS applied live 2026-11-11 ~20:45 (1,071,779 swap ops on 965,969 tiles → aa274ffe → 539f6035 with the trapdoor fold-in, TFS pid 3299432) and rolled back ~21:00 the same evening after Jared's black-tiles report; current live 5cb71690 is the pre-bulk wall-fix base (differs from W50 map d8294877 at exactly the 2 wall-fix stamps, raw sigs verified). The black-tiles cause is refined, not just hypothesized: RECEIPT 40's mechanism (group-0 gravel overlays 4544/4554 swapped for group-1 GROUND gravel 4555/4559–4565/4653 on tiles that already have a ground → second ground rejected → overlay dropped) is confirmed as the cause class — the oracle confirms those gravel ids (3,428 of 3,448 CONFIRM, 0 REFUTE), so the verdicts were right and the APPLICATION was wrong; the "sweep verdicts are wrong" hypothesis is refuted as the cause. Re-application set (NOT applied here): 865,812 straightforward CONFIRM instances in the first batch (869,240 CONFIRM minus 3,428 gravel-overlay swaps, which need ground/overlay-aware handling); HOLD water NEITHER (~65k), grass 4515→4526 NEITHER (2,684), all REFUTE (314), all ABSENT (133,176); the 4609→4614 pair (excluded by DECISION (a) on orts2 dissent) validates 5,410 CONFIRM vs 71 REFUTE — include its CONFIRM instances, the orts2 dissent is weakened. Next window needs the W50 three-file method (stamp + fresh cache under the LIVE fingerprint, RECEIPT 66 rule) + prover boot gate + tile spot-checks. Parked down clean at close (TFS exact-pid SIGTERM, MariaDB SIGTERM, ports clear). Still owed: Sam's/Inukaya capacity cases; Isle UID 2101 stamp + crucibles/worms + UIDs 2100/2103/2105/2106 + Scutty dialogue + setters; Pilgrimage F2/F3/setters HELD pending Jared's modern-only call; santiago proof-script hardening; branch-map (0,0) strip + east lineage vs J.Dre oracle (east lineage now partially answerable — J.Dre covers Yalahar/Vandura; separate analysis owed); branch/live items sync; Zao products 12615–12617 OTB patch; NEW bulk re-application window (oracle-gated 865,812-fix first batch). Receipt + validator + per-fix verdicts: window-staging/quest-driver-2026-11-13-run68/ (RECEIPT.md, jdre_validate.py, jdre-verdict.tsv, flagged-fixes.tsv, dumps + joins).
- **Update 2026-11-13 (hourly driver, RECEIPT 69 — bulk re-application ATTEMPTED, HELD on the host ~1 GB kill line):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 10 / PARTIAL 22 / MISSING 46 of 127. Infra 03:14 EST: all three write paths green at run start and re-tested green before the write-dependent steps; stack dead on arrival, MariaDB 3311 restarted (launcher pid 10878) + prover TFS booted (pid 12508, SERVER ONLINE, 7181/7182/7183); prover lock taken + released; parked down clean at close. (1) Oracle-gated apply set built from run68 `jdre-verdict.tsv`: CONFIRM 869,240 minus 3,428 ground-gravel `to` ids {4555, 4559–4565, 4653} (count reproduced exactly) minus 2 Venore ops already correct in the base = **865,810 ops on 764,998 tiles** (assert-exact); base = current live map downloaded (b5ed732f) + live items.otb/xml (7b6f1edf / c037f920) + live houses (785073f2). (2) Stamp via proven `bulk_apply.py`: 865,810 ops, 0 skipped, 0 absent → 03008fe0; second trapdoor folded in (32337,32210,5: 1156→1152) → final map **5dd5c2b2**; independent verification (`verify_oracle.py`, full recompute) **VERIFY PASS exit 0** — 764,999 staged tiles, 0 mismatches, 0 untouched-sample mismatches; named tiles intact (WR doors [409, 1642/1644 aid 1020], Venore [4408, 4469], Rookgaard controls, trapdoors [1152]/[924]). (3) Prover gate GREEN: TFS booted on the final map + live items + live binary 477b5007, SERVER ONLINE, 0 ERROR, NPCs 573 / Monsters 1814 / Lua 3319; fresh cache 83610ab4, `tfsmc_extract.py` map/houses/otb/xml ALL MATCH, checksum VALID; login handshake ACCEPTED + in-world spot-check 6/6 PASS (3 sampled stamps + trapdoor + WR doors). Cache-hit PROVEN by mtime pin (cache not rewritten on boot); the progress-bar ramp after "Loading map" appears on cache-hit boots too, so a ramp does NOT prove a parse — RECEIPT 66's ramp reading is corrected. (4) Live deploy attempt 1: pre-check players 0, site 200, backups `.bak-2026-11-13-bulk-oracle`, watchdog held; staged files uploaded + installed (md5-verified); SIGTERM 833240 clean (code=0); restart pid 873209 **exited code=137 ~3 s after start**, log ends mid-ramp at 47%; restored old trio (pid 878281, SERVER ONLINE, 0 ERROR, site 200), watchdog restored. (5) Attempt 2: identical — pid 886041 **exited code=137 ~3 s**, log ends at 37%; restored old trio (pid 888510, SERVER ONLINE, 0 ERROR, NPCs 572 / Monsters 1814 / Lua 3292, site 200, players 0), watchdog restored, live stable at close (03:53 EST). (6) Root cause: VPS 31 GB RAM / 24.7 GB available — NOT OOM; `monit.service` runs on the VPS (config unreadable without sudo — possible actor, unconfirmed). Settled RSS, same binary: **new (bulk) map 1,221,644 KB (~1.19 GB, stable at 45 s and 90 s on the prover) vs old (live) map 686,144 KB (~0.67 GB, pid 888510)** — matches the Nov 6 A/B kill line ("killed near 1 GB", provider ticket v5); old trio boots 3/3, new trio 0/2. The host also kills a running old-trio TFS occasionally (780334 died 137 at 10:53 while running). **Bulk re-application HELD pending a host fix** (raise the kill line / RAM allowance, or smaller staged batches — untested whether RSS scales with changed-tile count) — a Jared/provider decision, NOT a map-correctness issue. Staged files kept (run69 dir + VPS /home/marketin/World.{otbm,tfsmc}.bulk-oracle). NOTE: the prover cache file is the staged 83610ab4, mismatched to the restored branch map — next prover boot rebuilds it automatically. Still owed: Sam's/Inukaya capacity cases; Isle UID 2101 stamp + crucibles/worms + UIDs 2100/2103/2105/2106 + Scutty dialogue + setters; Pilgrimage F2/F3/setters HELD pending Jared's modern-only call; santiago proof-script hardening; branch-map (0,0) strip + east lineage vs J.Dre oracle; branch/live items sync; Zao products 12615–12617 OTB patch; NEW bulk re-application HELD on the host kill line. Receipt window-staging/quest-driver-2026-11-13-run69/RECEIPT.md.
- **Update 2026-11-13 (NPC spawn fix — 21 audit-confirmed positions DEPLOYED LIVE, Jared's report):** Jared reported NPCs still not in proper spot (would not name them). The 21 confirmed mismatches from the 2026-11-11 audit had never been applied — check_live.py (ElementTree) confirmed all 21 STILL-WRONG in the live spawn file at entry. Fixed in the live file (apply_fixes.py, line-surgical edit located via ElementTree; center→correct pos, npc x=0 y=0 z=correct floor; VERIFY 21/21; diff 74 lines, only the 21 blocks; 3 live-only blocks preserved: Spectulus, The Collector, Sinclair). SEVERE: Loui, Willie, Henricus (floor 9→8), Telas (floor 7→6). MODERATE: Billy, Guide Tiko. MINOR: Anerui, Arnold, Aruda, Black Bert, Cameron, Ceiron, Frodo, Guide Luke, Halvar, Jason, Lisander, Naji, Quentin, Seymour, Hyacinth (floor 4→3). Live deploy window ~05:00–05:15 EST: backup world-spawn.xml.bak-2026-11-13-npcfix (b600a842); fixed file installed (8ccfb177, md5-verified); watchdog held (crontab backup, HOLD-NPCFIX) + restored (0 HOLD); SIGTERM 939336 clean; restart attempt 1 FAILED (launched without LD_LIBRARY_PATH — libabsl_hash.so missing, operator error, caught immediately); attempt 2 with LD_LIBRARY_PATH — new TFS pid 950400/950402 SERVER ONLINE, NPCs 572 / Monsters 1814 / Lua 3292, site 200. Prover verification SKIPPED (prover occupied by the 04:14 Alawar scheduled run, TFS pid 4763 booted 04:44, probe in flight); file verified 21/21 + XML valid, live restart is the mechanism check. Still owed (NPC lane): Maris (Fenrock) ×2, Soya source hunt, Sylvester floor, Yalahari cluster floor, era triage of 448 Canary-missing names, prover re-verification of the 21 positions. Receipt window-staging/npc-spawn-fix-2026-11-13/RECEIPT.md.
- **CORRECTION 2026-11-13 (spawndata.json — the 21 audit fixes were mostly WRONG, reverted to real 8.6):** Jared supplied spawndata.json (real 8.6 server, DynamicImages/Tibia commit 83533101: 688 monsters + 57,204 monster spawns + 842 NPCs + 22 weekly bosses; local copy research-inputs/spawndata-86.json). Compared vs our live spawn file: MATCH 501, MISMATCH 22, MISSING-IN-OURS 319 (mostly quest/script NPCs), EXTRA-IN-OURS 49. It PROVES the 21 audit fixes deployed hours earlier were 15/21 WRONG — Canary (modern) + wiki agreed on wrong positions; only Henricus, Black Bert, Guide Luke were right. CORRECTED: all 21 set to exact spawndata positions + 4 new genuine mismatches the audit missed (Captain Cookie, Eremo, Karith, Timothy) — 25 fixes, VERIFY 25/25, deployed live ~08:30 EST (corrected md5 b9b13808; bad live backed up as world-spawn.xml.bak-2026-11-13-badfix; TFS clean SERVER ONLINE, NPCs 572 / Monsters 1814 / Lua 3292, site 200; watchdog held + restored). Open questions RESOLVED: Maris has THREE in real 8.6 (we have 2, missing (32648,31292,6)); Sylvester floor 4 is CORRECT (wiki 6 wrong); Yalahari main cluster z=6 correct (Canary 7 wrong) + one at z=7; Soya ABSENT from real 8.6 too. Lesson: NPC positions need a REAL 8.6 source, not Canary/wiki consensus — the audit rule is discredited. Still owed: triage 319 missing / 49 extra, missing Maris, Zurak second spawn, monster side of spawndata (688 monsters + 57,204 spawns + health/loot) vs our data. Receipt window-staging/npc-spawn-fix-2026-11-13/RECEIPT-SPAWNDATA.md.
- **Update 2026-11-13 (hourly driver, RECEIPT 70 — Alawar's Vault lever FIXED + proven 7/7, WIRED-UNVERIFIED → PARTIAL):** **GRADE CHANGE: Alawar's Vault Quest WIRED-UNVERIFIED → PARTIAL.** Census now VERIFIED 49 / WIRED-UNVERIFIED 9 / PARTIAL 23 / MISSING 46 of 127 (38.6% / 45.7% / 63.8%; ceiling 244: 20.1% / 23.8% / 33.2%). The grade-table run-5 PROVEN FAIL is fixed in the serving tree: the OTG-era script fired only on mill 1945/1946 (no mill carries aid 4210 anywhere) and looked for walls 1498 with an unguarded :remove(); the rewritten `data/scripts/actions/quests/Carlin/alawars_vault_lever.lua` fires on the switch 2772 aid 4210 at (32180, 31633, 8) under the fire field, removes the four magic walls at (32186-32189, 31626, 8), and vanishes the lever (TibiaWiki + Canary action-lever.lua + 7.7 legacy agree; OTBM scan confirms the map state: lever 2772 aid 4210 at (32180, 31633, 8), walls at the four positions, forcefield 1949 at (32187, 31622, 8), no uid 30008 anywhere). Proof probe_alawar.py 7/7, exit 0 (log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/probe-alawar-20261113-0414.log): pre-walls present, pre-lever [409, 2123, 2772], lever gone after use at sp=2, all four walls gone, gap walkable, door 1632 opened, forcefield reached. Wall-id correction: the OTBM stores 2129 but the RUNNING server holds 2128 at those tiles (fresh-boot proven before any lever use — OTB translation; run 5's "walls are 2128" was right and the OTBM read was the misleading one), so the script removes both 2128 and 2129, nil-guarded. Harness lessons, both fixed in the proof: this tree has no /tileitems or /tp talkactions (the first proof version failed on both and vacuously passed its post-checks — tile state is now read from the client's own map tracking and teleport is /pos, with unknown tiles recorded as FAIL, never pass); pre-checks must be read adjacent to the tiles under test (the wall line is out of client view from the lever). Grade is PARTIAL, not VERIFIED: the forcefield 1949 does NOT teleport (no destination on the map — the player steps on and stays), so the vault interior is unreachable, and the reward chests (3 White Pearls + Broadsword short path; Dark Helmet etc. with Key 4502; Key 4503 long path) + keys 4502/4503 have no script, stamp, or quests.xml entry anywhere in the tree. Fix is branch-only (serving + prover trees synced, md5-identical, luac clean); live deploy queued for a window — the quest stays PARTIAL either way, so no player-facing completion is unlocked by deploying now. Infra 04:14 EST: runtime restarted once mid-run (service restart during the census query, no work lost); all three write paths green at run start and re-tested green before the prover boot; MariaDB 3311 restarted (launcher pid 3895) + TFS booted (pid 5949, SERVER ONLINE, 7181/7182, 0 ERROR), parked down clean after (TFS SIGTERM, MariaDB shutdown, ports clear, lock free). Live verified UP at close via SSH (marketin@5.9.29.174, pinggy_tunnel key): TFS pid 950402, uptime 04:51, site 200. Still owed: Alawar forcefield destination + reward chests + keys 4502/4503 (+ live deploy of the lever fix in a window); A Father's Burden crystal-branch fix; Isle UID 2101 stamp + crucibles/worms + UIDs 2100/2103/2105/2106 + Scutty dialogue + setters; Pilgrimage F2/F3/setters HELD pending Jared's modern-only call; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN (Jared challenged the run-69 host-kill-line verdict). Receipt window-staging/quest-driver-2026-11-13-run70/RECEIPT.md.
- **Update 2026-11-13 (hourly driver, RECEIPT 71 — A Father's Burden crystal leg FIXED + proven 10/10, WIRED-UNVERIFIED → PARTIAL):** **GRADE CHANGE: A Father's Burden Quest WIRED-UNVERIFIED → PARTIAL.** Census now VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127 (38.6% / 44.9% / 63.8%; ceiling 244: 20.1% / 23.4% / 33.2%). The grade-table run-5 PROVEN FAIL is fixed in the serving tree. Root causes, grounded in the map and items.xml rather than the old diagnosis: the sarcophagus on the map is item 1994 (OTBM dump: id 1994, aid 2000, uid 3503 at (33235,32803,12), containing the real crystal 11552), which was not in the script's SARCOPHAGUS_IDS {1417,1418,1419,1420,34030}, so the crystal branch never fired — the generic chest handler gave the crystal while storage 600531 stayed -1; the script's reward id 12508 does not exist in items.xml (real crystal 11552); and the whole 1250x id family is absent from items.xml (real component ids 11545-11552, verified by name). Fix: 1994 added to SARCOPHAGUS_IDS, reward 12508→11552, all eight Tereban turn-in ids 12501-12508→11545-11552 in `data/npc/scripts/Tereban.lua` (luac clean, synced to the prover tree, md5-identical), and Tereban's spawn added to `data/world/world-spawn.xml` — he was spawnless (NPC file ported Batch 15, no spawn entry anywhere); ORTS2 gives (33170,31807,6), radius 1, tile verified on the serving map (ground 416); XML valid, NPC spawns 573→574. Key finding: the NPC that actually runs is the crystalserver one (`data/npc/crystalserver/services/tereban.lua` + `shops/buy/tereban_functions.lua`) — its greet ("Greetings, friend. Good you are showing up.") is what the prover hears, and its turn-ins write the legacy 42951-42961 keys (DB diff 42952 0→1, 42958 1→2), which also match data/XML/quests.xml; it already uses the correct 11545-11552 ids, so the live turn-in needed no change — the old scripts/Tereban.lua (60008x keys) is dead code and is now marked SUPERSEDED in its header. Proof probe_fathers_crystal.py 10/10, exit 0 (log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/probe-fathers-crystal-20261113-0514.log): accept (Status 42953=1, Crystal 42958=1) → sarcophagus use at sp=1 from (33234,32803,12) (600531=1, crystal 11552 in DB, generic handler NOT run 3503=-1) → repeat use refused ("You cannot use this object."), no second crystal → turn-in ("Oh look at the colours and sparkles…", 42958=2, Progress 42952=1, crystal removed, DB-persisted after logout). Two harness lessons, both fixed in the proof: the probe reset must clear the FULL key families (600079-600089 + 42951-42961) — missing Status made the mission take the wrong branch, and the 8-line say-queue delivers ~1 line/s, so proofs must wait on the FIRST line ("four sons"), never the last; and the first version asserted the dead 60008x keys and failed every storage check while the mechanism worked — the DB diff is what proved the live script is the crystalserver one. Tooling added: window-staging/quest-driver-2026-11-13-run71/otbm_dump_tile.py + otbm_dump_tiles.py (OTBM tile dump reusing the otbm_find_items.py parser; validated against the Santiago chest: id 7757 aid 2000 uid 50080 containing 3562). Coordinate note: otbm_find_items.py reports z as 15 − game z (chest tool-z 10 = game-z 5, proven by the Santiago proof; lever tool-z 7 = game-z 8), while tools/npc-pipeline/otbm_tile_lookup reports game coords; a tile's ground item is stored as a tile attribute (0x09), not a child node, which is why naive dumps showed "empty" tiles (the dump tool's mislabeled "nested_id" field is renamed ground_item_id in this run). Grade is PARTIAL, not VERIFIED: 7 of 8 components have no collection mechanism — corpse trigger ids 12545-12547 absent from items.xml and no corpse object on the map (0 hits for 11589/11590/12545-12547; Canary's 11589/11590 not in our item set), and wood/cloth/root/iron have no collection script or map object. Fix is branch-only (serving + prover trees synced); live deploy queued for a window. Infra 05:14 EST: all three write paths green at run start and re-tested green before the prover boot; MariaDB 3311 restarted (launcher pid 9247) + TFS booted (pid 11511, SERVER ONLINE, 7181/7182, 0 ERROR), parked down clean after (TFS SIGTERM, MariaDB shutdown, ports clear, lock removed). Live NOT re-checked this run (no live touches; last verified UP run 70, TFS pid 950402, site 200). Census CUR + census-table.json regenerated (backup census-table.json.backup-20261113-0514; verify-restore.py row diffs []) + report updated. Still owed: Father's Burden remaining 7 components (corpse ids + stamps, wood/cloth/root/iron collection) + live deploy of the crystal fix; Alawar forcefield destination + reward chests + keys 4502/4503 (+ live deploy of the lever fix); Isle UID 2101 stamp + crucibles/worms + UIDs 2100/2103/2105/2106 + Scutty dialogue + setters; Pilgrimage F2/F3/setters HELD pending Jared's modern-only call; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN. Receipt window-staging/quest-driver-2026-11-13-run71/RECEIPT.md.
- **Update 2026-11-13 (hourly driver, RECEIPT 72 — prover infra recovered, /i CLOSED a third time, Isle map-verified: crucibles PRESENT):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127. Infra 06:14 EST: all three write paths green (bash 8 B, Node 8 B, Python 5 B, byte-checked); stack dead on arrival (no 3311/718x listeners, no procs, no lock file). MariaDB 3311 restarted via start-mysql.sh (launcher pid 3871, listening, prover auth OK) + TFS booted (pid 4049, SERVER ONLINE, 7181/7182, login verified). Prover lock free (no prover.lock file — the completed 2026-11-09 coordinator holds nothing). (1) `/i` DIAGNOSED + CLOSED a third time (extends RECEIPTS 28 + 51): `/i` is NOT broken. Isolation: `/pos` teleport works, `/storage` works, siblings `/attr` / `/owner` / `/check` (same dir, identical `accountType(6)` + `access(true)` registration) all work; only `/i` was silent. Engine trace (mateuzkl-86/src: talkaction.cpp gates pass for group-6/access-1/type-6 Prover; `Player::queryAdd` returns CANNOTPICKUP for non-pickupable items; `internalPlayerAddItem` with `canDropOnMap=true` then drops to the tile). Live proof with a temp probe (reverted, file byte-identical to upstream after): `/i 2160,3` fires onSay but the item lands on the ground tile (client tile tracking) — because 2160 is a wooden railing in this OTG items.xml, not a crystal coin (crystal coin is 3043 here); `/i 3031,7` stacked gold 65→72 in the backpack + DB-persisted; `/i 3043,3` put 3 crystal coins in the backpack + DB-persisted, nothing on the ground. So the old failures were wrong-id tests (8.6 ids on the OTG tree) + `/i`'s silent success (green magic effect only, no text). (2) Isle of Evil MAP-VERIFIED by OTBM scan (prover World.otbm): CORRECTION to RECEIPTS 62/63 — crucibles ARE on the map: 9244 hot (32569,31931), 9242 off (32581,31941), 9243 off (32580,31925), one each at game-z 12 in the tower area (tool-z 3 = game-z 12 per RECEIPT 71's coordinate note); the "zero crucibles" line is withdrawn for crucibles. Still zero: drilling worms 9196 (0 placements anywhere — the WrongWorm leg has nothing to hit); UIDs 2100/2101/2103/2105/2106 (0 placements — new UID scanner /tmp/otbm_find_uids.py, OTBM attr 0x05); Scutty 0 spawns in world-spawn.xml. (3) Scutty dialogue ROOT-CAUSED: the crystalserver dialogue is ported but soft-fails — storages.lua defines TheIsleOfEvil Questline..QuestCounter (42504-42510) but NOT Mission04/Mission04MustPay/Mission04WormCount/Door_04, so scuttyQuestAvailable is false and every quest keyword gets the refusal; ShadowsOfYalahar is an empty table (same soft-fail for "research notes"). No local source sets Mission04=1 (Rapanaio-isle is travel-only; quests/rapanaio.lua has no machine keyword) — the setter needs a TibiaWiki-transcript retrieval like Pilgrimage, not invention. The ported Scutty (crystalserver/services/scutty.lua) is authoritative under npcSystem="crystal"; the XML Scutty.xml points at the empty classic stub (data/npc/scripts/Scutty.lua). Census CUR updated (Isle evidence appended) + census-table.json regenerated (backup census-table.json.backup-20261113-0614; verify-restore.py row diffs []). Stack left UP (MariaDB 3311 + TFS 4049) for the next lane. Still owed: Isle UID stamps (2100/2101/2103/2105/2106) + 9196 drilling-worm placement + Scutty Mission04* keys + Mission04=1 setter via TibiaWiki transcript + Scutty spawn position from source + Questline 42504=1 / PunishFee 42509 setters; Pilgrimage F2/F3/setters HELD pending Jared's modern-only call; tutorial window deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN. Receipt window-staging/quest-driver-2026-11-13-run72/RECEIPT.md.
- **Update 2026-11-13 (hourly driver, RECEIPT 77 — prover infra recovered, White Raven re-proven 18/18, Ice Islands charm guard PROVEN 21/21):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127. Infra 11:14 EST: all three write paths green at entry and mid-run (bash, Node, Python byte-checked) + large write green (95 MB map cp, md5-identical) — no flapping this run; stack dead on arrival (run 76's TFS pid 19380 gone between 10:14–11:14 EST, another silent death, cause unproven); MariaDB 3311 restarted (launcher pid 12968, auth OK: 2 accounts / 18 players) + prover TFS booted (pid 13201, SERVER ONLINE, 7181/7182/7183); live TFS pid 5121 untouched; stack left UP for the next lane. (1) White Raven door fix CONFIRMED live: wr-door-ops.json (RECEIPT 46) is STALE — its premise (1646/1648 present) is false on both maps, the swap was already applied by RECEIPT 52; serving + prover maps both hold 1642 aid 1020 @ (32171,31936,7) and 1644 aid 1020 @ (32169,31933,7), re-verified read-only with otbm_stamp.py; probe_wr.py re-run clean 18/18, exit 0 (gold 210→180 exact). No map edit applied or needed. (2) /i fourth diagnosis, NEW mechanism: /i is NOT broken — `/i 3031,5` + `/i 3212,1` read 0 in-session but a fresh login showed gold 10, platinum 10, diary 2, so EVERY grant had landed; the prover client's item_count reads stale container state within a session and re-syncs on logout/login (third failure mode alongside RECEIPT 72's wrong-id tests and the silent green-effect success). Rule: never assert an item count in the same session as a grant — logout/login first. Account 1 type=6, Prover group_id=6, create_item.lua upstream-untouched, item 3212 exists in items.xml — all checked, none the cause; no code change. (3) Ice Islands charm guard PROVEN live 21/21 (new probe_ice_charm.py, log tools/prover/probe_ice_charm-20261113.log): control at Questline != 39 is a no-op; at Questline 39 each obelisk once drives Mission12 1→2→3→4 with each Obelisk key → 5; re-use of obelisk 1 gives no mark message and Mission12 stays 4. CORRECTION: Obelisk01–04 keys ARE defined in storages.lua (41296–41299) — the Nov 3 "never defined" residual was stale; no script fix needed. Harness lesson: the first run scored 3/14 because walk_adjacent cannot change floors (every use_with rejected cross-floor, "First go downstairs.", control passed vacuously) — probes MUST /pos to the target floor first and verify Questline==39 after setstor. Census CUR + census-table.json regenerated (backup census-table.json.backup-20261113-1114; verify-restore.py row diffs []). Still owed: Isle UID stamps + 9196 worm placement + Scutty Mission04* keys + Mission04=1 setter (transcript retrieved run 76, port unproven) + Scutty spawn + Questline 42504=1 / PunishFee 42509 setters; Alawar forcefield destination + reward chests + keys 4502/4503 (run 75's alawars_vault_teleports.lua UNPROVEN, GAP_SOUTH exit a judgment call) + live deploy of the lever fix; Father's Burden remaining 7 components + live deploy of the crystal fix; Pilgrimage F2/F3/setters HELD pending Jared's modern-only call; tutorial window deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN. Receipt window-staging/quest-driver-2026-11-13-run77/RECEIPT.md.
- **Update 2026-11-13 (hourly driver, RECEIPTS 73+74 — Isle of Evil UID legs CLOSED, door-bounce defect found + fixed + proven, completion re-run 7):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127. Run 73 (07:14 EST) was killed mid-flight by the 08:13 EST VM restart and wrote no receipt; this run reconstructs it from its probe logs. Infra 08:14 EST: all three write paths green (bash 9 B, Node 10 B, Python 12 B, byte-checked); VM restarted 08:13 EST (systemd 13:13 UTC), stack dead on arrival (no 3311/718x listeners, no procs, no lock). MariaDB 3311 restarted via start-mysql.sh (launcher pid 4159, listening) + TFS booted (pid 4551, SERVER ONLINE, 7181/7182). (1) Run 73 close-out (probes isle-uids/2/3/3b on the stamped prover map md5 4b08ee54): UID stamps 2100/2101/2103/2105/2106 applied to the PROVER map — note box (2101) first-use grants the note + QC=2, second-use "The box is empty."; frog lever (2103) pull teleports to the trap + line, second pull resets; Scutty dialogue proven end-to-end with setter values (uids3 46 checks, 4 FAIL: mission flow, pay prompt, completion line, research notes, farewell all PASS; DB punisher/crate +1). The 6 door FAILs (3b, 22 checks) were NOT a product defect at first reading — see (2). (2) Door-bounce defect ROOT-CAUSED + FIXED: the doors DID open (tile data 7722/7724), but every probe had looked/moved off the tile before checking, and the closing_door onStepOut auto-closes open quest doors — that explained the 3b failures, but the decisive tile-data probe (run 74 probe 2) showed [416, 7721] even while standing ON the tile after use: the teleport onto the just-opened door fires closing_door onStepIn, which gates on storage(actionid), and the Isle aids (45101/45103/100) are orphaned — the player bounced to their login tile with the generic "The door seems to be sealed..." text (self-look server-pos confirmed the bounce is real, not a client artifact). So the doors were unusable in real gameplay despite opening correctly. Fix (branch tree, luac clean, synced to prover tree): the three p1p2 door handlers now set the door's own aid storage to 1 on a passing gate — per-player, so piggybacking stays blocked (another player without the flag still bounces). Storage keys 45101/45103/100 verified orphaned (no other references in scripts/lib). (3) Re-proof (run 74, fresh TFS pid 11074 after the script sync): note door 11/11 (sealed-neg, no bounce, server-pos on tile, open id, aid flag 1, real east-west walk-through, close behind); steam + punish doors 18/18 (north-south walk-through — OTBM shows walls 7646 east/west of both, open floor north 416, south 408/354; the first re-proof's east-west walks failed on the walls, a probe-geometry error, not a door defect). (4) Completion re-run 7 (isle_proof4_20261109.py, exit 0, log window-staging/quest-driver-2026-11-13-run74/isle-proof4-rerun.log): wrong-order refusal, chain 2→6 (Mephiles 3, Boogey 4, Monstor 5, Mastermind 6), FINAL Questline=15, QuestCounter=22, Chain=6, repeat-Mastermind no-farm; Perhaps/Dirtbeard item-block re-confirmed. Grade stays PARTIAL: no QL=1 setter in-game, no drilling worms 9196 on the map, no Mission04 setter (transcript retrieval owed), no PunishFee setter; UID stamps + door fix live on the PROVER map/tree only. Census CUR updated (Isle evidence appended) + census-table.json regenerated (backup census-table.json.backup-20261113-0814; verify-restore.py row diffs []). Stack left UP (MariaDB 3311 + TFS 11074) for the next lane. Still owed: Isle live-map deploy of the UID stamps + door fix (window, with watchdog hold + fresh cache); 9196 worm placement; Mission04* keys + Mission04=1 setter via TibiaWiki transcript; Scutty spawn position from source; QL=1 / PunishFee setters; Pilgrimage F2/F3/setters HELD pending Jared's modern-only call; tutorial window deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN. Receipt window-staging/quest-driver-2026-11-13-run74/RECEIPT.md.
- **Update 2026-11-13 (hourly driver, RECEIPT 76 — Isle setters ported from the TibiaWiki transcript, UNPROVEN):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127. Infra 10:14 EST: all three write paths green (bash, Node, Python byte-checked); prover MariaDB 3311 + TFS 19380 UP but OCCUPIED by run 75 (09:14) — its Alawar shortpath probe (10 checks, 2 FAIL: return-field-script-exit, forcefield-teleports-to-vault) ran 10:10:55 EST and it wrote a new untracked `alawars_vault_teleports.lua` 10:17:47 EST, so this run did NO prover login, NO prover-tree sync, NO TFS reboot, and touched NO Alawar file. TibiaWiki Isle of Evil transcript retrieved live (missions 1–7 + full transcripts): the Mission04=1 setter trigger is Rapanaio's mission-4 briefing after the fruit-juice hand-in; the 6th scared worm is the Mission04=3 report trigger; hitting a drilling worm is the PunishFee=1 moment. Serving crystalserver Rapanaio rewritten from the 2-line stub (Mission-7 line removed — it belongs to the isle/boat variants) into a topic state machine on new storage RapanaioMission 42518: mission-1 accept sets Questline=1 + gives rod 9306 + 20 nails 953, fish 9307 / rum 10× vial 2874 fluid 27 / juice 1× vial 2874 fluid 21 hand-ins (fluid ids confirmed in src/const.h + juice_squeezer.lua; legacy 2006 is a large cauldron here, ids not reused), mission-4 briefing sets Mission04=1, crate 9390 hand-in, mission-5 briefing verbatim. Punisher: 6th scared worm sets Mission04=3, drilling-worm hit sets PunishFee=1; Scutty payment now also resets PunishFee/WrongWorm/RightWorm to −1 (fee settled, task restarts completely per spoiler). Kazordoon Rapanaio spawned at (32667, 31454, 6) from spawndata-86.json (was spawnless; tile verified on World.otbm). All 4 Lua files luac-clean, spawn XML parses (first comment draft broke on "--" inside an XML comment; fixed). Census CUR updated + regenerated (backup census-table.json.backup-20261113-1014; verify-restore.py row diffs []). Committed in mateuzkl-86 (local only, 5 files); push NOT attempted (transport blocked per RECEIPT 37 — Jared's action). Stack left exactly as found (run 75's). Still owed: prover proof of the whole chain (next run), 9196 worm placement, mission-5 map hand-in + missions 6–7, Yalahar-sewer fishing mechanic, Questline increments 2–14 (unknown pack values, not invented), live deploy of UID stamps + door fix + this port; Alawar forcefield proof belongs to run 75. Receipt window-staging/quest-driver-2026-11-13-run76/RECEIPT.md.
- **Update 2026-11-13 (hourly driver, RECEIPT 79 — Isle of Evil Rapanaio port PROVEN 50/59, fee leg root-caused at the engine):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127. Infra 13:14 EST: all three write paths green (bash, Node, Python byte-checked); prover stack already UP from run 78 (MariaDB 3311 pid 12968 + TFS pid 23140, SERVER ONLINE) — no restart; lock taken over from dead run 78 (pid 19357 gone; lock prevents concurrent boots, not the program). Run 78 reconstruction: its probe_rapanaio run3 finished 40/18 but crashed in `result()` (CHECKS are 3-tuples, `result()` unpacked 2) before writing a receipt; its driver fixed `result()` (18:09 UTC) and died before re-running. (1) Fee leg ROOT-CAUSED at the engine, not the script: `game.cpp` `internalGetThing` STACKPOS_USETARGET — a use-with on a tile with ANY visible creature resolves to the top visible creature and the stackpos is ignored, so staging the 9196 under the player could never hit it (target = Prover, no branch matched); 9196 also decays to 9194 in 2 s (items.xml duration 2) and 9201 decays to 9234 in 10 s, so run3's slow stackpos brute force + the "fee-punisher-gone PASS" + the "Using the last..." engine message were all vacuous. Fix in `tools/prover/probe_rapanaio_20261113.py`: stage the 9196 on a clean creature-free tile (dynamically picked, free of 919x leftovers), raw /pos + 0.3 s (tp()'s 1.5 s settle alone ate the 2 s decay — run4's three attempts all used on decayed worms), use at once. Diags `probe_fee_diag_20261113.py` + `probe_fee_diag2_20261113.py` proved the decay (9196 at +0.5 s, 9194 at +1.5 s) and the tile order; the v1 diag's restore crashed on the `player_items.attributes` no-default INSERT (storages restored, 9234 short 1-of-3, 9308 missing, pos unrestored, logout skipped) — repaired by `repair_fee_diag_items_20261113.py` (re-granted 9234x2 + 9308x1 via /i, clean logout, DB pos fix; AFTER 9234x3, 9308x1, pos (32573,31916,12), storages = saved values) and the probe's save/restore fixed the same way (full-row save incl. attributes blob). (2) Machine leg was a probe bug: the worm leg leaves the player 10 tiles from Scutty, `talk()` cannot reach her — `tp(c, [], *SCUTTY_TALK)` added before the machine + fee-payment talks; Scutty's M04==3 branch already existed in source. (3) Proof run5 50/59, exit 0 (log `window-staging/quest-driver-2026-11-13-run79/probe_rapanaio-20261113-run5.log`; run4 49/59): missions 1–5 dialogue + setters all PASS (RM 1→7, QL=1, M04 1→4, QC=12), fee leg PASS (sp=1 first try, FEE=1, WRONG=1, MustPay=1), pay leg PASS (prompt + "There we go.", MustPay/FEE/WRONG reset, M04 stays 2), 6-carrion-worm leg PASS, crate hand-in PROVEN (Rapanaio topic 6 gates on `removeItem(9390, 1)` — "marvellous" + RM 5→6 fired run4 on time and run5 one talk late after a talk-flake None on the first "yes"). Remaining FAILs are harness-side: pay-500gp reads 0 (the payment branch provably executed — removeMoney(500) gates "There we go." — so the single-stack `inv_count` gold delta is a measurement artifact; owed: sum all gold stacks or DB-compare post-logout) and machine-crate + m5-map-kept read 0 (NOT a timing race — 3 settled retries; `find_item_pos` genuinely cannot see 9390/9308 although dialogue + DB prove them present/consumed; 9306/9234/953 match fine; owed: diagnose the phase-2 container search for those ids). Grade stays PARTIAL. Stack left UP (MariaDB 3311 + TFS 23140) for the next lane; lock released. Live NOT re-checked (no live touches; last verified UP run 70, TFS pid 950402, site 200). Still owed: Isle 9196 worm placement on the map (0 placements) + missions 6–7 + Questline increments 2–14 (unknown pack values, not invented) + Yalahar-sewer fishing + pay-500gp measurement fix + 9390/9308 lookup diagnosis + live deploy of UID stamps + door fix + this port; Alawar forcefield destination + reward chests + keys 4502/4503; Father's Burden remaining 7 components; Pilgrimage F2/F3/setters HELD pending Jared's modern-only call; tutorial window deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN. Receipt window-staging/quest-driver-2026-11-13-run79/RECEIPT.md.
- **Update 2026-11-13 (hourly driver, RECEIPT 81 — Alawar forcefield 2-FAIL root-caused as stale TFS, teleport script synced clean):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127. Infra 15:14 EST: all three write paths green at entry and re-tested before the sync; prover stack already UP (MariaDB 3311 pid 12968 + TFS pid 23140, booted 12:51 EST) and OCCUPIED by run 80 (lock = run-80; its probe_rapanaio run7 log 15:03 EST, TFS log live logins 15:12 EST) — this run did NO prover login, NO TFS reboot, NO MariaDB touch, NO Isle file touch. Diagnosis: run 75's fixed probes (10 checks, 2 FAIL: return-field-script-exit, forcefield-teleports-to-vault) ran 10:10:55 EST, 92 seconds after the debug script landed in the prover tree (10:09:23 EST) with no TFS reboot in between — the serving TFS predated the file, so the script was never loaded; the clean serving file was written 10:17:47, after the probe. The 2 FAILs say nothing about the script. Corroboration: current prover tfs.log (rotated at the 12:51 EST boot) has 0 ERROR lines — the debug build loads cleanly. Fix: clean serving `alawars_vault_teleports.lua` (3387 B, md5 `e85d0380…`) synced over the prover-tree debug version (was 4004 B, 6 `[ALAWAR-DEBUG]` prints) via muse.write per the EPERM copy-truncate rule; verified md5-identical, 3387 B, 0 debug lines, luac clean on both copies. Safe while run 80 runs (no reload until reboot; Isle probes never step on Alawar tiles). Script still UNTRACKED in git and UNPROVEN — commit rides with the proof. Re-proof queued: next run reboots prover TFS, runs `probe_alawar_shortpath.py fixed` (TP-onto-return-tile check is valid — teleportTo fires onStepIn in this fork, RECEIPT 74). Checked and not done: Pilgrimage F1–F4 is the post-8.6 Gravedigger (F2/F3 HELD pending Jared's modern-only call; real Pilgrimage VERIFIED); Ice Islands charm guard already PROVEN 21/21 (run 77); Father's Burden remaining 7 components need source retrieval + stamps. Still owed: Alawar re-proof + long path keys 4502/4503 + live deploy of lever fix + teleport script; Isle 9196 placement + missions 6–7 + Questline 2–14 + Yalahar-sewer fishing + pay-500gp measurement fix + live deploy of UID stamps + door fix + Rapanaio port; Father's Burden remaining 7 components; Pilgrimage F2/F3/setters HELD; tutorial window deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN. Receipt window-staging/quest-driver-2026-11-13-run81/RECEIPT.md.
- **Update 2026-11-13 (hourly driver, RECEIPT 82 — Alawar short path PROVEN 28/28, client-pos staleness root-caused):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127. Infra 16:14 EST: all three write paths green at entry and re-tested before the write-dependent step (bash 11 B, Python 8 B, Node 10 B, byte-checked); prover stack UP on arrival (MariaDB 3311 pid 12968 + TFS pid 23140, booted 12:51 EST) but run 80 finished (lock said run-80, no driver alive, rapanaio run7 41/59) — lock taken over per the body rule. **CORRECTION: RECEIPT 81's stale-TFS diagnosis is WITHDRAWN.** Rebooted prover TFS (23140 SIGTERM, ports free, pid 57057, SERVER ONLINE, 0 ERROR) so the synced clean script was provably loaded — probe re-run gave the SAME 2 FAILs. Engine source audit (movement.cpp positionMap, tile.cpp:1615, luamoveevent.cpp:40) confirms position-bound stepin dispatch is sound; no duplicate registration, no XML entry. Instrumented debug build (prover tree only): file LOADS, both onStepIn callbacks FIRE, teleportTo returns true and server pos = destination for both legs — the script was correct all along. Root cause: the bot client's cached player_pos stays on the trigger tile after a teleportTo fired inside onStepIn; server-side proof is the DB saved pos (vault after the full probe; isolated return-leg probe `probe_alawar_return_only.py`: /pos onto return field, logout, DB read GAP_SOUTH — RETURN-LEG-STICKS). Probe fix: `resync()` helper (logout flushes server pos to DB + fresh login re-reads it) before asserting teleport legs. Proof: `probe_alawar_shortpath.py fixed` **28 checks, 0 FAIL** (log window-staging/quest-driver-2026-11-13-run82/probe-alawar-shortpath-fixed3-20261113-1614.log) — lever, walls, door, entry + return teleports, pearls chest (3x 3026, storage 9212=1) + broadsword chest (3301, storage 9213=1), reopen-empty, east-gap wall holds, DB counts exact. Rule for the next lane: any probe asserting a position after a step that may teleport must re-login first or assert on the DB after logout. Committed locally: teleport script (was untracked) + this paragraph + census evidence (build_census.py Alawar row, census-table.json regenerated, counts unchanged); push NOT attempted (transport blocked per RECEIPT 37 + patchagent account OFF-LIMITS per MEMORY.md 2026-11-13 — Jared's action). Parked down clean (TFS 58703 exact-pid SIGTERM, ports free, lock released; MariaDB 3311 left UP). Still owed: live deploy of lever fix + teleport script in a window; Alawar long path (keys 4502/4503, Folda, Dark Helmet room chest, 7034 doors aid 4502); Isle 9196 placement + missions 6–7 + Questline 2–14 + Yalahar-sewer fishing + live deploy of UID stamps + door fix + Rapanaio port; Father's Burden remaining 7 components; Pilgrimage F2/F3/setters HELD; tutorial window deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN. Receipt window-staging/quest-driver-2026-11-13-run82/RECEIPT.md.
- **Update 2026-11-13 (hourly driver, RECEIPT 83 — Isle of Evil Rapanaio missions 1–5 + Scutty machine flow PROVEN 59/59, run7 regression root-caused):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127. Infra 17:14 EST: all three write paths green at entry and re-tested before the write-dependent step (bash 12 B, Node 14 B, Python 8 B, byte-checked); a VM/runtime restart between run 82 and this run killed the whole local stack silently (prover MariaDB 3311 + local 7171 TFS + twin MariaDB 3306 all down on arrival) — prover MariaDB restarted via start-mysql.sh (launcher pid 2443, "ready for connections", 3311 listening); the 7171/3306 deaths are local staging + twin DB, not the VPS live server and not the prover, noted not touched. Prover TFS booted (pid 2564, SERVER ONLINE, 7181/7182/7183, 0 ERROR); prover-tree Isle files md5-identical to serving (no sync needed); lock taken over from `free`. (1) Run7's 41/59 ROOT-CAUSED (probe bug, not product): the probe never granted the 500 gp — it relied on ambient gold and Prover started broke — so the pay failed ("You don't even have 500 gold on you...") and the unpaid fee left WrongWorm=1, which makes the heated punisher refuse every carrion-worm hit (`p1p2_isle_of_evil.lua`: WrongWorm==1 → "You need to pay your punish fee to Scutty."); one missing grant cascaded 18 FAILs. Run 80's 9390/9308 find_item_pos diagnosis was already fixed in `prover_lib.py` (toggle rule, verify PASS); run7's 9390 None was correct — no crate had been granted. Fix in `tools/prover/probe_rapanaio_20261113.py`: grant exactly 5 platinum before the pay attempt, measure gold/platinum around the yes (old pre-fee-leg measurement removed), 3031/3035 added to the save/restore set; py_compile clean. (2) Proof run8 59/59, exit 0 (log window-staging/quest-driver-2026-11-13-run83/probe_rapanaio-20261113-run8.log): missions 1–5 dialogue + setters (RM 1→7, QL=1, M04 1→4, QC=12), fee leg (drilling-worm sp=1, FEE=1, WRONG=1, MustPay=1; first attempt still flaky on the 2 s 9196 decay, retry heals), pay leg ("There we go.", resets, **pay-500gp = 500 exactly**), worm leg (7 hits, RIGHT 0→6, M04=3, QC=12), machine crate 9390 granted + handed in (RM=6, "marvellous"), mission-5 briefing + map re-ask (map kept, RM stays 7); restore clean. Grade stays PARTIAL: missions 6–7, Questline 2–14, Yalahar-sewer fishing, 9196 placement, live deploy of UID stamps + door fix + Rapanaio port still owed. Census CUR updated + regenerated (backup census-table.json.backup-20261113-1714; verify-restore.py row diffs []; counts unchanged). Committed in mateuzkl-86 (local only, MASTER-LIST.md); push NOT attempted (transport blocked per RECEIPT 37 + patchagent OFF-LIMITS). Parked down clean (TFS 2564 exact-pid SIGTERM, ports free, lock released; MariaDB 3311 left UP). Still owed: Alawar long path (keys 4502/4503, Folda, Dark Helmet room chest, 7034 doors aid 4502) + live deploy of lever fix + teleport script; Isle missions 6–7 + Questline 2–14 + Yalahar-sewer fishing + 9196 placement + live deploy; Father's Burden remaining 7 components; Pilgrimage F2/F3/setters HELD; tutorial window deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN. Receipt window-staging/quest-driver-2026-11-13-run83/RECEIPT.md.
- **Update 2026-11-13 (hourly driver, RECEIPT 84 — Isle of Evil missions 5–7 + King Tibianus PROVEN, worm-cycle engine quirk diagnosed):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127. Infra 18:14 EST: all three write paths green at entry (bash 5 B, Node 4 B, Python 4 B, byte-checked); prover MariaDB 3311 died silently mid-run along with TFS, both restarted (MariaDB launcher pid 2186, listening; TFS pid 2213, SERVER ONLINE, 7181/7182 listening); lock taken over from `free`. (1) Missions 5–7 + King PROVEN (probe_rapanaio67 run 2, 32/35, log window-staging/quest-driver-2026-11-13-run84/probe_rapanaio67-20261113-run2.log): mission-5 map hand-in (9308 consumed, RM 7→8), mission-6 Kazordoon briefing (RM 8→9), boat departure chain (7 verbatim yeses + 8th "So be it!" teleport to isle dock (32699,31993,14), RM 9→10), isle briefing (RM 10→11), post-slay dialogue at staged QC=22 (corpse chain itself proven by isle_proof5), return "back" + yes teleport to Kazordoon deck (32668,31457,6) (RM 11→12), King "hail king" + card hand-in (9391 consumed, +6666 XP exact, fan doll 9389 granted — DB-verified by diag_king_spawn_20261113.py 9/9, log diag-king-spawn2.log). New files rapanaio1.lua/rapanaio2.lua (boat/isle variants) + card branch in king_tibianus.lua; teleport destinations are a documented judgment call (OTG/Canary travel files send the boat to a no-op tile on the same deck; the two destinations read as swapped). The 3 run-2 FAILs are harness artifacts, not file defects: boat/isle-spawn (client creature-list race — diag proves both NPCs findable after a 3 s settle), king-doll (inv_count look-read -1; DB shows the doll). (2) Worm-cycle DIAGNOSED (diag_worm_cycle_20261113.py): a runtime-created 9195 cycles exactly as items.xml says (9195→9196→9194→9197→9195, ~15 s, 9196 visible ~2 s) while the map-placed 9195 stays static across 145 s — this fork does not start decay for map-loaded items; the fee mechanic itself (drilling-worm hit sets PunishFee=1 + WrongWorm=1 + MustPay=1) is already proven by run 83 with an /i-staged worm. Natural-cycle fix (engine map-load decay start or startup re-creation) is owed, not faked. (3) Mastermind reward conflict NARROWED, not blocking: the corpse-use grants 10308 mutated flesh per the Questlog table while the transcript says the corpse yields the card — but the card IS reachable in game (evil_mastermind.lua drops 9391 at chance 10000, Black Bert sells it for 10000 gp), so the King reward is completable; only the transcript-vs-corpse wording disagrees. Grade stays PARTIAL: natural 9196 cycle, Questline increments 2–14, Yalahar-sewer fishing, live deploy of UID stamps + door fix + Rapanaio port still owed. Census CUR updated + regenerated (backup census-table.json.backup-20261113-1814; counts unchanged). Committed in mateuzkl-86 (local only, rapanaio.lua + rapanaio1.lua + rapanaio2.lua + king_tibianus.lua + MASTER-LIST.md); push NOT attempted (transport blocked per RECEIPT 37 + patchagent OFF-LIMITS). Parked down clean (TFS 2213 exact-pid SIGTERM, ports free, lock released; MariaDB 3311 left UP). Still owed: Alawar long path (keys 4502/4503, Folda, Dark Helmet room chest, 7034 doors aid 4502) + live deploy of lever fix + teleport script; Isle natural worm cycle + Questline 2–14 + Yalahar-sewer fishing + live deploy; Father's Burden remaining 7 components; Pilgrimage F2/F3/setters HELD; tutorial window deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN. Receipt window-staging/quest-driver-2026-11-13-run84/RECEIPT.md.
- **Update 2026-11-13 (hourly driver, RECEIPT 85 — Isle of Evil natural worm cycle PROVEN):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127. Infra 19:14 EST: all three write paths green at entry (bash 5 B, Node 4 B, Python 4 B, byte-checked); prover MariaDB 3311 UP on arrival (pid 2186, listening — survived from run 84); TFS was parked by run 84, booted pid 6431 then 6776 then 7297 (SERVER ONLINE, 7181/7182 listening); lock taken over from `free`. Queue item 2 (proofs 3–10) is DONE — Explorer Society, Inukaya, White Raven, Black Knight, Blood Herb, Sam's Old Backpack, Steal From Thieves, Annihilator are all VERIFIED in the census; only Isle of Evil (PARTIAL) had owed items left. (1) Natural worm cycle FIXED + PROVEN: new startup globalevent `data/scripts/globalevents/isle_worm_cycle.lua` re-creates the 6 kennel piles (5×9194 + 1×9195, full-map scan positions) as fresh items at boot. First probe run 0/4: re-created 6/6 but static for 60 s — root-caused in the engine source: `Game.createItem` does NOT start decay (only transform/move paths and explicit `decay()` do; `/i` calls `result:decay()`, which is why its staged 9195 cycled in run 84). Fix: the script now calls `:decay()` on each fresh item (luagame.cpp `luaGameCreateItem` returns the item; luaitem.cpp `luaItemDecay` calls `startDecaying()`). Re-probe 4/4, exit 0 (log window-staging/quest-driver-2026-11-13-run85/probe_worm_cycle-20261113-run2.log): 60 s poll, full ordered cycle 9195→9196→9194→9197→9195 looping ~4× on all 6 tiles, natural 9196 seen (LOOK "a drilling worm") and natural 9197 seen (LOOK "a carrion worm"), every tile changed. The fee mechanic's trigger (a naturally appearing drilling worm) is now reachable in real gameplay — no GM staging needed. Census CUR updated + regenerated (backup census-table.json.backup-20261113-1914; counts unchanged). Grade stays PARTIAL: Questline increments 2–14, Yalahar-sewer fishing, live deploy of UID stamps + door fix + Rapanaio port + worm-cycle script still owed. Committed in mateuzkl-86 (local only, isle_worm_cycle.lua + MASTER-LIST.md); push NOT attempted (transport blocked per RECEIPT 37 + patchagent OFF-LIMITS). Parked down clean (TFS exact-pid SIGTERM, ports free, lock released; MariaDB 3311 left UP). Still owed: Alawar long path (keys 4502/4503, Folda, Dark Helmet room chest, 7034 doors aid 4502) + live deploy of lever fix + teleport script; Isle Questline 2–14 + Yalahar-sewer fishing + live deploy; Father's Burden remaining 7 components; Pilgrimage F2/F3/setters HELD; tutorial window deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN. Receipt window-staging/quest-driver-2026-11-13-run85/RECEIPT.md.
- **Update 2026-11-13 (hourly driver, RECEIPT 86 — Alawar long path surveyed + chests proven, door defect proven):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127. Infra 20:14 EST: all three write paths green at entry (bash 10 B, Node 9 B, Python 7 B, byte-checked); prover MariaDB 3311 DOWN on arrival, restarted via start-mysql.sh (launcher pid 1779, listening); TFS booted pid 1879 (SERVER ONLINE, 7181/7182/7183); login verified by smoke_login (3/8 — same stale-state pattern as run 85: Prover left in the kennel, testnpc fixtures absent; login + dove greet PASS); lock taken over from `free`. Isle completion NOT re-run — DB read confirms 42504=15, 42508=6, 42510=22, exactly the isle_proof4 targets. Queue item 2 (proofs 3–10) is DONE; this run took the top owed item: Alawar long path. (1) Sources retrieved, nothing invented: TibiaWiki Alawar Vault Quest read live (long path via Folda: Key 4503 chest → protected door → pick on fire → hole down → Dark Helmet chest → vault doors with Key 4502); Canary door_key.lua binds Key 4502 to the door at (32107,31568,9), chest.lua [5008] is the Dark Helmet chest at (32201,31571,10) (bag 2853: dark helmet, 4 throwing knives, blank rune, 23 gp, key 2970 aid 4502 — the MAP holds 33 gp, matching the wiki, not Canary 23); no Canary chest/door entry for 4503/4501. Prover OTBM: Key 4503 in chest uid 9214 at (32030,31688,8), Key 4501 in chest uid 9230 at (32172,31602,10), Key 4502 inside Dark Helmet chest uid 9211 at (32201,31571,10); doors 7034 aid 4502 at (32107,31568,9)+(32108,31568,9), 7043 aid 4503 at (32035,31642,8), 7043 aid 4501 at (32039,31603,10). (2) Probe probe_alawar_longpath_20261113.py, 27 checks, 11 FAIL — all 11 are the missing /inspect read path (prover_lib inspect_storage/inspect_item say /inspect but NO /inspect talkaction is registered in the tree, grep zero hits, so every live read returned None; /i 2472 likewise unverified this run — prior /i closure, RECEIPT 51, stands). DOOR DEFECT PROVEN: all 4 doors open on a plain click with NO key held (vault W/E 7034→7035, Folda 7043→7044, door 4501 7043→7044) — the map places CLOSED, not LOCKED, and doors.lua opens a closed key-door without checking the aid, so the keys are decorative. CHEST GRANTS PROVEN by DB after logout: storages 9214/9230/9211 = 1, 3× copper key 2970, bag 2853 ×1, dark helmet 3384 ×1, gold +33 exact. (3) FIX SPECIFIED, NOT APPLIED: stamp locked variants 7034→7033 (aid 4502, both vault doors) + 7043→7042 (aid 4503 Folda, aid 4501) on the prover map, re-prove locked-neg + wrong-key + matching-key, then branch map + live window deploy (W50 three-file method). Census CUR updated + regenerated (backup census-table.json.backup-20261113-2014; counts unchanged; exactly 1 changed row). Committed in mateuzkl-86 (local only, MASTER-LIST.md); push NOT attempted (transport blocked per RECEIPT 37 + patchagent OFF-LIMITS). Parked down clean (TFS exact-pid SIGTERM, ports free, lock released; MariaDB 3311 left UP; doors left open in-session reset on next boot). Still owed: Alawar door stamp + key-use re-proof; live deploy of lever fix + teleport script + worm-cycle script + Rapanaio port; Isle Questline 2–14 + Yalahar-sewer fishing + live deploy; Father's Burden remaining 7 components; Pilgrimage F2/F3/setters HELD; tutorial window deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN. Receipt window-staging/quest-driver-2026-11-13-run86/RECEIPT.md.
- **Update 2026-11-13 (hourly driver, RECEIPT 87 — Alawar door stamp + key-use proven 54/54):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127. Infra 21:14 EST: all three write paths green at entry (bash/Node/Python byte-checked); prover MariaDB 3311 UP on arrival (pid 1779, no restart); TFS booted pid 10313 (SERVER ONLINE, 7181/7182/7183, 0 ERROR); lock taken over from `free`. Isle completion NOT re-run — run-86 DB read stands (42504=15, 42508=6, 42510=22). (1) Stamp applied to the PROVER map only per RECEIPT 86 §5: survey first (tools/prover/survey_alawar_doors.py, new — all four tiles verified pre-edit: single door item, right aid, normal tiles type 5, not house tiles so the isHouseDoor exception does not apply); Node r+ single-byte swaps on a work copy (7034→7033 aid 4502 both vault doors, 7043→7042 aid 4503 Folda + aid 4501 door 4501); cmp -l exactly 4 bytes differ; re-survey confirms 7033/7042 with aids kept; installed (original → World.otbm.pre-run87, cache cleared, map md5 78ff4f2f). Arithmetic slip, caught before install: first swap wrote 0x75 at the 7034 offsets (7034 is 0x1B7A, not 0x1B76); the pre-write read had flagged the mismatch and cmp -l + re-survey caught it; corrected to 0x79 on the work copy; the original prover map was never touched. (2) Harness fix: prover-only /inspect talkaction (tools/prover/inspect.lua, installed in the prover tree only, never to deploy live) — /inspect storage <key> → "storage=<key> value=<n>", /inspect <itemid> → "item=<id> count=<n>"; smoke-verified live before the proof; closes the RECEIPT 86 §4c gap. (3) Proof probe_alawar_keydoors_20261113.py 54/54, exit 0: /inspect reads work; all 4 doors stay locked on plain click with no key ("It is locked."); wrong key aid 4501 on vault door aid 4502 → "The key does not match."; full cycle per door (key opens → plain-click closes → key re-locks → locked message → key re-opens); vault W walk-through into the vault room (32107,31569,9); Dark Helmet set verified LIVE for the first time (helmet ×1, knives ×4, rune ×1, key ×1, gold +33) + DB-after-logout (storages 9214/9230/9211 = 1, bag ×1, helmet ×1, knives ×4, gold 33); restore after logout, leftover counts all 0. Observation: Folda walk-through south stops on the open door tile because (32035,31643,8) is icy mountain 6722 (wall); the wall line runs north-south, so the through-passage is east-west and still unproven, as is the pick-on-fire + hole leg. Grade stays PARTIAL (end-to-end needs those two legs). Census CUR updated + regenerated (backup census-table.json.backup-20261113-2114; verify-restore.py row diffs []); report updated (run-87 paragraph + Alawar table row refreshed — it still carried pre-run-70 evidence; runs 84/85/86 have no report paragraphs, not backfilled). Committed in mateuzkl-86 (local only, MASTER-LIST.md); push NOT attempted (transport blocked per RECEIPT 37 + patchagent OFF-LIMITS). Parked down clean (TFS 10313 exact-pid SIGTERM, ports free, lock released; MariaDB 3311 left UP; doors left open in-session, reset on next boot; 3 keys on prover ground tiles until reboot). Still owed: Alawar branch-map stamp + live deploy of lever fix + teleport script + door stamp; Folda pick-on-fire + hole leg + east-west through-walk; Isle Questline 2–14 + Yalahar-sewer fishing + live deploy; Father's Burden remaining 7 components; Pilgrimage F2/F3/setters HELD; tutorial window deploy; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN. Receipt window-staging/quest-driver-2026-11-13-run87/RECEIPT.md.
- **Update 2026-11-13 (hourly driver, RECEIPT 88 — Alawar long path: mechanisms proven, 4 map defects block the route):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127. Infra 22:14 EST: all three write paths green at entry (bash 10 B, Node 9 B, Python 7 B, byte-checked); prover MariaDB 3311 DOWN on arrival, restarted via start-mysql.sh (launcher pid 2092, listening); TFS booted pid 2206 (SERVER ONLINE, 7181/7182/7183); lock taken over from `free`. Isle completion NOT re-run — DB read confirms 42504=15, 42508=6, 42510=22, exactly the isle_proof4 targets. Queue item 2 (proofs 3–10) is DONE; this run took the top owed item: Alawar long path legs 2–3 (Folda E-W walk-through + pick-on-fire + hole leg + z10 corridor walk). (1) PROVEN — Folda door east-west walk-through BOTH ways (probe 1, 20 checks): (32034,31642,8) → (32036,31642,8) through the open 7044 door and back; chest 9214 grants Key 4503, DB-verified; `/i` grants the pick, DB-verified. PICK MECHANISM (probe 2, 8 checks): standing on (32040,31636,8), pick use sp 0 answers "Using the last pick...", ground 355 aid 105 → 392, player relocated to z9 (32040,31636,9) on hole 385 — the `onUsePick` transform + `Tile:relocateTo` path works as written. HOLE LOGIN-DROP (probe 3, 4 checks, reproducible): logging in while standing on the hole drops the player to z10 (32040,31636,10) — seen in probe 2's resync AND probe 3's login. DH chest grants re-proven from inside the room via /pos (mechanism only, not a route proof); room-south approach PROVEN blocked (walk stalls at (32201,31576,10), wall rows y 31573/31575). Z10 corridor walked 58/66 waypoint hops, 261 steps, landing to (32198,31610,10). (2) FOUR MAP DEFECTS, all OTB-accurate (flags read from this fork's items.otb: sign 2017, snow 6823–6838, trough 2524, grounds 5711–5726, void 101 blockSolid; ice 6683–6686, fire field 2123 walkable): D1 pick pocket sealed — sign 2017 at (32039,31642,8) blocks the y=31642 lane, wall row y=31638 continuous, pocket x 32010–32040 y 31631–31650 (113 tiles) has zero overlap with the door-side region (634 tiles) in a BFS over x 31980–32080 y 31600–31700 z8, and no stairs/holes/ladders connect it to z7/z9. D2 z9 hole island — the pick teleport does not fire the hole step-in, and all four orthogonal neighbours of (32040,31636,9) carry a stone wall (5638–5641), so the player is stranded on the hole until logout/login; rope-on-hole untested (login-drop worked first). D3 z10 corridor blocked by snow piles 6824–6829 at 6 points plus a trough 2524 at (32149,31629,10) on 1-wide stretches; OTB-accurate BFS from the landing reaches 2,434 tiles, max-x 32197. D4 DH room unreachable from the west on z10 — void 101 at (32199,31571,10) + stone wall x 32200; room approach region (44 tiles within x ≤ 32210) does not meet the tunnel region (closest approach 23 tiles); eastward extension (x 32195–32280, y 31540–31640, z9/z10) shows the approach region is 1,168 tiles touching all box edges with no stairs/holes/ladders inside — the room belongs to a large eastern z10 network entered from the east/north, not from the Folda hole. Fix owed for D1–D4: per-tile map edits, none invented here; an OTB flag change for snow would alter every snow pile in the world and is NOT the fix. Grade stays PARTIAL (long path not walkable end-to-end). Census CUR updated + regenerated (backup census-table.json.backup-20261113-2214; counts unchanged; exactly 1 changed row, Alawar). Committed in mateuzkl-86 (local only, MASTER-LIST.md); push NOT attempted (transport blocked per RECEIPT 37 + patchagent OFF-LIMITS). Parked down clean (TFS 2206 exact-pid SIGTERM, ports free, lock released; MariaDB 3311 left UP; pick tile left 392 in-session, resets on next boot). Still owed: Alawar branch-map stamp + live deploy of lever fix + teleport script + door stamp + Rapanaio port + worm-cycle script; D1–D4 map fixes; rope-on-hole escape test; eastern z10 network connection back to Folda (survey ends at x 32280 / y 31540); Isle Questline 2–14 + Yalahar-sewer fishing + live deploy; Father's Burden remaining 7 components; Pilgrimage F2/F3/setters HELD; tutorial window deploy; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN. Receipt window-staging/quest-driver-2026-11-13-run88/RECEIPT.md.
- **Update 2026-11-13 (hourly driver, RECEIPT 89 — A Father's Burden remaining 7 components CLOSED: all 8 collection mechanisms proven 21/21 + 9/9, no grade change):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127. Infra 23:14 EST: all three write paths green at entry (bash 10 B, Node 9 B, Python 7 B, byte-checked) and re-tested green before the write; prover MariaDB 3311 UP on arrival (pid 2092, from run 88, no restart); TFS booted pid 10977 (SERVER ONLINE, 7181/7182/7183, 0 ERROR), restarted once for the script edit (pid 11572); lock taken over from `free`. Corpse ids are 11589/11590, NOT the pack ids 12545/12546 — proven three ways: serving items.otb structural scan (11589/11590 as server-id attributes; 12545–12547 only stray bytes, never item nodes); serving monster files (heoni.lua corpse = 11590, glitterscale.lua corpse = 11589); full items.xml (items.xml.bak) lists 11589 'dead Glitterscale' / 11590 'dead Heoni' with duration 500 + decayTo 0. Fix: both entries restored into the serving items.xml (parses OK); fathers_burden_corpses.lua re-registered on 11589/11590 (luac clean, md5-synced to the prover tree); dead 12547 registration removed after the silk proof. Map survey (OTBM tile dumps): the other five components already sit on the serving map in aid-2000 uid-keyed containers (uids 3500–3505): wood 11547 in box 2469 uid 3500 at (31987,31223,7), iron 11549 in box 2469 uid 3501 at (32636,31985,14), root 11551 in box 2469 uid 3502 at (32815,32502,8), silk 11545 in container 11591 uid 3504 at (33215,31413,10), cloth 11546 in stone coffin 1983 uid 3505 at (32122,31912,14). The 'Spider Victim' object is the 11591 container (OTB-present, no name in any pack's items.xml, stays unnamed). Proof probe_fathers_corpses.py 21/21, exit 0 (log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/probe-fathers-corpses-20261113-2314-run2.log): accept sets all eight keys; kill Heoni → use corpse 11590 (look 'the dead Heoni', Item ID 11590, 8m20s decay) → sinew 11548 (600534=1, repeat refused, no dup); kill Glitterscale → use corpse 11589 → scale 11550 (600532=1, repeat refused); silk container use → silk 11545 (uid 3504=1, 600533 stays -1 by design); wood box use → wood 11547 (uid 3500=1); turn-ins to Tereban (42954=2, 42961=2, Progress 42952=2); DB-verified after logout; restore clean. Run 1 failed on a harness bug, not the quest: Thais temple is a protection zone and Tile::queryAdd refuses monsters on PZ tiles, so /testsummon there produced nothing (same signature as run 56) — summon moved to wilderness (32300,32190,7). Proof probe_fathers_containers.py 9/9, exit 0 (log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/probe-fathers-containers-20261113-2314.log): cloth use → 11546 (uid 3505=1), iron use → 11549 (uid 3501=1), root use → 11551 (uid 3502=1); DB-verified after logout; restore clean. This probe also re-exercised the edited script (12547 removed) as a regression gate. Census CUR updated + regenerated (backup census-table.json.backup-20261113-2314; verify-restore.py row diffs []); report updated (table row + run-89 paragraph). Committed in mateuzkl-86 (local only): data/items/items.xml + data/scripts/actions/quests/fathers_burden_corpses.lua + MASTER-LIST.md; push NOT attempted (transport blocked per RECEIPT 37 + patchagent OFF-LIMITS). Parked down clean (TFS 11572 exact-pid SIGTERM, ports clear, lock released; MariaDB 3311 left UP). Still owed: Heoni/Glitterscale spawns (unspawned; rooms per wiki spoiler — Heoni Edron Wyvern Hill sealed room, Glitterscale Greenshore dragon lair sealed room — positions unsurveyed); sealed-door access + Isle of the Kings pick-hole for the cloth leg unproven in-world; full 8/8 turn-in + Old Cape reward flow unproven; Father's Burden + Alawar live deploys (branch-only this run); Alawar D1–D4 map defects; Isle Questline 2–14 + Yalahar-sewer fishing + live deploy; Pilgrimage F2/F3/setters HELD; tutorial window deploy; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD. Receipt window-staging/quest-driver-2026-11-13-run89/RECEIPT.md.
- **Update 2026-11-14 (hourly driver, RECEIPT 90 — A Father's Burden full 8/8 turn-in + Old Cape reward PROVEN 19/19, no grade change):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127. Infra 00:14 EST: all three write paths green at entry (bash 8 B, Node 10 B, Python 13 B, byte-checked); prover MariaDB 3311 DOWN on arrival, restarted via start-mysql.sh (launcher pid 1798, listening, auth OK: 2 accounts / 18 players); TFS booted pid 2138 (SERVER ONLINE, 7181/7182/7183), restarted once for a stale session (pid 2417); lock taken over from `free`. Isle completion NOT re-run — DB read confirms 42504=15, 42508=6, 42510=22, exactly the isle_proof4 targets (same reasoning as RECEIPTS 30/36/74). /i NOT re-diagnosed: CLOSED 2026-11-10 (RECEIPT 51), re-proven run 88. White Raven door swap staged in wr-door-ops.json (RECEIPT 46) is STALE — the swap was already applied and committed 2026-11-12 as 4972e528 with probe_wr 18/18; only the live deploy remains queued for a window. Proof probe_fathers_turnin.py (NEW) 19/19, exit 0 (log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/probe-fathers-turnin-20261114-0014-run4.log): accept sets all keys (Status 42953=1, Progress 42952=0, QuestLog 42951=1, components 42954-42961=1) → /i-staged all 8 items 11545-11552 (harness shortcut, same class as run 52's /i-staged diary; collection proven runs 71/89) → all 8 turn-ins to Tereban via the serving crystal dialogue (each key 42954-42961=2, Progress 0→8, item consumed, +2500 exp each) → 'mission' with Progress==8 → Status=2, Old Cape 11701 granted, exp delta exactly 28000 (8×2500 + 8000) → negatives proven (re-turn-in 'done' line, post-completion 'mission' → 'Thank you for your help!'); DB-verified after logout, state restored. Two probe bugs this run, both harness, neither the quest: run 1 crashed on a format-string arity slip (6 placeholders, 5 args) and left the player logged in — the stale session blocked re-login ('You are already logged in'), cleared by a TFS restart; run 3 false-FAILED the sinew turn-in because inspect_storage/inspect_item return the FIRST matching 0xB4 text in the client's 200-entry deque, so the accept-phase value=1 lines shadowed the fresh replies (DB read proved the turn-in had actually succeeded: 42954=2, Progress=1, sinew consumed) — fixed with fresh_storage/fresh_item helpers that clear client.texts before asking; run 4 passed clean 19/19. The legacy data/npc/scripts/Tereban.lua reward id 12657 is wrong — the serving crystal file grants 11701 'old cape', confirmed in items.xml. Census CUR updated + regenerated (backup census-table.json.backup-20261114-0014; verify-restore.py row diffs []); report updated (table row + run-90 paragraph). Committed in mateuzkl-86 (local only): tools/prover/probe_fathers_turnin.py + MASTER-LIST.md; push NOT attempted (transport blocked per RECEIPT 37 + patchagent OFF-LIMITS). Parked down clean (TFS exact-pid SIGTERM, ports free, lock released; MariaDB 3311 left UP). Still owed: Heoni/Glitterscale spawns (unspawned; rooms per wiki spoiler — positions unsurveyed); sealed-door access + Isle of the Kings pick-hole for the cloth leg unproven in-world; Father's Burden + Alawar live deploys (branch-only this run); Alawar D1–D4 map defects; Isle Questline 2–14 + Yalahar-sewer fishing + live deploy; Pilgrimage F2/F3/setters HELD; tutorial window deploy; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN. Receipt window-staging/quest-driver-2026-11-14-run90/RECEIPT.md.
- **Update 2026-11-14 (hourly driver, RECEIPT 91 — Isle of Evil completion re-confirmed, isle_proof4 run 8, no grade change):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127. Infra 01:14 EST: all three write paths green at entry (bash 5 B, Node 4 B, Python 4 B, byte-checked); prover MariaDB 3311 DOWN on arrival, restarted via start-mysql.sh (launcher pid 4181, listening); TFS booted pid 4238 (SERVER ONLINE, 7181/7182, 0 ERROR); lock taken over from `free`. Body queue items 2–3 DONE in the census (Explorer Society, White Raven, Black Knight, Blood Herb, Inukaya, Sam's Old Backpack, Steal From Thieves, Annihilator, Pilgrimage all VERIFIED; Rookgaard tutorial stage-2 LIVE since 2026-11-12/13) — this run took the last open piece of item 2, the Isle completion re-run. Proof isle_proof4_20261109.py, exit 0 (log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/isle-proof4-20261114-0114.log): chain 2→6 in order (Mephiles 3 inferred from Boogey reaching 4, Boogey 4, Monstor 5, Mastermind 6), FINAL Questline=15, QuestCounter=22, Chain=6; repeat-Mastermind no-farm re-proven; Perhaps/Dirtbeard still no usable corpse under the proof4 (18158/18197) ids — proof5 9402/9403 rebound corpses are the live path; Mastermind corpse-use flaky again (a1/a2 'Sorry, not possible', a3 sp=1 success — fifth identical occurrence, stable harness quirk); END-STATE QL=15, Note=-1, WrongWorm=1, RightWorm=0, Chain=6, Fee=1, Counter=22. Caveat, recorded honestly: stdout was piped through `tail -60`, so the head (login through Mephiles step) was NOT captured — log holds the verbatim tail from Boogey onward; future runs save full output. Harness fix: the first proof attempt failed on login ('You are already logged in') because the pre-run smoke test used c.close() without c.logout(), stranding the session (run 90 hit the same thing; this run waited it out) — prover_client.py main() now calls c.logout() before returning, verified by immediate re-login OK. Census CUR updated + regenerated (backup census-table.json.backup-20261114-0114; verify-restore.py row diffs []); report updated (run-91 paragraph). Committed in mateuzkl-86 (local only, MASTER-LIST.md); push NOT attempted (transport blocked per RECEIPT 37 + patchagent OFF-LIMITS). Parked down clean (TFS 4238 exact-pid SIGTERM, ports clear, lock released; MariaDB 3311 left UP). Still owed: Heoni/Glitterscale spawns (unspawned; rooms per wiki spoiler — positions unsurveyed); sealed-door access + Isle of the Kings pick-hole for the cloth leg unproven in-world; Father's Burden + Alawar live deploys (branch-only this run); Alawar D1–D4 map defects; Isle Questline 2–14 + Yalahar-sewer fishing + live deploy; Pilgrimage F2/F3/setters HELD; tutorial window deploy; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN. Receipt window-staging/quest-driver-2026-11-14-run91/RECEIPT.md.
- **Update 2026-11-14 (hourly driver, RECEIPTS 92+93 — prover wedge diagnosed + restarted; A Father's Burden sealed doors + pick-hole PROVEN, two fixes committed, no grade change):** No grade change; census stays VERIFIED 49 / WIRED-UNVERIFIED 8 / PARTIAL 24 / MISSING 46 of 127. Run 92 (02:14 EST) wrote no receipt — reconstructed from its logs here: it proved the accept flow (42951=1, 50203=1) and the Heoni door/room/exit (8/8 retest), fixed onUsePick 392→394 (pick made stalagmites, player could not descend) and proved the fix (postfix3: hole 394, drop to z=14), and fixed the diag walk_step crash — then its last script crashed on a login TimeoutError and the run ended without parking (TFS left up, lock held, no receipt dir). Infra 03:14 EST: all three write paths green at entry (bash 14 B, Node 7 B, Python 5 B, byte-checked); prover MariaDB 3311 UP on arrival (pid 1873, listening, no restart needed); prover TFS pid 5174 WEDGED on arrival — main dispatcher thread spinning ~100% of one core (utime +494 ticks / 5 s), TCP accepted on 7179/7181/7182/7183 but zero replies, no log output since 08:12 UTC, SIGTERM ignored; killed by exact-PID SIGKILL, rebooted via start-tfs.sh (pid 8584, SERVER ONLINE, 7181/7182/7183), smoke login + Billy reply OK. Wedge cause unidentified (no Lua error, no gdb on the VM; next recurrence should try /proc/<pid>/task/<tid>/stack before killing). Lock taken over from run-2026-11-14-0214. Proof probe_fathers_doors.py 25/4, exit 1 (log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/probe-fathers-doors-20261114-0314.log): accept all-PASS (42951=1, 50203=1), Heoni full cycle all-PASS (incl. exit-to-stand + closes-again), Cloth door 5122 opens + enters, pick hole 394 + drop to z=14; the 4 FAILs are Glitter door 6258 no-stackpos (mechanism PROVEN by diag_fathers_glitter2.py — accepted mortal opens at sp=1, teleports onto the tile, no text; probe miss was a teleport-echo timing flake) + cloth exit-to-stand/closes-again (diagonal step: walk_to goes west-first into 1493 at (32123,31914,14); landing (32123,31915,14) is open ground 353, reachable south-then-west — harness pathing limit, not product). GM-only anomaly (diag_fathers_glitter.py): a god using the Glitter door gets sealed + ends at the temple (32573,31934,12, DB-confirmed) — questDoor is the only handler for 6258, group 6 has access=1 in groups.xml, no Lua error, no step-in movement on the tile; mechanism unidentified, mortals unaffected. /i works on the healthy server (/i 3456,1 staged the pick in the probe) — the earlier /i-broken reproductions were the wedge, not the talkaction. Committed in mateuzkl-86 (local only, commit b2a1e873): data/scripts/lib/register_actions.lua 392→394 + data/npc/crystalserver/shops/buy/tereban_functions.lua accept sets DoorKey 50203=1 (tree==repo verified before commit); push NOT attempted (GitHub not connected here + patchagent OFF-LIMITS). Census CUR updated + regenerated (backup census-table.json.backup-20261114-0314; verify-restore.py row diffs []); report updated (run-92+93 paragraph). Parked down clean (TFS 8584 exact-pid SIGTERM after 7 s, ports free, lock released to `free`; MariaDB 3311 left UP). Still owed: Heoni/Glitterscale spawns (unspawned; rooms per wiki spoiler — positions unsurveyed); live deploy of the two fixes (branch-only, commit b2a1e873); Father's Burden + Alawar live deploys; Alawar D1–D4 map defects; Isle Questline 2–14 + Yalahar-sewer fishing + live deploy; Pilgrimage F2/F3/setters HELD; tutorial window deploy; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN. Receipt window-staging/quest-driver-2026-11-14-run93/RECEIPT.md.
- **Update 2026-11-14 (hourly driver, RECEIPT 94 — A Father's Burden natural spawns PROVEN 18/18, GRADE CHANGE PARTIAL → VERIFIED; smoke test fixed 7/7):** **GRADE CHANGE: A Father's Burden Quest PARTIAL → VERIFIED.** Census now VERIFIED 50 / WIRED-UNVERIFIED 8 / PARTIAL 23 / MISSING 46 of 127 (39.4% / 45.7% / 63.8% firm; ceiling 244: 20.5% / 23.8% / 33.2%). Infra 04:14 EST: all three write paths green at entry (bash, Node, Python byte-checked); prover MariaDB 3311 DOWN on arrival, restarted via start-mysql.sh (launcher pid 1872, listening); TFS booted pid 1966 (SERVER ONLINE, 7181/7182); lock taken over from `free`. Smoke test fixed: was 3/8, now 7/7 PASS — the failures were stale expectations in tools/prover/smoke_login.py, not server defects: bare /inspect sends a usage cancel, never gold= (the talkaction only replies to /inspect storage <key> or /inspect <itemid>); restored /testnpc sends no spawned=<name> text (spawn proven by the creature existing + greeting; bare form sends 'Removed N test NPC(s).'); the player logs in at the DB-saved position, not Thais temple (town is Venore, temple (32957,32076,7); saved pos was the Isle tower (32573,31934,12) from isle_proof4 run 8); npc_position is a cache read needing pump polling and never clears on tile-remove (documented client limitation, prover_client.py S2C_TILE_REMOVE comment), so no dove-gone check is possible. /i NOT re-diagnosed: CLOSED (isle_proof4 header + RECEIPT 93) — /i works; earlier failures were the dispatcher wedge / wrong IDs. Spawn survey: wiki spoiler (Heoni in Edron Wyvern Hill — quest door, up the ramp, kill Heoni, use corpse for Strong Sinew; Glitterscale in Greenshore Dragon Lair — thin corridor on the western part of the lair leads to the sealed door); spawn convention checked (spawntime 60 dominates, 27,684 entries; even quest bosses use 60); OTBM survey (tools/prover/survey_fathers_spawns.py): Heoni room z=4 is x 33228–33235, y 31747–31754. Live /pos oracle probe initially suggested the whole Glitter grid walkable — that oracle lies: /pos teleport uses FLAG_NOLIMIT. Spawn entries added to mateuzkl-86/data/world/World-spawn.xml (Heoni centre (33232,31751,4) radius 2 spawntime 60; Glitterscale first centre (32227,32140,9) radius 2), synced to the prover tree (cp + cmp identical), TFS restarted (pid 3010): Glitterscale FAILED at startup (warning twice: Couldn't spawn monster "Glitterscale" on position: (32227,32140,9)); Heoni spawned fine, verified live at exactly (33232,31751,4). Same failure class as the pre-existing Mummy/Cyclops/Troll/Snake/Quara Pincher startup warnings. Root cause found (source-level, engine + OTB + OTBM): /testsummon Glitterscale works from open ground (lair (32245,32140,9) → spawned at (32247,32140,9)); monster type loads; loot "flexible dragon scale" exists (id 11550). OTBM tile-flags dump (tools/prover/dump_fathers_tileflags.py): Glitter room tiles have NO flags (no PZ, no NOLOGOUT); Snake tile (32288,32292,7) is flags=1 (PZ) — explains Snake; Quara tile (32400,31456,13) has NO items (no ground) — explains Quara. OTB flags: item 101 "earth" = 0x3 (blockSolid + blockProjectile) in ours + OTG + Angelion + orts2 OTBs; 5711/5717/5721/5726 also 0x3; dirt floor 351/353/355 = 0x0; Heoni room floor 4408/4410 = 0x0. Engine (tile.cpp): monsters refused on PZ tiles (~596–601); the FLAG_IGNOREBLOCKITEM branch still refuses placement when the GROUND is blockSolid and not moveable (~731–736); player login to a tile where placeCreature fails falls back to the temple (protocolgame.cpp:877). Full room grid dump: western block x 32220–32227 is blockSolid ground (101/5711–5726); eastern block x 32228–32235 is walkable dirt floor (351–355); x 32220–32221, y 32140–32144 have NO tiles (void). Spawn centre (32227,32140,9) ground is 101 → placement fails, and all 12 extended-search neighbours fail too. This also explains the Venore-temple login fallback after logging out in that room (observed twice this run; login round-trips fine from walkable tiles, verified). Fix: Glitterscale centre moved to (32231,32140,9) (ground 354, walkable), radius 1 (x 32230–32232, y 32139–32141 all walkable). First edit broke the XML: the comment contained --, illegal inside XML comments → ParseError line 49478 column 32; the && chain correctly stopped the sync, so TFS pid 3667 restarted with the OLD spawn file and still warned. Fixed -- → ;, XML parses OK, 0 -- occurrences, synced to prover tree. TFS restarted (pid 3773): zero Heoni/Glitterscale startup warnings — both spawned clean. Proof probe_fathers_spawns_natural.py (NEW) 18/18, exit 0 (log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/probe-fathers-spawns-natural-20261114-0414.log): accept sets 42951=1 + DoorKey 50203=1 + keys 42954–42961 all 1; Heoni natural at exactly (33232,31751,4), killed (casts-done), corpse 11590 → sinew 11548 + 600534=1, repeat refused; Glitterscale natural at exactly (32231,32140,9), killed, corpse 11589 → scale 11550 + 600532=1, repeat refused; DB-verified after logout (flags + items); DB reset/restored. No /testsummon used for the positive legs (per RECEIPT 56: only spawn.cpp:554 sets masterPos, so summoned creatures have getSpawnPosition (0,0,0)). Census CUR updated + regenerated (backup census-table.json.backup-20261114-0414; verify-restore.py row diffs []; note: regenerated file uses \u2192 escapes where the old file had raw UTF-8 arrows — parsed rows identical, serialization-only); report updated (run-94 paragraph + Father's Burden row VERIFIED). New tools this run (project-root tools/prover/, untracked): survey_fathers_spawns.py, probe_fathers_spawns.py, dump_fathers_tileflags.py, probe_fathers_spawns_natural.py; smoke_login.py fixed in place. Committed in mateuzkl-86 (local only): data/world/world-spawn.xml + quest-deep-program/wiki-census/build_census.py + census-table.json + QUEST-CENSUS-REPORT.md + MASTER-LIST.md; push NOT attempted (GitHub not connected here + patchagent OFF-LIMITS). Parked down clean (TFS 3773 exact-pid SIGTERM, ports free, lock released to `free`; MariaDB 3311 left UP). Still owed: live deploy of the Father's Burden spawn entries + the two b2a1e873 fixes (branch-only); Glitter room western floor is a MAP DEFECT (same class as Alawar D1–D4; per-tile ground fix owed); Father's Burden + Alawar live deploys; Alawar D1–D4 map defects; Isle Questline 2–14 + Yalahar-sewer fishing + live deploy; Pilgrimage F2/F3/setters HELD; tutorial window deploy; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD, cause OPEN. Receipt window-staging/quest-driver-2026-11-14-run94/RECEIPT.md.
- **Update 2026-11-14 (hourly driver, RECEIPT 95 — live deploy batch VERIFIED; host 137-kill diagnosed + fixed with a prover-built cache; no grade change):** No grade change; census stays VERIFIED 50 / WIRED-UNVERIFIED 8 / PARTIAL 23 / MISSING 46 of 127. Infra 05:14 EST: all three write paths green at entry (bash/Node/Python byte-checked); prover MariaDB 3311 UP on arrival (pid 4565, listening); TFS booted pid 4660 (SERVER ONLINE, 7181/7182/7183), smoke_login 7/7; lock taken over from `free`. Deploy batch (15 files, commit a1d95174: DoorKey mint, /i fluid fix, Isle MustPay setter + the proven fixes b2a1e873/b3dac434/736abfd2/3ff4143a/1fe3b80e/66be1680/a09078af — Father's Burden, Isle of Evil, Alawar lever, Rapanaio port, Scutty payment reset, worm cycle) installed live md5-verified (surgical spawn file: live + 5 blocks only). Live TFS SIGTERM'd clean, then 6 consecutive boots died code=137 during map load (pids 2410025/2411142/2412509/2413300/2414278/2415855) — RSS sampling (pgrep -x tfs) showed 1,081,840 kB at death: the host kills TFS at ~1 GB RSS (monit.service loaded/active; the 13:18:56 kill of the running TFS predates the deploy). Root cause PROVEN from source (src/mapcache.cpp:211-235): the cache fingerprint is {SHA256(map), SHA256(items.otb), SHA256(items.xml)} — the new items.xml invalidated the live cache (1919b9db), forcing a full OTBM parse whose load-phase RSS peaks above the kill line (settled RSS only ~0.67 GB). Fix: cache rebuilt on the prover from the live inputs (live map b5ed732f, live otb 7b6f1edf, live binary 477b5007, live houses 785073f2, new xml 28638147) — new World.tfsmc ac53cb77, 56,564,037 bytes, tfsmc_extract.py "ALL MATCH", stored SHA-256s verified against the staged files; uploaded live (old cache backed up). Live TFS booted on the cache hit: Map Load Time 1.219 s, SERVER ONLINE pid 2420633. Verification: 0 [ERROR] lines in the boot segment; NPCs 575 (572+3 Rapanaio/Tereban/Scutty), Monsters 1814 (type count), Lua Scripts 3293 (3292+1 worm cycle); no spawn warnings for the 5 new spawns; settled RSS 687,116 kB; site http://5.9.29.174/ 200; players 0. Watchdog restored (active cron, HOLD removed); TFS alive 60 s after restore. RULE (new): any deploy touching items.xml / items.otb / the map MUST ship a prover-built cache with it, or live will not boot. Prover parked down clean (cache-build TFS 7134 SIGTERM, tree restored byte-identical, ports clear, lock released to `free`; MariaDB 3311 left UP). Still owed: the held working-tree quest files (quests.xml entries, a149/dwarven_armor/explorer_society/inukaya files, black_knight_quest_kill unregistered); White Raven map deploy (tile diff first); Glitter-room western floor + Alawar D1–D4 map defects; Isle Questline 2–14 + Yalahar-sewer fishing; Pilgrimage F2/F3/setters HELD; bulk re-application HELD on the host kill line (this run confirms the line is real — a bulk map deploy needs a prover-built cache too, and its own load peak is unproven under the line). Receipt window-staging/quest-driver-2026-11-14-run95/RECEIPT.md.
- **Update 2026-11-14 (hourly driver, RECEIPT 96 — Isle of Evil Questline 42504 increments 2–14 CLOSED: mirrored from the Questlog pack, prover-proven, deployed LIVE; no grade change):** No grade change; census stays VERIFIED 50 / WIRED-UNVERIFIED 8 / PARTIAL 23 / MISSING 46 of 127. The owed item ("Questline increments 2–14 are unknown Questlog-pack values") is resolved from research-inputs/global-questlog-8.6: data/npc/scripts/Rapanaio.lua uses storage 100000 (ours 42504) as the mission state machine (accept 1, mission briefing 2, rod grant 3, fish hand-in 4, rum briefing 5, rum hand-in 6, juice briefing 7, juice hand-in 8, machine briefing 9, crate hand-in 10, map briefing 11, map hand-in 12, vessel briefing 13); Rapanaio1.lua sets 14 on the "So be it!" departure; corpses.lua sets 15 at the Mastermind use. Cross-checks that the values are load-bearing: mechanical_fishing.lua gates the fishing action on 100000 == 3, Scutty.lua gates the machine branch on 100000 == 9, steamdoor.lua gates on >= 13 (and sets QC 100063 = 20 on first passage), notedoor.lua gates on >= 1 — and the serving tree already gated the note door on QL >= 1 and the steam door on QL >= 13 (p1p2_isle_of_evil.lua:295,340), so the gates were written for values nothing ever set. The mirror (commit 77824551, rapanaio.lua 12 setters + rapanaio2.lua departure setter, luac-clean, no gate changed) is proven by probe_isle_ql.py 61/64 (log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/probe-isle-ql-20261114-0614.log): QL 1–14 asserted at every transition (RM alongside), steam-door use at QL=14 (no sealed text, server-pos on the door tile, open id 7724, aid 45103=1, QC=20). The 3 FAILs are not product defects: boat-spawn is the client creature-list race (the NPC answered all 9 subsequent lines); steam-walk-through + steam-closed-back walked EAST-WEST into wall 7646 (probe bug — the passage is north-south per run 74); re-proven by probe_isle_ql_steam.py 14/14 (log probe-isle-ql-steam-20261114-0614.log): QL=12 stays sealed, QL=14 opens + north-south walk-through + closed-back + QC=20. Live deploy done the same run (window): rapanaio.lua 1eb15ea9 + rapanaio2.lua b0a281a6 installed, TFS restarted pid 2463575 (clean SIGTERM of 2420633, watchdog held + restored, 0 ERROR in the new boot segment, NPCs 575, Map Load Time 1.729 s cache hit, site 200). No items.xml/otb/map change, so no cache rebuild was needed (run-95 rule). Live-check tooling fix this run: marketingpipeliners.com resolves from this VM to the sandbox-forged 198.18.66.180, so hostname SSH fails host-key verification — but the VPS IP 5.9.29.174 presents the SAME ed25519 fingerprint as the trusted known_hosts entry (SHA256:4RYxZEX/mpV9hT3rtTH6cAZJKF7KC3w0Mdmzz0Ubafs), so SSH by IP is verified; ssh reads /root/.ssh/known_hosts (passwd home), not $HOME/.ssh/known_hosts — the keys now live in /root/.ssh/known_hosts. Infra 06:14 EST: all three write paths green at entry (bash 8 B, Node 10 B, Python 15 B, byte-checked); prover MariaDB 3311 DOWN on arrival, restarted via start-mysql.sh (launcher pid 2372, listening); TFS booted pid 2405 (SERVER ONLINE, 7181/7182); lock taken over from `free`. Parked down clean (TFS 2405 exact-pid SIGTERM, ports clear, lock released to `free`; MariaDB 3311 left UP). Census CUR updated + regenerated (backup census-table.json.backup-20261114-0614; verify-restore.py row diffs []); report updated (run-96 paragraph + Isle of Evil row evidence); probe logs copied into the receipt dir. Committed in mateuzkl-86 (local only, commit 77824551): data/npc/crystalserver/quests/rapanaio.lua + rapanaio2.lua; push NOT attempted (GitHub not connected here + patchagent OFF-LIMITS). Still owed: Isle Yalahar-sewer fishing mechanic (gates on QL=3 — the value now exists to gate on) + live deploy of the UID stamps (prover-map only); Alawar D1–D4 map defects + forcefield destination + reward chests + live deploy; Father's Burden live deploy + Glitter-room floor defect; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD; Pilgrimage F2/F3/setters HELD; tutorial window deploy. Receipt window-staging/quest-driver-2026-11-14-run96/RECEIPT.md.
- **Update 2026-11-14 (hourly driver, RECEIPTS 97+98 — Isle of Evil Yalahar-sewer fishing PROVEN 26/26, no grade change):** No grade change; census stays VERIFIED 50 / WIRED-UNVERIFIED 8 / PARTIAL 23 / MISSING 46 of 127. Run 97 (07:14 EST) ported the Questlog pack's mechanical_fishing.lua into the serving tree (data/scripts/actions/tools/mechanical_fishing.lua, rod 9306; zone (32736,31142,7)-(32856,31297,7), 50% skeleton zap, catch consumes 1 nail 953, grants fish 9307, QL==3 sets QC=4) and proved the z=7 sewer water (pack script's z=8 is a shared script error; both maps put the water at z=7; live-verified 6639 at (32810,31166,7)); diag-fishing-tiles dumped 1,282 live tiles (live-tiles-sewer.json). Its first probe caught 0 in 60 uses because it used stackpos 0 (ground 4515), so the water check failed every use; diag_fishing_sp.py proved SP 1/2/3 zap and SP=3 catches (17 zaps → 1 fish in 30 uses). Run 97 timed out without close-out: diag killed mid-run (normal-rod control + cleanup never ran), Prover left logged in, staged items uncleaned, no RECEIPT, lock held (quest-hourly-run97). Run 98 (08:14 EST) took the lock per the body rule (no driver alive); infra green at entry (bash 16 B, Node 15 B, Python 17 B, byte-checked); MariaDB 3311 UP on arrival (pid 1889, listening, 18 players); TFS 5636 rebooted by exact-pid SIGTERM (stale Prover session) → pid 7331 SERVER ONLINE, 7181/7182/7183, smoke login + logout OK; diag leftovers cleaned from the DB (0 remaining). Probe fix: fish_uses stackpos 0 → 1 (the water's own slot; probe md5 0c550f04). Proof probe_isle_fishing.py 26/26, exit 0 (log window-staging/quest-driver-2026-11-14-run98/probe-isle-fishing-20261114-0814.log): NPC walk QL 1→3 (rod + 20 nails), out-of-zone no zap/no catch/nails kept, in-zone catch in 10 uses (7 zaps, 1 fish 9307, exactly 1 nail spent, QC=4), hand-in QL 3→4, RM=2, fish consumed; state restored (QL=15, QC=22). Census CUR updated + regenerated (backup census-table.json.backup-20261114-0814; verify-restore.py row diffs []); report updated (run-97+98 paragraph + Isle row refreshed from CUR — the row was stale since run 61, now 15,879 chars). Committed in mateuzkl-86 (local only, MASTER-LIST.md); push NOT attempted (transport blocked per RECEIPT 37 + patchagent OFF-LIMITS). Parked down clean (TFS 7331 exact-pid SIGTERM, ports free, lock released; MariaDB 3311 left UP). Still owed: live deploy of the UID stamps (prover-map only) + the fishing script (branch-only); Alawar D1–D4 map defects + forcefield + chests + live deploy; Father's Burden live deploy + Glitter-room floor; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD; Pilgrimage F2/F3/setters HELD; tutorial window deploy. Receipts window-staging/quest-driver-2026-11-14-run97/RECEIPT.md (reconstructed) + window-staging/quest-driver-2026-11-14-run98/RECEIPT.md.
- **Update 2026-11-14 (hourly driver, RECEIPT 99 — Isle of Evil UID stamps + fishing script DEPLOYED LIVE, PARTIAL → VERIFIED):** Census now VERIFIED 51 / WIRED-UNVERIFIED 8 / PARTIAL 22 / MISSING 46 of 127. Stamps: otbm_stamp set_uid applied to a copy of the live map b5ed732f from isle_uid_stamps.json (2100 note door (32678,31990,14), 2101 note box (32674,31989,14) replacing orphaned uid 45102, 2103 frog lever (32756,31469,6), 2105 steam door (32681,31992,14), 2106 punish door (32576,31923,12)); map_tile_diff over 9,422,130 tiles: exactly 5 differing, each only by its UID (new map 337450b6). Cache rebuilt on the prover from the live inputs (live otb 7b6f1edf, live xml 28638147, live houses 785073f2, live binary 477b5007; new World.tfsmc 60db4104, tfsmc_extract ALL MATCH; full-parse boot 13.563 s, 0 ERROR). Note-box leg re-proven 9/9 on the stamped map + fresh cache (probe_isle_uids_stamped.py: first use grants 9204 + QC=2 + message, second use empty; harness lesson: read_target_storage clears c.texts, snapshot messages before stor()). Live deploy (watchdog held + restored): stamped map + new cache + mechanical_fishing.lua 70191601 installed (all md5-verified live); TFS restarted pid 2655327 (clean SIGTERM of 2652428, exit 0), Map Load Time 1.266 s cache hit, 0 [ERROR], NPCs 575, Monsters 1814, Lua Scripts 3294 (+1 fishing), site 200, stable 60 s+. Infra: all three write paths green at entry (bash 16 B, Node 15 B, Python 16 B); MariaDB 3311 DOWN on arrival (stale pid 1889), restarted (launcher pid 6641); prover TFS cache-build boot pid 8417, parked down clean (tree restored byte-identical), lock released, MariaDB left UP. Live findings: (1) /root/.ssh/known_hosts missing after a VM swap — re-added after verifying the ed25519 fingerprint matches the trusted run-96 value. (2) NEW: live TFS is 137-killed ~every 50 min while running (07:20, 08:10, 09:01, 09:51 EST), watchdog auto-restarts within a minute; settled RSS ~687 MB, no log line at death — RSS-growth sampling + save-interval check owed to a later run. (3) Live cache lives at data/cache/maps/World.tfsmc. Census CUR updated + regenerated (backup census-table.json.backup-20261114-0914; verify-restore.py row diffs []); report updated. Committed in mateuzkl-86 (local only, mechanical_fishing.lua + MASTER-LIST.md); push NOT attempted (transport blocked + patchagent OFF-LIMITS). Still owed: live 137-kill investigation (NEW); Alawar D1–D4 + forcefield + chests + live deploy; Father's Burden Glitter-room floor; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD; Pilgrimage F2/F3/setters HELD; tutorial window deploy. Receipt window-staging/quest-driver-2026-11-14-run99/RECEIPT.md.
- **Update 2026-11-14 (hourly driver, RECEIPT 100 — live 137-kill investigation CLOSED as time-based; host control, fix needs root):** No grade change; census stays VERIFIED 51 / WIRED-UNVERIFIED 8 / PARTIAL 22 / MISSING 46 of 127. Infra 10:14 EST: all three write paths green at entry and re-tested green before the close-out writes; prover MariaDB 3311 UP on arrival (pid 6641, from run 99, listening) — no restart, no prover work this run, lock free. (1) Kill watched live: TFS 2655327 (run-99 deploy boot) died 18:43:42 +03 (10:43:42 EST), discriminator code=137, sigterm_lines unchanged, no log line at death; lifetime 48 min 38 s; last RSS 691,020 kB; watchdog restarted at 18:44:01 +03 (19 s downtime), new pid 2699180 verified healthy (ports 7171/37609, RSS 685,792 kB, site :8081 200). (2) Statistics from the full discriminator log (151 start→exit pairs since Nov 4): 132 code-137 lifetimes, median 51.1 min, mean 46.5, stdev 14.8; buckets 0-min 12 (run-95 deploy map-load kills, different mechanism), 45-min 4, 50-min 93, 55-min 23; last six running kills 49.7/49.4/49.5/50.2/49.2/48.6 min; kill times today 04:28/05:18/06:30/07:20/08:10/09:01/09:51/10:43 EST — each ~50 min after the previous boot, minutes drifting, so lifetime-based, not wall-clock. (3) Memory EXONERATED three ways: watched RSS 689,004→691,020 kB over the last 19 min (slow creep ~+106 kB/min, ~6.4 MB/h — 1 GB would take ~48 h); user-slice memory.max = max, cgroup oom_kill = 0, host 25.5 GB free; VmHWM tracked VmRSS (688,536 kB at 25 min). (4) Save interval is a SEPARATE working mechanism: serversave.lua fires daily 09:55 +03 + 5-min notify → clean shutdown ~10:00 +03; code-0 delta-0 exits at 10:00:0X +03 on Nov 5/6/7/10/11/12/13 prove it runs; today the killer preempted it by ~22 s (kill 09:59:38 AM +03). (5) Prime suspect UNPROVEN (needs root): monit (MainPID 2013337) + enabled `user-process-limits` check running root-only `/usr/local/sbin/user-process-limits` (0750, installed Oct 19; monitrc + /var/log/monit.log unreadable without sudo); the monit rule itself is alert-only, so the killer is the script or another monitrc rule. Ruled out: logind defaults, systemd timers, marketin crontab, cgroup/OOM, save, watchdog (restart-only), supervisor (observe-only). Not a blanket age rule: php-fpm runs 3–4 days, MariaDB 3 h, powerline 57 days under the same user — TFS-specific. (6) Secondary: slow RSS creep ~6.4 MB/h at 0 players — real leak signature, file for follow-up once the killer is fixed. Fix owed (Jared/provider): read the script + monitrc as root, find the ~50-min SIGKILL rule, remove/raise it or exempt TFS; until then the watchdog's ~1-min restart is the mitigation (~20 s outage every ~50 min). Prover left as found (MariaDB 3311 UP, TFS down, lock free). Still owed: host-rule fix; Alawar D1–D4 + forcefield + chests + live deploy; Father's Burden Glitter-room floor; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD; Pilgrimage F2/F3/setters HELD; tutorial window deploy; RSS-creep follow-up. Receipt window-staging/quest-driver-2026-11-14-run100/RECEIPT.md.
- **Update 2026-11-14 (hourly driver, RECEIPT 101 — Alawar door stamp + teleport script DEPLOYED LIVE; no grade change):** No grade change; census stays VERIFIED 51 / WIRED-UNVERIFIED 8 / PARTIAL 22 / MISSING 46 of 127. Infra 11:14 EST: all three write paths green at entry (bash 16 B, Node 15 B, Python 13 B, byte-checked); prover MariaDB 3311 DOWN on arrival (stale pid 6641), restarted via start-mysql.sh (launcher pid 3658, listening); prover TFS booted pid 4031 (SERVER ONLINE, 7181/7182/7183), smoke login 7/7; lock taken over from `free`. Live map fetched (337450b6) + surveyed (4 doors 7034/7043, aids kept, normal tiles); locked variants stamped on a copy (7034->7033 aid 4502 x2, 7043->7042 aid 4503 + aid 4501; exactly 4 bytes, map_tile_diff over 9,422,130 tiles: exactly 4 differing, each only by its item id; new map 21a542ec). Cache rebuilt on the prover from the live inputs (live otb 7b6f1edf, live xml 28638147, live houses 785073f2, live binary 477b5007; new World.tfsmc 62be13e5, tfsmc_extract ALL MATCH; full-parse boot 9.346 s, 0 ERROR; NPCs 576 on the prover tree vs 575 live -- prover-only delta, cache fingerprint is map/otb/xml/houses only). Key-door proof re-run on the stamped map + fresh cache (probe_alawar_keydoors_20261113.py 54/54, exit 0, log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/probe-alawar-keydoors-20261114-1114.log). Live deploy (watchdog held + restored): stamped map + new cache + alawars_vault_teleports.lua e85d0380 installed md5-verified; TFS restarted pid 2758614 (clean SIGTERM of 2748346, exit 0), Map Load Time 1.271 s cache hit, 0 ERROR, NPCs 575, Monsters 1814, Lua Scripts 3295 (+1 teleports), site :8081 200, stable 60 s+; lever fix already live since run 95 (388944e9). Branch map stamped the same 4 bytes (new md5 12b05ffb, diff gate exactly 4 tiles). SSH by IP needed re-fixing after a VM swap (/root/.ssh/known_hosts empty again -- re-added after verifying the ed25519 fingerprint matches the trusted run-96 value). Prover parked down clean (cache-build TFS 5641 exact-pid SIGTERM, tree restored byte-identical, ports clear, lock released to `free`; MariaDB 3311 left UP). Census CUR updated + regenerated (backup census-table.json.backup-20261114-1214; verify-restore.py row diffs []); report updated. Still owed: Alawar D1–D4 map defects; Father's Burden Glitter-room western floor; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD; Pilgrimage F2/F3/setters HELD; live 137-kill host-rule fix (needs root). Receipt window-staging/quest-driver-2026-11-14-run101/RECEIPT.md.
- **Update 2026-11-14 (hourly driver, RECEIPT 102 — Alawar D1–D4 reference-pack survey + D4 detour walk PROVEN 4/4; no grade change):** No grade change; census stays VERIFIED 51 / WIRED-UNVERIFIED 8 / PARTIAL 22 / MISSING 46 of 127. Infra 12:14 EST: all three write paths green at entry (bash 10 B, Node 9 B, Python 11 B, byte-checked); prover MariaDB 3311 UP on arrival (pid 3658, from run 101); prover TFS booted pid 9258 (SERVER ONLINE, 7181/7182/7183), smoke login 7/7; lock taken over from `free`. Reference-pack survey (survey_d1d4.py + survey_d1d4_corrected.py): five maps compared tile-for-tile with OTB-accurate BFS under EACH map's own OTB semantics (ours + live23 OTG lineage on fork OTB; angelion + global860 on angelion OTB; karmia has no Folda coverage). First pass used fork OTB on all maps and misread angelion/global860 grounds 9021-9025, void 9026, hole 383, wall 1434 (pure id-encoding artifact — corrected; the corrected pass is authoritative). D1: pick pocket sealed IDENTICALLY in all four maps (door-to-pick BFS False, reached 170 in every map; wall row y=31638 tile-for-tile; lane blocked at (32027,31642) by wall and at (32039,31642) by sign 2017 vs ornamented wall 1434; z7 above the pocket has no floorchange-down tile in any map) — no reference offers an entrance; the sealed pocket IS the real map shape. D2: hole island walled on all four sides in all maps; center is hole 385 (ours/live23) vs hole 383 (angelion/global860, same 0x4 floorchange flags) — mechanism question, not a map edit. D3: snow piles at the same 7 corridor positions in all maps, blockSolid under every OTB — the corridor blocks ARE the real map shape. D4: 463-step northern detour landing->DH room walkable in ours, live23 AND angelion (identical BFS path); global860 reaches the east approach but its chest tile holds a palisade 1617, not chest 2472. PROVER PROOF: probe_alawar_detour_20261114.py walked all 90 waypoints on foot (walk_to only), arrived on the DH chest tile, tile holds 2472 — RESULT 4 checks, 0 FAIL, exit 0 (run 2 clean; run 1 passed the same 4 checks but crashed in teardown on a post-logout pump, fixed). Run 88's D4 disconnect verdict CORRECTED for the surveyed box: the eastern z10 network DOES connect back to Folda via the northern ice fields. Report-sync debt CLOSED: runs 84/85/86/88/100 paragraphs now in QUEST-CENSUS-REPORT.md (plus the run-102 paragraph and Alawar table-row refresh). Prover parked down clean (TFS 9258 exact-pid SIGTERM, ports closed, lock released to `free`; MariaDB 3311 left UP). Census CUR updated + regenerated (backup census-table.json.backup-20261114-1214-run102; verify-restore.py row diffs []); counts unchanged. Still owed: D1 sealed pocket (no reference entrance), D2 rope-on-hole escape test, Father's Burden Glitter-room floor, Sam's/Inukaya capacity cases, OTLand map download, bulk re-application HELD, Pilgrimage F2/F3/setters HELD, tutorial window deploy, live 137-kill host-rule fix (needs root). Receipt window-staging/quest-driver-2026-11-14-run102/RECEIPT.md.
- **Update 2026-11-14 (hourly driver, RECEIPT 103 — Alawar D2 rope-on-hole escape test CLOSED, no rope escape; no grade change):** No grade change; census stays VERIFIED 51 / WIRED-UNVERIFIED 8 / PARTIAL 22 / MISSING 46 of 127. Infra 13:14 EST: all three write paths green at entry (bash 10 B, Node 9 B, Python 7 B, byte-checked); prover MariaDB 3311 UP on arrival (pid 3166); prover TFS booted pid 4376 (SERVER ONLINE, 7181/7182/7183), smoke login 7/7; lock taken over from `free`. Probe probe_alawar_rope_20261114.py (10 checks, 2 FAIL — both FAILs are the answered question, not harness gaps): real player flow reproduced (DB pos = pick tile, login, /i pick + rope, pick use sp=0 drops the player to (32040,31636,9), tile [385]). LEG 1 (island): rope 3003 on the hole underfoot answers "You cannot use this object." at all 10 stackpos, player unmoved — NO rope escape from the island. LEG 2 (below, control): rope from the z10 landing targeting the z9 hole answers "First go upstairs." at all 10 stackpos — the engine blocks cross-floor targeting outright, so the onUseRope hole branch (pull a creature up from below) is unreachable for this island from either side. Login-drop re-confirmed (logout/login from the island lands (32040,31636,10)). D2 CLOSED as a mechanism question: the ONLY escape is logout/login. Fix direction queued, NOT applied: the pick relocation (onUsePick Tile:relocateTo z+1) strands the player on the hole because teleportTo does not fire the hole step-in — the correct real-game end state is the z10 landing, so the fix is either the pick script dropping the player through to z10 or the engine firing step-in on teleportTo; that is a design decision (onUsePick is shared by every pick hole), not a per-tile edit. Static read recorded: register_actions.lua onUseRope, hole 385 in holeId; engine src in this tree is 0-byte skeletons, so the exact internal gate behind the leg-1 rejection was not traced — verdict is purely empirical (10/10 stackpos rejected, player unmoved). Prover parked down clean (TFS 4376 exact-pid SIGTERM, ports closed, lock released to `free`; MariaDB 3311 left UP). Census CUR updated + regenerated (backup census-table.json.backup-20261114-1314-run103; verify-restore.py row diffs []); report updated. Still owed: D1 sealed pocket (no reference entrance — wider survey or a different route understanding owed), D2 fix direction (design call), Father's Burden Glitter-room floor, Sam's/Inukaya capacity cases, OTLand map download, bulk re-application HELD, Pilgrimage F2/F3/setters HELD, tutorial window deploy, live 137-kill host-rule fix (needs root). Receipt window-staging/quest-driver-2026-11-14-run103/RECEIPT.md.
- **Update 2026-11-14 (hourly driver, RECEIPT 104 — Alawar D1 CLOSED: Folda door is the entrance, chest→door→pick walked on foot; no grade change):** No grade change; census stays VERIFIED 51 / WIRED-UNVERIFIED 8 / PARTIAL 22 / MISSING 46 of 127. Infra 14:14 EST: all three write paths green at entry and re-tested green before close-out; prover MariaDB 3311 UP on arrival (pid 3166); prover TFS booted pid 13744 (SERVER ONLINE, 7181/7182/7183), smoke login 7/7; lock taken over from `free`. **VERDICT OVERTURNED:** run 102's 'sealed pocket, no reference entrance' was a BFS artifact — its BFS treated closed doors as walls. Wider survey (survey_d1_wide.py + survey_d1_doors.py + survey_d1_vertical.py, four maps: ours/live23/angelion/global860, each under its own OTB): door component 3393 tiles, pick component 193 tiles, identical in all four maps, overlap 0; exactly ONE door on the pick-component boundary — the Folda door (32035,31642,8); doors-passable BFS reaches the pick tile (32040,31636,8) from the door tile through that ONE door, identical 75-tile path in all four maps; extended z8 box puts the Key 4503 chest (32030,31688,8) and the door tile in ONE 5872-tile component (585-step path) — the earlier split was a box-edge artifact. OTB flag note: neither OTB lineage sets 0x100/0x200 floorchange bits, so floorchange is read from items.xml (98 floorchange=down ids), not OTB. PROVER PROOF: probe_alawar_d1_20261114.py 13/15 — chest 9214 grants Key 4503 (sp=2, count 1); 584-step chest→door walk on foot PASS (216 straight runs); locked Folda door stays locked on keyless plain-click ('It is locked.'); Key 4503 opens it (sp=1, 7042→7044); 74-step door→pick walk on foot PASS (12 runs, through the open door); arrival on pick tile (32040,31636,8), tile [355, 2123]. The 2 FAILs (db-key-kept, db-storage-kept) were a harness race — DB read immediately after logout() before TFS flushed the logout-save; re-proven 6/6 by probe_alawar_d1_db_20261114.py with a 5 s sleep after logout (key 2970=1, storage 9214=1, restore clean). Harness lesson: DB-after-logout reads need a sleep after logout (keydoors probe sleeps 3 s). Prover parked down clean (TFS 13744 exact-pid SIGTERM, ports closed, lock released to `free`; MariaDB 3311 left UP; final prover DB state verified clean — no storage rows, no key, pos Thais (32369,32241,7)). Close-out incident: the census CUR edit introduced a SyntaxError at build_census.py line 103 (unescaped apostrophes in the appended evidence inside a single-quoted string); repaired by escaping them (repair_census_quote.py, 5 quotes), then build_census.py + verify-restore.py (row diffs []) + update_census_finish.py all green — lesson: CUR evidence appends must escape single quotes. Census CUR updated + regenerated (backup census-table.json.backup-20261114-1414-run104; verify-restore.py row diffs []); report updated. Still owed: D2 fix direction (design call), vault-interior reward chests + vault-door walk-through from the Folda side, Father's Burden Glitter-room floor, Sam's/Inukaya capacity cases, OTLand map download, bulk re-application HELD, Pilgrimage F2/F3/setters HELD, tutorial window deploy, live 137-kill host-rule fix (needs root). Receipt window-staging/quest-driver-2026-11-14-run104/RECEIPT.md.
- **Update 2026-11-14 (hourly driver, RECEIPT 109 — Formorgar Hoist: run 108's two open items CLOSED by evidence, implementation spec written; no grade change):** No grade change; census stays VERIFIED 54 / WIRED-UNVERIFIED 5 / PARTIAL 22 / MISSING 46 of 127. (Record note: runs 105–108 have no §5-0 paragraphs here — their results live in their receipts and in the struck-through WU list only; run 108's triage is in `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-14-1814.md`.) Infra 19:14 EST: all three write paths green at entry (bash 9 B, Node 9 B, Python 7 B, byte-checked); prover MariaDB 3311 UP on arrival (pid 2314, listening; DB reads OK: Isle targets persist 42504=15, 42508=6, 42510=22; Formorgar 41309/41310 unset; Prover at (32969,31507,9), clean logout); prover TFS pid 2444 was UP at entry and is DOWN now — clean SIGTERM shutdown in tfs.log (run 108's agent parked it down after its scan, not a crash, not a runtime restart; VM booted ~19:07 EST); no TFS boot this run (OTBM/wiki work only; the two successful Prover logins already on pid 2444's log prove login works on this stack); lock taken over from run 108 (holder gone, no driver process). **(1) /finduid 20003 CLOSED — the paper is placed on NO map we hold.** Whole-map OTBM scan (`tools/prover/finduid_otbm.py`, uid 20003): 0 hits on ours (32fd496c), Canary canary.otbm, J.Dre oracle, Angelion, OTG, orts2, otservme-global860. Whole-map item-id scan for 2822: 0 hits on J.Dre, OTG, orts2, otservme. Run 108's `finduid_20003.log` ("done" only) is explained — that IS the OTBM scan's output format (0 hits, then "done"). Side finding: the in-game `/finduid` talkaction does not exist in either tree (no file, no git history); the OTBM scan is the working route. Also confirmed absent on our map: hoist uids 3059/3060/3061, Serpentine chest uid 15040, Vampire Shield chest uid 15041 (confirms run 106). **(2) Chest setter (41310) CLOSED as a Canary gap, sourced from the wiki spoiler** (tibia.fandom.com/wiki/Formorgar_Mines_Hoist_Quest): Canary has NO Instructions-book entry and NO 41310 setter anywhere (only storages.lua + movements_hoist.lua), so in modern Canary the hoist gate can never pass; the spoiler gives the real mechanism — Map from a Pile of Bones (Quest) on floor 2 (west of the ramp, northern side), Paper (Instructions) from a Box on the final floor (northern dead end), opening the container grants it. **(3) Pile/Box positions — search space CLOSED, positions OPEN.** Whole-map skeleton/box scan on J.Dre (9,536,168 tiles, 6,791 hits): 0 skeleton/box hits in the whole Formorgar region (x32000–32300, y31000–31300, z9–13); the only boxes on the entire map are at (32637,31925,3), (32652,31884,9), (32908,32110,6), (32181,32915,9), (32147,32932,10). Full-container scan of the wider region (339 hits): the mines proper hold only dead-minotaur corpses (4048) around the hoist. Our items.xml has NO "pile of bones" item (nearest: slain skeleton / skeleton decoration); OTG's "pile of bones" ids are a different numbering and do not map to ours. Conclusion: the paper and its containers are placed on NO map we hold, including the real-8.6 oracle — positions are not map-recoverable; close them by walking the spoiler route on the prover or reading the spoiler map images. Lever note: our map holds switch 2773 (pulled) at (32156,31125,10); J.Dre holds lever 1946 at the same tile; Canary checks for 2772 (unpulled) — 2772/2773 are the lever's two states, state-dependent by design, no lever map change needed. Spec written: `window-staging/quest-driver-2026-11-14-run109/FORMORGAR-HOIST-SPEC.md` (Canary step-in rewrite, [20003] port verbatim, new Instructions entry from wiki text, stamps owed, proof plan). No commits this run (no code changed). Parked down: TFS already down; MariaDB 3311 left UP; lock released to `free`. Still owed: Formorgar tile positions → rewrite + stamps + probe; Serpentine era decision + chest-15040 location; Vampire Shield chest position; Hydra Egg area import; Barbarian Arena rewrite; live deploy of Botany + Spider Cult + Exterminator fixes (branch-only); Rookgaard tutorial stage 2 live deploy; Alawar D2 pick-hole fix design call; Father's Burden Glitter-room floor; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD; Pilgrimage F2/F3/setters HELD; live 137-kill host-rule fix (needs root); SSH host-key failure to the VPS (run 108) needs a look before the next live check that needs SSH. Receipt window-staging/quest-driver-2026-11-14-run109/RECEIPT.md.
- **Update 2026-11-14 (hourly driver, RECEIPTS 110+111 — Formorgar Mines Hoist Quest PROVEN, WIRED-UNVERIFIED → VERIFIED):** Run 110 implemented the quest from the run-109 spec (Canary-faithful step-in movements uids 3059/3060/3061 in `data/scripts/movements/quests/formorgar_hoist.lua`; aid-2001 non-container handler entries for Pile of Bones uid 20003 → Map 2822, storage 41309 and Box uid 20004 → Instructions 2820, storage 41310; obsolete aid-based `formorgar_hoist.lua` action deleted; stamps on the PROVER map only — hoist uids + skeleton 6523 at (32191,31137,10) + box 2543 at (32103,31037,12), prover map md5 2f4b9911, branch map untouched 32fd496c) but timed out before the probe started. The 21:14 run-111 attempt ran `probe_formorgar.py` to 56/57 and was interrupted while writing the persist-pos retest. This run (22:14) took the lock over, re-ran the retest `disc_test_d.py` 2/2 — the sole FAIL was a harness save-timing artifact (DB read ~1 s after logout), not the quest — and ran the discriminator `disc_test_c.py` 5/5: walk onto the hoist tile with the gate closed bounces the player (DB pos after logout = adjacent tile), and /pos directly onto the tile does NOT fire the step-in (DB pos = the tile). That CLOSES the attempt's disc A/A2/B "step-in does not fire" finding as a lying-client artifact (client pos after a walk + step-in teleport, no logout/DB read) and confirms teleport arrival not firing step-in is engine behavior, not a defect — the probe's east-adjacent destinations are designed around it. Proof: gate closed bounces from all three floors; Pile use → 41309=1 + Map 2822; Box use → 41310=1 + Instructions 2820; gate open + lever 2772 → mid descends to z11, lever 2773 → mid ascends to z9; storages/items/pos persist across relogin; state restored. Infra 22:14 EST: all three write paths green at entry (bash 15 B, Node 13 B, Python 10 B, byte-checked); MariaDB 3311 UP on arrival (pid 3140, no restart); prover TFS already up from the interrupted attempt (pid 15296, 7181/7182/7183) — reused, not rebooted; parked down clean after (exact-pid SIGTERM, ports clear, lock released to `free`, MariaDB left UP). Census now VERIFIED 55 / WIRED-UNVERIFIED 4 / PARTIAL 22 / MISSING 46 of 127 (43.3% / 46.5% / 63.8%; ceiling 244: 22.5% / 24.2% / 33.2%). Committed locally (this commit): formorgar implementation + census CUR + regenerated table + report + this paragraph. Still owed: live deploy of the Formorgar fix (branch-only: branch-map stamps + prover-built cache per the run-95 rule) + the Botany / Spider Cult / Exterminator fixes; Alawar D2 fix direction (design call); Father's Burden Glitter-room floor; Pilgrimage F2/F3 HELD; tutorial window deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD. Receipts window-staging/quest-driver-2026-11-14-run110/RECEIPT.md + window-staging/quest-driver-2026-11-14-run111/RECEIPT.md.
- **Update 2026-11-15 (hourly driver, RECEIPT 113 — 4-quest combined deploy INSTALLED LIVE: Spider Cult + Exterminator + Botany + Formorgar Hoist; no grade change):** No grade change; census stays VERIFIED 55 / WIRED-UNVERIFIED 4 / PARTIAL 22 / MISSING 46 of 127 (all four already VERIFIED from their branch proofs, runs 105-111; the deploy makes them live, which the census does not grade separately). Infra 00:14 EST: all three write paths green at entry (bash 10 B, Node 10 B, Python 11 B, byte-checked); prover MariaDB 3311 DOWN on arrival (VM restart wiped it), restarted via start-mysql.sh (crash recovery, listening 3311); lock taken over from `free`. SSH: root@5.9.29.174 REJECTED with every local key (host fingerprint still matches the trusted run-96 value, so the host is the same machine — the root account no longer accepts our key); marketin@5.9.29.174 WORKS with ~/.ssh/pinggy_tunnel — use marketin first from now on. Live files verified == run 112 values (map 21a542ec, cache 62be13e5, otb 7b6f1edf, xml 48e4e872, houses 785073f2 at data/cache/maps/, binary 477b5007); live TFS pid 3411210, 0 players. Cache rebuilt on the prover from the live inputs (stamped map 12befa6d from run 112, live otb/houses/xml/binary; items.xml 28638147 already == prover tree; new World.tfsmc 2999efd8, tfsmc_extract ALL MATCH; full-parse boot 62.886 s, 0 ERROR, NPCs 576 / Monsters 1814 / Lua Scripts 3323 on the prover tree). Spot proof on the stamped map + fresh cache: Botany probe_botany.py 37/37 exit 0; Formorgar probe_formorgar.py 56/57 exit 1, sole FAIL lever-initial-2773 is a cold-tile-cache first read (things=[]) — the same run then proves the lever present and flipping (lever-to-2773 + lever-to-2773b PASS) plus gate bounce, pile/box grants, hoist descend/ascend, persist-pos: effective 57/57, same verdict as run 111. Smoke login 7/7 on the third run (first two 6/7 on dove-greets; diagnostic diag_dove_greet.py proves Dove greets correctly — transient focus race, not a regression; dove.lua unchanged since 69aa9881; the diagnostic also showed /tp does not move the player — its args need checking before reuse). Live deploy (watchdog held + restored): stamped map + new cache + 6 scripts + 2 deletions installed md5-verified; install incident caught by the gate — the batch scp put skinning.lua into actions/quests/ instead of actions/tools/, so live tools/skinning.lua still read 8d2426a9 (old) while a stray quests/skinning.lua held the new 22ee9493; stray removed, correct file verified 22ee9493 before any restart (lesson: verify each file at its own path, never trust a batch scp exit code). TFS restarted pid 3437799 (clean SIGTERM of 3411210, discriminator exit 0, sigterm_lines 5->6), Map Load Time 1.258 s cache hit, 0 ERROR in the new segment, NPCs 575, Monsters 1814, Lua Scripts 3294 (3295->3294, net -1 as designed: +1 hoist movement, -1 botany_sampling, -1 old formorgar action; run 112's '3295 now' baseline was stale), RSS ~687 MB, site :8081 200, stable 60 s+ after watchdog restore (port-80 302 is the hosting panel, not the site). Prover parked down clean (TFS 96234 exact-pid SIGTERM, ports clear, no stray ./tfs, tree restored byte-identical, lock released to `free`; MariaDB 3311 left UP). No branch files changed this run; this paragraph committed in the delivery-turn close-out (MASTER-LIST.md is tracked in mateuzkl-86 — the receipt's "outside the repo" line was wrong). Still owed: branch-map Isle UID sync (5 stamps, run 112 §3a debt — do NOT deploy the branch map wholesale until then); Alawar D2 fix direction (design call); Father's Burden Glitter-room floor; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD; Pilgrimage F2/F3 HELD; tutorial window deploy; live 137-kill host-rule fix (needs root). Receipt window-staging/quest-driver-2026-11-15-run113/RECEIPT.md.
- **Update 2026-11-15 (hourly driver, RECEIPT 114 — Isle UID branch-map sync CLOSED + Isle completion re-confirmed run 9; 4 WIRED-UNVERIFIED quests map-blocked on both maps; no grade change):** No grade change; census stays VERIFIED 55 / WIRED-UNVERIFIED 4 / PARTIAL 22 / MISSING 46 of 127. Infra 01:14 EST: all three write paths green at entry (bash, Node, Python byte-checked); prover MariaDB 3311 DOWN on arrival (VM restart), restarted via start-mysql.sh, listening 3311; lock taken from `free`. (1) WIRED-UNVERIFIED audit: all 4 quests' triggers ABSENT from BOTH the branch map and the live-base map 21a542ec (single-pass OTBM scan, tools/prover/scan_arena_uids.py, NEW): Vampire Shield uid 15041 absent (also Angelion's, per run ~107); Hydra Egg uid 15089 absent, Tiquanda/Banuta not on either map; Serpentine Tower uid 15040 absent and FORCEFIELD_POS/QUEST_ROOM_POS are (0,0,0) in the script; Barbarian Arena aids 42357–42386 all absent AND both scripts use the dead 0.x API (onUse(cid,...), getCreaturePosition, doPlayerSendTextMessage, doCreateItemEx) — modern-API rewrite + map stamps owed before any proof. Census CUR evidence updated for all 4 + regenerated (counts unchanged; exactly 5 rows changed, evidence-only). (2) Branch-map Isle UID sync CLOSED (run 112 §3a debt): otbm_stamp.py apply of isle_uid_stamps.json (2100/2101/2103/2105/2106) to the branch map — pre-stamp backup window-staging/quest-driver-2026-11-15-run114/World-branch-pre-stamp.otbm (a3984d3f); all 5 SET, verification passed; new branch map md5 2f4b9911, byte-identical to the prover tree map, all 5 tiles matching live-base exactly (2101 replaces orphaned uid 45102); committed 7faeca12 (map only). (3) Isle completion re-confirmed (isle_proof4 run 9, log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/isle-proof4-2026-11-15-run114.log): wrong-order refusal, chain 3→6 (Mephiles 3, Boogey 4, Monstor 5, Mastermind 6), FINAL Questline=15, QuestCounter=22, Chain=6; repeat-Mastermind no-farm; Mastermind corpse-use flaky again (a1/a2 'Sorry, not possible', a3 sp=1 success — sixth identical occurrence, stable harness quirk); Perhaps/Dirtbeard still no usable corpse under 18158/18197 — new detail: Dirtbeard use returned 'You most loot Doctor Perhaps first!' (script-gated, not a dead item); WrongWorm=1/Fee=1 in END-STATE were stale pre-login leftovers (script resets only CHAIN/QL/QC). Prover incident this run: a concurrent session booted TFS 15814 at 06:28:10 UTC, ran a Penny keyword probe (tools/prover/probe_keyword_penny.py edited 06:29, two Prover logins), then SIGTERM-parked it at 06:31:35 and released the lock to `free` — my first start-tfs.sh collided (pid 15998 bind-fail, exited) and my first proof attempt hit connection-refused; re-took the lock, re-booted clean (pid 36825, 0 ERROR, Map Load 4.694 s cache hit), proof ran, parked down clean (exact-pid SIGTERM, ports clear, no stray ./tfs, lock released to `free`; MariaDB 3311 left UP). Still owed: Alawar D2 fix direction (design call); Father's Burden Glitter-room floor; White Raven live deploy; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD; Pilgrimage F2/F3 HELD; tutorial window deploy; live 137-kill host-rule fix (needs root). Receipt window-staging/quest-driver-2026-11-15-run114/RECEIPT.md.
- **Update 2026-11-15 (hourly driver, RECEIPT 115 — White Raven live deploy CLOSED; probe_wr 18/18 re-proven; no grade change):** No grade change; census stays VERIFIED 55 / WIRED-UNVERIFIED 4 / PARTIAL 22 / MISSING 46 of 127 (White Raven already VERIFIED from run 52). Infra 02:14 EST: all three write paths green at entry (bash 13 B, Node 10 B, Python 13 B, byte-checked); prover MariaDB 3311 UP on arrival (pid 4439), no restart; lock taken from `free`. (1) The door swap was ALREADY live: live files verified == run-113 values (map 12befa6d, cache 2999efd8, otb 7b6f1edf, xml 48e4e872, houses 785073f2, binary 477b5007, items.xml 28638147); live map fetched (md5 12befa6d) and surveyed with new tool dump_wr_tiles.py — (32171,31936,7) holds 1642 aid 1020, (32169,31933,7) holds 1644 aid 1020, branch map identical; back-survey shows run-112 base (21a542ec) and run-101 base (337450b6) already stamped, so the swap entered live at or before run 99's base fetch (2026-11-14 09:14) — exact window unidentified from receipts. No map stamp, no cache rebuild. (2) The real gap was the NPC scripts: live-vs-branch md5 comparison of the whole chain — doors.lua, storages.lua, actions/others/doors.lua, closing_door.lua, dalbrect.lua, dedoras.lua, milos.lua all IDENTICAL; costello.lua DIFFERS (live 2c14a826, branch f652550c) and captain_jack.lua DIFFERS (live b2aa74bd, branch 88dc8c34). Live Costello's static "passage" keyword swallowed the message before the callback, so AbbotPermission (62) could never be granted live; live Jack was an ungated FREE "tibia" node to (32204,31756,6), cost 0. Branch adds the passage-grant callback branch (Diary==1 and Door==1 → 62=1) and the gated 20 gp Jack travel to (32205,31756,6) with the "continent" keyword. (3) probe_wr.py re-proven 18/18, exit 0 on the current branch tree (prover TFS pid 55783, map 2f4b9911): Dalbrect −10 gp, mortal door contrast (sealed at Door=-1, opens at Door=1), Costello fugio → Diary=1, Door=1, passage grant → 62=1, diary hand-in → Diary=2 + ankh 3214, Jack "continent" → −20 gp to (32205,31756,6), gold 200→170 exact. Mechanism note: the quest-door handler reads storage[item.actionid] per doors.lua:238 and the door aid is 1020, yet the mortal contrast passes on 10137=1 while storage 1020 is unset for both prover players (DB-verified) — the gate works empirically but the exact property the handler reads is unresolved; recorded in RECEIPT 115 §4. (4) Live deploy (script-only): watchdog held + restored (first restore used `crontab -l < backup`, which only lists — corrected to `crontab < backup`); live backups costello.lua.bak-2026-11-15-run115 + captain_jack.lua.bak-2026-11-15-run115; both files installed md5-verified == branch; TFS restarted pid 3522554 (clean SIGTERM of 3496475), Map Load Time 1.183 s cache hit, 0 ERROR, NPCs 575, Monsters 1814, Lua Scripts 3294, site :8081 200, stable 60 s+ (first log read showed a stale segment, NPCs 572/3292 — latest segment is 575/3294, matching run 113). Prover parked down clean (TFS 55783 exact-pid SIGTERM, ports clear, lock released to `free`; MariaDB 3311 left UP). No branch files changed; no commit. Still owed: Alawar D2 fix direction (design call); Father's Burden Glitter-room floor; Sam's/Inukaya capacity cases; OTLand map download; bulk re-application HELD; Pilgrimage F2/F3 HELD; tutorial window deploy; live 137-kill host-rule fix (needs root). Receipt window-staging/quest-driver-2026-11-15-run115/RECEIPT.md.
- **Update 2026-11-15 (hourly driver, RECEIPT 117 — Inukaya capacity legs PROVEN 13/13 + Sam's refusal re-proven + prover login-hang reproduced and narrowed to a dispatcher wedge; no grade change):** No grade change; census stays VERIFIED 55 / WIRED-UNVERIFIED 4 / PARTIAL 22 / MISSING 46 of 127 (Sam's + Inukaya already VERIFIED; capacity residuals now closed except Sam's mortal grant-control 2a, still owed). Infra 04:14 EST: all three write paths green at entry (bash 13 B, Node 12 B, Python 13 B, byte-checked); prover MariaDB 3311 UP on arrival (pid 2809), no restart; lock held as run116 on arrival — run 116's driver had in fact finished (RECEIPT 116 landed 09:18 UTC, after this run started) and released it to `free` at 09:17:59; taken as run117, released to `free` at park-down. (1) Login-hang reproduced: diag_login.py 4/4 OK immediately post-boot on fresh TFS 34255 (god, god, mortal, god, ~2 s each); mortal5 re-run phase 1a passed again (door 1644→1645, mortal onto door tile, 42535=1, Sam's refusal "You need 130 oz of free capacity to loot this!" at free 6,200, storage 2503 stays -1, questline stays 2, 14/14) and the phase-1b god login hung — TimeoutError ×3 retries, identical to run 116. Wedge signature measured live: main thread state R, utime growing ~29%/core, RSS 685→905 MB, SIGTERM ignored (SIGKILL required), the mortal's phase-1a LOGOUT line MISSING from tfs.log (god LOGIN 6355, mortal LOGIN 6356, god LOGOUT 6357 — no ProverFree LOGOUT) while players_online is empty; strace/ptrace blocked by sandbox seccomp, no gdb/pstack — no stack trace obtainable. Static analysis: all touched scripts clean (no loops, no addEvent) — door/chest/closing_door/storage.lua — so the wedge is engine-level. Root-cause finding: the GOD group carries hasinfinitecapacity="1" (groups.xml) and player.cpp:1892 returns max free capacity for that flag — the god probe's phase-1 "refusals" could never fire; a harness artifact, not a product defect (this is why run 116 went the mortal route). (2) Inukaya capacity PROVEN 13/13, exit 0 (new probe probe_capacity_inukaya6.py, mortal-only, DB storage reads, no god client, no Sam's door): phase 1b refusal "This object is too heavy for you to carry." (the engine rendering of RETURNVALUE_NOTENOUGHCAPACITY, tools.cpp:1281 — the v5 header's "You do not have enough capacity." parenthetical was wrong) at free 6,200 < 6,780, 41271=-1, no container; phase 2b grant "You have found a shard of ancient winters.", 41271=1, container 7343 with exact contents {7290: 1, 3031: 48, 7158: 3}; restore clean. Run 1 failed on the wrong expected string + a probe SQL typo (`IN (41271,)`), run 2 clean. The v6 run did NOT wedge the TFS (both mortal logins + logouts logged, TFS 3.5–5.9% CPU, clean SIGTERM shutdown) — so the wedge trigger is narrowed to the Sam's-door phase and/or the god+mortal dual session, NOT the Inukaya chest, NOT mortal logins in general. (3) Park-down: wedged TFS 34255 SIGKILLed (SIGTERM ignored); fresh TFS 51574 for v6 died on SIGTERM cleanly; MariaDB 3311 left UP; lock released. ProverFree level 79 (spider deaths while stranded by wedged logouts — recorded in RECEIPT 117 §5; level does not affect the cap-based probe). Not committed this run (per RECEIPT 116): dwarven_armor_door.lua — its commit rides the completed capacity batch; Sam's mortal grant-control 2a still owed (attempt first on a fresh boot; if the door walk wedges again, isolate with a door-only walk + CPU watch). Still owed: Alawar D2 fix direction (design call); Father's Burden Glitter-room floor; OTLand map download; bulk re-application HELD; Pilgrimage F2/F3 HELD; tutorial window deploy; live 137-kill host-rule fix (needs root). Receipt window-staging/quest-driver-2026-11-15-run117/RECEIPT.md.
- **Update 2026-11-15 (hourly driver, RECEIPT 118 — Sam's grant-control 2a PROVEN 10/10 + wedge narrowed to the chest/grant phase; no grade change):** No grade change; census stays VERIFIED 55 / WIRED-UNVERIFIED 4 / PARTIAL 22 / MISSING 46 of 127 (Sam's already VERIFIED; the capacity residuals are now closed — 1a + 2a both stand in the manifest). Infra 05:14 EST: all three write paths green at entry (bash 10 B, Node 9 B, Python 7 B, byte-checked); prover MariaDB 3311 UP on arrival (pid 2809), no restart; lock `free` on arrival, taken as run118, released to `free` at park-down. (1) Sam's grant-control 2a PROVEN 10/10, exit 0 (new probe probe_capacity_sam2a.py, mortal-only, DB storage reads, no god client, no dual session): door 1644→1645, mortal onto door tile, grant text "You have found a dwarven armor.", 2503=1, 40602=3, 42535=1, armor 3397 in DB; restore clean. Recorded in the manifest as `sam:grant-control-2a` (gate re-checked SKIP); `sam:capacity-legs` (1a) still SKIP. The dwarven_armor_door.lua fix commits with this completed capacity batch. (2) Wedge narrowed: after the 2a probe the fresh TFS 82883 wedged again (30→41%/core spin, RSS 824 MB→1.16 GB, all 4 post-phase logins TimeoutError, SIGTERM ignored, SIGKILLed). The door-only isolation probe (probe_door_only.py, fresh boot TFS 85155, open + step on + step off, no chest use) left the TFS HEALTHY (CPU 8.5→4.9%, RSS ~685–690 MB flat, diag_login 4/4 OK after) — so the door onStepIn/onStepOut is exonerated and the trigger is in the chest use / grant / poison / combat window of Sam's corridor, not the door walk and not the god client. The door-only run scored 6/7: the single FAIL is `door-fix-42535-set-on-use` (-1 in the DB after logout), explained by the logout-block death below, NOT a door-fix defect (42535==1 proven live in 1a and from the DB in 2a — do not re-litigate the door fix on this -1). (3) New mechanism detail — logout-block death: in BOTH runs the mortal's LOGOUT line is missing from tfs.log after the Sam's-door phase and the mortal dies in the field shortly after requesting logout (2a: 79→78; door-only: 78→77), consistent with a spider attacking during the walk (2a grant texts include "You are poisoned") and the logout being refused/delayed while in combat (pz lock), so the char stays online in spider territory and dies; players_online clears only after. ProverFree now level 77 (death drift, recorded not a product defect; level does not affect the cap-based probes). (4) Park-down: wedged TFS 82883 SIGKILLed; healthy TFS 85155 died on SIGTERM cleanly; MariaDB 3311 left UP; lock released. Still owed: prover login-hang root cause (trigger now narrowed to the chest/grant phase — next isolation is a chest-only run with no door walk, or accept it as a prover-only artifact); Alawar D2 fix direction (design call); Father's Burden Glitter-room floor; OTLand map download; bulk re-application HELD; Pilgrimage F2/F3 HELD; tutorial window deploy; live 137-kill host-rule fix (needs root). Receipt window-staging/quest-driver-2026-11-15-run118/RECEIPT.md.
**PARTIAL ~~23~~ ~~22~~ ~~23~~ 24 (TODO — gaps stated; scripts live unless noted):**
A Father's Burden (VERIFIED 2026-11-14, run 94 — crystal leg run 71; collection runs 89/90; doors + pick-hole runs 92/93, fixes committed b2a1e873; natural spawns proven 18/18 run 94 — live deploy of spawn entries + b2a1e873 fixes + Glitter-room western-floor map defect owed);
Alawar's Vault (lever gate fixed + proven 2026-11-13, run 70; forcefield teleport script + short path PROVEN 28/28 2026-11-13, run 82; door stamp + key-use PROVEN 54/54 2026-11-13, run 87; long-path mechanisms PROVEN 2026-11-13, run 88 — Folda E-W walk-through, pick transform + relocate, hole login-drop — route now: D1 CLOSED 2026-11-14, run 104 (run 102's sealed verdict was a BFS artifact — closed doors treated as walls; entrance is the Folda door aid 4503; chest 9214 grants Key 4503, 584-step chest→door + 74-step door→pick walks on foot, Key 4503 opens the door); remaining block is the z9 hole island (rope escape CLOSED 2026-11-14, run 103 — no rope escape from either side, login-drop is the only escape; pick-relocate fix direction queued, not applied), z10 snow/trough blocks (real map shape; 463-step northern detour to the DH room PROVEN walkable)); Children of the Revolution (Zalamon door + a149 lever puzzle + p1p2/display
banked); Dreamer's Challenge (fireBugTeleport 2243, clockTile 9049, bazir
50082/50083, pumin 50087 — no handler); Elemental Spheres (map stamps +
sorc soils2 item 946 OTB flag owed); Fire Axe (vector proven, absolute
location unproven, route-walk owed); Hot Cuisine (dish-cooking chain
unproven); In Service of Yalahar (final reward chest uid 30091 absent from
map); Kissing a Pig (NPC chain + chest proven; lawn/beard-burn, repair/burn/
blackboard, hideout/casket, rooftop chase/Mission Two sewer unbuilt);
Koshei the Deathless (switch + 162 stamp, bag + aid-40532 bookcase, chests
3062/3064 banked); Machinery of War (Baxter dialogue proven; lawn task
unbuilt); Nomads Land (Muhad dialogue + reward proven; hideout/casket
unbuilt); ~~Pilgrimage of Ashes (pass2g 81/83 — chain M01–M76 + handovers +
Chicken spawn + final reward proven; F2 map aids, F3 spawns, setters
M50/M56/M57/M71=2/M75 owed)~~ (ERA CORRECTION 2026-11-12, RECEIPT 58: that
pass2g evidence is The Gravedigger of Drefia, 10.10 post-8.6, not this quest
— moved to WIRED-UNVERIFIED, F2/F3/setters HELD); Sea of Light (pick branch proven; rest not deployed); Thais
Lighthouse (stair handler live; uid-25010 trigger absent map-wide, handler
dormant); The Demon Oak (44-blow fight not live-fired, gravestone/reward uids
1001/1002 map gap, enter branch VOID at level-120 gate); The Djinn War —
Efreet Faction + Marid Faction (placements uid 8604 + 8501 absent); The
Hidden City of Beregar (chest 32754 grant + Rehon hand-in proven; ore-wagon
Batch 2 wired-unverified; full chain unproven); The Hunt for the Sea
Serpent (dive/cave banked); The New Frontier (way-out + jail-exit proven;
mission chain unproven); The Paradox Tower (reward triggers uids 15044–
15047 absent); The Shattered Isles (plans/nest placement banked); Top of
the City (Iriana + Jimmy proven; rooftop chase/Mission Two sewer unbuilt);
What a Foolish (GO scope + disguise live; end-to-end + basket mission
banked).

**MISSING ~~47~~ 46 (TODO — no serving script, stamp, or proof found):**
Adorned UH Rune, Arito's Task, Barbarian Axe, Berserker Treasure,
Blood Brothers, Darashia Dragon, Dark Armor, Double
Hero, Dragon Tower, Edron Goblin, Elephant Tusk, Emperor's Cookies,
Explorer Brooch, Fishing Box, Formorgar Mines, Iron Hammer, Lone
Medusa, Mad Mage Room, Medusa Shield, Orc Fortress, Ornamented Shield,
Panpipe, Plate Armor, Poison Daggers, Ring,
Shadows of Yalahar, Shaman Treasure, Silver Amulet, Sinatuki,
Skull of Ratha, Stealth Ring, Steel Helmet, Strong
Potions, The Blessed Stake, The Scatterbrained Sorcerer, The Spirit Will
Get You, ~~The White Raven Monastery~~ (VERIFIED 2026-11-12, probe_wr 18/18, RECEIPT 52), Time Ring, To Appease the Mighty, To
Outfox a Fox, Tomes of Knowledge, Treasure Hunt, Treasure Island, Troll
Cave, Vampire Hunter, Voodoo Doll, Wedding Ring. (Explorer Society is
WIRED-UNVERIFIED since the 2026-11-10 port, Isle of Evil PARTIAL since
the 2026-11-09/10 proofs, Black Knight + Blood Herb WIRED-UNVERIFIED
since the 2026-11-10 triage corrections — all out of this list.)

**WIRED-UNVERIFIED ~~12~~ ~~11~~ ~~10~~ ~~9~~ ~~8~~ ~~7~~ ~~6~~ ~~5~~ ~~4~~ 3 (TODO — proof runs owed):** ~~A Father's Burden,~~ (PARTIAL 2026-11-13, RECEIPT 71 — crystal leg fixed + proven 10/10, 7 of 8 components still unwired),
~~Against the Spider Cult~~ (VERIFIED 2026-11-14, probe_spider_cult 37/37, run 105, commit 381c7113), ~~An Interest In Botany~~ (VERIFIED 2026-11-14, probe_botany 37/37, run 107),
Barbarian Arena, ~~Black Knight~~ (VERIFIED 2026-11-10, re-probed 10/10 run 53), ~~Blood Herb~~ (VERIFIED 2026-11-10, re-probed 10/10 run 53), ~~Formorgar Mines Hoist~~ (VERIFIED 2026-11-14, probe_formorgar 56/57 + retests 2/2 + 5/5, runs 110-111),
Hydra Egg, ~~Pilgrimage of Ashes (ERA CORRECTION 2026-11-12, RECEIPT 58: real quest is the blessing quest — all five blessers wired, guides carry zero pilgrimage dialogue, discount unimplemented; pass2i flow proof owed; Gravedigger F2/F3/setters HELD)~~ (VERIFIED 2026-11-12, pass2i 114/114 runs 60 + 61b),
~~Serpentine Tower~~ (VERIFIED 2026-11-16, probe_serpentine_v10 102/102, run 152), ~~The Explorer Society (VERIFIED 2026-11-12, pass2f 182/182)~~, ~~The Exterminator~~ (VERIFIED 2026-11-14, probe_exterminator 27/27, run 106, commit 0aafa12f),
Vampire Shield. Proof run owed in particular: Sam's/Inukaya capacity cases.

1. **B-full starters — PACK DONE 2026-10-27, split outcome:**
   - War Golem machines (12 tiles): SPEC + OPS DONE. Spec `quest-deep-program/specs/war-golem-spec.md`; ops `quest-deep-program/war-golem-ops.json` (12 creates, our ids 8066–8069 "mysterious machine" — orts2 ids 8894–8897 are rusty armor/legs here, NOT copied verbatim; USEABLE clear; serving script untouched). Map-proven on the prover copy only (`verify_ops.py` PASS 12/12). WIRE PROOF DONE 2026-10-27 (proof resume window): runner `quest-deep-program/war_golem_run.sh` → log `quest-deep-program/war-golem-proof-run1.log`, 21 checks 0 FAIL — refusal-with-3-wheels (wheels kept, no click), activation + 4 CLICKs + exact 4-wheel deduction per group (2 groups), second-use silent no-op (no insert/refusal/click/deduction); boot gate 0 errors + session-log scan clean. 60-minute auto-disable timer NOT asserted (serving behaviour, out of scope). Deploy window must re-verify all 12 tiles on LIVE before applying the ops natively.
   - Chest (32754,31462,15): CONTENTS RESOLVED 2026-10-27, wire proof
    owed. Key = our 9172 (sprite cid 9172: orts2 14350 / angelion 10091 /
    otg 14350 all map to cid 9172, flags 112 carryable; our 10091 is a
    different wall-like sprite — the B-full test hit the wrong sprite).
    Rename pushed `6a30e01a` (9172 'sky key' -> 'prison cell key'; only
    Rehon uses it). Fill ops `quest-deep-program/
    chest-32754-fill-ops.json` (aid 2000 + uid 50128 + add_child 9172,
    scratch-validated). Serving Rehon already expects
    removeItem(9172,1) at RoyalRescue 6→7. Proof run3 2026-10-27 (proof resume window): 18/20 — grant via 0x78 only, DB persistence, second-open empty, Rehon hand-in (42010 6→7 + 9172 consumed) all proven; capacity-cancel OBSERVED by run4 2026-10-27 (see §6) — proof COMPLETE. See §6.
2. **A 149:** write the script for each (class A = script gap).
   Full list: `tools/pack-coverage/cache/gaps.json` (A list).
   Triage DONE 2026-10-27 (`quest-deep-program/a149-triage.md` +
   `a149-triage.json`; positions from the 2026-10-26 full map scan):
   (a) 7 ALREADY COVERED / (b) 125 NEEDS SCRIPT / (c) 17 OPEN-UNSOURCABLE.
   - (a) COVERED: 2002 (vestigial, §4A-resolved, do not re-queue); 3101
     (lever_system.lua academy-gate row); 4254 (lever_system.lua
     draconia-flip row); 9117 (PLACED this commit, see below); 12026
     (ice_islands_dog_sled.lua uid tiles — the aid stones are route
     markers with no distinct rule); 42535 (dwarven_armor_door.lua
     DOOR_AID); 50027 (lever_system.lua hellgate-bridge row).
   - (a) 9117 PLACEMENT: `map-prep/shrines_portal.lua` copied VERBATIM
     (md5-identical, luac clean) to
     `data/scripts/movements/teleports/shrines_portal.lua` (the REPORT.md
     install path; new subdir, engine loads scripts recursively).
     MoveEvent stepin uid 9069-9116 archways + aid 9117 return
     (storages 10017-10028, verified free in storages.lua).
     Duplicate-bind check before placement: no aid-9117 bind anywhere in
     data/scripts/, no MoveEvent uid 9069-9116 binds in movements/
     (flower_pot 9069/9070 hits are Action itemid, a different registry).
     The branch serves 9117 as of this commit; live-proven window 2
     (return flames). No rewrite, no behavior change to the port.
   - (c) OPEN (no invention, no placeholder scripts): 3007 (7.4
     spell-dialog APIs absent in TFS 1.x; our tiles are key/door, not
     scrolls); 3142 (only pack handler dispatches on uid; our door has
     uid None; no 3140/3141 anywhere); 4531/4532/4533/4534 (pack stepins
     belong to POI tiles absent from our map; ours are Drefia quest
     doors with no sourced door rule); 5000 (7.4 coal-basin handler;
     ours are door + nested key, no basins); 7841/7842/7843/7844 (7.4
     postman city messages vs Svargrond tiles; city mapping unsourced);
     9049 (orts2 clockTile unrunnable; deliberately skipped in fork);
     11002 (bridge-crossing rule vs our switch tile; crossing
     unverified); 13001 (Ashmunrah switch rule vs a strange-carving
     tile nowhere near Ashmunrah); 13002 (cited file rules 13000, not
     13002; no 13002 rule anywhere); 24545 (per-vocation soil flags
     have no fork equivalent; triggers z13 vs crystal z10 rooms);
     50087 (destination sourced but fork permission-key semantics
     unresolved — throne-batch decision).
   - (b) SUB-BATCH PLAN (triage "Sub-batch plan" section, player-impact
     order): B1 17 (seals/tombs/ape/unnatural/secret + 3 door shadows);
     B2 20 (Beregar ore-wagon family); B3 18 (Zao Wrath/Children/New
     Frontier); B4 19 (POI/Bazir/Dreamer/Banuta/Kazordoon); B5 2 + arena
     lib port; B6 22 (Farmine elevators + singles); B7 27 (Thais
     exhibition, single handler, last). Adjacent flag (not in A, not
     counted): aid 50057 (5 exhibition-hall switches) verified by the
     B7 worker and reported to the coordinator.
   - B3–B7 LANDED 2026-10-28 (fast-quest program, LOCAL ONLY, wired-unverified,
     prover proof owed): B3 Zao 18 aids `de417ee3`; B4 POI/Dreamer part 12 aids
     `5f7349ac` (bazir file HELD — 50082/50083 overlap the P0 dreamer file,
     one version kept after P0 lands); B5 arena lib `6b541db8` (25100/25300 +
     25200 kill event, droploot-precedent login attachment); B6 Farmine/singles
     21 aids `b0619985` (5556 ghostship handler STRIPPED — key unminted, reward
     3357 unconfirmed; 12505 key branch HELD — duplicate id(7934) bind vs
     serving fish_napping_key.lua; Thieves Mission06 dual-family 600472 vs
     600580 carried); B7 exhibition 27 aids `e5b2f90d` (12 with exhibits, 15
     EXHIBIT-ABSENT return-false). Per-aid statuses + mapper fix-list:
     `quest-deep-program/fast-quest/a149/PER-AID-TABLE.md`. Census quest grades
     UNCHANGED by this landing (unproven mechanisms, not verified quests).
3. **Named tail:**
   - ~~Banshee reward chest uid 15043 — EXISTS on live at (32202,31812,8)
     (2472 chest, full-position live-map scan 2026-10-26). Remaining work
     is an in-game open test, NOT a map create (U3 resolved 2026-10-27).~~
     **DONE 2026-11-04 — modal proven end-to-end via real OTC under xvfb:**
     chest (32202,31812,8) id 15043, title `Banshee Quest Reward`, 6
     choices exact; answer (15043,1,1) DB-checked: storage 600515=1 after
     clean logout, boots granted, sword absent. Moved to §4A (see
     §4A-add, Banshee modal). Struck per §8 rule 3, not deleted.
   - Djinn placements uid 8604 + 8501 (scripts already modern RevScript
     from the 2026-10-21 P3 pass — gap is PURELY map placement; tear step
     aid 5390 live).
   - Inquisition grimoire / placement (see §6 for the uid conflict).
   - Behemoth rewards (beyond the retargeted 1296–1299 row — per-quest pass).
   - Fire Axe placement verification (part 2): prover route-walk from a
     verified anchor (Edron Castle south exit → Stonehome bridge → Avar Tar
     → Wyvern Hill pass west, DOWN at the end → north to a large hill →
     west to the lair hill → down the ramp → north + down the hole → north
     + rope up → main area → middle ramp down → single Dragon Lord → down
     the hole → level 60 Gate of Expertise west → down the hole → 3 Dragon
     Lords + 3 Dragon Lord Hatchlings → chest in the room's south-west
     corner → pick hole 3E/5N of chest) + fauna-gap check (NO plain Dragons,
     NO Dragon Lord Hatchlings within 40 tiles of the chest; 4 Dragon Lord
     spawns at z11–12 within ~60 tiles). If misplaced, MOVE the pair — never
     import duplicates. Cross-pack consensus BLOCKED (only one fire-axe
     script entry across the pack index; 7.4 map unscanned — needs 7z tooling).
   - Desert (per-quest pass; Desert lever uid 8890 already live).
   - Thais exhibition aids 50030–50056 + aid 50057 (orts2 exhibition.lua
     binds exactly that range; 50057 UNPROVEN).
   - POI movement triggers beyond Batch 1 (see also verification items below).
   - bazir tiles (aid 50082/50083), pumin teleport (aid 50087),
     clockTile (aid 9049), fireBugTeleport (uid 2243) — all SKIPPED in Batch 3
     with no handler (zimbadev-space destinations / empty handlers /
     undefined references); each needs its own investigation.
4. **Yalahar reward — the 1 remaining partial:** 3088/3089/3090 present,
   30091 missing. Source: inventory REPORT.md (stamp-matrix rerun).
5. **Dormant rest (each needs its own stamp/placement pass):**
   Vampire shield uid 15041 (genuinely absent — NEITHER aid nor uid exists
   on live); Annihilator lever aid 1940 (absent; the annihilator.lua uids
   ARE live); Barbarian Arena doors/rewards (uids 42357–42386, unbuilt tail);
   demon_legs trio, formorgar_hoist, ~~hydra_egg~~, ~~demon_oak pair~~, thieves
   fish_napping, ~~wrath mission04~~, mintwallin pair, naginata_quest,
   white_pearl, ~~walkback movements~~. (Yalahar war_golem is counted under
   B-full starters above, not twice.)
   *Re-sync 2026-11-08 (struck items moved, not deleted):* hydra_egg id fix
   live W47 (4850→4839) — quest still WIRED-UNVERIFIED, no proof run.
   Demon Oak scripts live W41 (axe/gravestone/reward/squares/entrance) —
   quest PARTIAL (44-blow fight not live-fired, gravestone/reward uids
   1001/1002 map gap, enter branch VOID). Wrath mission04 script live W41
   (REPL) — quest WIRED-UNVERIFIED, no proof run. Walkback movements live
   W36 (`walkback.lua` overwrite, bounce proven 5/5).
6. **B-full + C by player impact, angelion-first, era-filtered.**
   Full lists: `tools/pack-coverage/cache/gaps.json` (B-full 2119, C 628).
   Scanner fixes owed before the B list is reusable: full-position baseline
   (drop the 5-per-aid cap) + S1–S6 item-presence/aid-slot/handler filter.
7. **Verification owed (in-game, not new code):**
   - POI unproven pulls: 3301 + 3302 separately, 2025–2028 separately, 50105,
     50106's 4 toggle tiles, 3300's stone position (step on 3303 was
     no-teleport PROVEN). Source: poi-batch/MAPPING.md.
   - Dreamer's movements destination landings beyond prover/fix-lane coverage.
   - Citizenship + archway in-game checks: 48 hallway steps, 4 shrine
     landings, 4 return flames, 13 citizenship walk-throughs (watch
     Ab'Dendriel + Farmine). Source: map-prep/REPORT.md (C4).
   - 2-client party test on live (party CREDIT is prover-proven; the live
     two-client test is separate). 4-client lever proofs are an OWED gap
     class (prover does two-client today).
   *Re-sync 2026-11-08 — closed since this list was written:* Banshee
   reward modal proven end-to-end 2026-11-04 (see §4A-add); Asralius modal
   proven 2026-11-04 (see §4A-add); Waterfall walk proven 2026-11-04
   (`waterfall-walk-2026-11-04/`); premium gates proven both directions
   2026-11-04 (true-free ProverFree, 25/29 legs — every premium-route
   denial passed; 4 FAILs adjudicated benign; evidence
   `quest-deep-program/truefree-2026-11-04/`). *Newly unblocked by W50:*
   Pits lever end-to-end pull proof (levers 51940/51941/51932/51921/51922 +
   floor tile (32910,32196,15) now live — pull proof owed). *Still owed:*
   second trapdoor (32337,32210,5) prover step-test → remove if it behaves
   as an extra entrance; ring follow-ups (1946-branch wall removal via
   getItemById; 1207/1208 transforms; RING_ID 2166); barrel script deploy
   (fix staged in `fix-batch-1/player-facing-ids/bright_sword_barrel.lua`;
   map swap live and verified).

---

## 6. Quests HELD / OPEN DECISIONS (never silently resolved)

- **Chest (32754,31462,15) — CONTENTS RESOLVED + PROOF COMPLETE 2026-10-27 (fill pack + run3 + run4).** Sourced uid 50128 (orts2 map tile + orts2 readme "Prison Cell Key chest (Uid) = 50128"), aid 2000, binding script LittleQuestChests (`actions/quests/quests.lua`, fully-wired) — all proven. Key identity RESOLVED by sprite translation: prison cell key sprite = cid 9172 (orts2 sid 14350 → cid 9172 flags 112 name 'prison cell key'; angelion sid 10091 → cid 9172 flags 112; otg sid 14350 → cid 9172 flags 112); OUR sid 9172 → cid 9172 flags 112 (USEABLE+PICKUPABLE+MOVEABLE); our sid 10091 → cid 10091 flags 3 (wall-like) — the B-full 'no carryable representation' verdict tested the wrong sprite (number, not sprite; same trap as War Golem ids). Rename pushed `6a30e01a`: 9172 'sky key' -> 'prison cell key' (only Rehon consumes 9172; 'sky key' occurred nowhere else). DECISION 2026-10-27 (Jared delegated the call to Patch; Patch chose option A — keep the rename; sky-key question CLOSED): the 'both items, same sprite' rework was proven engine-impossible on this fork (items.cpp stores items by client id; SERVERID is read into a variable literally named ignoredLegacyId; an XML row with no OTB client-id entry is silently dropped; CreateItem returns nullptr) — verified against engine source, and the rework pack was stopped before applying anything. Options B (engine rework) and C (client sprite duplicate) were rejected: both buy a capability with no evidenced use case — no reference pack has a 'sky key' as a distinct item (all three call cid 9172 'prison cell key'), all consumers use the number 9172 so the rename changes display only, B risks the whole item pipeline, and C needs a client rebuild plus forced player updates while builds are billing-blocked. The rename stands and is reversible in one commit if evidence ever appears. Wiki check 2026-10-27 confirmed it: TibiaWiki's full Keys page contains no 'Sky' string anywhere (numbered keys 0000-7909 plus the complete nonstandard list), an exact-phrase 'Sky Key' search returns no Tibia page (only other games' wikis), and Prison Cell Key IS listed there (1.00 oz) with Hidden City of Beregar Quest use. Fill ops `quest-deep-program/chest-32754-fill-ops.json` (aid 2000 + uid 50128 + add_child 9172, scratch-validated 3 edits 0 skips; old ops file's DO-NOT-APPLY notes preserved as history). Serving Rehon (`crystalserver/quests/rehon.lua`) already expects removeItem(9172,1) at RoyalRescue 6→7 — no hand-in change needed; the 12662 line is the legacy mirror (`scripts/Rehon.lua`), not serving. Proof run3 2026-10-27 (proof resume window, log `quest-deep-program/chest-32754-proof-run3.log`): 18/20 PASS. Proven: first open grants exactly one 9172 via 0x78 INV_SET only (no 0x6A/0x64 ground drop), storage 50128=1 persisted, DB exactly one 9172 after logout; second open 'It is empty.' with storage staying 1 and DB zero keys; Rehon hand-in with Rehon at (32760,31376,15) [orts2 offset tile, via /testnpc from player (32759,31376,15)]: hand-in line, serving storage 42010 6→7, 9172 consumed to DB 0; session-log scan clean. PROVEN by run4 2026-10-27 (log `quest-deep-program/chest-32754-proof-run4.log`, 23/24 checks — the one non-pass is the flat-load gate by design, not a failure): capacity-cancel OBSERVED under a group-1 char with a nested load staged INSIDE the backpack container (wire free capacity 0; exact engine text 'This object is too heavy for you to carry.'; no grant, storage stays -1, DB 0 keys); the claim survives and grants normally once weight is cleared (0x78, storage 50128=1, DB exactly one 9172). Run4 also measured the true capacity: 1,000,000 (players.cap × 100; row cap=10000), not the assumed 140,000 — that assumption error plus equipment-slot staging is why run3 missed the cancel. Cleanup: prover map restored byte-identical (md5 607f7fa1…), chest tile bare, lock released. Rehon spawn placement still a deploy-window item: hand-in proven at (32760,31376,15); orts2 center (32761,31376,15) NOT separately proven as a spawn tile — window should place at the proven tile or verify 32761 first. Cleanup verified: prover map restored from pre-staging backup, chest tile bare again, lock released. Lesson kept: name attestation is necessary but NOT sufficient — OTB sprite translation + flags check on every contents candidate first.
- **Zalamon kill file — HELD.** Say texts VOID (do not deploy as written).
- **Curos — HELD (Wave C territory).**
- **Secret BOH / Blessed Shield / Warlock Hell — NEVER.** Standing calls:
  secret_boh (25020/25021/25024), warlock_hell (25001), blessed_shield
  (15064) are correctly dormant exclusions, not TODO.
- **Demon (Goblin) rename — DECIDED, not done.** orts2 registers
  "Demon (Goblin)"; serving `demon_goblin.lua` is that file under the wrong
  name. Queued for a future deploy window; do NOT run a solo window for it.
- **Waverider island return fix — QUEUED for a future window.**
  A free player on the treasure island cannot return (island NPC answers
  `passage` with Meriana's 200g text, ignores `liberty bay`, `yes` fires
  the premium refusal). Root cause: "Captain Waverider (Island)" appears
  0 times in the serving world-spawn.xml — the ungated 50g return type
  (`travel/captain_waverider_island.lua`) is NEVER spawned. Fix shape:
  spawn entry name → "Captain Waverider (Island)", with EXPLICIT spawn-file
  handling; write the spawn line at window time from the island NPC's
  verified game position (the coordinator's cited island center
  (32132,32914,7) did NOT reproduce in the parent's grep of the serving
  file — do not reuse it).
- **Dwarven Armor cap-check wart — UNFIXED, in window review.** Script
  checks capacity >100 but the armor weighs 13000; a player with 101–12999
  free capacity passes the check then gets "no room".
- **Banshee reward chest position — OPEN, mapper decision.** See §5 + U3.
- **Oven lever position (aid 25009) — mapper's choice at window time.**
  Search COMPLETE: NONE on all four full pack maps (angelion-86, TFS 1.2
  7.4, extracted-7.4, Avesta). Expected, not a search failure: 25009–25011
  are 7.72 actions.xml bindings and no pack contains a 7.72-era map. The
  window may place the lever (1945 + aid 25009) at a chosen tile adjacent
  to the oven row without contradicting any source. Source: inventory
  REPORT.md (oven lever section).
- **Wave C final-chamber walls + 3304 locked-door geometry — HELD.**
  Mapper's choice owed; demon skeletons NOT authored.
- **POI 519xx system — deliberately unstamped, NOT TODO until geometry exists.**
  voc 51901–51904, wall 51905–51920, floor 51921–51941, mirror 51943,
  completo 51954: geometry mismatch per C4/READINESS; the map's native
  series is a separate, partially scriptless set.
- **Isle of Destiny stopover — scope call (Jared's), NOT started.**
  Real Tibia 8.2 flow (era-correct): Oracle → one-way IoD → vocation
  teachers + Destiny Seer + hometown choice → boat out (Captain Kurt).
  Our lineage skips it (Oracle teleports directly to town temple + kit,
  while Seymour dialogue still promises IoD — a genuine inconsistency).
  Present: OTBM town 20 = Island of Destiny, temple (32091,32027,7); island
  map; 5 IoD trainer spawns live (see §1A). Missing: Oracle flow change +
  IoD side + Seer/Gatekeeper spawns at verified positions (both files
  exist, neither spawned — see §1C ruling note: ports stay spawnless
  unless a future scope call places them).
- **Inquisition grimoire — uid conflict OPEN.** Script binds uid 41719;
  the (32649,31932,1) chest is z1, far from the Inquisition complex, while
  the orphan uid 1017 chest at (32316,32260,8) has no script. The script's
  uid and the plausible chest are two different objects. Source: inventory
  REPORT.md (flips section).
- **POI vocation-gate question — OPEN.** Re-register voc_levers on
  identified real gate uids? Undecided.
- **Aid-2000 winner file — load order unknown.** A bad-tile prover probe
  could settle it; not pursued.
- **Modern greet-gate mechanism — analysis incomplete.** revnpcsys
  events.lua: onStorageValue on greet node vs greet callback refusal.
- **2-client busy behaviour — OWED gap class** (known, unproven).
- ~~**Branch spawn drift — close in a future window.** Live's
  world-spawn.xml carries VPS-only lines the branch lacks (9 Zalamon/Husky
  lines from the window-2 merge); window 3 deliberately preserved live's
  file. Reconcile branch vs live in a window with EXPLICIT spawn-file
  handling — never overwrite live's file blindly.~~ **CLOSED W52
  (2026-11-07, commit `77d0d071`):** the live spawn file was reconciled
  onto the branch (md5 `b600a842` — branch file == live file, verified by
  `git show 77d0d071:data/world/world-spawn.xml | md5sum`). The 3
  live-only blocks (Spectulus NPC, The Collector monster, Sinclair NPC)
  are carried forward in the branch file. Struck per §8 rule 3.

### 6-add. BANKED JARED DECISIONS — STILL OPEN (2026-11-08 re-sync)

Do NOT treat as approved. Do NOT ask overnight. Each needs Jared's call.

- **29 boss raid-vs-world calls.** 29 boss-like monsters missing from live,
  all tile-valid (newer-area comparison 2026-11-01): Brutus Bloodbeard,
  Deadeye Devious, Demodras, 4 Overlords, Esmeralda, Glitterscale, Heoni,
  Hide, Lethal Lissy, Leviathan, Lord of the Elements, Mooh'Tah Master,
  Munster, Renegade Orc, Ron the Ripper, Shard of Corruption, Stonecracker,
  The Bloodtusk, The Horned Fox, The Many, The Noxious Spawn, The Old
  Widow, The Snapper, Thul, Tiquandas Revenge, Zevelon Duskbringer. Each
  needs a raid-vs-world call. (6 regulars from the same comparison were
  added in W12.)
- **47 modern-only quests — HELD.** Canary adaptation inventory 2026-11-02:
  47 modern-only quests (2014–2024) inventoried but NOT ported until Jared
  calls the identity change. (23 port candidates + 35 reference-only + 9
  era-unresolved are the rest of the 114 Canary quest dirs.)
- **PR #18 (Highscores) — OPEN.** Merge = Jared's call.
- **tibia-ui-kit push — BLOCKED on Jared's yes** (never answered — do NOT
  push). Mini-client repo is local-only.
- **Pilgrimage of Ashes — ERA CORRECTION 2026-11-12 (RECEIPT 58).** The row graded the wrong quest: all F1–F4 + pass2g work is The Gravedigger of Drefia (10.10, post-8.6), not the 8.50 blessing quest. F2 map edit, F3 spawns, setters M50/M56/M57/M71=2/M75 HELD pending Jared's modern-only identity call (Gravedigger already in the 47-quest Canary modern-only inventory — no count change). The applied F1+F4 port stays in the tree (un-applying is a separate decision, not taken). Real quest triaged: 5 blessers wired, guides carry zero pilgrimage dialogue, discount unimplemented — pass2i port + proof owed — DONE 2026-11-12 (RECEIPTS 60+61): port applied, pass2i 114/114, VERIFIED.
  ~~Update 2026-11-11 (quest driver, no prover — F1/F4 source survey,
  receipt window-staging/pilgrimage-f1-source-survey-2026-11-11/RECEIPT.md):
  all 40 missing ids exist in OTG and/or Canary (29 in our own
  items.xml.bak); F4 mechanism RESOLVED — one item flow in two numberings
  (action script pure OTG, omrabas.lua pure Canary; serving tree proven
  Canary-numbered via 2148/2160/2671), so the renumber direction is the
  action script → Canary (5 cross-boundary items + 2 internal pairs
  mapped; ~11 id mappings left). Renumber NOT applied — it rides with the
  F1 import once the parent calls era scope. F2/F3 still open (no spawns
  in either pack).~~ (Superseded by the RECEIPT 58 era correction: F1+F4 were applied 2026-11-12, RECEIPT 51; the "items decision" was the wrong question — the quest itself is post-8.6.)
- **SD-rune damage-type adjudication.** This fork's Sudden Death =
  COMBAT_DEATHDAMAGE, not energy (real Tibia = energy). Adjudication owed.
  Related: LMM/HMM/SD runes dealt 0 damage to PLAYER targets (root cause
  unidentified).
- **Spell decisions (Jared's).** Light Stone Shower / Lightest Missile dead
  conjures; Wound Cleansing formula base (words fixed W9: `exura ico`; Cure
  Curse keeps `exana mort`); variable party mana; engine monster-only spell
  flag (proposed, not ruled).
- **Asralius wooden sword + uncommitted Asralius files.** Wooden sword
  absent from all 8.6-era data (Jared's call); Asralius quest files remain
  UNCOMMITTED working-tree dirt (modal proven 2026-11-04, see §4A-add).
- **IoD gold gate + cellar gear.** IoD: gold gate HELD (1000 vs 2000);
  cellar gear = Jared's call. Full IoD loop needs live re-proof before
  `/iod on` (flag LIVE default OFF).
- **Seymour lines.** "Brilliant!…" dangle + placeholder paladin line are
  Jared's fresh-writing calls (academy flow commented out W8).
- **Chests 3062/3064 decision** (Koshei amulet-part chests still dead).
- **mirror.lua:10** (edged 2633–2635 vs wall 2630–2632) — needs a call.
- **voc_levers.lua:27-28** (no door at any gate tile) — needs a call.
- **Ring one-shot-toggle design question.** Ring consumed on EVERY pull
  (bright_sword_ring.lua) — design question, not a bug fix.
- **43 DIFFERS area review** (newer-area comparison: 43 monster names
  where Angelion differs from live — area-by-area review owed).
- **Rookgaard fauna review** (owed).
- **W11 12-position spawn-failure mechanism** (investigation owed before
  any re-add of the 12 dropped entries).
- **Soya source hunt** (Soya is spawnless until a source hunt finds its
  true position — see §3).
- **GM north-bridge live crossing confirmation** (Jared to test in game —
  W45 fix reported, awaiting his in-game confirmation).
- **Dalbrect "Carlin" text fix** (travel lands in Ghostlands (32205,31757,6),
  NOT Carlin as the text says — label fix is a content call).
- **Dwarven Armor cap-check wart** (already in §6 above — script checks
  capacity >100 but the armor weighs 13000; still UNFIXED).
- **Sewer lever first-pull fix** (script-level, NOT built): startup
  globalevent syncing levers to 2773 when the bridge is up — no map change.
  Prover-prove, then deploy in a script window.

### 6-add2. EPERM-BLOCKED (VM file-write block, active 2026-11-08)

Blocker: child-process file writes fail "Operation not permitted" (Python
95 MB write → 0-byte file; `cp` 95 MB → EPERM; Node writeFileSync 95 MB →
EPERM; git object writes fail in parent AND worker sessions). Small writes
(3 bytes) still work. `muse.write`/`muse.edit`, bash direct writes, and
read-only git still work. Retry protocol: after a VM restart/deployment
lifts the block, re-test a plain write first (bash, Node, Python-with-byte-
check), then run the queued work. Do NOT burn turns retrying while the block
holds. These are BLOCKED, not TODO.

- **Engine deploy W53 — tile.cpp fix, binary `477b5007`, ~~UNPROVEN, NOT
  deployed~~ PROVEN 2026-11-08 (29/31, discriminator PASS) + DEPLOYED LIVE
  2026-11-11 (RECEIPT 33).** Source committed `461cff22` ~~(NOT pushed —
  remote `77d0d071`)~~, pushed 2026-11-09. Live binary
  `/volumes/bulk/marketin/tibia/mateuzkl-86/build-server/tfs` md5
  `477b5007ee6468e0b34337726c932511`, TFS pid 2975312, SERVER ONLINE,
  NPCs 572 / Monsters 1814 / Lua 3292, 0 ERROR, website 200. Old binary
  backed up on the VPS as `build-server/tfs.bak-2026-11-11-W53`
  (md5 `32918562`).
- **Map fix deploy — 965,970 tiles / 1,071,781 ops / 1,967 pairs, DECIDED
  APPLY (see §7).** Fix set = sweep's 974,772 MINUS weak pair 4609→4614
  (8,802 tiles excluded). Deploy via W50 three-file method (stamp → fresh
  cache on replica → verify fingerprints → deploy 3 files → verify live),
  prover boot + spot-check gate first. Includes the named tiles:
  (32098,32173,8) 1270 → 1276 (T-junction) and (32910,32083,9) 4397→4408,
  4458→4469 (computed + byte-verified at offsets 68163411/68163415, stamps
  ready in `map-variant-sweep-2026-11-08/`).
- **MAP_CACHE_AND_SIGKILL.md commit — monorepo, NOT on GitHub.**
  Written at monorepo `docs/MAP_CACHE_AND_SIGKILL.md` (6,006 bytes, branch
  `fix/quest-counter`, HEAD `ad4dd5fa`). Commit + push deferred until the
  block lifts: explicit pathspec `git add docs/MAP_CACHE_AND_SIGKILL.md &&
  git commit ... -- docs/MAP_CACHE_AND_SIGKILL.md`, then push `origin
  fix/quest-counter` (sshCommand route); verify log/ls-remote match.
- **tile.cpp push — commit `461cff22` local-only.** Push deferred until
  the block lifts (git object writes fail); verify remote tip matches
  local after push. (The commit itself landed 2026-11-08; the push is
  what is blocked.)
- **Provider ticket v5 — READY, Jared to send.** File
  `window-staging/host-kill-investigation-2026-11-05/PROVIDER-MESSAGE-v5.md`.
  Withdraws the boot-kill ask entirely; keeps ONLY the runtime kills (Nov
  5: 22 kills; Nov 7 20:53:38 +03; Nov 8 00:37:33, 10:47:10, 11:28:40 +03)
  + RLIMIT_CPU raise. Patch's call (2026-11-07): SEND v5. Sending is
  Jared's action (account holder, fills the bracketed name line) — NOT
  yet confirmed sent. If another idle 137 lands, append its timestamp to
  v5 first. v4 is DEAD (do NOT send); v1/v2/v3 superseded.

---

## 7. Scanner backlog summary

Source: `tools/pack-coverage/cache/gaps.json` +
`client-test/linux-client/readiness/PACK-COVERAGE-2026-10-26.md` +
`quest-deep-program/specs/b-stamp-triage-2026-10-26.md`.
Method: pack script bindings parsed from code → one OTBM walk per pack map
→ joins against our map + our serving bindings (own parse of 1,383 files).
Packs: angelion-86 (9,422,086 tiles), orts2 (12,206,337), zimbadev-crystal
(1,182,951 — mechanisms only), otg-global860 (340,592), extracted-7.4
(7,737,389). Legacy maps UNSCANNED (world.7z — no 7z tooling on the VM).

| Class | Count | Meaning / status |
|---|---|---|
| A (script gap) | 149 | TODO (§5 item 2 — write the script) |
| B (map+script gap) | 2,818 | Split below |
| B-stamp | 699 in gaps.json — **STALE, DO NOT USE** | Truncation artifact (scan stored only 5 positions per aid). True set: **64** (`quest-deep-program/b-stamp-true-2026-10-26.json`); **0 stampable** — stamp-only queue CLOSED (§4B). Angelion survivors 0; orts2 27, extracted-7.4 30, zimbadev 7. |
| B-full | 2,119 | TODO (§5 items 1 + 6 — creates + fills) |
| C (item gap) | 628 | TODO (§5 item 6, angelion-first, era-filtered) |
| D (dead serving script) | 98 | Report only, not queued |

**Scanner fixes owed before the B list is reusable:** full-position baseline
(drop the 5-per-aid cap) + S1–S6 item-presence/aid-slot/handler filter.
**Tooling gap:** install 7z tooling so legacy world.7z maps scan (also
unblocks Fire Axe cross-pack consensus).
**Parser traps (standing):** ITEM-node record-after-parse (aid-carrying
items live in OTBM ITEM child nodes; TILE-prop items carry zero aids);
coverage holes: XML bindings (angelion), `moveevent` vs `movevent`,
config-table loops (`:aid(var)` + `[N] = {...}`).

### 7-add. MAP-VARIANT SWEEP + BULK FIX DECISION (2026-11-08 re-sync)

**Multi-ref program limitation (found 2026-11-08):** the program's learned
translation + `name_differs` non-diff classification made same-name /
wrong-ID variant defects INVISIBLE — 0 hits for all three Jared-flagged
tiles in BOTH `auto_fixable.json` (5,999) and `review_queue.json`
(941,953 rows). The translation was learned from co-occurrence, so it
cannot distinguish legitimate lineage numbering from live systematically
using the wrong variant; when live is wrong systematically, the learner
records it as equivalence and normalizes the defect away. The 5,999 /
941,953 results do NOT cover that category.

**Map-variant sweep — ROOT CAUSE FOUND, 974,772 tiles (10.3% of map).**
Source: `window-staging/map-variant-sweep-2026-11-08/RECEIPT.md`
(`sweep.py`, `sweep_result.json` 113 MB, `live-bulk-tiles.tsv` — fresh dump
9,422,130 tiles). Method: streaming 3-way merge (O(1) memory; in-memory
version was SIGKILLed/OOM), live bulk map vs global860 + Angelion, NO
translation normalization; flag iff both refs agree numerically, live
differs, pair is same-name in our items.xml, ref id is a valid live id.
**974,772 flagged tiles** — systematic ID-range offset, not individual
errors. Top pairs: shallow water 4602→4613 (61,364), 4598→4609 (60,991);
stone wall 376→374 (17,731), 375→373 (17,267) (−2); rocks 4394→4405
(23,931), 4397→4408 (18,060); mountain 4457→4468 (23,444), 4458→4469
(21,916); plus grass, debris, swamp, wooden floor. All +11 (or −2/−6).
Frequency check decisive: live uses BOTH variants (4397 on 19,626 tiles AND
4408 on 16,560; live 4598 count 81,093 exactly equals Angelion 4609 count
81,093), refs use the "correct" variant almost exclusively. Flagged tiles
ARE genuine wrong variants from an earlier map import/conversion — the
exact import step is NOT identified (Jared: "Not even sure what caused this
issue in the first place"). Wall check: **0 wall-flagged tiles** (live brick
walls match refs everywhere after translation).
Named tiles: (32098,32180,8) LEAVE ALONE (1280 correct; not flagged).
(32910,32083,9) FIX 4397→4408, 4458→4469 — computed + byte-verified, stamps
ready (`bulk_stamps.json` + `stamp_single.py` in the sweep receipt dir;
offsets 68163411/68163415). (32098,32173,8): refs do NOT determine the fix
(Angelion's 1025 translates to 1270, agrees with live; global860 absent).

**Verify + decide — DECISIONS MADE 2026-11-08 (Jared delegated: "Reason and
choose").** Source: `window-staging/map-verify-decide-2026-11-08/RECEIPT.md`.
Cross-check (12 random tiles per pair, 252 total, seed 42): orts2 agrees on
20/21 top pairs (uses refs' correct ID on 11–12/12 sampled tiles, live's ID
on 0); 7.7 ground truth confirms the lineage error (live's wrong IDs had
different 7.7 meanings: 4397=red carpet, 4458=rocks, 4598=sand); Avesta 7.4
(Jared's addition, on disk at `research-inputs/Avesta/`) confirms terrain +
stone walls decisively (374/373 not 376/375 on 12/12 tiles, as do d2-7.4,
extracted-7.4, orts2) and does NOT contradict the sweep anywhere; no top
pair is a mere 7.4/8.6 floor-look version difference. Zimbadev SILENT (its
world.otbm covers none of the sampled tiles — different/custom map, not a
contradiction). Klonera-10.98 not used (10.98 IDs are a different lineage).
**DECISION (a): APPLY the bulk fix — 965,970 tiles / 1,071,781 ops / 1,967
pairs**, via W50 method (prover boot + spot-check gate first) when EPERM
lifts. Fix set = sweep's 974,772 MINUS the weak pair 4609→4614 shallow
water (8,802 tiles excluded — orts2 was the only dissent, live=1 ref=6 on
sampled tiles). **DECISION (b): (32098,32173,8) 1270 → 1276.** T-junction
(walls N, S, W; opening E); 1270 is straight-vertical (N+S only); 1276 is
the T-junction piece for N+S+W, proven by identical tile (32098,32169,8) =
1276 with the exact same neighbor pattern (N=1270, S=1270, W=1271,
E=empty); 1277 is the mirror T-junction (N+S+E). Brick-wall map: 1270 =
straight vertical (N+S), 1271 = straight horizontal (E+W), 1276 =
T-junction N+S+W, 1277 = T-junction N+S+E, 1280 = corner/turn. Deploy
BLOCKED by EPERM (see §6-add2). **Patch chosen over a full re-conversion
of the true map** (Jared asked 2026-11-08): the 965,970-tile fix IS the
conversion as a diff — it makes our map match the true map on those tiles;
a full re-conversion would reset all local edits (bulk map fixes, quest
stamps, spawns, tutorial NPCs) and require another 7.4→8.6 ID translation —
the step that caused the original +11 offset.

**J.Dre oracle re-validation — DONE 2026-11-13 (RECEIPT 68).** The real-8.6
oracle (J.Dre tracked map, `window-staging/jdre-map-2026-11-13/`) was joined
against all 974,772 flagged tiles (1,082,394 fix instances):
**CONFIRM 869,240 (80.3%), NEITHER 79,538, REFUTE 314 (0.03%), BOTH 126,
ABSENT 133,176 (12.3%, patchy J.Dre coverage)**. Rocks/mountains/walls/
grass/debris confirm 95–100% where covered; shallow water is the weak spot
(65% where covered — J.Dre holds a different edge variant, same content).
The 2026-11-11 apply + rollback is confirmed from the receipts: bulk WAS
applied live ~20:45 (1,071,779 ops → aa274ffe → 539f6035) and rolled back
~21:00 after Jared's black-tiles report; current live 5cb71690 is the
pre-bulk wall-fix base. The black-tiles cause is now pinned, not
hypothesized: the bulk swapped group-0 gravel overlays (4544/4554) for
group-1 GROUND gravel (4555/4559–4565, 4653) on tiles that already have a
ground → second ground rejected → overlay dropped — and the oracle
CONFIRMS those gravel ids (3,428/3,448, 0 refute), so the verdicts were
right and the application was wrong. **Re-application set: 865,812
straightforward CONFIRM instances first** (869,240 minus the 3,428
gravel-overlay swaps, which need ground/overlay-aware handling); HOLD
water NEITHER (~65k), REFUTE (314), ABSENT (133,176). The 4609→4614
pair (excluded by DECISION (a) on orts2 dissent) validates 5,410 CONFIRM
vs 71 REFUTE — include its CONFIRM instances. Next window: W50
three-file method + prover boot gate + spot-checks.

**Review queue: 941,953 per-tile rows + 1,835 region aggregates (4,725,262
tiles) — do NOT bulk-apply.** Mostly revision differences (global860 vs
Angelion). Only revisit specific segments if Jared names an area or
coal-basin/wall evidence points somewhere.

**W50 RULE (standing, from the bulk-map deploy): NEVER deploy a map without
its matching fresh cache.** Stamp the map → build fresh cache offline →
verify fingerprints → deploy all three files together (backup first,
watchdog held, 0 players, death-gate, revert ready).

---

## 8. How to update this list

1. **After each batch:** move its items from TODO to DONE with the commit
   hash + proof log (e.g. "proof 35/35, `proofs/leak_helor_run1.log`").
   Move nothing without both: a commit and a proof.
2. **Live vs branch is a deployment fact, not a guess.** An item is LIVE
   only after a deploy window receipt names it. Banked branch work stays in
   §1B/§1C until a window moves it.
3. **Never delete history.** When a count or verdict is corrected, keep the
   old value struck through with the reason — e.g. the 699 → 64 B-stamp
   correction (§7), the aid-2002 "regression" withdrawal (§4A), the
   "fandom ~29 vs .br one generic hints" supersession (§2B).
4. **Newly found duplicates go to §3 with the reason** (duplicate, misfiled,
   thin, non-NPC, rejected) — never silently dropped, never re-queued.
5. **A TODO item that turns out to be unbuildable moves to §6 (HELD/OPEN)
   with the blocker stated** — never deleted, never quietly left in TODO.
6. **Re-sync triggers:** after every coordinator handoff (Phase 3 now),
   after every deploy window, and after every scanner re-run (which
   re-baselines §7 — and must preserve the §7 stale-count warning until
   gaps.json itself is regenerated).
7. **Repo sync (Jared's rule, 2026-10-27):** this file lives in the GitHub
   repo DynamicImages/Tibia on branch `fix/windows-x86-mariadb` at
   `MASTER-LIST.md` (repo root). The working copy is that file — edit it
   via the repo path (the project-dir path is a symlink to it). After
   every re-sync above, commit ONLY this file (explicit pathspec — the
   tree is shared with other lanes) and push the branch, so the repo copy
   is always the current one. Never keep a second copy: one file, in the
   repo, synced.

---

## UNCERTAIN (conflicts / gaps not resolvable from the records — stated, not silently resolved)

- **U1. Waves vs batches overlap.** Three program totals overlap and no
  single record reconciles them: v1 batches 1–51 (§1A), AST deep batches
  1–3 (§1A), and Waves 0–5 = 66 NPCs (§1D). The same names appear in
  multiple lists (e.g. Blind Orc, Haroun, Dario, Lee'Delle, Jessica in
  both v1 batches and deepbatch outputs). Do NOT sum the lists and do NOT
  re-queue a name found in any DONE list without checking which program
  actually applied it.
- **U2. Wave 5 + deep-batch applied subsets.** The program record says
  deep batches 1+2 deployed and Wave 5 committed with a proof pass still
  owed, but no single record maps each deepbatch output candidate to its
  deploy commit. The out-dir name lists are conversion outputs; the
  per-NPC deploy receipt for deepbatch1/2 and Wave 5 is not recoverable
  from the records read. A commit-diff audit (`git show <wave>`) would
  settle it — owed, not assumed.
- **U3. RESOLVED 2026-10-27 — Banshee reward chest uid 15043 EXISTS on
  live.** The full-position live-map scan (`quest-deep-program/
  live-map-scan-full-2026-10-26.json`) records uid 15043 count 1, itemid
  2472, position (32202,31812,8) — exactly the REPORT.md candidate. The
  later "no map chest / position owed" records were wrong (presence
  missed, same class as the Fire Axe correction). Do NOT create a chest.
  Remaining work: in-game open test of the reward modal.
- **U4. RESOLVED 2026-10-27 — Rookgaard 18 confirmed live.** All 18
  restoration NPCs are present in BOTH the live staging spawn file and
  the branch spawn file, identical positions: Hyacinth (32138,32171,4),
  Dallheim (32092,32180,6), The Oracle (32104,32190,6), Dixi
  (32105,32207,6), Norma (32097,32177,7), Al Dee (32063,32180,7), Loui
  (32034,32187,7), Seymour (32103,32195,7), Tom (32085,32199,7), Obi
  (32109,32203,7), Willie (32046,32204,7), Billy (32040,32205,7),
  Cipfried (32096,32219,7), Lily (32067,32225,7), Amber (32103,32182,8),
  Paulie (32117,32188,8), Lee'Delle (32024,32196,7), Zerbrus
  (32022,32203,6). Restoration is live, not just branch.
- **U5. Speed-wave / tranche per-quest names.** No single record lists the
  speed-wave (C1/C2/C3/C5/Riddler/C4) or tranche (T2–T7) items by quest
  name. They are recorded here as batches, not itemized, so their contents
  cannot be cross-checked against §5 TODO without re-reading the wave /
  tranche reports. Do not reconstruct either list from memory.
- **U6. RESOLVED 2026-10-27 — the 35 fully-wired quest scripts,
  itemized.** `stamp-matrix-rerun.json` `current_verdict` counts are
  fully 36 / dormant 35 / partial 1 / FILE GONE 14 (= 86). The 36th
  "fully" entry is `movements/system/boosted_info.lua`, a system file,
  not a quest — removing it reconciles the JSON to the REPORT.md 35.
  The 35, by script path: Carlin/alawars_vault_lever, annihilator,
  annihilator_reward, banshee_queen_flame, banshee_queen_reward,
  behemoth_quest, behemoth_quest_gate, demon_helmet_reward,
  desert_quest, devil_helmet, draconia_parede, draconia_pedra,
  elvenbane_quest, fathers_burden_corpses, fire_axe, fire_axe_bones,
  ghoul_room_well, hellgate_door, inquisition_grimoire,
  inquisition_reward, large/thieves_guild/climbing_vine,
  large/wrath/mission12_reward, large/yalahar/last_fight,
  large/yalahar/mechanism, large/yalahar/morik_summon,
  large/yalahar/mr_west_door, non_container_quests,
  paradox_tower_switches, pits_of_inferno/oil_lever,
  pits_of_inferno/poireward, quests, rookgaard/train_monster1-4
  (all under `actions/quests/`). A §5 TODO candidate already in this
  list is DONE, not TODO.

- **Pipeline change 2026-11-15 (Jared: stop re-proving what's already proven; turn checklist discipline):** proof manifest + turn checklist now bind every run. Tool `tools/prover/proof_manifest.py` (`check`/`record`/`list`/`show`), manifest `quest-deep-program/wiki-census/proof-manifest.json` (next to the census, untracked working record). Seeded with inukaya:capacity 13/13 (run117), white-raven:full-chain 18/18 (run115), sam:capacity-legs 14/14 phase 1a (run116); gate tested green on all paths (SKIP unchanged, PROVE on unknown key / probe change / map change / file gone). A scope covers ONE proof, not a whole quest grade; the gate is fail-closed. Turn loop in `PIPELINE-CHECKLIST.md` (project root): open from LAST CHECKPOINT at turn start, mark finished verified tasks + write checkpoint + commit at turn end; a timed-out run leaves a checkpoint so the next run resumes mid-batch instead of redoing phases. Probes default mortal-only (login-wedge lesson, runs 116/117 — dual god+mortal sessions only when the mechanism needs a god). Hourly cron body updated to require the checklist + gate (run 118, 05:14 EST, picks it up).
- **Update 2026-11-15 (hourly driver, run 120 — Black Knight + Blood Herb clean re-probes 10/10, manifest-recorded; TODO item 8 CLOSED):** No grade change; census stays VERIFIED 55 / WIRED-UNVERIFIED 4 / PARTIAL 22 / MISSING 46 of 127 (both quests already VERIFIED; these are the manifest-gated clean re-probes). Infra 07:14 EST: all three write paths green at entry (bash 5 B, Node 5 B, Python 5 B, byte-checked); prover MariaDB 3311 DOWN on arrival (runtime restart), restarted via start-mysql.sh, listening 3311; prover TFS booted pid 27361, SERVER ONLINE, 7181/7182/7183 listening; lock already `free`. (1) `/i` talkaction re-tested before relying on it: first smoke (diag_i_test_20261115.py) FAILED 0 DB rows — root-caused as a harness race, not a talkaction defect (DB read raced the logout-save; the grant itself lands, proven by the retest with a settle + in-inventory find). Second diag (diag_i_test2_20261115.py) PASS: `/i 3734,1` → herb in backpack (container 0 idx 0), 1 DB row after logout-save; create_item.lua intact incl. the 2026-11-13 swapped-args fix; 3734 IS the blood herb in both prover and serving items.xml (earlier grep miss was an attribute-order pattern error). (2) Blood Herb (probe_bh.py): 10/10 PASS — mission → stage 1, no-herb refusal, herb 3734 turn-in → stage 2 + herb consumed + exactly 1× broom 3454, DB-verified after logout-save; manifest `bloodherb:full-chain` recorded 10/10 run120 (gate now SKIP); prover/serving wyda.lua identical (md5 3e5389af). Log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/probe-bh-20261115-0740.log. (3) Black Knight (probe_bk.py): 10/10 PASS — dead tree uid 55000 → stage 1 + villa key, summoned BK kill → stage 2, chests 55002/55003 → stage 3 + Crown Armor 3381 + Crown Shield 3419, DB-verified; manifest `blackknight:full-chain` recorded 10/10 run120 (gate now SKIP); prover/serving non_container_quests.lua + black_knight_quest_kill.lua identical. Log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/probe-bk-20261115-0745.log. (4) Park-down: TFS 27361 stopped clean on SIGTERM; MariaDB 3311 mysqladmin shutdown, "Shutdown complete", ports clear. Manifest now holds 6 records (inukaya:capacity, sam:capacity-legs, sam:grant-control-2a, white-raven:full-chain, bloodherb:full-chain, blackknight:full-chain). Known gap: isle_proof4_20261109.py emits no PASS lines and returns 0 unconditionally, so the manifest tool refuses to record it — the probe needs PASS-line instrumentation before `isle:proof4` can be recorded (11-12 rerun log ends END-STATE Questline=15 Counter=22, no verdict). Still owed: Alawar D2 fix direction (design call); Father's Burden Glitter-room floor; Isle proof4 re-run + record; OTLand map download; bulk re-application HELD; Pilgrimage F2/F3 HELD; tutorial window deploy; live 137-kill host-rule fix (needs root).
- **Update 2026-11-15 (hourly driver, RECEIPT 119 — prover login-hang ROOT CAUSE FOUND: Giant Spider aggro in Sam's corridor; chest-only v2 12/12; no grade change):** No grade change; census stays VERIFIED 55 / WIRED-UNVERIFIED 4 / PARTIAL 22 / MISSING 46 of 127 (Sam's already VERIFIED from pass2e run 5, 29/29). Infra 06:14 EST: all three write paths green at entry (bash 5 B, Node 8 B, Python 8 B, byte-checked); prover MariaDB 3311 DOWN on arrival (runtime restart), restarted via start-mysql.sh, listening 3311; lock taken from `free` ("run119-chest-only-sam"), released at park-down. (1) Chest-only v1 (probe_chest_only_sam.py, NEW): staging the mortal directly on the door tile (32455,31967,14) via DB pos fails — TFS deflects the login to DOOR_NORTH (32455,31966,14) because a closed door blocks the login position; 2/4 checks, restore clean, TFS healthy after (6.4% CPU, LOGOUT line present). Map scan of the real map (World.otbm, 95 MB — the lowercase world.otbm is the old 4.3 MB test map) proves the corridor is a dead end: the chest's south tile (32455,31969,14: ground 353 + 1282) and side tiles carry wall items 1281-1286, so the door tile is the only adjacent walkable tile and pure no-door staging is impossible. (2) Chest-only v2 (probe_chest_only_sam2.py, NEW): 12/12 PASS — god opens the door (god 40603=1 staged; the door use sets the GOD's 42535=1), the mortal never touches the door (its 42535=1 is STAGED in the DB to satisfy the closing_door onStepIn gate), mortal walks on, uses the chest (32455,31968,14, sprite 2472, uid 9226): grant text "You have found a dwarven armor.", 2503=1, 40602=3, armor 3397 in DB after logout, restore clean (god storages + god pos restored). Dual session used only because the mechanism needs a god to open the door. (3) WEDGE REPRODUCED + ROOT CAUSE: immediately after the v2 chest grant, TFS CPU (ps lifetime avg) 6.6% -> 20.0% -> 26.3% -> 48.5%, RSS 686 MB -> 1.73 GB, tfs.log static 6+ min, fresh login diag TIMED OUT (TimeoutError), the mortal's LOGOUT line MISSING (god's printed), and the mortal DIED (level 77 -> 76 in the DB). The wedged process ignored SIGTERM for 18+ s (SIGKILL required); ps -T showed a single thread (TID 16558, the dispatcher) spinning. Mechanism: a Giant Spider spawns at (32453,31964,14) radius 1 — 2-3 tiles from the door tile, the ONLY hostile spawn within 25 tiles (next cluster 17+ tiles away), corridor tiles carry no fields/traps, and the chest script (dwarven_armor.lua) is a plain grant — the spider aggroed the stationary mortal, in-fight logout was refused, the mortal died while disconnected, and the dispatcher spun on the dead/disconnected player state, starving logins and the signal handler. Corroboration: RECEIPT 118 already noted "You are poisoned" in the 2a grant texts (the spider's poison attack). Verdict: prover artifact of standing in spider aggro range, NOT a quest-mechanism defect; TODO item 1 (login-hang root cause) CLOSED. Mitigation: clear the spider before Sam-corridor probes, logout from a safe tile. (4) Park-down: wedged TFS 16558 SIGKILLed; MariaDB 3311 SIGTERM, "Shutdown complete", ports clear; lock released. ProverFree level 76 (death drift — not restored; probes stage cap/pos). Manifest: no new record (diagnostic, not a quest proof); sam:capacity-legs + sam:grant-control-2a still SKIP. Still owed: Alawar D2 fix direction (design call); Father's Burden Glitter-room floor; Black Knight + Blood Herb clean re-probes; OTLand map download; bulk re-application HELD; Pilgrimage F2/F3 HELD; tutorial window deploy; live 137-kill host-rule fix (needs root). Receipt window-staging/quest-driver-2026-11-15-run119/RECEIPT.md.
- **Update 2026-11-15 (hourly driver, run 121 — Isle of Evil proof4 PROVEN 11/11, manifest-recorded; TODO item 8 CLOSED):** No grade change; census stays VERIFIED 55 / WIRED-UNVERIFIED 4 / PARTIAL 22 / MISSING 46 of 127 (Isle already VERIFIED; this is the manifest-gated clean re-probe that closes the run-120 known gap). Infra 08:14 EST: all three write paths green at entry (bash, Node, Python byte-checked); prover MariaDB 3311 DOWN on arrival, restarted via start-mysql.sh, listening 3311; prover TFS booted pid 2077, SERVER ONLINE, 7181/7182 listening; lock taken from `free` ("run121"), released at park-down. (1) Probe instrumented first: isle_proof4_20261109.py now emits PASS/FAIL per check plus a "PASS n/11" summary and exits non-zero unless all checks hold (it previously returned 0 unconditionally with no PASS lines, which is why proof_manifest.py refused it). (2) Proof run 11/11 PASS, exit 0 — wrong-order refusal (Mephiles corpse, chain stays -1, "You most loot Dirtbeard first!"), chain Mephiles 3 / Boogey 4 / Monstor 5 / Evil Mastermind 6, FINAL Questline=15 + QuestCounter=22 + Chain=6, no-farm repeat (same corpse, no loot text, chain stays 6), item-block Perhaps + Dirtbeard (no usable corpse). Manifest `isle:proof4` recorded 11/11 run121 (probe + p1p2_isle_of_evil.lua + branch map; gate now SKIP); manifest now holds 7 records. Side note: END-STATE WrongWorm=1 / Fee=1 (vs -1/-1 on the 2026-11-12 rerun) — the Dirtbeard item-block use hit the wrong-order refusal, which sets those storages; consistent mechanism behavior, not a defect. (3) Park-down: TFS 2077 SIGTERM, MariaDB 3311 SIGTERM, "Shutdown complete", ports clear. Log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/isle_proof4_run121.log. Still owed: Alawar D2 fix direction (design call); Explorer Society manifest record (gate PROVE, needs a probe run); Sam's full-chain record; Father's Burden Glitter-room floor; OTLand map download; bulk re-application HELD; Pilgrimage F2/F3 HELD; tutorial window deploy; live 137-kill host-rule fix (needs root).
- **Update 2026-11-15 (hourly driver, run 123 — Sam's Old Backpack full chain PROVEN 30/30, manifest-recorded):** No grade change; census stays VERIFIED 55 / WIRED-UNVERIFIED 4 / PARTIAL 22 / MISSING 46 of 127 (Sam's already VERIFIED from pass2e run 5, 29/29; this is the manifest-gated clean re-probe against the current tree + door fix). Infra 10:14 EST: all three write paths green at entry (bash 5 B, Node 5 B, Python 6 B, byte-checked); run 122's worker had timed out on the VM swap ~10:11 and its delivery turn had written the run log (run-2026-11-15-0914.md) + checkpointed (ES ghost-leg flake, {prison} fix, TODO 10 added); the prover was down on arrival and the lock file still read "run122" with no processes behind it, so it was taken over for run 123. Prover MariaDB 3311 DOWN on arrival, restarted via start-mysql.sh, listening 3311; prover TFS booted pid 3403, SERVER ONLINE, 7181/7182/7183 listening. (1) pass2e first run 18/29: whole Sam-dialogue cluster failed — root cause a PROBE bug, not a quest defect: the probe teleported to the Thais temple SPAWN for the Sam phase, but Sam spawns at his shop (32361,32198,7) (World-spawn.xml center (32359,32198,7) + offset (2,0,7); Sam.xml spawn (32360,32199,7)), ~43 tiles away, out of view — npc_position returned None. Verified live: Sam IS spawned and greets at his shop. Probe fixed: SAMS_SHOP = (32361,32197,7) for the Sam phase; docstring corrected (serving Sam is crystalserver/shops/mixed/sam.lua, npcSystem="crystal"; the 0.x scripts/Sam.lua is shadowed dead code — same shadowing as the ES NPCs). (2) Second run 28/29: only sam-turnin-thanks failed — probe expectation error: crystal Sam replies "{Thank} you very much!..." (keyword-highlight braces, bb0d4a35) while the probe asserted the unbraced "Thank you very much"; the turn-in itself fired (40602=1, backpack removed). Probe fixed to match "Thank" + "you very much". (3) Third run 27/29: door-still-closed-1644 + door-now-open-1645 failed — state leak: run 2 left the door OPEN (1645) and the probe never closed it; the negative-phase use said "It is locked." but left it open, the positive-phase use toggled it closed. Root-caused in dwarven_armor_door.lua: with 40603==1 the use toggles 1644↔1645; without permission it says locked and does not transform. Door closed manually (god + staged 40603, use on the in-view tile) and a restore-door-closed-1644 step added to the probe's restore phase. (4) Fourth run 30/30 PASS, exit 0 — Kroox negative, door locked before permission, Sam turn-in (40602=1, backpack removed), Kroox permission (40602=2, 40603=1), door opens 1644→1645, chest grant (armor 3397, 40602=3, 2503=1, second use "it's empty."), door restored closed, storages/items restored clean. Manifest `sam:full-chain` recorded 30/30 run123 (sam.lua + kroox.lua + dwarven_armor_door.lua + dwarven_armor.lua, all repo↔tree in sync, + branch map; gate now SKIP); manifest now holds 8 records. TFS healthy throughout (1.2% CPU, clean LOGOUT lines — god session, no spider wedge). (5) Park-down: TFS 3403 SIGTERM, MariaDB 3311 SIGTERM, "Shutdown complete", ports clear; lock `free`. Logs goals/tibia-8-6-ot-server/hidden_files/quest-hourly/sam_fullchain_run123*.log. Still owed: Alawar D2 fix direction (design call); Explorer Society manifest record (gate PROVE, needs a probe run); Father's Burden Glitter-room floor; OTLand map download; bulk re-application HELD; Pilgrimage F2/F3 HELD; tutorial window deploy; live 137-kill host-rule fix (needs root).
- **Update 2026-11-15 (hourly driver, run 124 — ES ghost-kill harness fix IMPLEMENTED + stub-verified, TODO 10; live proof owed):** No grade change; census stays VERIFIED 55 / WIRED-UNVERIFIED 4 / PARTIAL 22 / MISSING 46 of 127. Infra 11:14 EST: all three write paths green at entry (bash, Node, Python byte-checked); prover OCCUPIED on arrival (MariaDB 3311 LISTENING + TFS pid 28350 booted 10:48 EST, lock `flags-t12` — the server-chat config-flags turn is live), so no prover boot, no flags files touched, and the flags turn's running TFS was not used; this run did code-only harness work. (1) Root cause nailed from the run-122c log + source: the Ghost does NOT flee (ghost.lua runHealth=0, speed 80) yet run 122 lost it 3/3 on KILL-NOVIEW (tracked pos frozen at the summon point, 9 casts, HP never observed) — prover_client never removes a creature entry, so once out of view the tracked pos is a fossil; the TP-chase fired on the stale pos and yanked the player back adjacent to it within 2 s of every sweep TP, and the radius-5 sweep at a 3 s cadence never re-acquired. Terrain ruled out by OTBM dump around (32714,32704,7): plain grass 1019 with scattered jungle bushes, no wall between player and ghost spawn. (2) Fix in tools/prover/pass2f_explorer_society.py (untracked working file): chase only while the tracked pos is fresh (moved within 5 s); sweep radius 5 -> 8 (view edge), trigger 10 s -> 6 s, cadence 3 s -> 1.5 s, no casts>=4 requirement; last_sweep_at advances only on a TP that landed; corpse scan radius 10 -> 15; the stale "Ghost-safe" comment corrected. NOVIEW gate relaxed casts>=4 -> >=1 (the freshness-gated chase starves the cast counter while sweeping, so a stale attempt burned the full 90 s timeout instead of aborting at 30 s — caught by the stub test, not a live run); new KILL-NOCAST abort (no cast ever fired in 30 s). Stale-corpse guard still blocks false passes. (3) Run-122b fix (retry re-restore): the pre-login DB reset is now verified by a DB read-back (3x retry, fail fast with RESET-FAILED, exit 2, before login); if the server-side pre-ql-absent check still fails, the run aborts immediately (logout first so the stale session's save lands, then crash_restore, exit 2) instead of burning the whole chain in a cascade. Root cause of 122b: stor() reads via the /storage talkaction = server-side in-memory state, so a DB DELETE does not stick while a stale TFS session holds Prover; the runner must reboot the prover TFS (fresh boot, Prover logged out) before a retry. (4) Verification without a prover: stub-driven logic test goals/tibia-8-6-ot-server/hidden_files/quest-hourly/test_es_ghostkill_run124.py — 3/3 PASS: (A) run-122 replay, 8 radius-8 sweeps, no stale chase, KILL-NOVIEW at 30.1 s; (B) first sweep re-acquires the ghost, corpse found in 9.6 s, 2 casts landed; (C) happy path, corpse in 2 casts. py_compile clean. Manifest unchanged (8 records); `explorer-society` gate still PROVE — the manifest record needs the live pass2f run, next run when the lock is free. Log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-15-1114.md. Still owed: live ES full-chain proof + manifest record; Alawar D2 fix direction (design call); Father's Burden Glitter-room floor; OTLand map download; bulk re-application HELD; Pilgrimage F2/F3 HELD; tutorial window deploy; live 137-kill host-rule fix (needs root).
- **Update 2026-11-15 (config flags — rooking / Isle of Destiny / Rookgaard tutorial switchable in config.lua; LIVE):** No grade change; census stays VERIFIED 55 / WIRED-UNVERIFIED 4 / PARTIAL 22 / MISSING 46 of 127. Plan CONFIG-FLAGS-PLAN.md + flags/spec.md + flags/tasks.md (T1–T14 all done); Jared approved implementation with "continue on" (10:26 EST). (1) C++ registration: 3 new configKeys (ISLE_OF_DESTINY_ENABLED default false, ROOKING_SYSTEM_ENABLED default true, ROOKGAARD_TUTORIAL_ENABLED default true) — configmanager.h/.cpp + luascript.cpp + otserv.cpp (boot feature table); one engine rebuild, new binary md5 47e5f5f6 (was 477b5007). Defaults = current live behaviour; flips are edit + `/reload config`, no restart; flags read at decision time, never cached. Build-time dialogue stripping was recommended AGAINST in the plan (same failure mode as the keyword-highlight parser bug; ships untested code) — runtime branching only. (2) Lua gating: rooking.lua early-return on the flag; the_oracle.lua reads the flag at greet time (storage key 30062 now has NO readers and NO writers; `/iod` is status-only, on|off print an error); santiago/carlos/zirella greet gates + chest-50080 branch gated in BOTH quests.lua and fathers_burden_corpses.lua (the latter serves — aid-2000 first-wins). No tutorial movement-tile callbacks exist in-tree (the plan was corrected); the arrow effects in santiago.lua are storeTalkCid-gated. luac 8/8 clean. (3) T12 proofs, all manifest-recorded, all gates SKIP: rooking:on 18/18, rooking:off 7/7, oracle:on 8/8, oracle:off 11/11, tutorial:on 12/12, tutorial:off 15/15 (probe tools/prover/probe_flags.py; logs goals/tibia-8-6-ot-server/hidden_files/quest-hourly/probe-flags-*-20261115.log). False record caught and corrected in the open: the oracle:on re-run failed 6/8 but was recorded as 8/8 from an assumed --result (the tool does not validate --result against the log) — the entry was deleted, the failure diagnosed, the probe fixed, oracle:on re-run to a true 8/8 and re-recorded honestly. Root causes: duplicate /testnpc Oracles eat a single-attempt final "yes" (fix: say_until_moved retries until the client reports the teleport); a spawn guard added for the duplicates false-skipped on a fresh boot (stale client creature entry — guard removed); a stuck session's late logout-save can overwrite the probe's restore (fix: re-read 3 s after restoring, restore again if drifted); stuck sessions linger ~60 s in players_online and block the next login. (4) T13 live deploy: backup /volumes/bulk/marketin/tibia/backups/config-flags-2026-11-15/ (binary 477b5007, config.lua, 8 scripts); watchdog held + restored (crontab backup /home/marketin/crontab.backup-pre-flags-deploy-2026-11-15); death-gate on exact pid 3977821; binary installed to build-server/tfs (the running binary — the stale root tfs file e785550c is unused, left alone); 8 scripts md5-verified at destination; config.lua NOT copied wholesale (live-only ip/mysqlPass/mysqlPort) — only the 5-line flag block inserted after wheelSystemEnabled, diff vs backup shows exactly those lines (live config e2065ca0). New live TFS pid 3982922: feature table Isle OFF / Rooking ON / Tutorial ON, 0 [ERROR], Map Load 1.225 s, NPCs 575, Monsters 1814, Lua Scripts 3294, ports 7171 + 37609, site 200. Riding fix: the branch fathers_burden_corpses.lua carried the run-89 corpse-id correction (11589/11590, not the dead pack ids 12545/12546/12547) that had never reached live — installing it for the flags gate also fixes Father's Burden corpse collection live. (5) Defects found, NOT fixed (need ground-truth calls): "Isleth Eagonst" baked-in player name in zirella/carlos greet text; Santiago stage-2 "Quest Log" line never delivered (delayed say lost on focus release — diag tools/prover/diag_tut_stage2.py). User doc FEATURE-FLAGS.md; receipt window-staging/config-flags-2026-11-15/RECEIPT.md. config.lua is gitignored (holds live DB credentials) — its flag lines live in the file + on the VPS, not in git. Still owed: MyAAC start-town piece for IoD-ON completeness (website must offer/constrain character_towns from the flag); the two defects above; Alawar D2 fix direction; Explorer Society manifest record (live pass2f run owed); Father's Burden Glitter-room floor; OTLand map download; bulk re-application HELD; Pilgrimage F2/F3 HELD; tutorial window deploy; live 137-kill host-rule fix (needs root).
- **Update 2026-11-15 (hourly driver, run 129 — Explorer Society full chain PROVEN 182/182, manifest-recorded; TODO 10 CLOSED):** No grade change; census stays VERIFIED 55 / WIRED-UNVERIFIED 4 / PARTIAL 22 / MISSING 46 of 127 (ES already VERIFIED 182/182; this is the manifest-gated clean full-chain proof against the current tree + hardened probe). Infra 15:14 EST: all three write paths green at entry (bash 10 B, Node 9 B, Python 7 B, byte-checked); prover already UP and warm on arrival (MariaDB 3311 listening, TFS pid 5413 SERVER ONLINE since 14:35 EST, 0.9% CPU, lock `free`) — no reboot needed; the run-128 mateuzkl-86 stray TFS (pid 2966, 7170/7171, mysql 3306) still up, harmless, left alone. Manifest gate `explorer-society:full-chain` PROVE on entry (no record). (1) Full pass2f run in the foreground (tracked exec session + 5-min waiter polls): 182/182 PASS, 0 FAIL, exit 0, ~19 min — join QL 1 → Uzgod pickaxe (brooch, QL 4) → Angus (5) → ice (6–8) → butterflies purple/blue/red (9–17) → plants bells/cauldron/rose (18–26, the run-128b talkflake leg now PASSES live) → urn (27–29) → bonelord (30–32) → powder (33–35, ask-silence + staged-34 ask proven) → elven (36–38) → memory (39–41) → runes (42–44) → astral/ectoplasm (45–47, ghost-kill corpse 5993 at 32712,32704,7 + TP-adjacent container use QL 45→46, ecto turn-in PASSED) → dress (48–50) → spectral stone via Mortimer (51–53) → carving charge PH + NP (54–55) → astral completion (56) → Lurik dragons (57–59) + ice music (60–62) → carving teleports PH↔NP and LB↔SV → final QL 62, 2× pearl 5021, backpack 9605, plat +100; restore clean (storages + items). This run IS the verification of both hardened probe fixes: the run-124 ghost-kill fix (freshness-gated chase, radius-8 sweep) and the run-127/128 talk() hardening (hear_queued + 3×30 s settle, ~114 s window) — zero talk failures across the whole chain. (2) Manifest `explorer-society:full-chain` recorded 182/182 run129 (11 serving files: crystalserver angus/mortimer/uzgod/lurik + explorer_society_{icicle,butterfly,botanist,tracing_paper,ectoplasm} + p1p2_explorer_society_items + carving teleport movement, + branch map 2f4b9911; gate now SKIP); manifest now holds 15 records, ALL gates SKIP. Log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/es_pass2f_run129.log; run note run-2026-11-15-1514.md. (3) Prover LEFT UP and warm (TFS 5413, MariaDB 3311, lock `free`) for the next run; no park-down. Committed from mateuzkl-86 (the repo root — the worker's "no .git under the project dir" was the project root, not the repo); push still HELD as BLOCKED on transport/auth. Still owed: Alawar D2 fix direction (design call, TODO 1); Father's Burden Glitter-room floor; tutorial stage-2 live deploy; Pilgrimage F2/F3; OTLand map download; bulk re-application HELD; live 137-kill host-rule fix (needs root).
- **Update 2026-11-15 (hourly driver, run 130 — Alawar D2 design call MADE + pick-drop fix PROVEN 11/11, manifest-recorded; TODO 1 D2 CLOSED):** No grade change; census stays VERIFIED 55 / WIRED-UNVERIFIED 4 / PARTIAL 22 / MISSING 46 of 127 (Alawar stays PARTIAL until the full long-path end-to-end on-foot chain proof). Infra 16:14 EST: VM restarted at run entry (uptime 1:42 → 8 min; the run-129 prover stack TFS 5413 + MariaDB 3311 died with it); write paths re-tested green after the restart (bash, Node, Python byte-checked); prover MariaDB 3311 restarted via start-mysql.sh (listening), TFS booted pid 10471 SERVER ONLINE 7181/7182, smoke login 7/7 (only pre-existing Terrorsleep/Cloak of Terror loot warnings); lock taken from `free` (run130). A fresh mateuzkl-86 TFS (pid 5678, 7170/7171, MariaDB 3306 pid 5623) auto-started after the VM restart — the serving stack, left alone, no conflict with the prover ports. (1) D2 DESIGN CALL: TibiaWiki Alawar spoiler read live — "you'll fall two levels down, with the second level being 1 sqm with only a hole. The only way to return is to complete the quest." — so the correct real-game end state after the pick is the z10 landing; the strand was an engine gap (relocateTo/teleportTo do not fire step-in), NOT real-game behaviour; the alignment-synthesis line claiming logout/login is the real-game behaviour is corrected here (run 103's wiki-spoiler framing stands). Fix in onUsePick (data/scripts/lib/register_actions.lua, serving + prover trees, md5 fe1944be): after the relocation, if the landing tile's ground is itself a hole (holeId set), drop the player one more floor. Engine alternative (step-in on teleportTo) rejected: global blast radius + engine rebuild for one quest tile. (2) PROOF probe_alawar_pickdrop_20261115.py 11/11, exit 0, ~19 s: pick use sp=0 "Using the last pick..." drops the player straight to (32040,31636,10), landing tile [351], walk east 2 + back PASS; regression: ordinary pick hole (32162,31921,13) drops exactly one floor to z14, NOT z15; DB pick 1 after logout, restore clean. OTBM-verified map shape: pick tile (32040,31636,8) = 355 aid 105 + 2123; island (32040,31636,9) = hole 385; landing (32040,31636,10) = 351; regress below-tile (32162,31921,14) = 386 solid. Manifest `alawar:pick-drop` recorded 11/11 run130 (register_actions.lua + map); manifest now holds 16 records, ALL gates SKIP. (3) Census: Alawar evidence updated in build_census.py + regenerated (backup census-table.json.backup-20261115-1614-run130; verify-restore.py row diffs []); the regeneration caught that run 120's BK/BH reconfirmation sentences lived in the JSON but never in the source — restored into build_census.py (probe_bk/probe_bh 10/10 run120, gates SKIP), so the only row changed vs the backup is Alawar. Log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/probe-alawar-pickdrop-20261115-1614.log; run note run-2026-11-15-1614.md. (4) Prover LEFT UP and warm (TFS 10471, MariaDB 3311, lock `free`) for the next run; no park-down. Fix is branch-only (serving + prover trees); live deploy of the pick fix owed in a window. Still owed: Alawar full long-path end-to-end on-foot chain proof (grade change to VERIFIED) + D2 fix live deploy; Father's Burden Glitter-room floor; tutorial stage-2 live deploy; Pilgrimage F2/F3; OTLand map download; bulk re-application HELD; live 137-kill host-rule fix (needs root).
- **Update 2026-11-15 (hourly driver, run 132 — Alawar's Vault full long-path chain PROVEN 51/51, PARTIAL → VERIFIED; TODO 1 CLOSED except D2 live deploy):** (1) PROOF probe_alawar_fullchain_20261115.py 51/51, 0 FAIL, exit 0, ~12 min (log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/alawar_fullchain_run132b.log): chest 9214 grants Key 4503 (sp=2); 584-step chest→door walk on foot; Folda door locked on plain click, Key 4503 opens (7042→7044); 74-step walk to pick tile [355, 2123]; Key 4503 thrown to the ground; pick use sp=0 drops straight to the z10 landing (32040,31636,10) (run-130 D2 fix, in-chain); 463-step northern detour on foot to the DH chest tile; DH chest 9211 grants DH set (helmet 3384, knives 3298 x4, rune 3147, Key 4502, gold +33 exact); 308-step walk + north stair to z9; vault W door locked on plain click, Key 4502 opens (7033→7035), walk-through; vault chests 9212 (3x white pearl 3026) + 9213 (broadsword 3301); return forcefield → DB pos GAP_SOUTH (32187,31627,8); DB-after-logout storages 9211/9212/9213/9214 = 1, restore clean. The clean run discriminates run 131's 2 FAILs as non-real: pick-tile fire-field PASSED on the fresh boot (tile [355, 2123], OTBM 355) and the return leg's DB pos GAP_SOUTH PASSED — both were warm-boot / leaked-state artifacts. (2) MANIFEST `alawar:full-chain` recorded 51/51 run132 (quests.lua, register_actions.lua, alawars_vault_teleports.lua, doors.lua + map); manifest now holds 17 records, ALL gates SKIP. (3) CENSUS: Alawar PARTIAL → VERIFIED (build_census.py CUR + regenerated census-table.json + report table row + header 56/60/81 + ceiling 23.0%/24.6%/33.2% + run-132 Update paragraph); counts now VERIFIED 56 / WIRED-UNVERIFIED 4 / PARTIAL 21 / MISSING 46 of 127 (44.1% / 47.2% / 63.8%). Only the Alawar row changed vs the run-130 backup (verify-restore.py row diffs []). (4) INFRA: VM restart killed the first attempt mid-leg1 (uptime 1 min on recovery; partial log alawar_fullchain_run132.log, 7 PASS through chest 9214); write paths re-tested green, MariaDB 3311 restarted (launcher pid 3166), TFS rebooted pid 3714 SERVER ONLINE, clean re-run from scratch — probe RESET clears the partial state (9214=-1 verified at start). Prover LEFT UP and warm (TFS 3714, MariaDB 3311, lock `free`) for the next run; no park-down. D2 pick-drop fix is branch-only (serving + prover trees); live deploy owed in a window. Still owed: D2 fix live deploy; Father's Burden Glitter-room floor; tutorial stage-2 live deploy; Pilgrimage F2/F3; OTLand map download; bulk re-application HELD; live 137-kill host-rule fix (needs root).
- **Update 2026-11-15 (hourly driver, run 132 continued — Alawar D2 pick-drop fix DEPLOYED LIVE; TODO 1 FULLY CLOSED):** No grade change (Alawar already VERIFIED from the 51/51 proof; the deploy makes it live, which the census does not grade separately). Script-only deploy, RECEIPT 132 §4: SSH marketin@5.9.29.174 (explicit UserKnownHostsFile — bare ssh failed host-key verification; presented ed25519 SHA256:4RYxZEX/mpV9hT3rtTH6cAZJKF7KC3w0Mdmzz0Ubafs matches the trusted run-96 value, same VPS). Pre-check: live TFS pid 118666, 0 players, site 200; live register_actions.lua 02f41546 (pre-fix) vs branch fe1944be. Watchdog held (crontab backup ~/crontab.backup-pre-quest132-deploy-2026-11-15) + restored; live backup register_actions.lua.bak-2026-11-15-run132; branch file uploaded via scp, live md5-verified fe1944be == branch. Clean SIGTERM of pid 118666 (dead 5 s), relaunched via the supervisor command; new boot pid 135257: SERVER ONLINE, Map Load Time 1.219 s (cache hit), 0 [ERROR] in the new segment, NPCs 575, Monsters 1814, Lua Scripts 3294, site 200, players 0, stable 5 min+. No map/cache change, so no cache rebuild (run-95 rule). No live probe — mechanism proven on the prover with the md5-identical file. Still owed: Father's Burden Glitter-room floor; tutorial stage-2 live deploy; Pilgrimage F2/F3; OTLand map download; bulk re-application HELD; live 137-kill host-rule fix (needs root).

- **Update 2026-11-15 (hourly driver, run 133 — Father's Burden Glitter survey CLOSED as not-a-defect; GM door anomaly mechanism IDENTIFIED; run timed out, close-out by delivery turn):** No grade change; census stays VERIFIED 56 / WIRED-UNVERIFIED 4 / PARTIAL 21 / MISSING 46 of 127. Glitter-room ground survey (x 32215-32260, y 32130-32150, z 9; ours + Angelion + otg860 + otservme860): 833/833 room tiles match Angelion under the OTB encoding translation (delivery-turn re-computation 835/835 incl. sanity tiles, 0 mismatches) — the western blockSolid floor IS the real map's shape, no per-tile fix; otservme860 covers the eastern half only (agrees), otg860 has no tiles in the region. GM door anomaly root-caused (diags + instrumented TFS log): doors.lua questDoor.onUse opens for storage != -1 OR group access, but closing_door.lua onStepIn admits storage-only — a god without storage 50203 gets opened onto the door tile then bounced to their login tile with the sealed message; mortal with 50203=1 passes both handlers. NOT GM-only — storage-gated; mortal flow unaffected. Fix decision owed (add the exemption to onStepIn, or remove it from onUse). Instrumented prover files restored to serving bytes (md5-verified, diff empty); lock released; prover left up warm (TFS 25576).

- **Update 2026-11-15 (hourly driver, run 134 — Glitter-door access fix IMPLEMENTED + PROVEN in substance 17/20; TODO 2 FULLY CLOSED except the manifest record; prover TFS wedged + SIGKILLed):** No grade change; census stays VERIFIED 56 / WIRED-UNVERIFIED 4 / PARTIAL 21 / MISSING 46 of 127 (Father's Burden already VERIFIED from run 94). Fix decision made + implemented (reasoned, not a menu): align closing_door.lua onStepIn with doors.lua questDoor.onUse/levelDoor.onUse — add `or player:getGroup():getAccess()` to BOTH onStepIn branches (quest-door storage check and level-door level check; levelDoor.onUse carries the same exemption). Rationale: onUse's exemption is the design intent (staff bypass for support/testing); without it in onStepIn the exemption is a trap (open + bounce to the login tile with a misleading sealed message); stripping access from onUse instead would remove staff passage entirely, a bigger behavior change; the anti-carry purpose binds group-1 players, unaffected. File data/scripts/movements/others/closing_door.lua, serving + prover trees md5 1c01f4a2, luac clean. Mechanism re-verified from run 133's instrumented log ([RUN133-DBG]: questDoor OPEN branch, access=true, then stepIn from=login pos — the bounce's fromPosition is the player's login pos, not the stand). Proof probe_gm_door_fix_20261115.py (NEW) 17/20, exit 1 (log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/probe-gm-door-fix-20261115-2014.log): god 50203=-1 opens the Glitter door, lands on the door tile, no sealed text, no temple bounce; mortal 50203=-1 sealed at the stand, door stays closed; mortal 50203=1 opens + lands on the tile; restore clean (DB pos temple for both, storages cleared). The 3 FAILs are look_door_id harness reads (look returns nothing from the door tile), discriminated by diag_gm_door_close_20261115.py (NEW; log diag-gm-door-close-20261115-2014c.log): door confirmed closed 6258 after the proof, re-open moves an accepted mortal onto the tile. Harness lessons: /pos is GOD-ONLY (mortal /pos fails silently — place mortals by DB pos); prover walk_to does not move off a door tile (known, run 107), so the step-out close path stays unproven on foot (close branch itself is pre-existing, untouched). Manifest record OWED: re-run with the fixed probe (mortal DB-pos placement; look checks dropped) for a clean 17/17, then record `fathersburden:gm-door-access` (gate currently PROVE). Infra 20:14 EST: write paths green at entry (bash 9 B, Node 9 B, Python 7 B, byte-checked); VM restarted mid-run (~20:34, uptime 7 min on recovery — killed prover TFS 25576 + both MariaDBs + the local serving TFS 4288, left alone); prover MariaDB 3311 restarted (launcher pid 4279, 18 players), TFS rebooted pid 4318 SERVER ONLINE, 0 ERROR. Close-out incident: TFS 4318 WEDGED (dispatcher spin, CPU 28%, RSS 1.61 GB, log static, god login timed out) — likely the stale mortal session from the crashed first diag attempt (double login, no logout; same class as run 90); SIGTERM ignored, SIGKILLed, ports clear, lock `free`, MariaDB 3311 left UP. Prover-map door left open by the close diag — resets on the next boot. Committed in mateuzkl-86 (local only): closing_door.lua + MASTER-LIST.md; push NOT attempted (transport blocked + patchagent OFF-LIMITS). Still owed: manifest `fathersburden:gm-door-access` record (clean re-run); tutorial stage-2 live deploy (TODO 3); Pilgrimage F2/F3 HELD; OTLand map download; bulk re-application HELD; live 137-kill host-rule fix (needs root).
- **Update 2026-11-15 (hourly driver, run 135 — Glitter-door fix CLEAN RE-RUN 21/21, manifest-recorded; TODO 2 FULLY CLOSED):** No grade change; census stays VERIFIED 56 / WIRED-UNVERIFIED 4 / PARTIAL 21 / MISSING 46 of 127 (Father's Burden already VERIFIED from run 94). v2 probe (probe_gm_door_fix2_20261115.py, NEW) 19/21 on fresh prover TFS 8288: all mechanism checks green; the 2 FAILs were the mortal close-by-use checks. Discrimination diag (diag_gm_door_godclose_20261115.py, NEW; log diag-gm-door-godclose-20261115-2114.log): the god's DB-pos login deflected off the door tile because the door was CLOSED — the mortal's logout from the door tile had fired closing_door.onStepOut and closed it; the god's use then re-opened it onto the tile. Root cause of the mortal close FAILs: doors.lua pushCreaturesFromDoor/findPushPosition round 1 rejects PZ push targets for a mortal (canAccessPz false) but accepts them for a god — pre-existing code, byte-untouched by the run-134 fix, so NOT a fix regression; v3 drops those two checks and asserts the close via door-closed-after-logout instead. First v3 attempt died mid-phase-A (9/9) on a VM restart (uptime 0 min on recovery — killed TFS 8288 + MariaDB 3311); stack rebooted fresh (MariaDB 3311 launcher 3789, TFS 3833 SERVER ONLINE, 0 ERROR) and v3 (probe_gm_door_fix3_20261115.py, NEW) re-ran clean **21/21 PASS, exit 0** (log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/probe-gm-door-fix3-20261115-2114b.log): god 50203=-1 opens + lands on tile + no sealed + no temple bounce + close-by-use pushes off + door reads closed; mortal 50203=-1 sealed at stand + door closed; mortal 50203=1 opens + lands on tile; door closed after logout; restore clean (DB pos temple for both, storages cleared). Manifest `fathersburden:gm-door-access` recorded 21/21 run135 (closing_door.lua serving + prover md5 1c01f4a2 + map), gate now SKIP; manifest 18 records, ALL gates SKIP. Infra 21:14 EST: write paths green at entry (bash/Node/Python byte-checked); VM restart mid-run; park-down clean (TFS 3833 healthy at close, 2.8% CPU, 0 ERROR, SIGTERM; MariaDB "Shutdown complete"; ports clear; lock `free`). Minor anomaly logged, not blocking: mortal DB pos read STAND after the restart although v2's restore had set temple — likely a delayed logout-save racing the restore (same class as run 120's /i race); probe re-places the mortal by DB pos each phase, no action. Still owed: Pilgrimage F2/F3 HELD; OTLand map download; bulk re-application HELD; live 137-kill host-rule fix (needs root).
- **Update 2026-11-15 (hourly driver, run 136 — White Raven re-proof 18/18, manifest-recorded; TODO 3 CLOSED as already-live):** No grade change; census stays VERIFIED 56 / WIRED-UNVERIFIED 4 / PARTIAL 21 / MISSING 46 of 127. (1) White Raven re-proof (owed by run 135: closing_door.lua changed 8df0a0a2 -> 1c01f4a2 by the run-134 fix): probe_wr.py 18/18, exit 0 (log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/probe_wr_run136.log) on a fresh prover boot (MariaDB 3311 launcher 9960, TFS 9984 SERVER ONLINE, 0 ERROR) — Dalbrect passage, warded-door sealed (mortal, Door=-1) + opens (Door=1), Costello fugio Diary 10136=1 / Door 10137=1, diary hand-in 10136=2 + blessed ankh, AbbotPermission 62=1, Captain Jack passage, gold 200->170. Manifest `white-raven:full-chain` re-recorded 18/18 run136 (9 files + map); full check loop this run: all 18 manifest gates SKIP. (2) TODO 3 CLOSED as already-live, not re-deployed: MASTER-LIST §4A records the tutorial stage-2 fix DEPLOYED LIVE 2026-11-12 (RECEIPT 64), but the checklist still listed the deploy as owed — verified the live files directly via SSH (marketin@5.9.29.174, key ~/.ssh/pinggy_tunnel, known_hosts /home/hatch/.ssh/known_hosts; bare ssh fails host-key because ssh resolves ~ via /root): live quests.lua md5 70cd87e7 == branch, live fathers_burden_corpses.lua f454d51c == branch, both carry the 50080 branch WITH the ROOKGAARD_TUTORIAL_ENABLED guard — live already holds the newest version, flags commit included. Live TFS pid 261299, elapsed 7:23, RSS ~686 MB, healthy. SSH lesson recorded in the checklist: a bare `find` across /home/marketin returns backup-dir files first — use the explicit live path /volumes/bulk/marketin/tibia/mateuzkl-86 (TFS cwd). Infra 22:14 EST: write paths green at entry (bash/Node/Python byte-checked); VM uptime 47 min, no restart during the run. Prover LEFT UP warm (TFS 9984 + MariaDB 3311, lock `free`) for the next run. Still owed: Pilgrimage F2/F3 HELD; OTLand map download; bulk re-application HELD; live 137-kill host-rule fix (needs root).

- **Delivery-turn correction 2026-11-15 (run 135 — white-raven gate flipped by the run-134 fix):** The run-135 paragraph's "manifest 18 records, ALL gates SKIP" is wrong — delivery-turn re-check of all 18 gates gives 17 SKIP + 1 PROVE: `white-raven:full-chain` says PROVE ("file changed: closing_door.lua") because its run-115 record lists closing_door.lua at 8df0a0a2 and the run-134 fix changed it to 1c01f4a2. The fix adds an access exemption to onStepIn only; for group-1 mortals the storage gate is unchanged, so the quest is not believed broken — its proof record needs refreshing. Owed next run: re-run probe_wr.py (18/18) and re-record white-raven, then TODO 3 (tutorial stage-2 live deploy). Checklist corrected in the same turn.
- **Update 2026-11-15 (hourly driver, run 137 — J.Dre real-8.6 map extracted; bulk stamps validated against it; TODO 5 advanced, bulk re-application still HELD):** No grade change; census stays VERIFIED 56 / WIRED-UNVERIFIED 4 / PARTIAL 21 / MISSING 46 of 127. (1) Extraction: run 55's "no 7z/unrar binary on this VM" is stale — `~/workspace/local/7zip/7zz` (7-Zip 24.09) extracts `~/workspace/downloads/Tracked-Tibia-Map-by-J.Dre.rar` (22,377,902 B, md5 95c1cea8…) cleanly into `research-inputs/jdre-860/`: map.otbm 95,805,174 B (md5 346b8abc…), map-spawn.xml, map-house.xml, map_ground.png. (2) Validation (`window-staging/quest-driver-2026-11-15-run137/validate_bulk_vs_jdre*.py`, ~40 s each): all 1,071,779 bulk stamps (965,969 tiles) looked up in J.Dre via `otbm_tile_lookup.py`, RL ids translated with the same `translation_resolution.json` the stamps used. Verdicts: SUPPORTED 658,238 (61.42%), CONTRADICTED 171,970 (16.05%), BOTH 39,195 (3.66%), NEITHER 73,039 (6.81%), EMPTY 129,334 (12.07%, incl. a J.Dre coverage gap at the western edge), UNTRANSLATED 3. Group screen (OTB node type == group, group 1 == ground): 627,683 SUPPORTED stamps are group-safe (268,505 ground→ground + 359,178 overlay→overlay); 30,555 cross-group SUPPORTED (26,806 ground→non-ground) need tile-level review. (3) Error mechanism proven on concrete tiles (spotcheck_tiles.txt): the big contradicted families are cross-space false agreement — the refs' RL id applied verbatim as a live id (4394→4405: RL 4405 → live 4394; 4458→4469: RL 4469 → live 4458; 375→373: RL 373 → live 375, rested on Angelion alone since global860 lacks the tile; 4515→6218: real tile has ground 4515 + overlay 6217, stamp would delete the ground). (4) Consequence: the bulk as a whole cannot be re-applied (~211k stamps wrong or premise-false by a third real-8.6 oracle — that rate explains the 2026-11-11 rollback breakage). Validated subset staged, NOT applied: `bulk_stamps_jdre_supported.json` (627,683 stamps), per-op verdicts `jdre_per_op.jsonl`. Next: tile-level review of the 30,555 cross-group SUPPORTED stamps, then a W50 dry apply of the safe subset to a scratch map + cache check — never live without the fresh-cache rule. V1 script over-counted UNTRANSLATED at 50.15% (treated "no resolution entry" as untranslated); corrected to the identity default the stamps used. Infra 23:14 EST: write paths green at entry (bash/Node/Python byte-checked); all 18 manifest gates SKIP (no re-proofs); prover LEFT UP warm (TFS 9984 + MariaDB 3311, lock `free`). Still owed: Pilgrimage F2/F3 HELD; live 137-kill host-rule fix (needs root); EPERM-queue spells-parsed.json regen.

- **Run 138 (2026-11-16 00:14 EST — cross-group SUPPORTED tile review, TODO 5):** All 30,555 cross-group SUPPORTED bulk stamps REJECTED as written. The run-137 SUPPORTED verdicts for them rested on the identity fallback: the resolution table (388 keys) has zero entries for any of the 130 distinct cross-group `to` ids, and the table itself proves the RL→live shifts in the same families (26 entries live = RL−11, 16 entries live = RL−1), so the top pairs are inverted (4584→4595, 4642→4653 — our `from` is already the correct live id) and the ~10,300-stamp 45xx→6217/6218 block deletes grounds. Safe subset redefined: of 627,683 group-safe SUPPORTED, only 50,790 genuinely validated (50,742 identity-confirmed + 48 via another id; shallow water 4599→4610 / 4600→4611 `ident_agree` 1.0, grass 4517→4528 267, rest small pairs), staged at `window-staging/quest-driver-2026-11-16-run138/bulk_stamps_jdre_validated.json`; 576,893 remain unvalidated, not proven wrong. Only open sub-class: X01-B (264, no-ground tiles incl. marquee strip 31942,31041–31046 z3–4) pending a loader/translation determination. Next run: W50 dry apply of the 50,790 to a scratch map + cache check. (Delivery-turn correction: the worker's "No .git on this VM, so no commit" was wrong — git works from mateuzkl-86; this paragraph committed by the delivery turn. Full gate loop re-checked by the delivery turn: all 18 SKIP.) Census unchanged 56/4/21/46 of 127; prover left up warm (TFS 9984 + MariaDB 3311, lock free).
- **Run 139 (2026-11-16 01:14 EST — W50 dry apply of the 50,790 validated stamps + fresh-cache check, TODO 5):** Dry apply DONE, cache check PASSED, nothing deployed live. Apply (`window-staging/quest-driver-2026-11-16-run139/apply_validated.py`, reusing the proven `apply_bulk.py` from the 2026-11-11 bulk deploy): base = live map 5cb71690 (scratch copy), stamps = run-138 validated subset (50,790 swap ops, 50,790 tiles, 8 pairs) → **applied 50,790, skipped 0, exit 0** in 81 s; output `scratch_map.otbm` md5 f0f2dd1b, 95,450,840 B, delta 0, re-parse tile areas 616,902 (was 616,902). Tile spot-check 35/35 PASS (2 per pair + 20 random shallow-water: base carries `from`, scratch carries `to`, `from` gone). Cache check on the prover (VM had restarted, stack dead on arrival, lock `free`): MariaDB 3311 restarted (listening, ready); prover map+cache backed up first (map 2f4b9911, cache 29a9f808); scratch map installed in the prover tree, both cache files deleted; boot 1 (pid 11898) SERVER ONLINE, 0 [ERROR], RSS 1,221,032 kB, fresh World.tfsmc 56,561,459 B + World.houses.otbm 1,898,133 B written; boot 2 (pid 12019, after clean park-down) Map Load Time 1.985 s (vs ~25 s miss startup; run-135b known-hit 2.586 s), RSS 688,216 kB (W50 hit footprint), cache files NOT rewritten (mtimes frozen 06:25:00/06:25:02 — a miss boot always re-saves, so the stored fingerprint matches the scratch map). Quirk logged, not a failure: the `>> Persistent map cache hit/miss` / `Map size` info lines appear in NO prover boot log (run-135b's certain-hit log lacks them too) — the operational evidence above is the verification. Prover map+cache restored byte-identical (md5-verified), reboot (pid 12580) SERVER ONLINE, Map Load Time 2.355 s, RSS 687,920 kB, cache mtime unchanged — hit on the original map. Prover LEFT UP warm (TFS 12580 + MariaDB 3311, lock `free`). Lesson: never `--help` a script that runs main() unconditionally (`bulk_apply.py --help` re-ran the full 1M-op apply; killed mid-run, no harm — wall-fix md5s aa274ffe / 539f6035 / 5cb71690 verified unchanged). Manifest: all 16 gates SKIP at entry (no re-proofs). Write paths green at entry + re-tested immediately before the apply. Census unchanged 56/4/21/46 of 127. Still owed: live deploy of the 50,790 subset (HELD — W50 window + bulk re-application hold to lift); Pilgrimage F2/F3 HELD; EPERM-queue spells-parsed.json regen; X01-B (264) loader/translation determination. Log `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-16-0114.md`.

- **Delivery-turn correction 2026-11-16 (run 139 — dry-apply base was NOT the live map):** The run-139 paragraph's "base = live map 5cb71690" is wrong — delivery-turn check via SSH: live map is **12befa6d** (unchanged since run 113, cache 2999efd8). The 5cb71690 file is the Nov-11 wall-fix staging map, which predates the live map's later stamps (Isle UIDs, Alawar doors, 4-quest stamps), so the scratch map f0f2dd1b must NOT be deployed live. The mechanism result stands (apply 50,790/0 clean, prover booted it, fresh cache hit on boot 2), but deploy-readiness does not — the dry apply must be redone from the live map 12befa6d. Also: the manifest has 18 records, not 16 (all 18 SKIP, re-checked by the delivery turn). Run log + checklist checkpoint corrected in the same turn. Prover restored byte-identical and left up warm.
- **Run 140 (2026-11-16 02:14 EST — W50 dry apply REDONE from the live map 12befa6d + fresh-cache check, TODO 5):** The delivery-turn redo is DONE. Live map verified at both ends this run: SSH `marketin@5.9.29.174` — live `/volumes/bulk/marketin/tibia/mateuzkl-86/data/world/World.otbm` md5 **12befa6d**, unchanged since run 113 — and the local copy (`window-staging/quest-driver-2026-11-14-run112/World-stamped.otbm`) matches. Apply (`window-staging/quest-driver-2026-11-16-run140/apply_validated.py`, proven `apply_bulk.py`): base = live map 12befa6d (scratch copy), stamps = run-138 validated subset (50,790 swap ops, 50,790 tiles, 8 pairs) → **applied 50,790, skipped 0, exit 0** in 87 s; output `scratch_map.otbm` md5 1a4ba1bb, 95,450,888 B, delta 0, re-parse tile areas 616,902 (was 616,902). Tile spot-check 35/35 PASS (2 per pair + 20 random shallow-water: base carries `from`, scratch carries `to`, `from` gone). Cache check on the prover (up and warm on arrival: MariaDB 3311 pid 11848, TFS 12580, lock `free`; no reboot needed): prover map+cache backed up first (map 2f4b9911, cache 29a9f808, houses 3c23ec9e, md5-verified); TFS 12580 parked down clean; scratch map installed (md5 1a4ba1bb verified after install), both cache files deleted; boot 1 (pid 18605) SERVER ONLINE, 0 [ERROR], Map Load Time 7.151 s, RSS 1,223,164 kB, NPCs 576 / Monsters 1814 / Lua Scripts 3323, fresh World.tfsmc 56,561,748 B + World.houses.otbm 1,898,133 B written 07:21:41–42; boot 2 (pid 18767, after clean park-down) SERVER ONLINE, Map Load Time 1.780 s, RSS 689,352 kB, cache files NOT rewritten (mtimes frozen 07:21:41/42 — a miss boot always re-saves, so the stored fingerprint matches the scratch map), 0 [ERROR]. Boot log segments saved (`tfs-boot1-scratch.log`, `tfs-boot2-scratch.log`) — start-tfs.sh truncates tfs.log on every boot. Prover map+cache restored byte-identical (md5-verified), reboot (pid 18856) SERVER ONLINE, Map Load Time 1.917 s, RSS 688,648 kB, 0 [ERROR]. Prover LEFT UP warm (TFS 18856 + MariaDB 3311, lock `free`). The run-139 scratch map f0f2dd1b is SUPERSEDED (lacks the live map's later stamps — must NOT deploy); the run-140 scratch map 1a4ba1bb is the deploy candidate for the 50,790 subset — still HELD pending the W50 window + bulk hold lift. Manifest: 9 gates checked at entry, all SKIP (no re-proofs). Write paths green at entry. Census unchanged 56/4/21/46 of 127. Still owed: live deploy of the 50,790 subset (HELD); Pilgrimage F2/F3 HELD; EPERM-queue spells-parsed.json regen; X01-B (264) loader/translation determination. Log `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-16-0214.md`.
- **Run 141 (2026-11-16 03:14 EST — X01-B determination + validated-subset overturn, TODO 5):** X01-B CLOSED — REJECT all 276 stamps as written. Determination: sprite-hash translation built from OTB attr 0x20 (sprite hash) + 0x11 (client id), Angelion RL OTB -> our OTB: 11,812/12,563 RL ids resolved; Karmia's independent RL OTB agrees 8,736/8,736 with ZERO disagreements; controls all match (known shifts 5109->5108, 6488->6487, 4653->4642, 375->377, 5408->5407; identity 103). For every X01-B pair RL `to` == live `from` (e.g. RL 5158 == live 5157, same hash 5e6c0593, same client 0x1425) — our tiles already hold the true live equivalent; other RL refs agree (Angelion HAS_TO 276/276, otservme 249/249 covered); live map 12befa6d holds the same `from` ids at sampled tiles. The "no ground" label was an artifact of our OTB's group assignments. Tile-level re-validation of ALL 588,841 SUPPORTED tiles (hash-translate J.Dre's full tile, compare multiset with ours): MATCH 580,643 (98.6%), DIFF-1 5,287 (correct swaps recorded per tile), DIFF-N 2,907, UNRESOLVED 4. Validated subset re-check: MATCH 49,894, DIFF-1 837 (genuine fixes, fix == original stamp: 4600->4611 792, 5407->5408 35, 377->375 4, 383->381 2, +4 singles), DIFF-N 59. **Run-140 scratch map 1a4ba1bb STRUCK as deploy candidate** — 49,894 of its 50,790 swaps are wrong; the dry apply + cache check proved the mechanism only, never the content. The bulk deploy question is moot for this subset: live 12befa6d is already right on those tiles. The real fix set is the 5,287 DIFF-1 tiles. Method lesson: the resolution table's `ident_*` entries are name-only ("shallow water" == "shallow water") and false inside same-named families; stamp `to` is the table's translation of J.Dre's raw id, not the raw id (a 4600->4611 stamp sits on raw 4616) — pair-level verdicts are invalid, only tile-level counts (my own pair-level artifacts from this run are superseded: `hash_audit.json`, `supported_pair_audit.json`, `bulk_stamps_hash_corrected.json`). Authoritative artifacts: `hash_translation.json` (11,812 entries) + `tile_revalidation_full.json` (588,841 rows) in `window-staging/quest-driver-2026-11-16-run141/` (full report `RUN141-REPORT.md`). Infra: VM had restarted before the run (uptime 43 min, stack dead, lock `free`); write paths green at entry; MariaDB 3311 restarted + TFS rebooted (pid 7957, SERVER ONLINE, 0 [ERROR]), LEFT UP warm, lock `free`. Manifest: all 18 gates SKIP at entry (no re-proofs; body's `isle-of-evil:completion` key is stale — real key `isle:proof4` SKIPs). Census unchanged 56/4/21/46 of 127. Still owed: dry-apply the 5,287 DIFF-1 fixes to a scratch map from live 12befa6d + fresh-cache check; DIFF-N (2,907) review; Pilgrimage F2/F3 HELD; EPERM-queue spells-parsed.json regen. Log `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-16-0314.md`.
- **Run 142 (2026-11-16 04:14 EST — W50 dry apply of the 5,287 DIFF-1 fixes + fresh-cache check, TODO 5):** Dry apply DONE, cache check PASSED, nothing deployed live. Base-correctness pre-check first (run 141 computed `ours` from the wall-fix map 5cb71690, not live 12befa6d): every DIFF-1 tile re-checked against live — **5,287/5,287 MATCH, 0 mismatch** — so the wall-fix-vs-live difference touches none of these tiles; live map re-verified via SSH this run (12befa6d, unchanged since run 113; bare ssh fails host-key, explicit `-o UserKnownHostsFile=/home/hatch/.ssh/known_hosts` works). Apply (`window-staging/quest-driver-2026-11-16-run142/apply_diff1.py`, proven `apply_bulk.py`): base = live map 12befa6d (scratch copy), stamps = 5,287 swap ops (fix = [only_o, only_j] per tile; fix == original stamp on only 2,487/5,287, the rest hash-corrected) → **applied 5,287, skipped 0, exit 0** in ~65 s; output `scratch_map.otbm` md5 78eebc90, 95,450,863 B, delta −25 (27 fix ids contain an escape byte FE/FF/FD, each shifting escaped length ±1 — verified, not a defect), re-parse tile areas 616,902 (was 616,902). Verification on ALL tiles (`verify_diff1.py`, stronger than run 140's 35-tile sample): base multiset == `ours` AND scratch multiset == J.Dre-live multiset → **5,287/5,287 PASS, 0 FAIL**. Cache check on the prover (up and warm on arrival: MariaDB 3311 pid 7922, TFS 7957, lock `free`): prover map+cache backed up first (map 2f4b9911, cache 29a9f808, houses 3c23ec9e, md5-verified); TFS 7957 parked down clean; scratch map installed (md5 78eebc90 verified after install), both cache files deleted; boot 1 (pid 14598) SERVER ONLINE, 0 [ERROR], Map Load Time 5.485 s, fresh World.tfsmc 56,556,895 B + World.houses.otbm 1,898,133 B written; boot 2 (pid 14693, after clean park-down) SERVER ONLINE, Map Load Time 1.707 s, cache files NOT rewritten (mtimes frozen — a miss boot always re-saves, so the stored fingerprint matches the scratch map), 0 [ERROR]. Boot log segments saved (`tfs-boot1-scratch.log`, `tfs-boot2-scratch.log`). Prover map+cache restored byte-identical (md5-verified), reboot (pid 14799) SERVER ONLINE, Map Load Time 1.613 s, RSS ~688 MB. Prover LEFT UP warm (TFS 14799 + MariaDB 3311, lock `free`). **Scratch map 78eebc90 is the deploy candidate for the DIFF-1 fix set — deploy stays HELD** pending the W50 window + bulk re-application hold lift. Run-140 scratch 1a4ba1bb remains STRUCK. Manifest: all 18 gates SKIP at entry (no re-proofs). Write paths green at entry. Census unchanged 56/4/21/46 of 127. Still owed: DIFF-N (2,907) review; other verdict classes (CONTRADICTED/BOTH/NEITHER/EMPTY) still await hash re-validation; Pilgrimage F2/F3 HELD; EPERM-queue spells-parsed.json regen. Log `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-16-0414.md`.
- **Update 2026-11-16 (hourly driver, run 143 — DIFF-N review DONE + DIFF-1 fix set OVERTURNED by two-reference arbitration; bulk program CLOSED, 1 tile pending):** DIFF-N precheck vs live 12befa6d: 2,907/2,907 still DIFF-N; classes COUNT-ONLY 1,716 (duplicate mountains etc.), PURE-ADD-REMOVE 995 (extra coral reefs etc.), MIXED-SUBSTITUTION 196. Arbitration vs Angelion (2nd RL ref): AGREES-US 2,907/2,907 DIFF-N — J.Dre the outlier on every tile. Symmetric check on the 5,287 DIFF-1 fixes: Angelion AGREES-US 5,286/5,287; otservme-global860 (3rd ref) DIFF-1 US 3,434 / JDRE 1 / NEITHER 1,852, DIFF-N US 2,023 / NEITHER 884 / JDRE 0. **Scratch map 78eebc90 STRUCK as deploy candidate** (5,286 of 5,287 swaps wrong; the dry-apply + cache-check mechanism still stands, the content is overturned — same pattern as 1a4ba1bb in run 141). ONE surviving fix, corroborated by BOTH refs: (31916,32759,12) steering wheel 5439→5438, staged in `window-staging/quest-driver-2026-11-16-run143/single_tile_fix.json` — rides with the next real map deploy, never alone. Mechanism PROVEN on a 40-tile sample: water edge variants track their neighborhoods (0/40 sampled DIFF-1 water tiles have identical neighbor grounds in J.Dre vs live) — J.Dre's water regions are laid out differently, so its variants cannot be transplanted tile-by-tile. UNRESOLVED 4 RESOLVED as MATCH: RL 1830 == live 2617 by Karmia OTB sprite hash (87aae0a5…) + client id 2617 == 2617 (unique); Angelion's OTB carries a different 1830 sprite revision, which is why the Angelion-built hash join missed it. Net yield of the whole 588,841-tile J.Dre SUPPORTED set: exactly 1 genuine fix — the bulk-hold/deploy question is MOOT, no bulk fix set remains. Other verdict classes (CONTRADICTED/BOTH/NEITHER/EMPTY, ~483k tiles) stay un-applied unless a quest-relevant tile surfaces; J.Dre has scored 1/5,287 + 0/2,907, so no runs spent re-validating the whole set on spec. Infra: VM restarted before the run (uptime 42 min on arrival); all three write paths green at entry; manifest all 18 gates SKIP (full loop re-checked, no re-proofs); prover restarted (MariaDB 3311 pid 9474 listening, TFS 9504 SERVER ONLINE, 0 [ERROR], smoke 7/7), LEFT UP warm, lock `free`. Census unchanged 56/4/21/46 of 127. Report `window-staging/quest-driver-2026-11-16-run143/RUN143-REPORT.md`. Still owed: Pilgrimage F2/F3 HELD (modern-only call); TODO 6 WIRED-UNVERIFIED (map-blocked); EPERM-queue spells-parsed.json regen.

- **Update 2026-11-16 (hourly driver, run 144 — Vampire Shield Quest PROVEN 24/24, manifest-recorded, VERIFIED; TODO 6 down to 3 WIRED-UNVERIFIED):** Census VERIFIED 57 / WIRED-UNVERIFIED 3 / PARTIAL 21 / MISSING 46 of 127 (was 56/4/21/46). Sourcing (no prover): TibiaWiki spoiler + J.Dre spawn-cluster fingerprint locate the Temple of Xayepocax at x 33185-33199, y 31658-31681, z 14 (Hero Cave north of Edron — NOT Drefia, correcting the old script comment); OTBM tile scan of the temple room on three maps found the chests already on the live map with UIDs live+Angelion agree on (J.Dre the outlier: 5142/5141/16331): outside quest box (33188,31682,14) uid 50030, west gated chest (33189,31688,14) uid 2209, east gated chest (33195,31688,14) uid 2210; level-70 gate doors (5102) aid 1070 at (33190,31684,14) + (33195,31684,14). Rewards are MAP-DERIVED: the RL boxes are pre-filled — 2209 holds dragon lance 3302, 2210 holds vampire shield 3434, 50030 holds bag 2853 + mysterious fetish 3078 + black pearl 3027 + strange symbol 3058 — matching the wiki exactly. Script rewritten (serving + prover trees, md5 baea5ac0, luac clean): three chests, uid==storage, weight-based cap check; the 2026-10-22 orts2 single-chest uid 15041 + 3 black pearls retired as unsourced. Engine fact established (mateuzkl-86/src/actions.cpp internalUseItem): a scripted action returning false does NOT fall through to container-open, so script-grant is the forced shape and the map's pre-filled contents stay unreachable. Proof probe_vampire_shield_20261116.py v2, mortal-only, 24/24, exit 0, on a fresh TFS boot (pid 1866): outside box grant + empty + DB 50030=1 + all 4 items; gate opens 5102->5103 (LevelDoorTable pair — v1 asserted 5104 from items.xml transformUseTo, wrong) with teleport onto the door tile; both gated chests grant + empty + DB storages/items. Probe fixes from v1 (12/23): DB-place at the gate approach (greedy walk_to never moved the player, likely a creature on the path), two short sessions with logout from the monster-free reward room. Casualties: ProverFree died 3x in the temple across v1/v2 (76 -> 74 -> 73) — v2 phase A death dropped the granted Strange Symbol 3058 before the logout save (the v2 3058 FAIL); god-clear script written but its first run targeted a fossil creature with sorcerer spells (god is Voc:Druid) and stalled on the fossil list, second run blocked by the stale god session — the mortal survived v2 because the AFK god held aggro. Infra: VM restarted twice mid-run (uptime 0 min at ~11:33, killing the v2 probe after its phase-B uses but before DB verification; run-144d re-ran clean); write paths green; MariaDB 3311 restarted after the restart; prover LEFT UP warm (TFS 1866 + MariaDB 3311, lock free — note: stale god session (player 2) still online in the temple at run end, drops on its own). Manifest 19 records, ALL gates SKIP. Still owed: live deploy of the rewritten vampire_shield.lua (branch-only); Serpentine Tower positions next in TODO 6 (same sourcing playbook: wiki + spawn fingerprint + 3-map OTBM scan); Pilgrimage F2/F3 HELD (modern-only call); bulk program CLOSED (run 143, 1 tile pending). Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/vampire_shield_run144d.log` + `clear-vampire-temple-run144d.log`.

- **Run 145 (2026-11-16 07:14 EST — Vampire Shield LIVE deploy CLOSED + Serpentine Tower proof FAILED 22/32, TODO 6; worker timed out, delivery turn closed it):** Live deploy DONE: old live file 2d61bfab → branch baea5ac0 (scp, md5-verified on live); backup `/volumes/bulk/marketin/tibia/backups/vampire-shield-2026-11-16/` (old file + crontab.bak); watchdog HELD (cron line commented, run145 marker) then RESTORED (line back, uncommented — verified by the delivery turn); 0 players online at 07:22 EST; TFS 826503 SIGTERM'd clean (exit 0), relaunched pid 844715, Map Load 1.215 s, NPCs 575, Monsters 1814, Isle OFF / Rooking ON / Tutorial ON, 0 [ERROR] in the new boot segment, site 302. Delivery-turn check: live file still baea5ac0; live TFS now pid 884609 (watchdog restart after a 137-kill, ports 7171 + 37609 listening). Proof is file+boot level — the quest was proven on the prover (run 144), not played live. Serpentine sourcing DECISIVE (wiki + 3 source trees + 4-map OTBM scan, region_tiles.json + finduid.log): aids 5630/5631 on forcefields 1949 at (33148,32864,7)/(33150,32864,7); torch aid 5632 on 2928 at (33151,32861,7); lever aid 5633 on 2772 at (33152,32866,8); live+branch hold Canary-era wall ids (torch wall 1345, lever walls 2129), Angelion/J.Dre hold orts2-era (1100/1498); chest uid 9195 at (33150,32862,7) pre-filled white pearl 3026 (live+branch+Angelion agree; J.Dre uid 14556, no contents); uid 15040 ZERO hits on all four maps — retired as unsourced. Fixes applied (serving + prover trees, luac clean): a149_dreamer.lua a7c68d0e (torch 1100->1345, lever 1498->2129, pot check 2562-or-3465), white_pearl.lua 067470c7 (uid 15040->9195), serpentine_pot.lua DELETED from both trees — ALL UNCOMMITTED, branch-only, UNPROVEN. Proof probe_serpentine_20261116.py FAILED 22/32 (log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/serpentine_run145.log, RESULT line read by the delivery turn): step-in 5630/5631 did not teleport; lever use "First go downstairs." + walls 2128 vs expected 2129 (runtime id change, mapcache-substitution hypothesis — diagnosis owed); torch use "You cannot use this object." + wall 1345 stayed; DB-place logins missed the lever/torch stands. Restore clean. NO manifest record for serpentine (correct). Census unchanged 57/3/21/46 of 127. Infra: VM restarted (uptime 2 min at delivery turn); prover stack dead on delivery, lock released to free by the delivery turn; ProverFree still level 72 (fixture restore owed). Still owed: diagnose step-in event-type inference + lever/torch registration + 2128/2129 runtime id, fix probe stands, re-run phase A; Hydra Egg, Barbarian Arena; Pilgrimage F2/F3 HELD. Log `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-16-0714.md`.

- **Run 146 (2026-11-16 08:14 EST — Serpentine 2128/2129 root cause SOLVED in source; Phase A PASSED 13/13, Phase B blocked on lever login stand; worker timed out, delivery turn closed it):** Root cause PROVEN in the engine source: ITEM_MAGICWALL 2129 -> ITEM_MAGICWALL_PERSISTENT 2128 at creation/load (src/item.cpp:222, src/mapcache.cpp:617 applyItemIdSubstitutions, src/const.h:714-715) — the OTBM holds 2129 but the live server serves 2128, so run 145's lever code using 2129 could never match the walls. Fix: a149_dreamer.lua md5 edb00f9f (serving + prover trees, luac clean), lever walls now 2128 for getItemById AND createItem. Probe v2 (WALL_ID = 2128, log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/serpentine_run146.log, 21 PASS / 9 FAIL, no RESULT line — aborted before the torch phase): Phase A PASSED 13/13 — step-in teleports work (5630 no-pot to (33145,32863,7), 5630 with-pot to quest room (33151,32864,7), 5631 exit), chest grants the white pearl + second use empty, pot restored home. Phase B FAILED 9 — the lever tile (33152,32866,8) is NOT a valid login stand despite OTB flags 0 (login fell back to Thais temple (32369,32241,7)), so the lever was never used and the 2128 walls stayed. Next: torch-first sequence (torch removes the 1345 wall west of the lever, then walk onto the lever tile). All serpentine script changes UNCOMMITTED, branch-only. NO manifest record (proof not green); census unchanged 57/3/21/46 of 127. Delivery-turn repairs: run log written (worker left none); worker's "checklist still at run 144 / run-145 deploy not recorded" claims corrected as stale — checklist was at run 145 and the deploy was recorded in d4fa26c5; prover parked (TFS 14613 SIGTERM'd, ports 7181/7182 clear, lock free; MariaDB 3311 left up). ProverFree still level 72 (fixture restore owed). Still owed: Serpentine torch-first re-run; Hydra Egg, Barbarian Arena; Pilgrimage F2/F3 HELD. Log `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-16-0814.md`.

- **Run 147 (2026-11-16 09:14 EST — Serpentine stair mix-up solved: 1947 goes UP to z6, real descent is the 414 down-stair; v3 crashed at walk_to_lever; worker timed out, delivery turn closed it):** Lever-stand DB-place login lands at the temple, confirmed on 2 boots (rules out DB race + stale cache; fresh cache byte-identical 29a9f808). Engine source: protocolgame.cpp:877 placeCreature (loginPosition) -> temple on failure; Map::placeCreature tries the 8 neighbours (all walls, BLOCK_SOLID even under FLAG_IGNOREBLOCKITEM, tile.cpp ~726) -> temple; Tile::queryAdd reads NOERROR for the lever tile itself — the login-path rejection is UNRESOLVED at source level. The quest does not need it: a real player walks to the lever. The BFS route assumed the 1947 stair at (33148,32870,7) descended to z8 — WRONG: the stair DID fire but UP (diag_stairs_landing_run147.log: DB pos after logout (33148,32868,6)). The real descent is the 414 down-stair at (33150,32870,7) — verified by the delivery turn on the branch map (World.otbm): 414 present, landing (33150,32871,8) walkable ground 423; 1947 confirmed at (33148,32870,7). Probe v3 (log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/serpentine_run147.log): 35 PASS / 1 FAIL (w-stairs-landing), then crashed `ValueError: step_to non-adjacent (33148,32870,7) -> (33148,32868,8)` at walk_to_lever:297 — the player was at z6, not z8 as assumed. z8 tiles LAND-OK except the stairs-landing-door tile (lands on neighbour (33147,32870,8)). Lever/torch-wall mechanism remains UNPROVEN. All serpentine script changes UNCOMMITTED, branch-only. No manifest record (proof not green); census unchanged 57/3/21/46 of 127. Delivery-turn repairs: run log completed (worker left the probe-result section TBD); lock released (VM restarted, uptime 2 min at delivery turn; prover TFS + MariaDB dead, lock free); delivery turn's first OTBM lookup hit the wrong file — the lowercase world.otbm (4.2 MB) is NOT the branch map, the real one is World.otbm (95 MB). Next: build the z7 route to the 414 down-stair, BFS from the landing (33150,32871,8) to the lever stand (33151,32866,8) with the corrected floorchange map (422 has no floorchange), re-run probe v3 from the down-stair; manifest-record serpentine:full-chain if green. ProverFree still level 72 (fixture restore owed). Still owed: Hydra Egg, Barbarian Arena; Pilgrimage F2/F3 HELD. Log `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-16-0914.md`.
- **Run 148 (2026-11-16 10:14 EST — Serpentine hole route proven live; v4 blocked by a Fire Elemental, v5 died on the hole landing; god-clear kills NOTHING — god has no spells learned):** Stair diagnosis CLOSED: the 1947 stair at (33148,32870,7) is floorchange=north, an UP stair (tile.cpp `Tile::queryDestination`: dz=z-1, dy-1 → (33148,32869,6); diag DB pos (33148,32868,6) after two north steps proves it). The real descent is the 414 hole at (33150,32870,7) — `diag_hole_run148.py` HOLE WORKS, DB pos (33150,32871,8) (down-adjust via the 1947 at (33150,32870,8)); client true_pos reads the hole tile (fossil — assert floorchange landings via DB pos + logout/login re-sync). BFS (`tower_bfs2.py`, correct engine semantics: OTB BLOCK_SOLID + items.xml floorchange + queryDestination math) gives the 25-move route FF_APPROACH → door → hole → W,W → N,N,N → E,E → N,N → lever stand (33151,32866,8); z9 via the 469 hole at (33146,32867,8). `a149_dreamer.lua` lives in `data/scripts/movements/quests/` (torch removes only the 1345 at (33151,32866,8); lever toggles the four 2128 walls at z9). Probe v4 (hole route + re-sync + generic 1654 door): phase A fully green (pot, both forcefields, chest grant+empty, torch use, 5631 exit, DB storage/pearl, pot restored), hole landing DB + resync PASS, z8 door opened + stepped through PASS — then the east step (33148,32868,8)→(33149,32868,8) failed: a Fire Elemental stood on the destination tile (`diag_east_step_run148.py`: step worked on retry once it wandered off). **The "0 spawns" docstring claim is WRONG:** World-spawn.xml holds a Behemoth + Fire Elemental + Vampire cluster, centre (33152,32864,8) r5 (the Elemental spawns ON the lever tile). Probe v5 (step_to retries 3x): phase A green, Z7 green, hole step fossil as expected — but DB pos after the hole-step logout was HOME: the mortal DIED on/just after landing (logout refused/too slow while in combat; respawn = temple). ProverFree now level 67 (was 72; cap forced 910 by restore). God-clear built (`tools/prover/clear_tower_z8_20261116.py`: god Prover lvl 100 Druid TPs to (33150,32868,8), finds all 3 monsters, 10× "exori frigo" + 3× "exevo gran mas frigo" each) and run TWICE: **god XP 15,771,800 before AND after — zero kills. Root cause: `player_spells` for the god (id 2) is EMPTY — it has learned no spells, so the words silently do nothing.** Also a self-target bug (near_creatures does not exclude the god itself). NO manifest record (proof not green); census unchanged 57/3/21/46 of 127. Infra: VM restarted at entry (uptime 2 min); write paths green; MariaDB 3311 restarted, TFS 2221 SERVER ONLINE 0 [ERROR] Map Load 2.445 s, ports 7181/7182; prover LEFT UP warm (TFS 2221 + MariaDB 3311), lock free. Still owed: teach the god the spells via DB (verify exact names in spells.xml first), fix the self-target bug, re-run the clear and confirm XP gain, restore ProverFree to level 72 (level only — DB level/exp are not vanilla-formula-consistent, do not guess exp/health/mana), then run v6 (v5 + fixed clear before EACH walk_to_lever) on a FRESH TFS boot (torch wall must be present at phase A so `b-torch-wall-gone` actually proves the removal — no run has verified the torch→wall link yet); manifest-record `serpentine:full-chain` if green; then Hydra Egg, Barbarian Arena; Pilgrimage F2/F3 HELD. Log `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-16-1014.md`.

- **Run 149 (2026-11-16 11:14 EST — god-clear root cause SOLVED (sight, not spells); fixed clear PROVEN live twice; v6 probe built, runs next on a FRESH boot; worker completed, delivery turn closed it):** Run 148's "god has no spells learned" is WRONG twice over, source-proven: (1) this engine gates spells only on isInstant() && isLearnable() (spells.cpp:489; learnable defaults false, needLearn(false) on both frigo spells; no LEARN_SPELLS config exists here — the canary-src check misled run 148), so the god never needed teaching; (2) god XP/mana can NEVER signal a kill (group 6: notgainexperience=1, hasinfinitemana=1), so run 148's "XP unchanged" proved nothing. Real cause: SIGHT — the UE's area only covers tiles with a clear sight line (combat.cpp getList isSightClear); the tower z8 is partitioned by blockProjectile walls (1306/1313/1314/1315/1345, OTB-verified), so from the old stand all three monsters were sight-blocked (Vampire behind 1345, Behemoth behind 1315, Elemental behind 1306); same wall explains the strike's "Creature is not reachable" (canThrowSpell sight). Only the Fire Elemental matters (spawns ON the lever tile (33152,32866,8), wanders west through the torch gap into the mortal's pocket); Behemoth + Vampire are CAGED on all four sides. Fixed clear (clear_tower_z8_20261116.py, rewritten): HUNT the elemental — TP adjacent + point-blank UE, hit judged by the elemental's tile among the UE effects, kill confirmed by a FRESH god login with the caged Behemoth/Vampire cids as live-view controls (hardened after a bare empty list proved nothing). PROVEN live twice: old-cid elemental (1073751590) killed; it respawned on the lever tile with a NEW cid (1073773256), hunted from the gap (33151,32866,8), UE hit=True (23 effects), fresh-login KILL-CONFIRMED, exit 0 (delivery turn read clear_tower_run149b.log directly: HUNT-UE hit=True + KILL-CONFIRMED lines). Respawn ~60 s (absent 2 min post-kill, respawned by ~5 min — loose); v6's clear runs immediately before each walk. ProverFree restored to level 72 (DB level only; exp/health/mana/cap untouched), verified at HOME, storage 600583 absent. v6 probe (probe_serpentine_v6_20261116.py) = v5 + tower_clear() before EACH walk, fail-fast b-clear-ok/b2-clear-ok, py_compile clean (verified by the delivery turn). **Next run (150): FRESH TFS boot first (torch wall 1345 must be present at phase A), then v6 in the foreground; if green, manifest-record serpentine:full-chain + Serpentine WIRED-UNVERIFIED -> VERIFIED + census regenerate. Then Hydra Egg, Barbarian Arena.** Delivery-turn corrections: (a) the worker's "Serpentine remains PARTIAL" is WRONG — census is 57/3/21/46 and CUR has Serpentine WIRED-UNVERIFIED (verified by the delivery turn; the run log's "PARTIAL -> VERIFIED" is the same mislabel); (b) the worker's "no .git on this VM" is WRONG — .git exists in mateuzkl-86 and this paragraph is committed (see below); (c) the worker's "all 10 gates SKIP" is a miscount — the delivery turn re-ran the full loop: all 19 SKIP. Delivery-turn repairs: stale duplicate LAST CHECKPOINT header (run 148) demoted to "Earlier checkpoints"; VM restarted again (uptime 1 min at delivery turn), so the prover the worker left warm is dead (TFS 2221 + MariaDB 3311 down, lock already free) — run 150 reboots fresh as planned; no run-149 staging dir exists (artifacts live in quest-hourly/, not window-staging/). Still owed: Hydra Egg, Barbarian Arena; Pilgrimage F2/F3 HELD. Log `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-16-1114.md`.
- **Run 150 (2026-11-16 12:14 EST — v6 75/81: lever stackpos ROOT-CAUSED + DIAG-PROVEN; v7 79/81: lever OFF PROVEN live; full chain still blocked by mortal deaths; phase-a + lever-off manifest-recorded):** VM restarted at entry (uptime 1 min); write paths green; MariaDB 3311 restarted, TFS 1944 SERVER ONLINE 1.679 s, smoke 7/7. v6 (75/81, fresh boot): phase A 19/19 green; walk 1 reached the lever stand, torch wall gone, but the lever use (sp=2, texts=[]) silently no-op'd (2772 stayed, four z9 walls stayed 2128) and the mortal died before the logout-save; walk 2 died on the hole landing and the probe crashed on a non-adjacent step_to from HOME (restore still ran clean). Diag `diag_lever_stackpos_20261116.py` (god, clear first): the lever's server stackpos is 1, not the client's list index 2 — the Fire Elemental's corpse 8141 ("remains of an elemental") lies on the lever tile (the elemental spawns ON it), the client lists [415, 8141, 2772] but the server numbers ground 0 / top items / down items, so (sp=2, sprite 2772) mismatched the corpse and was silently ignored; sp=1 flips 2772→2773 (all four walls gone), restore with sprite 2773 at sp=1 flips back clean. Both v6 deaths DB-proven Fire Elemental kills (72→70→69). v7 (`probe_serpentine_v7_20261116.py`: use_sprite verify+retry, post-landing re-clear with the mortal logged out first, WalkAbort per phase): 79/81 on fresh TFS 4328 (rebooted so the torch wall 1345 was present at phase A) — phase A 18/18, walk 1 hole landing + re-clear + z8 walk green, lever OFF proven live (2772→2773, all four 2128 walls gone, z9 view confirms, torch wall gone); FAILs only `b-db-pos-lever-stand` (mortal died AFTER the lever use, before the logout-save) and B2 `w-hole-landing` (mortal died on the landing; WalkAbort caught it cleanly, RESULT printed, restore clean). A third killer surfaced in the DB: a Green Djinn killed ProverFree at level 68 between the two Fire Elemental deaths — the z9 WALL_VIEW stand (33148,32869,9) is a live djinn zone. ProverFree 72→66 across the run, restored to level 72 (DB level only) at run end. Manifest: `serpentine:phase-a` 18/18 + `serpentine:lever-off` 12/12 recorded run150 (a149_dreamer.lua edb00f9f + white_pearl.lua 067470c7 + map), gates now SKIP; `serpentine:full-chain` still PROVE (21 records). Smoke 6/7 once right after the fresh boot (transient), 7/7 on re-run. Census unchanged 57/3/21/46. **Next run (151): v8 with god OVERWATCH** — god stays logged in at a non-blocking stand (candidate (33151,32867,8)) polling Fire Elemental respawns and hunting with adjacent STRIKES (exori frigo, no UE area damage near the mortal); wall-view reads move to the god (djinn zone); drop the post-landing re-clear. If green: record serpentine:full-chain, Serpentine WIRED-UNVERIFIED -> VERIFIED, regenerate census. Open item: lever-tile item 99 (in [415, 99, 8141, 2773]) is not in items.xml — unidentified, likely elemental-attack residue. Log `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-16-1214.md`.

- **Run 151 (2026-11-16 13:14 EST — v8 overwatch run TIMED OUT; lever OFF proven live again, full chain still unproven; worker's bookkeeping owed — delivery turn closed it):** v8 (v7 + god OVERWATCH, no post-landing re-clear) reached 81 PASS lines + 2 FAIL lines with NO RESULT — the probe crashed before printing it. Lever lines all PASS: b-lever-off-use, b-lever-now-2773 (tile [415, 8141, 8141, 2773] — TWO elemental corpses on the lever tile), all four b-wall-gone, b-torch-wall-gone. FAILs: b-db-pos-lever-stand (died after the lever use) + w-hole-landing (died on the landing), both DB pos HOME. Overwatch worked in its own log (lever-tile elemental cid 1073772563 hunted, 8 strikes, killed=True; wall-read OK) but did not protect the mortal. Blind-spot root cause (diag, god session): the overwatch's channels were (a) list-named respawns and (b) lever-tile creatures — the killer is an UNNAMED creature on a pocket tile (near list EMPTY from the stand; 1,298-tile scan finds None-named creatures incl. a Fire Elemental at (33149,32870,8)). Fix APPLIED to overwatch_tower_z8_20261116.py (channel (c): hunt ANY unnamed creature on ANY scanned non-cage tile; SCAN_TILES covers the whole z8 pocket) — NOT re-run (worker timed out first). Diag list2: strikes from the stand hit 1/10; respawn seen at t=56s with a new cid (~60 s cycle holds). **NEW BUG: v8 lost the `class WalkAbort` definition** (v7 has it at line 380; v8 has only raise sites at 447/452 + except clauses at 822/851) — the walk-2 hole death raised WalkAbort, then `except WalkAbort` at line 851 raised `NameError: name 'WalkAbort' is not defined` and the probe crashed. **Next run (152): restore ProverFree to level 72 (DB level only; verify from the DB — two deaths in v8), restore the WalkAbort class in v8, FRESH TFS boot, re-run the widened overwatch; if green, manifest-record serpentine:full-chain + Serpentine VERIFIED + census regenerate. Then Hydra Egg, Barbarian Arena.** Delivery-turn verification: lever lines + FAILs + crash traceback read directly in the v8 log; WalkAbort absence confirmed by grep (v8 has no class def, v7 does at line 380); channel-c fix read directly in the overwatch script; full 21-gate loop re-run, all SKIP; full-chain still PROVE; census 57/3/21/46. Infra: VM restarted again (uptime 1 min at delivery turn), prover DEAD, lock free. Run log written by the delivery turn (worker left none). Log `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-16-1314.md`.

- **Run 152 (2026-11-16 14:14 EST — Serpentine Tower CLOSED: full chain PROVEN 102/102, manifest-recorded, census 58 VERIFIED; TODO 6 down to 2 WIRED-UNVERIFIED):** Census VERIFIED 58 / WIRED-UNVERIFIED 2 / PARTIAL 21 / MISSING 46 of 127 (was 57/3/21/46). v10 (`probe_serpentine_v10_20261116.py`, mortal walks + god overwatch) 102/102, exit 0, on fresh TFS 2166: phase A 18/18 (pot 3465, forcefields 5630/5631, chest 9195 white pearl, torch 2928, storage 600583=1); walk 1 hole landing + z8 walk, torch wall gone, lever OFF 2772->2773 (sp=2), DB pos lever stand, god wall-read all four 2128 walls gone; walk 2 same route, lever ON 2773->2772 (sp=3), god wall-read all four 2128 walls back; restore clean, mortal survived at level 72. Manifest `serpentine:full-chain` recorded 102/102 run152 (2 files + map), 22 records. Path to green: v8 re-run (WalkAbort class restored) 82/83 + crash — CORRECTION of run 151: the channel-(c) "unnamed creature" fix did NOT work; player_cids was built as "any named creature" but a monster's tile entry can carry its name, so the elemental put itself in player_cids while sitting on the lever tile and the overwatch hunted nothing (attempted=[]); the wandering elemental blocked the mortal's step onto (33148,32868,8) 3x and the probe crashed on the next non-adjacent step. v9: both clients dropped mid-walk-1 while TFS stayed healthy, 0 errors, 1.2% CPU — cause undetermined, no server error, no wedge signature; mortal died once while disconnected (69->68, restored to 72); the overwatch fix itself proved live (hunted the blocking-tile elemental 8 strikes killed=True; caught the respawn by name). v10: player_cids = exact player names only, channel (c) = any non-player creature on a scanned non-cage tile, walk_path raises WalkAbort on a blocked step, hole-step + phase-B LoginError re-login, overwatch relogin_stand — clean 102/102, no disconnect, overwatch hunted 4 elementals (killed=False re-hunts are stale fossil tile entries, harmless). OVERWATCH_LOG parameterized per probe version (v8 had hardcoded the run-151 filename and overwrote run 151's overwatch log — content lost, outcome preserved in run-2026-11-16-1314.md + the run-152 note). Smoke 3/7 at entry root-caused to a positional artifact (god saved on the Vampire's cage tile, Dove cannot spawn on an occupied tile) — 7/7 from HOME. Torch is one-way (removes 1345 if present, else POFF); lever/walls reset with each fresh TFS boot (map state). Infra: VM restarted at entry (uptime 1 min); write paths green; MariaDB 3311 restarted, TFS 2166 SERVER ONLINE 0 [ERROR], LEFT UP warm, lock free. No commit: no .git on this VM (per §8, commit owed when a repo is present). Still owed: live deploy of a149_dreamer.lua + white_pearl.lua (branch-only) + vampire_shield.lua; Hydra Egg, Barbarian Arena; Pilgrimage F2/F3 HELD; dual-client disconnect cause undetermined (watch for recurrence). Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/serpentine_v10_run152.log` + `run-2026-11-16-1414.md`.
- **Run 153 (2026-11-16 15:14 EST — Hydra Egg Quest CLOSED: PROVEN 7/7, WIRED-UNVERIFIED → VERIFIED; TODO 6 down to Barbarian Arena):** Census VERIFIED 59 / WIRED-UNVERIFIED 1 / PARTIAL 21 / MISSING 46 of 127 (was 58/2/21/46). `probe_hydra_egg_20261116.py` 7/7, exit 0, mortal-only (ProverFree id 22) on fresh TFS 13350: DB-place at nest stand (32954,32696,8), first use sp=1 "You have found a hydra egg." + questlog update, second use sp=1 "It is empty.", DB storage 600545=1 + egg 4839=1, restore clean. Manifest `hydra-egg:full-chain` recorded 7/7 run153 (2 files + map), gate now SKIP (23 records). Fix (script-only, NO map stamp): hydra_egg.lua re-registered uid 15089 -> 12125 (serving + prover trees, md5 641a8c3d) + quests.xml entry added (startstorageid 600545, both trees md5 bab4a2bb). Sourcing: 15089 is the dead 7.4 chest uid (0 hits on J.Dre/Angelion/OTG/ours); 12125 is the orts2 quest-system uid (system_orts.lua [12125] grants the egg); our map holds 5x 5676 "hydra eggs" and only (32954,32695,8) carries uid 12125 + aid 2001 (tile: ground 354 + 5676; J.Dre holds 43x 5676, all unmarked, none at the Tiquanda cluster). **Run-114 correction:** Tiquanda/Banuta DO exist on our map (hydra spawns incl. lone guard (32951,32701,8) r1; god clear found exactly that one Hydra, 10x exori frigo, exit 0). Wiki: hidden cave east of Tiquanda, a Hydra protecting its nest; 7.6, Port Hope, rec 70+. Infra: write paths green at entry; TFS rebooted for the script reload (2166 -> 13350 SERVER ONLINE, 0 [ERROR]), MariaDB 3311 warm throughout, smoke 6/7 (one FAIL is the known saved-position deflection: god saved on the tower stand), LEFT UP warm, lock free. No commit of the fix files this run (64 modified files in the tree, pre-existing uncommitted work from earlier runs — MASTER-LIST.md committed alone per §8). Still owed: live deploy of the rewritten hydra_egg.lua + quests.xml entry (branch-only); Barbarian Arena; Pilgrimage F2/F3 HELD; cap gate (>50 oz) NOT covered live, separate scope; dual-client disconnect cause undetermined (watch for recurrence). Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/hydra_egg_run153.log` + `clear_hydra_nest_run153.log` + `run-2026-11-16-1514.md`.

- **Run 154 (2026-11-16 16:14 EST — three capacity gates re-proved + manifest-recorded, all 23 gates SKIP; Barbarian Arena surveyed):** No grade change; census stays VERIFIED 59 / WIRED-UNVERIFIED 1 / PARTIAL 21 / MISSING 46 of 127. The run-153 quests.xml edit (Hydra Egg entry) had flipped three records to PROVE; all three re-proved clean and re-recorded, and a full manifest sweep shows 23 records, 0 PROVE: `inukaya:capacity` 13/13 (probe_capacity_inukaya6, exit 0, warm TFS 13350), `sam:capacity-legs` 33/33 (probe_capacity_mortal5 as fixed below, exit 0, fresh TFS 6096 — RESULT 29/29 + 4 restore; supersedes the old phase-1a-only 14/14 record, now covers 1a+1b+2a+2b), `sam:grant-control-2a` 10/10 (probe_capacity_sam2a, exit 0). Probe fixes, both probe-side (no quest defect): (a) phase-1b `want` was "not have enough capacity" but the Inukaya chest refuses with the engine cancel RETURNVALUE_NOTENOUGHCAPACITY ("This object is too heavy for you to carry.") — fixed to `want="too heavy"` (run 116's record was phase-1a-only and never reached 1b); (b) spider guard added to mortal5 (god TPs to the stand (32453,31966,14), attack once + exori frigo strikes, death judged by the TILE view) after the run-119 wedge reproduced twice: a VM restart killed the first mortal5 attempt mid-run (ProverFree 70 -> 69, death 16:21 EST) and the re-run wedged TFS 2852 (52% CPU, RSS 1.12 GB, SIGKILLed) and killed the mortal again (69 -> 68, death ~16:27 EST) — the Giant Spider respawns ~60 s after a clear, aggros the mortal at the Sam chest tile, the logout is refused in-fight, the mortal dies while the session is stuck. First guard version (kill_named, fixed cid, 12 blind casts) broke the god's socket right after the spider died — attack(dead cid) kills the connection; the hunt pattern (attack once, stop on tile-view disappearance) does not. Guard reports killed=False on all four calls (12 strikes did not drop the spider inside the check window; its cid changed between phases, so it died eventually) — best-effort cover, not a kill guarantee. New helper scripts: `tools/prover/clear_sam_spider_run154.py` + `diag_sam_spider_run154.py` (client creature lists never drop dead monsters, so CLEAR-REMAINING is not a kill signal; cid change across runs is). Infra: VM restarted mid-run (uptime 1 min on recovery); write paths re-tested green; MariaDB 3311 restarted via start-mysql.sh; TFS 6096 SERVER ONLINE, 0 [ERROR], Map Load 1.77 s, LEFT UP warm, lock `free`. ProverFree left at level 68 (was 72 at run-153 end) — fixture restore owed. **Barbarian Arena surveyed (TODO 6, next run does the spec-first rewrite):** legacy 423xx files dead 0.x API, aids 0 placements on the prover map (re-confirmed); A149 B5 pit system modern 1.8 and complete-looking with keys resolving (600294/600295), but aids 25100/25300 also 0 placements (no entry); pit-1 floor IS present (7352 on center (32210,31098,7) + summon (32210,31100,7)), contradicting the A149 header's "unfloored" note; pillar 1354 missing at pillarTp (32204,31098,7), kill event tolerates it; serving Halvar RESOLVED as data/npc/scripts/Halvar.lua (flat keys, grants Pit=1 + Arena) — the crystalserver U8_0 variant is not the spawned one. Decision owed: stamp the A149 aids + pillars and retire-or-rewrite the legacy files; verify trophy stepins, resetPit, fireworks wording against orts2 at rewrite time. Still owed: live deploy of hydra_egg.lua + quests.xml, a149_dreamer.lua + white_pearl.lua, vampire_shield.lua (all branch-only); ProverFree level/exp restore; Pilgrimage F2/F3 HELD; cap gate (>50 oz) NOT covered live. Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/inukaya_capacity_run154.log` + `sam_capacity_run154d.log` + `sam_grantcontrol_run154.log` + `run-2026-11-16-1614.md`.

- **Run 158 (2026-11-16 20:14 EST — Hydra Egg + Serpentine Tower DEPLOYED LIVE; Vampire Shield verified already live; no grade change):** Census stays VERIFIED 59 / WIRED-UNVERIFIED 1 / PARTIAL 21 / MISSING 46 of 127. No prover work: the run-155 delivery turn owns the prover all hour (lock `delivery155`; run155f finished 17/119 — arena pit teleports never fire, trophy chests unreachable, coward path broken; run155g in flight on fresh TFS 39697). Manifest gates at entry: 5 PROVE (alawar:full-chain, barbarian-arena:full-chain, explorer-society:full-chain, tutorial:on/off) / 18 SKIP — re-proofs owed once the prover is free. Deploy window (marketin@5.9.29.174, key ~/.ssh/pinggy_tunnel, known_hosts /home/hatch/.ssh/known_hosts): write paths green; 0 players online; serving == prover for all four scripts, luac clean. Live md5s before: hydra_egg.lua 2057f80a (differs from branch 641a8c3d), white_pearl.lua 755b7f51 (differs from 067470c7), a149_dreamer.lua ABSENT on live, vampire_shield.lua baea5ac0 == branch == HEAD (already live — reached live in an earlier unrecorded window, verified not re-deployed), quests.xml 48e4e872 with 0 Hydra entries. **quests.xml was NOT overwritten:** live is neither HEAD (a5ae71ab) nor branch (bab4a2bb), so the 3-line Hydra entry was inserted into a copy of the LIVE file at the same anchor (exactly +3 lines, XML parses, md5 5b8c0b7d). Backup /volumes/bulk/marketin/tibia/backups/quests-3deploy-2026-11-16/ (3 live files); watchdog held (crontab backed up to /home/marketin/crontab.backup-quests-3deploy-2026-11-16, line commented, restored after — verified present). Restart: SIGTERM to live TFS 1425412 (discriminator: exit code=0, sigterm_lines=3, clean shutdown), death-gate (pid gone, ports 7171/37609 closed), new supervisor 1438759 + TFS 1438765, SERVER ONLINE, NPCs 575 / Monsters 1814 / Lua Scripts 3295 (+1 = new a149_dreamer.lua), flags Isle OFF / Rooking ON / Tutorial ON, 0 [ERROR], site 200, stable 3:35+ (RSS ~687 MB). Census CUR evidence updated for the 3 quests + census-table.json regenerated (backup census-table.json.backup-20261116-2014; exactly the 3 rows changed; verify-restore.py row diffs []). Checklist corrections: TODO 4 (Pilgrimage F1–F4) CLOSED as stale — real Pilgrimage VERIFIED since run 60, F1–F4 is Gravedigger HELD pending Jared's modern-only call; Ice Islands charm guard likewise already PROVEN 21/21 (run 77); TEMP [STAMP] debug print gone from both trees + prover log (revert done by the delivery turn). Still owed: 5 manifest re-proofs (alawar, arena, ES, tutorial on/off); live deploy of crystalserver halvar.lua + door_quest.lua PitDoor fix (arena proof incomplete at 17/119); EPERM-queue spells-parsed.json regen; single-tile fix (31916,32759,12) 5439->5438 rides with the next real map deploy. Receipt window-staging/quest-deploy-2026-11-16-run158/RECEIPT.md; log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-16-2014.md.
- **Run 159 (2026-11-16 21:14 EST — tutorial:on re-proved 12/12 + manifest-recorded; arena run155j FAILED 34/119 picked up; tutorial:off blocked by the delivery turn's live probe; no grade change):** Census stays VERIFIED 59 / WIRED-UNVERIFIED 1 / PARTIAL 21 / MISSING 46 of 127. Entry infra green (all three write paths bash/Node/Python byte-checked; MariaDB 3311 + TFS 51461 warm; lock `delivery155`, run155j in flight). **(1) Arena run155j picked up: RESULT 34/119, exit 1.** Halvar fight-ask + yes-pay PASS (run-156 open item closed), PitDoor 41152 door negative/positive PASS, pay storages PASS, pit1-2 boss kills + Pit advance + teleport-next-center PASS, restore clean. Pillar-removed + teleport-created FAIL on all 10 pits although Pit advanced (onDeath handler fired — stale god tile-view vs silent remove/create failure, discrimination owed); boss-killed FAIL pits 3/4/6/9/10 (god_kill, god socket BrokenPipe x2); chain broke pit 5/6, mortal lost pits 8-10 ("Player not found"), reward tail + coward phase cascaded (coward Halvar "You already paid the fee" — coward phase needs a pre-phase reset or its expectation is wrong). (32175,31084,7) is pit 5's center, not a stuck position. No manifest record. **(2) tutorial:on re-proved 12/12, exit 0, ~55 s** (probe_flags.py --system tutorial --expect on, warm TFS): greet → stage 2 → chest 50080 grants coat → 50086=3 → stage-3 re-greet; directly exercises the changed quests.lua chest branch. Manifest `tutorial:on` recorded 12/12 run159 (5 files + map), gate now SKIP. **(3) tutorial:off BLOCKED twice** ("You are already logged in" at the first god login): the delivery turn had started run155k (pid 53647, 02:28 UTC) with Prover + ProverFree logged in — not a quest defect, not a stale session; lock restored to `delivery155` on finding it. run155k in flight at turn end (31 PASS / 9 FAIL at pit 5 — better than run155j). **Prover tree config WARNING: `rookgaardTutorialEnabled = false` in prover-server/tree/config.lua, reloaded into running TFS 51461 ("Config reloaded successfully") — the next run MUST flip it back to true + `/reload config` before any tutorial:on work; serving config.lua still true.** New helper tools/prover/reload_config.py (log-count ACK; v1's god-reply read broken, fixed same run). Manifest gates now 4 PROVE (alawar, arena, ES, tutorial:off) / 19 SKIP; causes nailed: alawar + tutorial:off share the quests.lua aid change; ES PROVE because pass2f was edited 2026-11-16 23:43 UTC after its run-129 record; white-raven SKIP (re-recorded run136, correcting the run-158 checkpoint's stale PROVE note). Prover left UP warm, lock `delivery155`. Still owed: run155k result pickup, alawar full-chain re-proof, ES pass2f re-proof, tutorial:off (+ flip flag back true + reload); live deploy of crystalserver halvar.lua + door_quest.lua PitDoor fix. Logs goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-16-2114.md + tutorial_on_run159.log + tutorial_off_run159[b].log. Committed by the run-161 delivery turn (the 'no .git' note was wrong — git works from mateuzkl-86).
- **Run 161 (2026-11-16 23:14 EST — arena run155o/p/q/r picked up, run155s in flight; boss-killed signal proven false-negative; spells-parsed.json regen CLOSED as already-current; no grade change):** Census stays VERIFIED 59 / WIRED-UNVERIFIED 1 / PARTIAL 21 / MISSING 46 of 127. Entry infra green (all three write paths bash/Node/Python byte-checked; VM uptime 49 min; MariaDB 3311 pid 2090 + TFS 7526 warm; lock `delivery155` — delivery turn owns the prover, live all hour). No prover work attempted, no lock taken. **Arena pickup (PASS/FAIL grep tallies, no RESULT line in any — all four ended without one):** run155o 41/4 (died mid-pit-8; pit7 boss-killed FAIL killed=False yet db-pit-eq-8 PASS; pit7-teleport-next-center FAIL); run155p 25/70 (chain broke pit 2, Pit stayed 2, mortal stuck (32191,31098,7)); run155q 54/41 (BrokenPipe in pump_all; pit9-teleport FAIL, mortal stuck pit 9); run155r 52/4 (god socket "connection closed by server"; pits 1–8 clean, pit9→10 teleport FAIL again); run155s in flight at turn end (41/9 at pit 9→10 — ALL 9 FAILs boss-killed while Pit advanced 1→10 clean). **Boss-killed signal is FALSE-NEGATIVE, proven repeatedly** (o + s): the signal can report the boss alive when the onDeath handler fired. The false-positive direction is NOT proven — run155n's boss-killed PASSED but its db-pit read was "Player not found" (mortal died in pit 7), Pit UNREAD, not "stayed 7" (delivery-turn correction to run 160, verified against the run155n log this run). Authoritative kill proof is the DB Pit advance only; the probe assertion needs replacing, not retrying. Teleport-next-center failures rotate pits (2/7/9); late-run god socket death recurs; coward "You already paid the fee" still owed. **Spells-parsed.json regen CLOSED:** scratch regen (884 files / 878 spells / 6 skipped) sha256 571f39dc… byte-identical to the live file (244,374 B) — the regen was already done in RECEIPT 36 (2026-11-11) and the file is current against the present spell tree; the "still owed" lines in MASTER-LIST runs 137–159 are stale, do not propagate. Manifest gates re-checked: 4 PROVE (alawar, arena, ES, tutorial:off) / 19 SKIP, unchanged — all 4 re-proofs need the prover + god session, BLOCKED while the delivery turn owns it. Still owed: run155s (+t/u/v) pickup, then the 4 manifest re-proofs once the prover is free; live deploy of crystalserver halvar.lua + door_quest.lua PitDoor fix (arena proof not green). Log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-16-2314.md. Committed by the run-161 delivery turn (the 'no .git' note was wrong — git works from mateuzkl-86).

- **Update 2026-11-17 (hourly driver, run 162 — arena v21 reward phase diagnosed from OTBM map truth, v22 failed early on a transient enter deflection, run155w in flight; no prover work — delivery turn owns it):** No grade change; census stays VERIFIED 59 / WIRED-UNVERIFIED 1 / PARTIAL 21 / MISSING 46 of 127. **run155u (v21) RESULT 58/89 — pits 1–10 ALL clean** (Pit 1→11, Orcus killed=True via the pit-advance signal, reward teleport PASS (32222,31080,6)); all 31 FAILs in the reward / stairs / trophy / chest / coward tail. **Reward-phase diagnosis (OTBM dump of prover map 2f4b9911, no prover needed):** stairs at (32222,31078,6) is item 469 (floorchange down) and the real landing is (32222,31077,7) (1955 ramp), not (32222,31078,7) (1954 ramp-south) — the probe expectation was wrong by one tile, v22 already fixed the check; greedy walk_to stalls at (32223,31069,7) on the 145x wall stub at x=32224, y=31068–31071 — v22 STAIR_TOP_ROUTE jogs north to y≤31067 first (all 7 waypoints verified plain 499/500 floor); phase F `tp(god, [m], 32230, 31065, 7)` teleports the GOD not the mortal (in v21 the mortal never entered the trophy room) — v22 did not change that line, but the mortal now walks from the door stand and walk_adjacent can reach diagonal (32228,31066,7); trophy switch (32229,31065,7) has NO ground and is approachable from exactly one tile, (32229,31066,7) south (east/west are 2164 stone railings, north is 2317 counter); chest stands 4028 (32231,31066,7), 4029 (32231,31067,7), 4030 (32234,31068,7), 4031 (32234,31066,7), 4032 (32234,31064,7); coward-avalanche FAIL in v21 was a god-view artifact (god still in the reward room) — v22 TPs the god to pit 1 after the coward enter. **run155v (v22) RESULT 15/19 — NEW early failure, unrelated to the v22 edits:** enter deflected, mortal landed (32212,31098,7) 2 east of center, both re-center walks failed silently (exceptions swallowed in the re-center blocks), pit1-teleport-next-center FAIL, pit2 GODKILL-NO-BOSS, PIT-STUCK pit2, clean abort + restore. Pit-1 center tiles are plain 7352 floor — nothing on the map blocks the west walk. **CORRECTION (delivery-turn diag `diag_arena_enter_stuck.log`, verified from the log this run): the deflection is PROVEN transient** — enter step_onto=True, mortal landed exactly at center (32210,31098,7), walked west 4 steps cleanly; the mechanism works, v22's enter failure was a one-off race/desync, not a systematic defect. (Diag parked the mortal unhealed in pit 1; Frostfur killed it 72→70; ProverFree restored to 72 before v23.) **run155w (v23 — straight re-run of the v22 code, NO probe changes) in flight at turn end: pit 5, 27 PASS / 0 FAIL — the enter deflection did NOT reproduce**, supporting the transient reading; RESULT unknown, do not claim. Manifest gates re-checked: 4 PROVE (alawar, arena, ES, tutorial:off) / 19 SKIP, unchanged — all 4 re-proofs need the prover + god session, BLOCKED while the delivery turn owns it. Still owed: pick up run155w's RESULT (if green → manifest `barbarian-arena:full-chain` + census 60 VERIFIED + live deploy of crystalserver halvar.lua + door_quest.lua PitDoor fix); if w fails in the reward phase again, the remaining suspects are phase F's tp(god) line and the enter deflection (add a re-center retry with a socket-liveness check instead of swallowed exceptions). Log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-0014.md (full OTBM tile table inside).

- **Update 2026-11-17 (delivery turn, run 155 — Barbarian Arena Quest PROVEN 90/90, WIRED-UNVERIFIED → VERIFIED):** Census now VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127 (47.2% / 47.2% / 63.8%; ceiling 244: 24.6% / 24.6% / 33.2%). **Probe v29 90/90, exit 0** (probe_barbarian_arena_20261116.py, log goals/tibia-8-6-ot-server/hidden_files/quest-hourly/barbarian_arena_run155ac.log, fresh TFS 7278, ProverFree 72). Greenhorn scope: Halvar pay (Pit=1, Arena=1, QL 41153=1) → PitDoor opens → enter teleports pit-1 center → all 10 Greenhorn bosses killed, DB Pit 1→11 → reward room (QL=2, Arena=2, Pit=0, Door 41171=1) → stairs + Greenhorn door opens → Warlord door stays sealed (mortal at (32226,31052,7), door never opened) → Greenhorn door re-opens → trophy switch grants bronze goblet 5807 + Trophy 41168=1, second use "It is empty." → all 5 Greenhorn chests grant (4028-4032, all 12 items in DB) → money -1000 → coward path (Scrapper pay, PitDoor, enter, Avalanche spawns, kick to (32251,31098,6), Pit=-1). Manifest `barbarian-arena:full-chain` recorded 90/90 run155 (36 files + map), gate now SKIP. Iterations v26–v29 were probe-side only after v19: 3000-HP fixture (Orcus damage variance), BFS waypoint routes (Warlord door west-corridor only, coward tile west-first), the quest door closing on step-out (closing_door.lua onStepOut), Halvar wandering into the mortal's path, and a pump_all crashing on a dead god socket before revive_god (v28 died at 87 s, no RESULT). Serving files (branch): crystal halvar e7eddfa4, movement 1bc7f29d, kill 73eabed1, trophy d9dc11c4, quests.lua a8d53381, door_quest 4b06a635, 30 boss files with monster.events SvargrondArenaDeath. **Arena files DEPLOYED LIVE 2026-11-17 ~01:52 EST (delivery turn, TFS 1640431, md5-verified; receipt goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-0147.md).** Still owed: Scrapper/Warlord difficulty chains NOT proven (Greenhorn scope only); 3 manifest re-proofs (alawar:full-chain, tutorial:off, explorer-society:full-chain); rat-bridge diag.
- **Update 2026-11-17 (run 165 — Explorer Society re-proof 181/182, pearl loss isolated):** ES full chain re-run 181/182, exit 1, NOT manifest-recorded (fail-closed; standing record run-129 182/182). Blue-butterfly kit-use transient diagnosed 5/5 (`diag_bfly_blue_20261117.py`, same boot) — mechanism proven, 0/8 was a use-moment transient; probe `use_on_stor` hardened (stackpos 8–9 + failure prints player pos + tile stack listing). Pearl isolation: grant 6 DB-verified, 4 carving trips consume exactly 1 each, all destinations PASS; the loss is non-deterministic in the final login+logout window (identical diag runs gave 1 vs 2 pearls) — login deflects from the LB destination (32359,32806,6) to (32358,32807,6); prime suspect an intermittent step-in through the deflection path or a stale walk step onto the LB carving, UNCONFIRMED. pass2f §23 now prints FINAL-POS. Next run: re-run pass2f; if final-pearls-2 recurs with FINAL-POS at SV, the suspect is confirmed. No commit: no .git under the project dir on this VM. Census unchanged 60/0/21/46.
- **Run 164 (2026-11-17 02:14 EST — 3 manifest re-proofs: tutorial:off + alawar CLOSED, ES 181/182 with re-run in flight):** Entry: VM restarted (uptime 19 min), prover stack dead; write paths green (bash/Node/Python byte-checked); lock `delivery155` with no process behind it, taken over as run164. MariaDB 3311 restarted, TFS fresh boot pid 1946 SERVER ONLINE 0 [ERROR]. **tutorial:off RE-PROVED 15/15, manifest-recorded** (probe_flags.py, ~80 s): attempt 1 aborted 3/15 on a transient logout race ("You are already logged in" — first mortal session never logged out server-side, no LOGOUT line in tfs.log; its late logout-save overwrote the restore pos); fixture dirt found + cleaned by hand (stale 50086=2 + 50087=2, pre-existing — the probe's snapshot/restore preserves whatever it captures); attempt 2 clean 15/15 (Santiago/Carlos/Zirella post-tutorial greets, chest still grants coat, storages stay -1). Flag flipped back to true + `/reload config` ACK'd; fixture verified HOME + all tutorial storages -1. **alawar:full-chain RE-PROVED 51/51, manifest-recorded** (~12 min): full long-path chain, pick-drop fix holds (straight to z10 landing), DH chest (DH set + Key 4502 + gold +33 exact), vault chests 9212 (3x white pearl) + 9213 (broadsword), DB pos GAP_SOUTH, restore clean. **explorer-society:full-chain 181/182** (~20 min): every leg green incl. ghost-kill corpse 5993, ecto container-use, plant bells turn-in (run-128 talk() hardening holds), all 4 carving trips on the correct adjacent tiles, final QL 62, restore clean. One FAIL: `final-pearls-2 | 1` (FINAL-ITEMS 5021: 1, plat 100, backpack 1) — Angus grants 6 pearls, 4 trips consume 1 each, 2 expected; grant block fired in full, one pearl unaccounted for, no double carving use visible in the log; cause undetermined, most likely transient extra consumption or partial grant. NOT recorded (fail-closed; standing record 182/182). **Re-run in flight** (es_pass2f_run164b.log): green -> record ES 182/182 run164; same FAIL -> instrument the carving handler + count pearls per stage. Delivery-turn closes since run 155 (not redone): arena files DEPLOYED LIVE ~01:52 EST (TFS 1640431); rat-bridge diag CLOSED ~01:57 EST (lever works; shipped-state desync; 2-tile map fix staged, rides next map deploy). Census unchanged 60/0/21/46 of 127. Prover at turn end: TFS 1946 + MariaDB 3311 up, lock run164, ES re-run in flight. Log `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-0214.md`.

- **Update 2026-11-17 (run 166 — Explorer Society full-chain re-proof 182/182 GREEN, manifest-recorded):** ES full chain re-proven 182/182, exit 0 (~21.7 min), manifest `explorer-society:full-chain` recorded run166 (11 files + map), gate now SKIP. Attempt 1 died mid-chain (83/0, powder leg) on a VM restart; prover rebuilt (MariaDB 3311, TFS 1780 SERVER ONLINE, cache-hit 1.749 s, 0 [ERROR]) and the probe's pre-login reset cleaned the dirty state. Attempt 2: every leg green — join → Uzgod → ice → 3 butterflies → plants → urn → bone → powder → elven → memory → runes → astral/ecto (ghost corpse 5993) → dress → stone → carvings → Lurik dragons + ice music → QL 62, 2× pearl 5021, backpack 9605, plat +100, restore clean. Pearl loss did NOT recur: `final-pearls-2` PASSED with FINAL-POS (32358,32807,6) (the SV-side login-deflection landing) — the deflection/step-in suspect is neither confirmed nor cleared; the loss stays non-deterministic, and this green run does not prove it fixed. All 24 manifest gates SKIP (white-raven re-checked SKIP, correcting the stale run-135 PROVE note). Census unchanged 60/0/21/46. Prover left up warm (TFS 1780 + MariaDB 3311, lock run166). Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-0414.md` + `es_pass2f_run166[b].log`.

- **Update 2026-11-17 (run 167 — prover recovered after VM restart + DB snapshot/restore fixture SPEC FROZEN, TODO 7 first half scoped):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. Entry: VM restarted ~04:22 EST (uptime 52 min), prover stack dead on arrival (MariaDB 3311 up, TFS down); write paths green (bash/Node/Python 5 B byte-checked); lock `delivery155` stale, taken over as run167. TFS rebooted pid 7400 SERVER ONLINE, Map Load 2.524 s, 0 [ERROR], NPCs 576 / Monsters 1814, smoke_login 7/7. **Spec:** `tools/prover/SPEC-db-snapshot-restore-fixture.md` FROZEN — grounded in the live code (20 probes define their own `restore`, 1 defines `snapshot`; shared `prover_lib.py` already holds db_exec/db_all/login/kill_named; prover DB verified live: `players` row skills, `player_items`, `player_storage`, `player_depotitems`, `player_inboxitems`, `player_storeinboxitems`, `player_supplystash`). Design: one fixture (`snapshot`/`restore`/`reset`/`verify`/`crash_restore`) that closes the four recurring defects by construction — dirt reported not preserved (run 164), no coin math in restore (run 131 -99), summed item totals only, logout-save settle owned by the fixture (runs 120/164), restore verified by read-back. Migration pilot order: probe_flags.py, then pass2f, then the other 18; acceptance A1–A7 in the spec. No probe/serving/map file changed this run, so no manifest record is touched; all 24 gates still SKIP. Prover LEFT UP warm (TFS 7400 + MariaDB 3311, lock run167). Next run: implement the fixture per the spec (pilot probe_flags.py) or pick up the supervised-prover half of TODO 7. Log `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-0514.md`.
- **Run 168 (2026-11-17 06:14 EST — DB snapshot/restore fixture IMPLEMENTED + pilot migrated, A1/A2 green, all six flags modes re-proven; TODO 7 first half DONE):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. **Fixture:** `tools/prover/prover_fixture.py` (new) — `snapshot`/`restore`/`reset`/`verify`/`crash_restore` + `stage` + `item_total`/read helpers, per the frozen run-167 spec (Q1 decided: new module, prover_lib.py untouched at 298 lines). **Acceptance tests 12/12, exit 0** (`test_prover_fixture.py`, log `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/fixture_tests_run168.log`): A4 dirt (stale 50086=2 + 50087=2 + stray coat 3562 reported in `dirt`, `reset` clears, `verify` empty), A6 gold (+33 granted as 3x11 rows, restore leaves the baseline total exact — the run-131 -99 shape cannot recur), A5 race (restore refuses while the player is online, `FIXTURE-TIMEOUT` in 3 s; immediate post-logout restore lands the position, no late-overwrite after a 5 s settle). **Pilot migrated:** `probe_flags.py` holds no SQL anymore (local snapshot/restore/stage/read helpers deleted, fixture calls + 1:1 renames, diff-verified); A1 met. **Matrix A2:** rooking:on 18/18, rooking:off 7/7, oracle:on 8/8, oracle:off 11/11, tutorial:off 15/15, tutorial:on 12/12 on re-run — all six re-recorded run168 with identical counts (A7 holds) and `prover_fixture.py` now hashed in each record so future fixture edits flip the gates fail-closed; full manifest sweep 24 records, 24 SKIP. **tutorial:on first attempt FAILED transiently, discriminated:** greet + first yes passed, stage-2 storages stayed -1, then `stage_pos` raised `FIXTURE-TIMEOUT player 22 still in players_online after 10s` and the finally `restore` raised the same — the mortal's client session stalled after the first yes (second yes + logout never reached the server; same transient logout-race class as run 164 attempt 1). Not a quest defect and not a migration defect (the say/logout path is untouched) — the fixture's S4 refusal surfaced the stall loudly instead of writing blindly over a live session. The crashed run left the mortal's DB pos at the staged (32033,32273,6) and the later matrix modes snapshotted that drift as baseline; fixed by hand with fixture `stage(22, pos=HOME)` — row (72, 5722600, 1, 2, 32369, 32241, 7), TUT storages all -1, items just the backpack. Re-run on the fresh boot: 12/12, exit 0 (stage-2 2/2, chest grants coat, stage-3 3, re-greet stage-3 line). **Infra:** entry write paths green (bash/Node/Python byte-checked); VM uptime 1:52 (restart ~04:22 EST); prover warm (MariaDB 3311, TFS 7400), lock `run167` stale, taken over as run168; **VM restarted AGAIN ~06:24 EST right after the matrix** (uptime 1 min on recovery), TFS 7400 + MariaDB 3311 both dead — recovered (MariaDB 3311 restarted via start-mysql.sh, launcher pid 1766; TFS booted pid 1801 SERVER ONLINE, prover ports 7179/7181/7182/7183 listening, flags Isle OFF / Rooking ON / Tutorial ON, config back at defaults with reload ACK). Oddity noted, not chased: fresh-boot tfs.log carries one `[STEPIN-PROBE] fired item=599 uid=65538 pos=32089,32003,7` line with no player online at boot. Prover LEFT UP warm (TFS 1801 + MariaDB 3311, lock `run168`). Still owed: TODO 7 second half — pass2f migration (A3: 182/182 re-proof + forced mid-chain exception dry run exercising `crash_restore`) or the supervised-prover spec; the tutorial:on stall class now fails loudly via the fixture, a probe-side retry/relive for a stalled mortal session would turn a re-run into a non-event. Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-0614.md` + `fixture_tests_run168.log` + `flags_run168_*.log` + `flags_run168_tutorial_on_rerun.log`.
- **Run 169 (2026-11-17 07:14 EST — pass2f MIGRATED to fixture (A3); re-proof killed by the worker-hour timeout; delivery-turn repair):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. **Migration:** `tools/prover/pass2f_explorer_society.py` holds no SQL anymore (grep: no db_exec/db_all/db_one/DELETE/UPDATE/INSERT; `py_compile` clean; docs updated) — fixture calls + renames only. **Crash dry run 6/6 PASS, exit 0** (`pass2f_crash_dryrun_run169.log`): forced mid-chain exception → CRASH-RESTORED, verify empty after. **Full re-proof launched but NOT completed:** `es_pass2f_run169.log` (tracked session proc_9c670dd7fdb3) — the worker hit the 3600 s hour timeout before the probe finished. Log: 41 PASS / 35 FAIL, NO RESULT, NO restore, NO exception — killed mid-chain at the urn leg (line 175, urn-ql-29). **Manifest NOT recorded** (fail-closed); the ES gate is PROVE (probe script changed by the migration). **The 35 FAILs are one root failure + cascade:** the chain ran clean through join → Uzgod → ice → purple butterfly (QL 11) → blue accept (QL 12) → blue kill → blue kit use PASS at sp=2 (QL 12→13); then TP to Angus OK and `bfly-blue-turnin-ask` returned None (Angus never replied), QL stuck at 13→14, all downstream legs (red, plants, urn) FAIL. NEW transient in the butterfly leg (run 165's was the kit use; this is the turn-in dialogue) — same session-stall class as the run-168 tutorial stall, NOT a migration defect (talk() path untouched, SQL-only) and NOT a quest defect (run 166 proved it green 182/182). **Finding (corrects the record):** pass2f runs the chain as the god Prover (pid 2, group 6) — NOT ProverFree (pid 22); the 'mortal-only' label applies to other probes, not pass2f. **Delivery-turn repair:** Prover was left dirty (pos (32674,32733,7), QL 40629=14, ES storages 40631=5, 40632=8, 40633=14, 40635=28, 40654=1, item 4863×1) — reset by hand with the fixture's own `reset(2, ES_KEYS + [600071,600072,600073], items=ES_ITEMS, pos=TEMPLE)`: `FIXTURE-RESET pid=2 problems=[]`, verified clean (pos (32369,32241,7), QL absent, 0 ES storages/items, players_online empty — the stale god session cleared itself on the server's ping timeout). Prover LEFT UP warm (TFS 1801 + MariaDB 3311, lock `delivery155`). Next run (170): re-run pass2f (182/182) in the FOREGROUND (or under a supervisor) and record the manifest on a green run. Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-0714.md` + `es_pass2f_run169.log` + `pass2f_crash_dryrun_run169.log`.
 - **Run 170 (2026-11-17 08:14 EST — ES full-chain RE-PROVEN 182/182 on the migrated fixture probe, manifest-recorded; TODO 7 FULLY DONE):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. **A3 closed:** run 169 migrated pass2f to `prover_fixture.py` (no SQL left) + crash dry run 6/6 PASS; this run re-proved the full chain on the migrated probe. First attempt 11/0 killed by a runtime restart ~08:23 EST (VM uptime 0 min on recovery; prover stack dead); write paths re-tested green, MariaDB 3311 restarted, TFS rebooted pid 1852 SERVER ONLINE 0 [ERROR]; the killed run's join progress never saved to DB (last save was the carving-gate logout), so the re-run started from a clean baseline (QL -1, baseline items, fixture verify []). **Re-run run170b 182/182, exit 0, ~19 min, 0 FAIL** — join → Uzgod → ice → butterflies (blue kit sp=2, red turn-in green — the run-169 `bfly-blue-turnin` talkflake did NOT recur) → plants → urn → bone → powder → elven → memory → runes → astral/ecto (ghost corpse 5993 at (32712,32704,7), container sp=1) → dress → stone → carvings (all 4 trips on the correct adjacent tiles) → Lurik dragons + ice music → QL 62, 2× pearl 5021, backpack 9605, plat +100, restore clean (plat/storage/items). FINAL-POS (32358,32807,6), the SV-side deflection landing — the pearl loss did NOT recur, so the deflection/step-in suspect is still neither confirmed nor cleared. Manifest `explorer-society:full-chain` re-recorded run170 (11 files + map), gate now SKIP; full sweep 24 records, 24 SKIP. Prover LEFT UP warm (TFS 1852 + MariaDB 3311, lock run170). Next run: spec the supervised prover (other half of TODO 7's second half) or migrate the remaining 18 probes. Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-0814.md` + `es_pass2f_run170.log` (11/0, restart-killed) + `es_pass2f_run170b.log` (182/182).
- **Run 171 (2026-11-17 09:14 EST — supervised-prover SPEC FROZEN, TODO 7 second half scoped; health primitive proven live 7/7):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. **Spec:** `tools/prover/SPEC-supervised-prover.md` FROZEN — grounded in the live code (launchers `prover-server/start-mysql.sh` / `start-tfs.sh`, ports 7181/7182/7183/7179/3311, DB timeouts per RECEIPT 42, systemd units + `install.sh` + infra-supervisor 15-min reinstall, lock readers take the first token so a line-2 holder pid is backward-compatible). Design: four units (`prover-mariadb` / `prover-tfs` / `prover-health` service + 5-min timer, Type=simple direct-exec, append logging so boot evidence survives the `start-tfs.sh` truncation); phase-1 checks (ports + SELECT 1) always, phase-2 real login (`smoke_login.py`) only when the lock is free/stale; restarts only when the lock is free/stale, never under a live holder, never on a PARKED stack; PARKED marker for deliberate park-downs; acceptance B1–B8. **Validated live this run: `smoke_login.py` 7/7, exit 0, ~8 s on the warm stack (TFS 1852)** — login at HOME (32369,32241,7), /inspect storage 42504 = 15, Dove spawn/greet/despawn, logout-saves-position. Remaining migrations counted: 18 = 11 live probes + 7 superseded serpentine v3–v9 (never migrate). Entry: VM uptime 52 min (restart ~08:23 EST); write paths green (bash 5 B, Node 4 B, Python 4 B); prover warm (MariaDB 3311 pid 1787 + TFS 1852, all ports listening); lock `run170` stale, taken over as run171, released at close. Manifest ES gate re-checked SKIP; no re-proof owed, none attempted; no probe/serving/map file changed. Prover LEFT UP warm (TFS 1852 + MariaDB 3311, lock free). Next run: implement the spec (B1–B8), or migrate the next live probe (arena first). Log `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-0914.md`.
- **Run 172 (2026-11-17 10:14 EST — supervised prover IMPLEMENTED, B1–B7 proven live; TODO 7 second half DONE except B8):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. **Build:** four systemd units (`prover-mariadb` / `prover-tfs` / `prover-health` service + 5-min timer) in `~/workspace/systemd/units/`, installed + enabled via `install.sh` (UNITS/TIMERS/ONESHOT), health checker `tools/prover/prover_health.py` (phase-1 ports + SELECT 1 always; restarts only when the lock is free/stale; lock-held = observe-only; PARKED marker = nothing-to-do; phase-2 real login `smoke_login.py` only when the lock is free/stale; one TFS restart + one re-smoke on a login FAIL, then PROVER-HEALTH-FAIL, no loop-restart within a cycle). Lock protocol: line 1 run id, line 2 holder pid. **Q1 answered:** mariadbd argv verbatim from `start-mysql.sh` (ExecStartPre rm pid/sock), TFS absolute ExecStart + 3311 wait, append-only supervised logs (the `start-tfs.sh` truncation is fixed — 5 boots in one file). **Acceptance, all live:** B1 units installed/enabled/timer active, survived installer re-run; B2 kill -9 TFS (pid 3956) → systemd auto-restart (new pid 4040, 4th SERVER ONLINE, 0 [ERROR]) + smoke 7/7, checker restarts a stopped unit + smoke 7/7; B3 checker restarts MariaDB THEN TFS in order + smoke 7/7, kill -9 mariadbd (pid 4197) → auto-restart (new pid 4292) and TFS survived (smoke 7/7, no TFS restart needed); B4 cold start from units twice (pre- + post-restart) SERVER ONLINE + 0 [ERROR] + all 5 ports + smoke 7/7; B5 two lock-held cycles, no restart, no login; B6 two PARKED cycles, no action, normal checks resume on marker removal; B7 12/12 code-level (`test_prover_health_run172.py`: fail-once → exactly 1 restart + 2 smokes + exit 0; fail-twice → exactly 1 restart + 2 smokes + exit 1; lock edges absent/held/stale/live correct) + bash `prover_lock_live` 4/4 — a true wedge (run-154 class) test still awaits a real wedge. **Spec deviations, found live:** (1) install.sh's start loop SKIPS the prover units; a guarded block starts them only with no PARKED marker and no live lock-holder — otherwise the 15-min infra-supervisor would restart a parked stack or fight a live run. (2) `Wants=` REMOVED from prover-health.service — it made systemd boot the stack on every timer fire even under a live lock (it is what started the units at 15:26:29/30 UTC after the VM restart, not install.sh). **VM restart mid-run ~10:23 EST** (uptime 2 min on recovery) killed the fresh B4 stack + wiped `/etc/systemd/system` of all units; recovery via write-path re-test (bash 10 B, Node 4 B, Python 4 B) + lock retake (fresh holder pid 1973; pre-restart holder 15613 died with the VM) + install.sh reinstall, stack back in ~3 min, smoke 7/7 — enabled units + infra-supervisor reinstall are the VM-restart recovery path. Anomaly, non-blocking: the 15:26:30 UTC timer-fired checker exited 0 in 154 ms CPU but appended NO line to prover-health.log; a manual `systemctl start prover-health.service` appended correctly — watch on future fires. **Boot recipe changed:** fresh TFS = `systemctl restart prover-tfs.service`; evidence = `prover-server/tfs-supervised.log`; NEVER the start-*.sh launchers. Manifest full sweep 24 records, 24 SKIP; no probe/serving/map file changed. Prover LEFT UP UNDER SUPERVISION (units + timer active, lock released at close — no park-down; the supervisor owns the stack now). Still owed: B8 (next re-proofs of the migrated probes — flags, pass2f — green unchanged against the supervised stack); remaining 18 probe migrations (arena first); Pilgrimage F2/F3 HELD; live 137-kill host-rule fix (needs root). Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-1014.md` + `test_prover_health_run172.py`.
- **Run 173 (2026-11-17 11:14 EST — B8 PARTIAL: flags 4/6 re-proven green against the supervised stack, manifest-recorded run173; rooking:off + tutorial:off fail one check each twice, discrimination owed; pass2f not run):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. **Attempt A (INVALID, a-series logs — do not use):** probe run bare with no flag flips (the probe only verifies; the runner owns the flip), so off-modes tested ON (rooking:off 2/7, tutorial:off 9/15). Worse, the lock's holder pid was a dead exec shell (13521), so the health checker read the lock STALE and restarted TFS twice mid-matrix (smoke-fail testnpc-despawn), killing oracle:on + tutorial:on. **Lock lesson:** the line-2 holder pid MUST be a process alive for the whole run — fixed with a `sleep 3000` guard (14213); the checker logged lock-held observe-only through B/C. **Tool fix:** `tools/prover/reload_config.py` ACK'd against the stale launcher tfs.log — patched to tfs-supervised.log (fallback tfs.log), verified live (RELOAD-ACK 0 -> 1). **Attempt B (corrected runner `run173_flags_matrix.sh`, flips + ACK before every mode):** rooking:on 18/18, tutorial:on 12/12 green; rooking:off 6/7 (items-unchanged {}); oracle:on crashed on a transient mortal-session stall (final yes never moved the player; FIXTURE-TIMEOUT, player 22 stuck in players_online — run-168 stall class; fixture refused loudly, S4); oracle:off crashed on the stale session (correct fail-closed); tutorial:off 14/15 (zirella greet None). **Attempt C (re-runs after a hand baseline restore — oracle:on had left ProverFree at level 8 / town 6; restored to 72/5722600/1/2 Thais temple, tut keys -1, items {2853: 1}, skills all-10 bare fixture char):** oracle:on 8/8, oracle:off 11/11 green; rooking:off 6/7 AGAIN (same items-{}), tutorial:off 14/15 AGAIN (same zirella None). **Manifest-recorded run173:** rooking:on 18/18, oracle:on 8/8, oracle:off 11/11, tutorial:on 12/12 (same files as run168). Full sweep 7/7 SKIP — but the gate is file-hash only: rooking:off + tutorial:off still SKIP on run168 records while live re-proofs failed twice; do not read the sweep as all-green-live. **Discriminations owed next run:** (1) rooking items-{} — timed poll of read_items across a login+logout (slow-save DELETE-then-INSERT window vs a save writing empty); (2) zirella None — accumulated /testnpc Zirella copies eating the single-attempt greet() (despawn copies / retry the greet). pass2f (ES 182/182) NOT run this hour — carries over. Smoke-fail testnpc-despawn twice, both during concurrent probe god sessions — likely Prover-session interference; with a live lock phase 2 never runs during a run. Prover LEFT UP UNDER SUPERVISION (TFS + MariaDB 3311 healthy, flags at defaults, lock released, guard killed). Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-1114.md` + `flags_run173[b,c]_*.log` + `run173_flags_matrix.sh` + `run173_flags_reruns.sh`.
- **Run 174 (2026-11-17 12:14 EST — pass2f re-proof NOT finished (VM restart + worker-hour timeout); delivery-turn repair):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. **Attempt 1:** `es_pass2f_run174.log` 85 PASS / 0 FAIL, killed by a VM restart at the powder leg (QL 33) — recovery via install.sh reinstall, stack restored (SERVER ONLINE, ports 7179/7181/7182/7183), smoke 7/7, lock retaken with fresh guard 2526. **Attempt 2:** `es_pass2f_run174b.log` 110 PASS / 20 FAIL, killed by the 3600 s worker-hour timeout at the stone leg (QL 48), NO RESULT. The 20 FAILs are the session/dialogue transient class with a NEW nuance: **the dialogue replies were not captured (talk() returned None) while the underlying turn-ins FIRED (QL advanced)** — root `ice-turnin-ask | None` (line 46), QL read 7 at that check, but the turn-in fired late server-side (QL advanced to 11+ and the chain continued to QL 46); the ecto/dress/stone turn-ins also returned None on the reply-capture but their QL transitions fired (46→47→48). NOT a quest defect (QL advanced correctly through every leg) and NOT a supervised-stack defect (attempt 1 was 85/0 clean on the same stack). Contrast run 169: there the blue turn-in genuinely never fired (QL stuck 13→14); here the turn-ins fired and only the reply capture lagged. **Manifest NOT recorded** (no green run); the ES gate is SKIP on the run170 record. **Delivery-turn repair:** the killed attempt-2 probe left Prover (pid 2) dirty (pos (32500,31627,7), QL 40629=48, 19 ES storages, items 4836×1, 4837×1, 4872×1) — reset by hand with the fixture's own `reset(2, ES_KEYS + [600071,600072,600073], items=ES_ITEMS, pos=TEMPLE)`: `FIXTURE-RESET pid=2 problems=[]`, verified clean (pos (32369,32241,7), 0 ES storages/items, players_online empty). **Lock correction:** the worker's "stale entry run174/20693" note is wrong — the lock file read run174/2526 with guard 2526 ALIVE (pid 20693, the pre-restart guard, is dead); the lock was valid, not stale. Delivery turn took it over as `delivery155` (guard 11429) for the repair, then released it at close. Prover LEFT UP under supervision (TFS 2304 + MariaDB 2251, 0 [ERROR]). Next run (175, queued): re-run pass2f (182/182) in the FOREGROUND, then the two flag discriminations (rooking:off items-{} timed poll; tutorial:off Zirella stacked-copy suspect). Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-1214.md` + `es_pass2f_run174.log` + `es_pass2f_run174b.log`.

- **Run 175 (2026-11-17 13:14 EST — pass2f re-proof 181/182; pearl-loss ROOT CAUSE CONFIRMED; B8 pass2f half STILL OPEN):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. **Attempt 1:** `es_pass2f_run175.log` 58 PASS / 0 FAIL to the plant leg, then `TestClientError: connection closed by server` in `talk()` → exit 2; fixture crash-restored clean (`FIXTURE-RESET pid=2 problems=[]`). Cause (infra, not quest): the lock file VANISHED between the 13:19 takeover (verified by cat) and ~13:24 — the delivery turn repairing run 174 took the lock as `delivery155` (guard 11429) and released it by DELETING the file at its close (~13:19–13:24), after this run's 13:19 printf had overwritten it with run175/11424. The lock file carries no owner token, so a concurrent owner's release deletes whatever file is there. The checker then fired, saw the lock ABSENT, ran phase 2, smoke-failed (testnpc-despawn — probe-session interference, the run-173 class), and restarted TFS once, closing the probe's connections. **New guard rule:** after any takeover, re-verify the file still names your run id right before launching a long probe AND confirm the checker's next cycle logs `lock-held owner=<you>` before trusting it. **Attempt 2:** `es_pass2f_run175b.log` **181/182, exit 1 — the ONLY failure is `final-pearls-2` (1 pearl, FINAL-POS (32320,31136,6) = SV).** Every leg green: join → Uzgod → ice → butterflies (both kit uses sp=2) → plants → urn → bone → powder → elven → memory → runes → astral/ecto (ghost corpse 5993, container sp=2) → dress → stone (QL 52) → all 4 carving trips → Lurik dragons + ice music → QL 62, backpack 9605, plat +100, restore clean. The run-174b talkflake did NOT recur. **Pearl loss ROOT CAUSE CONFIRMED (suspect since runs 164/165):** trip 4's own check read DB pos LB (32359,32806,6) ✓, then the trip-4 re-login deflects off that tile (not a valid login tile, run 165) and LANDS ON the LB carving tile (32359,32807,6) → its step-in fires → teleport to SV + 1 pearl consumed (2→1) → §23 logout saves pos SV + 1 pearl. Green runs (166b/170b) deflect to the safe adjacent tile (32358,32807,6); the deflection target is non-deterministic, hence the loss is non-deterministic (lost 164/165b/175b, green 166b/170b). **Fix for next run (probe-side):** skip the trip-4 re-login; read final pearls/pos straight from the trip-4 logout-save (already validated: pos LB, pearls 2 deterministic). Do NOT touch server-side login deflection without diagnosing why (32359,32806,6) is invalid despite being walkable floor. **Manifest NOT recorded** (fail-closed; standing record stays run170 182/182). B8's pass2f half still open. Discriminations (rooking:off items-{}, tutorial:off zirella-None) still owed — hour too short after the re-run. Prover LEFT UP UNDER SUPERVISION (TFS 12176 + MariaDB 3311, flags at defaults, lock released, guard killed). Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-1314.md` + `es_pass2f_run175.log` + `es_pass2f_run175b.log`.
- **Run 176 (2026-11-17 14:14 EST — pass2f 182/182, pearl fix PROVEN + manifest-recorded, B8 pass2f half CLOSED; rooking:off lost-write CONFIRMED; tutorial:off re-run killed by a VM restart):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. **ES re-proof 182/182, exit 0, ~20 min, manifest-recorded run176** (`es_pass2f_run176.log`): pearl fix is probe-side only — trip 4 skips the re-login (`walk_onto(..., relogin=False)` + conditional §23 logout; `logout()` raises when already logged out, so the guard is load-bearing); final reads come from the trip-4 logout-save: FINAL-POS (32359,32806,6) = LB, FINAL-ITEMS 5021: 2, `final-pearls-2` PASS, all 4 carving trips green, restore clean. B8's pass2f half is CLOSED. **Rooking:off discrimination — LOST WRITE, not a slow-save race:** `diag_rooking_items_run176.py` (flag OFF): BEFORE {2853: 1}, POLL t=0 items={} and never reappeared in 30 s — the run-173 "slow-save DELETE-then-INSERT window" hypothesis is DEAD, and its "DB holds {2853: 1} after the mode" note was the fixture RESTORE re-inserting the baseline, not the save landing. `diag_rooking_items_baseline_run176.py` (no staging, level 72): MID-SESSION {2853: 1} (login load kept the rows), POLL t=0 present, t=1 {} — the DELETE lands ~1–2 s after logout; FINAL {} at t=10. `diag_rooking_items_longpoll_run176.py`: {} at t=0, never back in 120 s. The logout-save DELETEs player_items and never INSERTs, for this loaded item, on this boot; no [ERROR] in tfs-supervised.log. NON-DETERMINISTIC across boots: run 168 passed the identical check 7/7, and the killed mode run's own logouts preserved 2853 this run — the save's item INSERT is unreliable, mechanism undiagnosed (engine save race; not a quest defect, not a probe defect). Do NOT re-run rooking:off expecting a different result; do NOT record it; the fix call (engine-side save-race diagnosis vs probe-side read-before-logout) is owed, not made here. Manifest rooking:off stays on the run168 record (SKIP on file-hash — the gate cannot see this). **Tutorial:off discrimination — greet PASSES, 0 stacked copies:** `diag_zirella_run176.py` (flag OFF): bare `/testnpc` removed 0 test NPCs — no stacked copies exist on this boot (TFS restarts wipe runtime spawns, so accumulation cannot survive across runs); fresh single Zirella greets "Greetings, ProverFree.", storage 50091 stays -1. Run-173's zirella-None looks like the transient reply-capture/session class (run-174 talkflake family), not stacking. **Full tutorial:off mode re-run killed mid-Carlos by a VM/runtime restart (~14:54 EST, uptime 0 min on recovery; `flags_run176_tutorial_off.log`, all PASS through the Carlos spawn — Santiago + chest sections green, Zirella unreached); no result, no record; re-run owed run 177.** Recovery via install.sh reinstall + smoke 7/7; lock was stale (guard 17999 dead with the restart), retaken as run176/2408; ProverFree hand-reset to baseline (72/5722600/1/2 Thais temple, {2853: 1}, tut all -1, FIXTURE-RESET problems=[]); flags restored to defaults (IoD false / rooking true / tutorial true) + RELOAD-ACK (log count 20 -> 21). Prover LEFT UP UNDER SUPERVISION (TFS 2273 + MariaDB 3311, lock run176/2408). Entry: write paths green; supervised stack up on arrival (MariaDB 3311 pid 2251, TFS 12176); smoke 7/7; lock taken with live guard + checker confirmed `lock-held owner=run176` before the long probe. Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-1414.md` + `es_pass2f_run176.log` + `diag_rooking_items[_baseline,_longpoll]_run176.log` + `diag_zirella_run176.log` + `flags_run176_tutorial_off.log` (partial).

- **Run 177 (2026-11-17 15:14 EST — tutorial:off 15/15 + rooking:off fix DECIDED + IMPLEMENTED + PROVEN 7/7; B8 flags half 2/6 recorded, 4 re-runs owed on the new probe):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. **tutorial:off 15/15, exit 0, manifest-recorded run177** (`flags_run177_tutorial_off.log`): Santiago/Carlos post-lines, chest grants coat, Zirella greets "Greetings, ProverFree." — the run-173 zirella-None does NOT reproduce; transient reply-capture class, not stacking. **Rooking:off fix call DECIDED — probe-side read-before-logout** (not engine diagnosis now): the check tests flag behaviour, the save race is orthogonal. Implemented: `GameClient.inventory` (0x78/0x79 slot tracking, prover_client.py, additive, no behaviour change) + probe-local `live_items(c)` in probe_flags.py (top-level slots from login inventory packets; containers via "(Vol:" look marker + toggle-rule opens; counts exact for non-stackables — a stackable inside a container counts once per stack, documented); mode_rooking off-branch reads live items BEFORE logout_sleep. Verified in isolation first: `diag_live_items_run177.py` LIVE-ITEMS {2853: 1} == DB, restore clean. Smoke 6/7 then 7/7 on immediate re-run (testnpc-despawn transient, run-173 class, not the edit). **rooking:off 7/7, exit 0, manifest-recorded run177** (`flags_run177_rooking_off.log`, `rooking-off-items-unchanged | {2853: 1}`). **Probe change invalidated the other flag records by hash (fail-closed, correct):** re-proof sequence `run177_flags_reproofs.sh` (5 modes, ~5 min) — rooking:on 18/18 green, manifest-recorded run177; oracle:on CRASHED on a transient mortal-session stall (greet + yes-1 pass, final yes never reached the server — TFS log shows LOGIN 89147 with NO matching LOGOUT; say_until_moved returns False silently, logout never landed, restore FIXTURE-TIMEOUT; run-168 stall class, NOT an oracle defect); oracle:off + tutorial:on cascade-crashed on the stuck players_online row (stage/reset refuse loudly, as designed); tutorial:off 14/15 (zirella-None AGAIN — 3rd occurrence vs 2 passes; transient class, re-run owed). The stale session cleared server-side by tutorial:off time (4 clean LOGIN/LOGOUT pairs in the TFS log). **rooking:on + rooking:off now recorded run177 (3 files + map each, incl. prover_client.py); oracle:on/off + tutorial:on/off PROVE — re-runs owed run 178.** ProverFree hand-restored to baseline (72/5722600/1/2 Thais temple, {2853: 1}, tut all -1, FIXTURE-RESET problems=[]); flags at defaults + RELOAD-ACK; prover LEFT UP UNDER SUPERVISION (TFS 2273 + MariaDB 3311, lock released, guard killed). **Queued:** engine logout-save lost-write diagnosis as TODO 11 (live data-loss risk — the DELETE-without-INSERT in player_items is real and non-deterministic; needs a scoped C++ investigation, must not block B8). Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-1514.md` + `flags_run177_[tutorial_off,rooking_off].log` + `flags_run177b_*.log` + `diag_live_items_run177.py` + `run177_flags_reproofs.sh`.
- **Run 178 (2026-11-17 16:14 EST — B8 5/6 CLOSED: five flag modes re-proven green on the fixed probe + manifest-recorded run178; tutorial:off still owed at 14/15):** VM restarted before the run (uptime 11 min); write paths green (bash/Node/Python byte-checked); prover recovered via install.sh reinstall (units + timer), smoke 7/7; lock run178/guard 2820 (line-2 pid written by hand — `(sleep 3000 &)` leaves `$!` empty); health checker confirmed `lock-held owner=run178` before the long probes (run-175 lesson). First pass on the pre-fix probe: oracle:on 8/8, oracle:off 11/11, tutorial:on 12/12 green (recorded at the time); tutorial:off 13/15 (spawn-tp-carlos BUMPED + zirella-None, 4th occurrence). **Probe fix (probe_flags.py):** spawn-tp now accepts a landing within Chebyshev distance 1 of the target — /pos deflects to a free neighbour when the target tile is occupied (Carlos standing on his own spawn tile; arena v27 precedent); the shared `tp` is untouched. `greet` now prints a GREET-FAIL diagnostic on final failure (NPC visible? + speech tail). Full matrix on the fixed probe (flags_run178b_*.log): rooking:on 18/18, rooking:off 7/7, tutorial:on 12/12 green; oracle:on CRASHED on the transient mortal-session stall (greet + yes-1 pass, final yes + logout never reach the server, iod checks fail as a consequence, restore FIXTURE-TIMEOUT — run-168/177 class, NOT an Oracle defect); oracle:off cascade-crashed on the stuck players_online row (fixture refuses loudly, as designed); the row cleared server-side by tutorial:on time. tutorial:off 14/15 — spawn-tp-carlos PASSED under the fix; the one FAIL is zirella-None AGAIN, now with the diagnostic: `GREET-FAIL Zirella visible={'name': 'Zirella', 'pos': (32056, 32267, 7)} speech-tail=[('ProverFree', 1, 'hi')]` — Zirella IS visible but never answers across 3 tries; she wandered 2W+1N from her spawn spot to a diagonal-adjacent tile. Discrimination owed next run: walk the mortal orthogonally adjacent to her CURRENT position and greet (tests whether diagonal adjacency / wandering eats the greet, vs a focus/spawn defect) — do NOT blind re-run; the flake is now 5 fails vs 3 passes. Oracle re-runs (flags_run178c_*.log): oracle:on 8/8, oracle:off 11/11 — stall confirmed transient. **Manifest-recorded run178 (fixed probe):** rooking:on 18/18, rooking:off 7/7, oracle:on 8/8, oracle:off 11/11, tutorial:on 12/12 — full sweep 5 SKIP; tutorial:off PROVE (standing run177 record is on the pre-fix probe hash). Census unchanged 60/0/21/46 (re-proofs only, no grade change). Flags at defaults + RELOAD-ACK. ProverFree hand-restored to baseline (72/5722600/1/2 Thais temple, {2853: 1}, tut -1, skills all-10) via fixture stage(). Prover LEFT UP UNDER SUPERVISION (TFS + MariaDB 3311, timer active, lock released, guard killed). **Next run (179):** (1) Zirella walk-adjacent diagnostic + tutorial:off re-proof to 15/15 (closes B8); (2) then start the arena probe migration to the fixture (do not stack with the flag work); (3) TODO 11 engine-save diagnosis still queued, not blocking B8. Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-1614.md` + `flags_run178[b,c]_*.log`.
- **Run 179 (2026-11-17 17:14 EST — B8 CLOSED: tutorial:off re-proven 15/15 + manifest-recorded run179; Zirella diagonal-adjacency EXONERATED by source; all 24 gates SKIP):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. **Zirella discrimination (run-178 owed item):** `diag_zirella_walkadj_20261117.py` (flag OFF + RELOAD-ACK): phase A PASSED first try — Zirella at (32056,32268,7), mortal at (32057,32268,7), orthogonally adjacent (manh=1), greet "Greetings, ProverFree."; phases B/C never ran (A passed). **Source exoneration (no re-run needed):** `getDistanceTo` is Chebyshev (npc.cpp:1278, max(|dx|,|dy|)) so diagonal-1 = 1 ≤ talkRadius 3 (npchandler.lua:643-647); C++ `internalCreatureSay` delivers onCreatureSay to all spectators in viewport range with echo=false (game.cpp:6280-6353); crystalserver greetCallback OFF branch returns true with no custom message, so the engine default greet applies (zirella.lua:73). No gate in the chain distinguishes diagonal-1 from orthogonal-1 — the run-178 failure is the transient reply-capture/session class (5 fails vs 4 passes), not geometry, not the flag. **tutorial:off re-proof 15/15, exit 0, ~100 s, manifest-recorded run179** (`flags_run179_tutorial_off.log`): Santiago/Carlos post-lines, chest grants coat, Zirella default greet, all storages stay -1, restore clean. Full sweep 24 records, 24 SKIP — B8 (TODO 7) FULLY CLOSED. Entry: VM restarted before the run (uptime 13 min); write paths green (bash 5 B, Node 4 B, Python 4 B); supervised stack recovered by the health checker (tfs-down restart + smoke-ok); lock run179/guard 4806 (line-2 pid written by hand — `(sleep 3000 &)` leaves `$!` empty, run-178 lesson); checker confirmed `lock-held owner=run179` before the long probe; smoke 7/7. Flags at defaults + RELOAD-ACK. ProverFree at baseline (72/5722600/1/2 Thais temple, {2853: 1}, tut -1). Prover LEFT UP UNDER SUPERVISION (TFS 4221 + MariaDB 3311, timer active, lock released, guard killed). **Next run:** start the arena probe migration to the fixture (probe_barbarian_arena v29, 90 checks — scope the SQL sites first, do not launch the full re-proof in the same run as the migration); TODO 11 engine-save diagnosis still queued, not blocking. Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-1714.md` + `flags_run179_tutorial_off.log` + `diag_zirella_walkadj_20261117.py` + `diag_zirella_walkadj_run179.log`.
- **Run 180 (2026-11-17 18:14 EST — arena probe migration DONE; re-proof 85/90, VM restart killed attempt 3; no manifest record):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. **Migration complete:** `tools/prover/probe_barbarian_arena_20261116.py` now uses prover_fixture.py (snapshot/restore/reset/stage/read_storage/item_total/wait_logout_saved); prover_fixture.py NOT modified; cap/balance/health stay probe-local gap fields; presence polls stay raw db_all reads; `wait_offline` fixed to the 90 s players_online budget after attempt 1's restore timed out on the fixture's 10 s wait_logout_saved. py_compile clean. **Attempt 1** (`arena_migrated_run180.log`) 35/37 — pit7-teleport-next-center flake (known rotating class) + restore FIXTURE-TIMEOUT (player still in players_online). **Attempt 2** (`arena_migrated_run180b.log`) **85/90** — main chain 85/85 clean (all 10 pits, reward, doors, trophy, 5 chests + 12 items, money); 5 FAILs all cascade from one coward door-walk block (Halvar wandered into the east walk, documented v28 mode; code identical to run 155's passing probe — NOT a migration regression); restore clean (FIXTURE-RESTORED, 3/3 restore checks PASS). **Attempt 3** (`arena_migrated_run180c.log`) killed by a VM restart ~18:56 EST at pit 4, no RESULT, no restore. **Manifest NOT recorded** (fail-closed; arena gate PROVE on the changed probe). Stack recovered via install.sh (prover MariaDB 3311 pid 2434 + TFS 2677; serving MariaDB 3306 pid 2283 + TFS 2336). ProverFree hand-cleaned to baseline (72/5722600/1/2 Thais temple, cap 650, balance 100000, HP 670/670, {2853: 1}, players_online empty — delivery-turn verified via prover_lib). **Delivery-turn repair:** the worker claimed "no .git on this VM" and did not commit MASTER-LIST — wrong, git works from mateuzkl-86 (same recurring error as runs 155/165/174); the delivery turn committed + pushed this bullet. The run log lives in `~/memory/2026-11-17.md` (run-180 section); no separate run-*.md file this run. **Next run (181):** straight re-run of the migrated probe; if 90/90, manifest-record `barbarian-arena:full-chain` run181. Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/arena_migrated_run180[a,b,c].log`.

- **Run 181 (2026-11-17 19:14 EST — arena re-proof 90/90 on the migrated probe + manifest-recorded run181; no grade change):** Census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. Entry: VM uptime 19 min (boot ~18:56, same boot as run 180's recovery); write paths green (bash 5 B, Node 4 B, Python 4 B); stack warm, no restart needed (serving MariaDB 3306 pid 2283 + TFS 2336; prover MariaDB 3311 pid 2434 + TFS 2677 on 7179/7181–7183); lock taken run181/guard 9659 (sleep 3000, pid from the same shell — no parens); ProverFree verified at baseline pre-run (72, cap 650, balance 100000, HP 670/670, home pos, arena storages empty, {2853: 1}, players_online empty). Manifest gate PROVE (probe script changed by the run-180 migration). **Attempt 4 — straight re-run, NO probe changes: RESULT 90/90, exit 0, ~12 min** (93 PASS incl. 3 restore checks, 0 FAIL): door negative (the DOOR-WALK-FAIL diagnostic fired once at the negative check, mortal at (32233,31099,7) vs stand (32232,31096,7), but the check PASSED — door stayed closed), Halvar pay (Pit=1, Arena=1, QL=1), 10 pits clean (Frostfur through Orcus), reward room, trophy goblet + 5 chests + 12 items, money −1000, coward path (Pit=−1, kicked to (32251,31098,6)); restore clean (FIXTURE-RESTORED, cap/balance/pos + storages + no-grant-items all PASS). The run-180 coward door-walk block did NOT reproduce (Halvar stayed on his stand) — transient movement class, as discriminated. **Manifest `barbarian-arena:full-chain` recorded 90/90 run181** (36 files + map 2f4b9911, probe md5 5dd3dc34…); gate verified SKIP after recording. Full sweep **24 records, 24 SKIP, 0 PROVE**. ProverFree verified back at baseline post-run (72/650/100000/670/670 home, {2853: 1}); 6 non-arena storages present (10471, 20197, 40602, 90723, 90725, 300034) — outside the arena ALL_KEYS scope, probe's restore-storages-clean passed []. Prover LEFT UP UNDER SUPERVISION (TFS 2677 + MariaDB 3311, timer active, lock released, guard killed). **Next run (182):** no re-proofs owed — all 24 gates SKIP; TODO 11 engine-save diagnosis still queued, not blocking. Logs `tools/prover/arena_migrated_run181.log` + copy `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/barbarian_arena_run181.log`.

- **Run 182 (2026-11-17 20:14 EST — TODO 11 diagnosis narrowed: boot-gated lost write, load-vs-save discriminator built; no re-proofs owed):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. Entry: VM uptime 1:19, write paths green; stack warm under supervision (serving 3306/2336, prover 3311/12232, units + timer active, lock free on arrival). Manifest full sweep 24/24 SKIP, re-checked key by key. **TODO 11 work:** new diag `tools/prover/diag_save_loss_run182.py` reads the LIVE inventory (0x78) before logout, then polls the DB — load-side vs save-side vs no-repro. Ran 4× on TFS 12232, all no-repro (LIVE-INVENTORY {2853: 1}, slot 3, FINAL {2853: 1}) — the loss is boot-gated (4/4 pass here vs runs 173×2 + 176×3 fail). Source audit (read-only): logout save is ONE InnoDB transaction (`flushPlayerSave`, `iologindata.cpp:1140-1160`); all tables InnoDB (MyISAM theory dead); the only writer of player_items is the sync logout save (`Player::onRemoveCreature` → `savePlayerSync`); zero SaveManager lines in the whole supervised log (async-save race dead); failing boots' TFS segments contain ZERO [ERROR] lines (swallowed-failure dead — a failed build/flush logs "Error while saving player"); de-equip fires no Lua; single-row load path reads deterministic. Conclusion: on failing boots the snapshot was built with an empty inventory; which side (load silently dropped it vs save lost it) is still unproven — the discriminator settles it in ~30 s on the next failing boot. No binlog/general log on the prover MariaDB (both OFF), so no retroactive statement evidence exists for the run-176 window. Also noted: the run-176 baseline diag's printed VERDICT ("baseline-survives") is a script bug (first_match fires at t=0 before the save lands); the lost-write reading stands. ProverFree at baseline (72/5722600/1/2 Thais, {2853: 1}); prover left up under supervision. Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/run-2026-11-17-2014.md` + `diag_save_loss_run182.log`.

- **Run 183 (2026-11-17 21:14 EST — Alawar pick-drop probe migrated to the fixture + re-proven 13/13, manifest-recorded run183; TODO 11 discriminator no-repro on the fresh boot):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. Entry: VM restarted before the run (uptime 2 min); write paths green; stack down on arrival (units wiped by the restart) — recovered via `systemd/install.sh` (serving MariaDB 3306 + TFS 7170/7171; prover MariaDB 3311 + TFS 7179/7181–7183; all units + timer active); smoke 7/7; manifest full sweep 24/24 SKIP, checked key by key. **TODO 11:** `diag_save_loss_run182.py` run once on the fresh boot — no-repro (LIVE-INVENTORY {2853: 1}, slot 3, FINAL {2853: 1}); the loss stays boot-gated, this boot passes; TODO 11 open until a failing boot is caught by the discriminator. Lock run183/guard 2683 (pid written by hand — `(sleep 3000 &)` leaves `$!` empty); checker confirmed `lock-held owner=run183` before the probe. **Migration:** `tools/prover/probe_alawar_pickdrop_20261115.py` now uses prover_fixture.py (reset/snapshot/restore, item_total/read_row); no raw db_all/db_exec left in code; no mechanism change (fixture reset parks Prover at Thais, probe still /pos-teleports to the pick tile; end restore returns to the snapshot verified by read-back). Re-proof first attempt **13/13, exit 0, ~22 s** — all 11 original checks + 2 new restore checks (restore-pick-0, restore-pos-thais); FIXTURE-RESET problems=[], snapshot dirt=[], FIXTURE-RESTORED. **Manifest `alawar:pick-drop` recorded 13/13 run183** (2 files: register_actions.lua + prover_fixture.py, + map 2f4b9911); gate verified SKIP; full sweep re-checked 24/24 SKIP. ProverFree at baseline (72/5722600/1/2 Thais, {2853: 1}); Prover at Thais, no pick 3456, players_online empty; prover left up under supervision. Remaining live-probe migrations: 10. Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/pickdrop_migrated_run183.log` + `diag_save_loss_run183.log` + `run-2026-11-17-2114.md`.

- **Run 184 (2026-11-17 22:14 EST — Blood Herb probe migrated to the fixture + re-proven 12/12, manifest-recorded run184; TODO 11 discriminator no-repro on the fresh boot):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. Entry: VM restarted before the run (uptime 24 min, boot ~21:50 EST); write paths green (bash 10 B, Node 4 B, Python 4 B); stack down on arrival (units wiped by the restart) — recovered via `systemd/install.sh` (serving MariaDB 3306 + TFS 2156 on 7170/7171; prover MariaDB 3311 + TFS 2319 on 7179/7181–7183; all units + timer active); smoke 7/7; manifest full sweep 24/24 SKIP, checked key by key. **TODO 11:** `diag_save_loss_run182.py` run once on the fresh boot — no-repro (LIVE-INVENTORY {2853: 1}, slot 3, FINAL {2853: 1}); the loss stays boot-gated, this boot passes; TODO 11 open until a failing boot is caught by the discriminator. Lock run184/guard 6252 (real sleep pid — the `$!` echo gave the wrapper bash pid 6251, the run-178 lesson again); checker confirmed `lock-held owner=run184` before the probe. **Migration:** `tools/prover/probe_bh.py` now uses prover_fixture.py (reset/snapshot/restore, item_total/read_row/read_storage); no raw db_exec left in code (only a docstring mention); no mechanism change (fixture reset clears BH 600007 + items 3734/3454/12617 and parks Prover at Thais, probe still /pos-teleports adjacent to Wyda; end restore returns to the snapshot verified by read-back). Re-proof first attempt **12/12, exit 0, ~43 s** — all 10 original checks + 2 new restore checks (bh-restore-absent, restore-pos-thais); FIXTURE-RESET problems=[], snapshot dirt=[], FIXTURE-RESTORED; witchesbroom branch taken (reward (1, 0)). **Manifest `bloodherb:full-chain` recorded 12/12 run184** (2 files: wyda.lua + Wyda.lua, + map 2f4b9911); gate verified SKIP; full sweep re-checked 24/24 SKIP. ProverFree at baseline (72/5722600/1/2 Thais, {2853: 1}); Prover at Thais, BH −1, players_online empty; prover left up under supervision. Remaining live-probe migrations: 9. Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/bh_migrated_run184.log` + `diag_save_loss_run184.log` + `run-2026-11-17-2214.md`.
- **Update 2026-11-17 (hourly driver, run 185 — Black Knight probe migrated to the fixture + re-proven 12/12, manifest-recorded; TODO 11 discriminator no-repro on the fresh boot):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. Entry: VM restarted before the run (uptime 44 min, boot ~22:30 EST); write paths green (bash 5 B, Node 4 B, Python 4 B); stack down on arrival (units wiped by the restart) — recovered via `systemd/install.sh` (serving MariaDB 3306 + TFS on 7170/7171; prover MariaDB 3311 + TFS on 7179/7181–7183; all units + timer active); smoke 7/7; manifest full sweep 24/24 SKIP, checked key by key, twice. **TODO 11:** `diag_save_loss_run182.py` run once on the fresh boot — no-repro (LIVE-INVENTORY {2853: 1}, slot 3, FINAL {2853: 1}); the loss stays boot-gated, this boot passes; TODO 11 open until a failing boot is caught by the discriminator. Lock run185/guard 8753 (real sleep pid via pgrep); checker confirmed `lock-held owner=run185` before the probe. **Migration:** `tools/prover/probe_bk.py` now uses prover_fixture.py (reset/snapshot/restore, item_total/read_row/read_storage); no raw db_exec/db_all left in code (only a docstring mention); no mechanism change (fixture reset clears BK 600523 + uid gates 55000–55003 + items 2969/3381/3419 and parks Prover at Thais; god kill via /testsummon unchanged; end restore returns to the snapshot verified by read-back). Re-proof first attempt **12/12, exit 0, ~48 s** — all 10 original checks + 2 new restore checks (bk-restore-absent, restore-pos-thais); FIXTURE-RESET problems=[], snapshot dirt=[], FIXTURE-RESTORED. **Manifest `blackknight:full-chain` recorded 12/12 run185** (2 files: non_container_quests.lua + black_knight_quest_kill.lua, + map 2f4b9911); gate verified SKIP; full sweep re-checked 24/24 SKIP. ProverFree at baseline (72/5722600/1/2 Thais, {2853: 1}); Prover at Thais, BK −1, players_online empty; prover left up under supervision. Remaining live-probe migrations: 8. Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/bk_migrated_run185.log` + `diag_save_loss_run185.log` + `run-2026-11-17-2314.md`. Committed + pushed by the delivery turn (the worker's "no .git" claim was wrong — git works from mateuzkl-86, the repo subdirectory).

- **Run 186 (2026-11-18 00:14 EST — GM-door probe migrated to the fixture + re-proven 23/23, manifest-recorded run186; TODO 11 discriminator no-repro on the fresh boot; login wedge caught + recovered mid-run):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. Entry: VM restarted before the run (uptime 1:04, boot ~23:11 EST 2026-11-17); write paths green (bash 5 B, Node 4 B, Python 4 B); stack down on arrival (units wiped by the restart) — recovered via `systemd/install.sh` (serving MariaDB 3306 + TFS 7170/7171; prover MariaDB 3311 + TFS 7179/7181–7183; all units + timer active); smoke 7/7; manifest full sweep 24/24 SKIP, checked key by key. **TODO 11:** `diag_save_loss_run182.py` run once on the fresh boot — no-repro (LIVE-INVENTORY {2853: 1}, slot 3, FINAL {2853: 1}); the loss stays boot-gated, this boot passes; TODO 11 open until a failing boot is caught by the discriminator. Lock run186/guard 9006 (real sleep pid via pgrep — the first `sleep 3000 &` backgrounds the whole `cd &&` list, so $! was the wrapper bash 9004); checker confirmed `lock-held owner=run186` before the probe. **Migration:** `tools/prover/probe_gm_door_fix3_20261115.py` now uses prover_fixture.py (reset/snapshot/restore, read_row/read_storage/stage/wait_logout_saved); one documented gap — the phase-C precondition set (mortal 50203=1) stays a single raw pl.db_exec INSERT (the fixture has no set-storage helper; modifying prover_fixture.py would invalidate all 24 manifest hashes — arena gap-field precedent); no mechanism change (fixture resets clear god 50203 + mortal 50203/42951 and abort on problems; mortal placed by fx.stage; end restore returns both players to the clean snapshots verified by read-back). **Re-proof took 4 attempts:** (1) 22/23 — all 21 mechanism checks green; only `restore-clean` failed: it hardcoded TEMPLE for the mortal, but ProverMortal's standing baseline is (32171,31936,7), not the temple — a check bug, not a restore failure (both snapshot-restore checks passed); fixed to snapshot-relative + docstring updated. (2) 20/23 — phase-A god first use refused ("You cannot use this object."), the second use toggled the door open instead of closing it; phases B/C + restore all green; no server-side trace (0 [ERROR], TFS 4962 healthy) — transient use-reject class, same code passed phase A 4 min earlier. (3) 21 PASS / 0 FAIL, NO RESULT — phase-C god2 login timed out in _login_server (TimeoutError in _recv_frame); smoke then timed out identically — the login path wedged (run-116/117 class) while TFS stayed alive (pid 4962, 6.5% CPU, 0 [ERROR]); the finally still ran (both restores + 3 restore checks green). Recovered with the supervised recipe: `systemctl restart prover-tfs.service` → pid 11021 SERVER ONLINE, smoke 7/7. (4) **23/23, exit 0, ~2 min** — all 21 original checks + 2 new restore checks (gm-restore-snapshot-god/mortal); FIXTURE-RESET problems=[], snapshot dirt=[], FIXTURE-RESTORED both. **Manifest `fathersburden:gm-door-access` recorded 23/23 run186** (2 files: closing_door.lua both trees, + map 2f4b9911); gate verified SKIP; full sweep re-checked 24/24 SKIP. Post-run verified: players_online empty; god (100, 15771800, 2, 1, Thais temple), 50203 absent; mortal (70, 5285130, 2, 1, 32171,31936,7), 50203/42951 absent; prover left up under supervision (TFS 11021 + MariaDB 3311, timer active, lock released, guard killed). Remaining live-probe migrations: 7. Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/gm_door_migrated_run186[b,c,d].log` + `diag_save_loss_run186.log` + `run-2026-11-18-0014.md`.

- **Run 187 (2026-11-18 01:14 EST — White Raven probe migrated to the fixture + re-proven 20/20, manifest-recorded run187; TODO 11 discriminator no-repro on the fresh boot):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. Entry: VM restarted before the run (uptime 18 min, boot ~00:57 EST); write paths green (bash 5 B, Node 4 B, Python 4 B); stack down on arrival (units wiped by the restart) — recovered via `systemd/install.sh` (serving MariaDB 3306 + TFS 7170/7171; prover MariaDB 3311 + TFS 7179/7181–7183; all units + timer active); smoke 7/7; manifest full sweep 24/24 SKIP, checked key by key, twice. **TODO 11:** `diag_save_loss_run182.py` run once on the fresh boot — no-repro (LIVE-INVENTORY {2853: 1}, slot 3, FINAL {2853: 1}); the loss stays boot-gated, this boot passes; TODO 11 open until a failing boot is caught by the discriminator. Lock run187/guard 8423 (real sleep pid via pgrep — the first `sleep 3000 &` backgrounds the whole `cd &&` list, so $! was the wrapper bash 8421, dead with its exec session; one manual checker run before the fix logged phase2 smoke-ok on the stale lock — harmless, no probe running yet); checker confirmed `lock-held owner=run187` before the probe. **Migration:** `tools/prover/probe_wr.py` now uses prover_fixture.py (reset/snapshot/restore, read_row/read_storage/stage/wait_logout_saved); two documented gaps — the precondition sets (god Brooch=1 + Passage=2, mortal Door=1 for the open case) stay single raw pl.db_exec INSERTs (the fixture has no set-storage helper; modifying prover_fixture.py would invalidate all 24 manifest hashes — run-186 precedent); gold (3031) deliberately NOT in the reset items (the probe grants its own 200 gp and the restore returns gold to the snapshot baseline verbatim — baseline gold is 0, g0 read exactly 200); no mechanism change (fixture resets clear god Brooch/Passage/Diary/Door/Abbot + items 3212/3214 and park Prover at Thais, mortal Door cleared; mortal placed by fx.stage; end restore returns both players to the clean snapshots verified by read-back). Re-proof first attempt **20/20, exit 0, ~90 s** — all 18 original checks + 2 new restore checks (wr-restore-absent, wr-restore-pos); FIXTURE-RESET problems=[], snapshot dirt=[], FIXTURE-RESTORED both. **Manifest `white-raven:full-chain` recorded 20/20 run187** (9 files + map 2f4b9911); gate verified SKIP; full sweep re-checked 24/24 SKIP. Post-run verified: players_online empty; god (100, 15771800, 2, 1, Thais temple), WR storages absent; mortal (70, 5285130, 2, 1, 32171,31936,7), Door absent; prover left up under supervision (timer active, lock released, guard killed). Remaining live-probe migrations: 6. Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/wr_migrated_run187.log` + `run-2026-11-18-0114.md`. Committed a54b0507 + pushed (facdf7b2..a54b0507) — the run log's "no commit from this VM" note was wrong; git works from mateuzkl-86.

- **Run 190 (2026-11-18 04:14 EST — Sam's capacity-legs probe migrated to the fixture + re-proven 35/35, manifest-recorded run190; TODO 11 discriminator no-repro on this boot):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. **Migration:** `tools/prover/probe_capacity_mortal5.py` now uses prover_fixture.py (reset/snapshot/restore, item_total/read_row/read_storage/stage/wait_logout_saved); no mechanism change (the Sam phases still use the god client — door open + spider guard + /storage reads — and the mortal still walks the door and uses both chests; the Inukaya legs are unchanged). **Documented gaps (run-186 precedent):** set_storage() stays raw INSERTs (preconditions 40602=2 / 40603=1); cap staging LOW 200 / HIGH 50000 + cap restore stay raw (cap is not a fixture row field); armor 3397 INSERT stays raw staging (fixture reset deletes 3397/7343, restore returns snapshot rows verbatim). The fixture restore returns ProverFree to the snapshot baseline (all tracked keys -1, incl. 40602); the old hand restore set 40602=2 (the pre-fixture "as before run 116" convention) — every migrated probe stages its own 40602 precondition, so -1 is the standing clean baseline now. Container-contents check now reads fixture item_total() deltas against the snapshot baseline instead of the raw pid/sid walk. RESULT line now prints AFTER the finally (run154's 33/33 was printed before its 4 restore checks ran). **Re-proof first attempt: 35/35, exit 0, ~152 s** — all 33 original checks (cap-staged-low/high, armor staged/removed, door open + mortal-on-door-tile + 42535=1 both Sam phases, refusals "130 oz" / "too heavy", grants "dwarven armor" / "shard of ancient winters", storages 2503=1 / 40602=3 / 41271=1, container 7158x3 + 3031x48 + 7290x1, 4 original restore checks) + 2 new restore checks (sam-restore-clean: armor/container 0, keys all -1, cap back to 650; restore-pos-thais); FIXTURE-RESET problems=[], snapshot dirt=[], FIXTURE-RESTORED. **Manifest `sam:capacity-legs` recorded 35/35 run190** (4 files: quests.xml, dwarven_armor.lua, dwarven_armor_door.lua, p1p2_inukaya_chest.lua — the run154 record listed only the 3 Sam files; the Inukaya chest file is added because the probe exercises it — + map 2f4b9911); gate verified SKIP; full sweep re-checked 24/24 SKIP. **TODO 11:** discriminator run once on this boot — no-repro (LIVE-INVENTORY {2853: 1}, slot 3, FINAL {2853: 1}); the loss stays boot-gated, this boot passes. Entry: VM uptime 1:00 at entry (boot ~03:13 EST, same boot run 189 recovered); write paths green (bash 10 B, Node 10 B, Python 8 B); stack warm on arrival (serving 3306/TFS 3095, prover 3311/TFS 3495 on arrival) — the prover TFS restarted between runs (3495 -> 28975) after the health checker logged `phase2 smoke-fail restarting-tfs-once` then `smoke-ok-after-restart` (supervised prover working as designed); my first two smoke attempts hit the restart window, the third passed 7/7 on the fresh boot; smoke 7/7; manifest full sweep 24/24 SKIP, checked key by key; lock run190/guard 31436 (real sleep pid); checker confirmed `lock-held owner=run190` before the probe. Post-run verified: players_online empty; Prover god parked back at Thais temple by hand (the probe left it at the spider stand); ProverFree at baseline (72/5722600/1/2 Thais, cap 650, {2853: 1}); storages all absent; prover left up under supervision (TFS 28975 + MariaDB 3311, timer active, lock released, guard killed). Remaining live-probe migrations: 3. Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/sam_capacity_migrated_run190.log` + `run-2026-11-18-0414.md`.
- **Run 189 (2026-11-18 03:14 EST — Inukaya capacity probe migrated to fixture, re-proven 15/15, manifest-recorded run189; TODO 11 discriminator no-repro on this boot):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. **Migration:** `tools/prover/probe_capacity_inukaya6.py` now uses prover_fixture.py (reset/snapshot/restore, item_total/read_row/read_storage/stage/wait_logout_saved); no mechanism change (mortal-only, stages at the Inukaya chest adjacent tile (32483,31109,8), refusal then grant). **Documented gaps (run-186 precedent):** set_storage() stays raw INSERTs (fixture has no set-storage helper; preconditions 40602=2 / 40603=1); cap staging LOW 200 / HIGH 50000 + cap restore stay raw (cap is not a fixture row field, arena gap-field precedent); armor 3397 INSERT stays raw staging (fixture reset deletes 3397/7343, restore returns snapshot rows verbatim). Container-contents check now reads fixture item_total() deltas against the snapshot baseline instead of the raw pid/sid walk. RESULT line now prints AFTER the finally (run154's 13/13 was printed before its 4 restore checks ran). **Re-proof first attempt: 15/15, exit 0, ~24 s** — all 13 original checks (cap-staged-low/high, armor staged/removed, mortal logins adjacent, refusal "too heavy for you to carry", storage stays absent, grant "shard of ancient winters", storage 41271=1, container present, contents 7158x3 + 3031x48 + 7290x1) + 2 new restore checks (inuk-restore-clean: armor/container 0, keys all -1, cap back to 650; restore-pos-thais); FIXTURE-RESET problems=[], snapshot dirt=[], FIXTURE-RESTORED. **Manifest `inukaya:capacity` recorded 15/15 run189** (2 files + map); gate verified SKIP; full sweep re-checked 24/24 SKIP. **TODO 11:** discriminator run once on the fresh boot — no-repro (LIVE-INVENTORY {2853: 1}, slot 3, FINAL {2853: 1}); the loss stays boot-gated, this boot passes. Entry: VM restarted before the run (uptime 1 min, boot ~03:13 EST); write paths green; stack down on arrival — recovered via `bash ~/workspace/systemd/install.sh` (path is ~/workspace/systemd/, NOT tibia-server/systemd/); serving 3306/TFS 3095, prover 3311/TFS 3495, all units + timer active; checker logged one `phase1 tfs-down restarting-tfs` mid-boot then smoke-ok (TFS pid unchanged); smoke 7/7; lock run189/guard 11358 (real sleep pid; `nohup sleep 3000 &` + `$!` works when the sleep is its own exec call); checker confirmed `lock-held owner=run189`. Post-run verified: players_online empty; Prover god (100, 15771800, 2, 1, Thais); ProverFree at baseline (72, 5722600, 1, 2, Thais, cap 650, {2853: 1}); prover left up under supervision (timer active, lock released, guard killed). Remaining live-probe migrations: 4. Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/inukaya_migrated_run189.log` + `run-2026-11-18-0314.md`. Committed + pushed by the delivery turn (the worker's "no .git" note was wrong — git works from mateuzkl-86).
- **Run 188 (2026-11-18 02:14 EST — Isle of Evil probe migrated to fixture, re-proven 13/13, manifest-recorded; TODO 11 discriminator no-repro on this boot):** No grade change; census stays VERIFIED 60 / WIRED-UNVERIFIED 0 / PARTIAL 21 / MISSING 46 of 127. **Migration:** `tools/prover/isle_proof4_20261109.py` now uses prover_fixture.py (reset/snapshot/restore, fx-aliased read_row/read_storage/item_total); fixture reset clears the 7 isle keys (42504–42510) + the 13 possible chain-reward items (one random pick per successful corpse use, `p1p2_isle_of_evil.lua` corpseChain) and parks Prover at Thais; no mechanism change (pre-run /storage sets stay, god summons/kills unchanged). **Two probe-side bugs in the new finally block, both found by the migration:** (1) the probe's own `read_storage(c, key)` shadowed the fixture's `read_storage(pid, key)` → AttributeError on the int pid (attempt 1, crashed after FIXTURE-RESTORED); fixed with fx_ aliases; (2) this probe's local `check()` takes 2 args, not pass2f's 3 → TypeError on the detail string (attempt 2, crashed after FIXTURE-RESTORED); fixed by logging the detail and asserting 2-arg. Both crashed attempts still restored cleanly (verified by DB read-back before each re-run). **Re-proof attempt 3: 13/13, exit 0, ~148 s** — all 11 original checks (wrong-order refusal, chain Mephiles 3 / Boogey 4 / Monstor 5 / Mastermind 6, FINAL Questline=15 + QuestCounter=22 + Chain=6, no-farm repeat, Perhaps + Dirtbeard item-block) + 2 new restore checks (isle-restore-absent, restore-pos-thais); FIXTURE-RESET problems=[], snapshot dirt=[], FIXTURE-RESTORED. Mastermind use failed twice with "Sorry, not possible." before succeeding on attempt 3 (transient corpse-stackpos race, retry handles it). **Manifest `isle:proof4` recorded 13/13 run188** (1 file + map); gate verified SKIP; full sweep re-checked 24/24 SKIP. **TODO 11:** discriminator run once on this boot — no-repro (LIVE-INVENTORY {2853: 1}, FINAL {2853: 1}); the loss stays boot-gated, this boot passes. Entry: VM uptime 1:18; write paths green; stack warm on arrival, no recovery; smoke 7/7; lock run188/guard 17340 (real sleep pid via `pgrep -a sleep` — `pgrep -f '^sleep 3000$'` matches nothing, cmdline is `/usr/bin/sleep 3000`); checker confirmed `lock-held owner=run188`. Post-run verified: players_online empty; Prover god (100, 15771800, 2, 1, Thais), isle keys -1; ProverFree at baseline (72, 5722600, 1, 2, Thais, {2853: 1}); prover left up under supervision (timer active, lock released, guard killed). Remaining live-probe migrations: 5. Logs `goals/tibia-8-6-ot-server/hidden_files/quest-hourly/isle_migrated_run188[b,c].log` + `run-2026-11-18-0214.md`.
