# MASTER TASK LIST — Tibia 8.6 server: NPCs + Quests

**Purpose:** one DONE vs TODO list so no work is ever redone. Every entry cites
its source file or commit. Nothing here is invented: no positions, prices,
rules, or names that are not in a source record.

**As-of:** 2026-10-27. Live = deployed through window 3 (commit `534ee208`).
Branch = `fix/windows-x86-mariadb` (tip moves with every batch — see git log).
**Ruling (Jared 2026-10-27 ~01:47 EDT): PORT ALL NPCs, never place newly ported
NPCs in the map** — ports are banked as reusable files for future servers;
outfits + spawns are target-server decisions at use time.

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

### 1A. DONE + LIVE (deployed through window 3, `534ee208`)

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

### 1B. DONE + BRANCH, NOT LIVE (banked at `b643aed6`, deploy via a window)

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

### 4B. DONE + BRANCH (pilots, not live)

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

---

## 5. Quests TODO (program-queue order)

Source: `client-test/linux-client/readiness/QUEST-DEEP-PROGRAM-2026-10-26.md`
unless noted. Order is player impact first.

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
   - Banshee reward chest uid 15043 — EXISTS on live at (32202,31812,8)
     (2472 chest, full-position live-map scan 2026-10-26). Remaining work
     is an in-game open test, NOT a map create (U3 resolved 2026-10-27).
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
   demon_legs trio, formorgar_hoist, hydra_egg, demon_oak pair, thieves
   fish_napping, wrath mission04, mintwallin pair, naginata_quest,
   white_pearl, walkback movements. (Yalahar war_golem is counted under
   B-full starters above, not twice.)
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
- **Branch spawn drift — close in a future window.** Live's
  world-spawn.xml carries VPS-only lines the branch lacks (9 Zalamon/Husky
  lines from the window-2 merge); window 3 deliberately preserved live's
  file. Reconcile branch vs live in a window with EXPLICIT spawn-file
  handling — never overwrite live's file blindly.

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
