---
node: records-lowering-and-emit
layer: navigation
related: [records/README, arcs/lowering-and-emit-arc, goals/self-hosting, goals/emitted-speed, status-ledger, index]
status: current
updated: 2026-09-29
---

# Lowering and emit arc

Every row is a claim [[arcs/lowering-and-emit-arc]] makes, beside what was
measured against it. The prefix is `LE`. [[records/README]] fixes the six fields
and the rule that a row whose `checked:` date predates the last change to the
files it cites is unverified.

### LE-01 the arc's unanchored FLAG was discharged by the goal edit it asked for

- state:    FIXED
- claim:    `docs/arcs/lowering-and-emit-arc.md:406-418` read that this arc is unanchored on the `arc -> goal done-condition` rung, that `docs/goals/self-hosting.md` conditions 4 and 5 name `[[arcs/sys-face-arc]]` and nothing else, and that four goal edits are owed: the conditions naming this arc, the table row opened at 23 elements, the "other three subject arcs" sentences reduced, and the honest limit's 39 corrected.
- measured: every one of the four landed at `749ce10`. Condition 4 at `docs/goals/self-hosting.md:62-64` names `[[arcs/lowering-and-emit-arc]]` with the requirements carrying it, the subject-arc table at `:102-107` carries this arc's row opened with 23 elements, and `:173` marks the honest limit that read *"39 of the compiler's own built elements hold no roster row"* as corrected in place. `python3 tools/lens/lens.py chain` reads `arc -> goal done-condition` at 37 of 37 on 2026-09-18, where the FLAG recorded 34 of 35. The FLAG's own spans `:91-96` and `:104-108` point into the pre-edit goal and land elsewhere now. The half that stands is the `⚑` at `docs/goals/self-hosting.md:124`: `docs/goals/README.md:48` still reads *"none open, and see Rules"* for this goal.
- evidence: docs/arcs/lowering-and-emit-arc.md:406-418, docs/goals/self-hosting.md:62-64, :102-107, :124, :173, docs/goals/README.md:48
- checked:  2026-09-18
- element:  none. The verdict is AMEND and the correction is in place at `docs/arcs/lowering-and-emit-arc.md:406-418`

### LE-02 the W^X question the arc routed to `E132` is `E34`'s own wanted

- state:    FIXED
- claim:    `docs/arcs/lowering-and-emit-arc.md:215`, the `E34` roster row `lowering-and-emit/LE15`, read *"The W^X question is `E132`'s, rostered by [[arcs/runtime-loading-arc]], and this row states the segment flags without asking them to change"*, and the arc's *What this arc does not take* repeated it at `:295-298` as `LE15` asking for no change to the flags.
- measured: the artifact's side moved. `records/author-calls.md:100` ruled 2026-09-18 that the static-ELF segment split is `E34`'s, carried as a wanted on this row, minting nothing: this arc at `:197` and `docs/arcs/substrate-floor-arc.md:173` each declare their arc allocates no number, and a second RW `PT_LOAD` at the code-off page boundary sits inside ELF / executable format as `E34` already defines it. The emitter says the same in its own comment: `lib/lowering/x64/elf.chiral:59-64` calls the split *"the named W^X follow-on (needs code-off page alignment)"* while `:70` writes `p_flags` `7`. `docs/arcs/runtime-loading-arc.md:208-212` already refuses the split on the other side and names this row as its carrier. Both spans are corrected in place and marked. Two things did not move: `LE15` stays `built` on `E34`, because the element is built and the split is owed work stated on a built row, and no element mints. The arc's requirement 4 at `:174` reads *"`E34`'s own header says `RX` against the `RWX` its code writes"*, which is a separate claim and was re-tested rather than assumed: `lib/lowering/x64/elf.chiral:6` still says *"one 56-byte RX PT_LOAD"* against `:60` and `:70`, so it stands unedited.
- evidence: docs/arcs/lowering-and-emit-arc.md:215, :295-302, :174, :197, records/author-calls.md:100, lib/lowering/x64/elf.chiral:6, :59-64, :70, docs/arcs/substrate-floor-arc.md:173, docs/arcs/runtime-loading-arc.md:208-212
- checked:  2026-09-18
- element:  none. The verdict is AMEND and both corrections are in place at `docs/arcs/lowering-and-emit-arc.md:215` and `:295-302`. The typed seal stays `E20`, `design` at `docs/elements/ledger.md:162`

### LE-03 the compiler's own pass work had no roster row, and this arc takes it

- state:    FIXED
- claim:    `docs/arcs/lowering-and-emit-arc.md` served [[goals/self-hosting]] alone, refused [[goals/emitted-speed]] in its `goals:` field, and stated six requirements over reach, closure, identity, state claims, the label space and a second instrument. None reached what a compile spends inside the passes this arc rosters.
- measured: the artifact's side moved. `.planning/LANGUAGE-PROFILE-2026-09.md` (`2131616`) measured a self-compile at 0.81 s and 385 MB on HEAD `96f40ee`, 56% of its self time a linear name scan by byte-wise `str-eq` inside this arc's passes, `ctor-tag` 13.8% inclusive, a second erase of every function at 70 ms and 29.0 MB, and an appending accumulator at 28.0 MB; it found a closed constant rebuilt per reference and no reachability prune, and gave six of its twelve fixes no owning row. The verdict is RESCOPE: requirement 7 is added, tied to [[goals/emitted-speed]] condition 4 over `bin/chirality-bin` short of that condition's owed budget, and rows `LE25` to `LE30` are drawn `open` and `unminted`, one per profile item 1, 2, 3, 4, 9 and 12. `LE25` to `LE28` move no emitted byte and carry the BUILD RULE as their whole check; `LE29` waits on `enforcement/N23`; `LE30` moves emitted bytes and falls outside the rewrites `opt-tfns` adopts. Items 5, 8 and 11 stay with `emitted-speed`, 6 with `text-tools`, 7 with `memory-discipline/M4` and 10 with `memory-discipline/M2`. Two things did not move: the first six requirements and rows `LE1` to `LE24`. [[goals/emitted-speed]] condition 4 still reads *"Unopened, and it holds no arc file"* at `docs/goals/emitted-speed.md:98`, which this run does not edit.
- evidence: docs/arcs/lowering-and-emit-arc.md:21-33, :121-126, :147, :158-159, :217-232, :267-272, :337-347, .planning/LANGUAGE-PROFILE-2026-09.md §"Ranked language fixes", docs/goals/emitted-speed.md:92-104
- checked:  2026-09-29
- element:  none. The verdict is RESCOPE and the six rows it drew carry `unminted`

### LE-04 the closure instrument and six enforcement items had no row here, and this arc takes them

- state:    FIXED
- claim:    `docs/arcs/lowering-and-emit-arc.md` held thirty rows. Requirement 2 was observed by a census a person runs, and no row asserted that a named module sits inside the compiler's closure. `LE19` wanted the interpreter's header corrected and the interpreter reached, and named neither totality nor a closed result. `LE22` wanted the Phase 12 script and left the floor's `Gate` type alone. No row held the interpreter's extern face, a function returning the shipped pre-erase program, or the checked `Sig` beside the lowered program.
- measured: the artifact's side moved. Queue FE2 and `docs/definitions/bug-classes.md:218-224` found every closure scan asserting the other direction and three arcs stating the closure as requirement 2 with no instrument; [[arcs/enforcement-arc]]'s 2026-10-01 disposition (`c150aa6`, `:674-694`) sent items 22, 36, 38, 40, 41 and 42 here. The verdict is RESCOPE. `LE31` is drawn for the closure assertion and serves requirement 2 of this arc, `checker-core` and `substrate-floor`. `LE19` widens with items 22 and 41: `interp.chiral:68-71` is `=>` and `:52`, `:58` and `:105` answer a sentinel. `LE22` widens with item 36: `Gate` carries one `MutRun` at `lib/evidence/test-floor.chiral:641`. `LE32` is drawn for item 40 because `docs/elements/specs/E15-reference-interpreter-SPEC.md` §3 decision 2 places the extern face in a separate module. `LE33` is drawn for items 38 and 42. Every cited span re-opened 2026-10-01 holds except `lib/lowering/compile-back.chiral:252-274` and `:255-256` at `docs/arcs/parts/enforcement-N12.md:247`: `LE28` and `E203` moved `lower-defs` to `:249-267` and its `nil` arm to `:252-253`, and that part is outside this run. The count line and the coverage section also carried two stale counts, seven unminted after `LE27` took `E203` and eighteen `bind` rows where nineteen stand, corrected with `⚑`.
- evidence: docs/arcs/lowering-and-emit-arc.md roster rows LE19, LE22, LE31 to LE33, §Roster count line, §Coverage, §Resume state 2026-10-01 entry; docs/definitions/bug-classes.md:218-227; docs/arcs/enforcement-arc.md:691-711; docs/arcs/parts/enforcement-N11.md:314, enforcement-N12.md:247, enforcement-N13.md:309-311; lib/evidence/interp.chiral:17-20, :31-38, :52, :58, :68-71, :105; lib/evidence/test-floor.chiral:641; lib/lowering/compile-front.chiral:366-373; lib/lowering/compile-back.chiral:249-267; prog/optimizer-census.prog:153-163
- checked:  2026-10-01
- element:  none. The verdict is RESCOPE; `LE19` and `LE22` keep `E15` and `E168`, and `LE31` to `LE33` carry `unminted`

### LE-05 two loaded defs drop at lowering with the callee alone named, and this arc takes them as requirement 8

- state:    FIXED
- claim:    `docs/arcs/lowering-and-emit-arc.md` served [[goals/self-hosting]] and [[goals/emitted-speed]], refused [[goals/enforcement]], stated seven requirements and held thirty-three rows. None asked that a def the kernel accepts lower, or that its refusal name why, and GAP-29 and GAP-32 had no owner.
- measured: **AMEND.** Trigger: an author call answered, `records/author-calls.md:708`, `ruled` 2026-10-06, the author's ⚑ of 2026-10-07 (*"the answer to 1 is obvious"*): this arc gains an eighth requirement, every def that loads lowers or the refusal names why, takes [[goals/enforcement]] condition 2 for it, homes GAP-29 as `LE34` and GAP-32 as `LE35`. The arc moves; the code does not. Both sites re-read 2026-10-07: `term->ntalty` (`lib/lowering/compile-front.chiral:60-72`) sends a `t-tcon` argument that is a global, a literal or a constructor to `(_ (none))` at `:72`, `peel-def` (`:211-223`) returns `none` and `peel-globals` (`:226-233`) drops the def; `term->ncore`'s `t-app` arm reads erased positions only off a `t-global` or `t-prim` head (`:120-121`), so a local head's type argument falls to `(_ (none))` at `:134`. Both are reported at `lib/lowering/upper/lower.chiral:281`, naming the callee. Probes on `bin/chirality run`, 2026-10-07: `need` at `(Tag t128)` over `(data TagLen () (t64) (t128))` fails `call target not lowered: need`; `go` applying `(cb I64 4)` to a global callback fails `call target not lowered: go`; `need` generic over `(0 i TagLen)` exits 4. GAP-29's `about` cited `lib/lowering/upper/lower.chiral:45-49`, `ttype`'s `u-tcon` arm, whose callers `types-lower?` and `eligible?` (`:77-94`) have none outside that file (grep over `lib/` and `prog/`); corrected to `compile-front.chiral:60-72` with `⚑`, and GAP-32's evidence carried the same span, corrected likewise. The arc's goals field, requirements count, roster count line, coverage and origin notes were corrected in place at `9335e67`, each under a `⚑` line
- evidence: records/author-calls.md:708; records/lenses/gaps.md GAP-29, GAP-32; docs/goals/enforcement.md:40-45; lib/lowering/compile-front.chiral:60-72, :116-134, :211-233; lib/lowering/upper/lower.chiral:37-49, :77-94, :281; docs/arcs/parts/crypto-primitives-K27.md §2; docs/arcs/parts/crypto-primitives-K44.md §2; docs/arcs/lowering-and-emit-arc.md goals field, requirement 8, roster rows LE34 and LE35, §Roster count line, §Coverage, §Resume state 2026-10-07 entry
- checked:  2026-10-07
- element:  `lowering-and-emit/LE34` and `lowering-and-emit/LE35`, `unminted`, state `open`. GAP-29's and GAP-32's `owner:` point at them. Next stage `element-design` on `LE34` after PRB-112's row on `enforcement`, GAP-28's and `checker-core/CK31`; `LE35` waits on nothing. No element minted, nothing under `lib/` or `prog/` changed

### LE-06 `e170_fixed_digest` reads an old-tree anchor and exits 3, carried KNOWN_RED in Phase 12

- state:    OPEN
- claim:    `tools/test/samples/e170_fixed_digest.prog` header: the fixture runs to exit 0 over its fixed anchor
- measured: 2026-11-07 by the Phase 12 build. The anchor it reads, `scaffold/tests/fixed/end-module-prelude.txt`, is a path the doc hoist removed (`docs/arcs/parts/enforcement-N46.md:150`, `:420`), so the fixture takes its own case 3 and exits 3. `prog/gate-test-floor.chiral` pins it as `ran exit 3` and goes red when that moves
- evidence: tools/test/samples/e170_fixed_digest.prog; prog/gate-test-floor.chiral KNOWN_RED table; tools/test/test-floor.sh
- checked:  2026-11-07
- element:  `enforcement/N46`

### LE-07 `e170_port_zeros` no longer builds since E171 refuses its zero Z4, carried KNOWN_RED in Phase 12

- state:    OPEN
- claim:    `tools/test/samples/e170_port_zeros.prog` header `:9-13`: the per-port zero map holds, and the day a zero is refused the map is re-measured
- measured: 2026-11-07 by the Phase 12 build. `bin/chirality check` refuses the fixture with `load: effectful application at a pure seat`; E171 (`d47f5ce5`) closed zero Z4, `pe-pure-write`. The per-port map in `.planning/RUNG1-CHECKLIST.md` owes the re-measure the header names. `prog/gate-test-floor.chiral` pins the refusal and goes red when it moves
- evidence: tools/test/samples/e170_port_zeros.prog:9-13; prog/gate-test-floor.chiral KNOWN_RED table
- checked:  2026-11-07
- element:  `lowering-and-emit/LE23`

### LE-08 `LE26` planned its tag and owner maps keyed by constructor name alone, the lookup PRB-188 convicts and `E294` deletes

- state:    FIXED
- claim:    `docs/arcs/lowering-and-emit-arc.md:303`, roster row `lowering-and-emit/LE26`: two maps built once per compile, *"one from constructor name to tag and one from constructor name to owning type"*, read in place of `ctor-tag` and `boxed-of`'s walk through `dname-of`.
- measured: **AMEND.** Trigger: PRB-188 (`records/lenses/problems.md:2606`), a checked program that declares a constructor name a port record also declares runs the wrong arm of its case, because erase reads a tag and a boxedness by constructor name; and `E294` (design `docs/arcs/parts/lowering-and-emit-LE40.md`, SPEC `docs/elements/specs/E294-constructor-resolved-through-own-data-SPEC.md`), which deletes `ctor-tag`, `dname-of` and `boxed-of` and reads every tag inside the `dn` the instruction or case carries (SPEC `:172-187`). The trigger's side moved. Built as written, `LE26` would rebuild PRB-188 once per compile, which the LE40 design names at `:216-218` and its question 5 at `:361`. The row now plans one map keyed by `dn`, each entry the type's constructor tags and its all-nullary flag, read in place of the `find-ddata`, `dctor-index` and `all-nullary` walks `E294` leaves (`lib/lowering/tal/erase.chiral:46-54`, `:69-71`); the owner map is dropped, since every `i-con` carries `dn` (`lib/lowering/tal/ssa.chiral:31`) and `E294` gives `tt-case` one. `dn` alone names one declaration because the loader refuses a redeclared type (`lib/module/loader.chiral:746`, `:768`; LE40 probe d0), so the key carries no module path; a ruling at `records/author-calls.md:740` option (c) is the trigger that would add `MAP.md:54-65`'s module path. The 2026-09-29 shares (13.8% and 3.5%) are over deleted functions and the row now owes their re-measure on `E294`'s binary; its blocking condition reads `E294` built. Prior art: FD-16 (`records/findings.md:161`) pins GHC Core's alternative holding the `DataCon` and OCaml's Lambda switch holding resolved tags, so in both a tag is reached through its type before lowering. How GHC stores a constructor's tag on its `DataCon` is unpinned and owed to `research` if `LE26`'s design leans on it. `tools/pack/pack.py lowering-and-emit/LE26 --revisit` resolves no artifact, since the row has no design, so the bundle was read by hand.
- evidence: docs/arcs/lowering-and-emit-arc.md:303; records/lenses/problems.md:2606-2618; docs/arcs/parts/lowering-and-emit-LE40.md:216-218, :361, :401; docs/elements/specs/E294-constructor-resolved-through-own-data-SPEC.md:172-187, :338-339; lib/lowering/tal/erase.chiral:46-83, :195, :211, :259-269; lib/lowering/tal/ssa.chiral:31; lib/module/loader.chiral:746, :768; records/author-calls.md:740; MAP.md:54-65; records/findings.md:161. No design under docs/arcs/parts/ and no SPEC under docs/elements/specs/ exists for `LE26` (`ls` and `grep -l LE26`)
- checked:  2026-11-08
- element:  `lowering-and-emit/LE26`, `unminted`, state `open`; waits on `E294` built, then `element-design` after `E294`'s binary re-measures the walk it leaves. The owed-revisit lines in `E294`'s SPEC (`:338-339`) and the LE40 design (`:401`) are discharged by this row and still read as owed.

