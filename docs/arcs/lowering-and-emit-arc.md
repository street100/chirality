---
node: arc-lowering-and-emit
layer: navigation
related: [arcs/README, goals/self-hosting, goals/emitted-speed, goals/enforcement, records/lenses/gaps, arcs/enforcement-arc, arcs/emitted-speed-arc, arcs/checker-core-arc, arcs/sys-face-arc, arcs/independent-judgment-arc, arcs/ownership-and-trust-arc, arcs/runtime-loading-arc, banks/verification, banks/erasure, banks/module, status-ledger, bug-classes, working-discipline, decisions/decision-scope, decisions/decision-work-ids, decisions/decision-backend, elements/catalog, records/homing-triage, records/findings, records/lenses/problems, records/author-calls, index]
status: current
updated: 2026-10-07
---

# Arc: lowering-and-emit

- goals: [[goals/self-hosting]], condition 5: "Every built element of the
  compiler holds a roster row in an arc." The same goal's condition 4 is served
  by requirements 1, 2 and 3 below, which state over this arc's own code the
  reach and assertion that condition names. `docs/goals/self-hosting.md:102-107`
  is the table that names this arc as one of four subject arcs, opened
  2026-09-18, and `:92-100` gives it both conditions in one sentence: each
  "rosters the elements of that subject that no other arc rosters, and states
  over the same code the reach and assertion requirements condition 4 names".
  **This arc claims none of conditions 1 to 3**, and `LE24` states why while taking the
  phase that would gate them.
- goals: [[goals/emitted-speed]], condition 4: "**A shipped native tool runs
  inside a declared budget.**" `docs/goals/emitted-speed.md:92-104`. Requirement
  7 carries it over one tool, `bin/chirality-bin`, which is shipped
  (committed, [[goals/self-hosting]] condition 2) and native, and whose own
  passes are this arc's code. The condition's budget is owed at `:99-102`, so
  requirement 7 is observed by the work its rows remove, and no budget gate reads it.
  ⚑ This field read *"No second goal is served. [[goals/enforcement]],
  [[goals/emitted-speed]] and [[goals/independent-judgment]] were each tested
  against this roster and each is refused"*. `.planning/LANGUAGE-PROFILE-2026-09.md`
  measured on 2026-09-29 that 56% of a self-compile's self time is linear name
  lookup inside this arc's passes and that no roster row owns it, so
  [[goals/emitted-speed]] is taken for requirement 7 alone. The other two stay
  refused. ⚑ *2026-10-07: "The other two stay refused" stands for
  [[goals/independent-judgment]] alone.* [[goals/enforcement]] is taken by the
  author at `records/author-calls.md:708`, ruled 2026-10-06 and extended
  2026-10-07, for requirement 8, the entry below.
- goals: [[goals/enforcement]], condition 2: "**Every refusal speaks a judgment
  with evidence.**" `docs/goals/enforcement.md:40-45`. Requirement 8 carries it
  over one refusal, the def that loads and is dropped at lowering, whose skip
  chain today names the callee and not the type that stopped it. Taken for
  requirement 8 alone, by the author at `records/author-calls.md:708`.
- reserved element block: **none**. Twenty-three of the thirty-five rows carry an
  element minted long before this file, ⚑ *this read "thirty-three rows" until
  `LE34` and `LE35` were drawn 2026-10-07,* and the arc-local ids per
  [[decisions/decision-work-ids]] spell the letters `LE`, for lowering and emit:
  `lowering-and-emit/LE1` upward. A grep for `LE` followed by a digit over
  `docs/`, `records/` and `.planning/` returns nothing, verified 2026-09-18. The
  subject's category code in `docs/elements/ledger.md:128` is `CG`, which
  [[arcs/checker-core-arc]]'s `CK` follows; `CG` is declined here because a grep
  for `CG` followed by a digit hits `.planning/sources/PDFSPEC.txt:48609`, where
  it is a PDF content-stream operator, so the id would not be greppable. The
  two-letter form follows `sys-face`'s `SF`, `checker-core`'s `CK` and
  `tool-authority`'s `TA`.
- build-state authority: [[status-ledger]]
- checklist: [[records/lowering-and-emit]], prefix `LE`.
- neighbour: [[arcs/emitted-speed-arc]], stated in full under *What this arc does
  not take*. That arc owns what emitted code costs. This arc owns whether the
  emitter's own parts are reached and gated at all, and since 2026-09-29 the
  work those parts do per compile.

## Why this arc exists

Condition 5 is the homing invariant [[goals/README]] states at `:27`. Measured
2026-09-18 against the working tree: `docs/elements/ledger.md` §CG holds 25 rows,
five of them already rostered (`E16`, `E17` and `E18` by
[[arcs/enforcement-arc]], `E71` by [[arcs/ownership-and-trust-arc]], `E146` by
[[arcs/file-types-arc]]), and **twenty hold no roster row anywhere**. The goal's
own cell for this arc names thirteen elements and three of them sit outside §CG:
`E34` in §FMT, `E69` and `E95` in §EF. None of the three holds a roster row
either, and each is named in the cell's subject sentence, so this arc takes
twenty-three rows and the seam is that sentence rather than the category alone.

Condition 4 reads the same claim over the compiler's parts. Its failure shape is
`docs/definitions/bug-classes.md:171-173`: a rule can be written, compile
cleanly, pass the suite, get marked built in the catalog, then run on no path.
This subject is where that shape is cheapest to observe, because the emit path
ends in an artifact a person can run. **Nine roots exist that were written to
verify elements of this roster, six of them pass when run by hand, and no phase
script names one of the nine.**

## What the tree already holds

Measured 2026-09-18 against the working tree. [[banks/INDEX]] holds thirteen and
three own pieces of this territory. [[banks/erasure]] refracts the three
independent droppings and places representation erasure at
`lib/lowering/tal/erase.chiral`, which is where the porttype carriers of `G2`
land. [[banks/verification]]'s backend shard is the 37-field `Mach` seam at
`lib/lowering/mach/mach.chiral`, used beside `lib/lowering/x64/mach.chiral` and
`lib/lowering/listing/mach.chiral`, and its own ⚑ at
`docs/banks/verification.md:309` records that the third instance went with the C
target on 2026-09-01. [[banks/module]] §4 refracts the namespace question and
places the label collision of `G4` at the codegen tier rather than the design
tier. None is re-derived below.

| group | what exists today | where | rung |
|---|---|---|---|
| G1 the upper pipeline | lowering, pure terms to tal with slot allocation, 420 lines inside the closure and reached by every compile. `docs/elements/catalog.md` and `enforcement/N6` both cite it at 407 lines | `lib/lowering/upper/lower.chiral`, driver `lib/lowering/compile-back.chiral:252` | IMPLEMENTED |
| G1 | closure conversion and quantities-to-tal, 1,434 lines plus a 295-line stateful driver that `lib/lowering/compile-front.chiral` imports, so both are inside the closure. Quantities reach the floor through `dqty->i` | `lib/lowering/upper/closconv.chiral`, `lib/lowering/upper/closconv-driver.chiral:30` | IMPLEMENTED |
| G1 | ⚑ **`E69`'s catalog cell reads "not built" over a driver the compiler imports.** `docs/elements/catalog.md:263` says *"not built; 'later milestone' prose only until now"*; the ledger row was corrected to `built` on 2026-09-04 and `closconv.chiral:1` names the element in its own first line | `docs/elements/catalog.md:263` against `lib/lowering/upper/closconv.chiral:1` | a false claim |
| G1 | the signature pre-scan, built: `def-sigs` is declared at `lib/lowering/compile-back.chiral:77`, defined at `:78`, and called at `:331` before the per-function loop, so a mutually recursive effectful call resolves at lowering with no forward-reference failure | `lib/lowering/compile-back.chiral:77-80`, `:331` | IMPLEMENTED |
| G1 | ⚑ **effectful mutual recursion works and its catalog cell says it does not.** Measured 2026-09-18 by a four-line probe: two `=>` functions calling each other through one `(declare ...)` compile and the program exits 42. `docs/elements/catalog.md:419` reads *"Not built; scriba blob loads clean (E94 provides capacity) but `compile-main` label dropped during effectful mutual recursion"* | probe recorded on `LE5`; `docs/elements/catalog.md:419` | a false claim |
| G1 | ⚑ **the loader still requires the `(declare ...)`.** The same probe with the forward declaration removed fails at `load: unknown name is-odd`, so the pre-scan `E93` delivers sits at the lowering stage and surface name resolution is unchanged | probe recorded on `LE4` | IMPLEMENTED as scoped |
| G1 | the skip chain as typed values, built: `SkReason`, `SkRec` and the blame formatter in one 122-line decl home named for the element on its first line, imported by `lib/lowering/compile-back.chiral:20` and joined into `r-skipped` by `lib/typing/diag.chiral` rather than copied | `lib/lowering/skip-diag.chiral:1`, `lib/typing/diag.chiral:57` | IMPLEMENTED |
| G1 | ⚑ **the per-expression skip reason is still a bare string.** `ExprR`'s `er-skip` carries `(reason Str)` and three of its construction sites `str-cat` a message, so the typed sum landed at the `lower-defs` level and `lower.chiral`'s own arm did not move. `docs/elements/catalog.md:424` puts the file at 79 lines against 122, and the `native-prim?` resolution it demands is discharged by deletion: a grep over `lib/` and `prog/` returns nothing | `lib/lowering/upper/lower.chiral:125`, `:239-246` | IMPLEMENTED in part |
| G1 | ⚑ **`E94`'s capacity limit has no measurement in the tree and its two authorities disagree about what it is.** The ledger reads `flight` and the catalog reads *"Not built; scriba compiles without linkage, fails with all 5 linkage files"*. No count of forms or data types appears in either, and `records/lenses/unspoken.md` UNS-34 admits the element as unhomed | `docs/elements/ledger.md:135`, `docs/elements/catalog.md:399` | unmeasured |
| G2 the floor and its carriers | the erase peel and its prim-to-library table, 285 lines inside the closure, which is where a handle porttype becomes a machine word | `lib/lowering/tal/erase.chiral` | IMPLEMENTED |
| G2 | the three porttype carriers, all three built and each with a landed root. `e123_porttype_carrier.prog` and `e145_be_peek_roundtrip.prog` both exit 42, run 2026-09-18 | `prog/samples/`, `tools/test/samples/` | IMPLEMENTED |
| G2 | the primitive families, built at the surface with the encoder arms behind them: `band`, `bor`, `bxor` and `shl` as externs at `lib/prelude/prelude.chiral:67-70` with their `Op` constructors at `:38-39`, `shr` and `sar` beside them, and `bput-u16-le` at `lib/lowering/tal/bytes.chiral:628` | `lib/prelude/prelude.chiral`, `lib/lowering/tal/bytes.chiral:628` | IMPLEMENTED |
| G2 | ⚑ **the roots that verify them pass and nothing dispatches them.** `e108_shift.prog` and `e109_bput_u16_le.prog` both exit 42, run 2026-09-18, and neither basename appears in any `tools/test/*.sh` | `prog/samples/e108_shift.prog`, `prog/samples/e109_bput_u16_le.prog` | absent |
| G3 the machine and the file | the x86-64 encoder, 1,766 lines inside the closure, driving a target-independent 573-line `emit-core` through the 37-field `Mach` seam with a 170-line relocation pass | `lib/lowering/x64/mach.chiral`, `lib/lowering/mach/emit-core.chiral`, `lib/lowering/mach/asm-reloc.chiral` | IMPLEMENTED |
| G3 | ⚑ **`E19`'s catalog cell names four modules and one of them exists nowhere.** `docs/elements/catalog.md:119` reads *"**Already chirality** `lib/emit-core/mach/mach-x64/asm-reloc`"*; `find lib -name 'mach-x64*'` returns nothing and the other three moved under `lib/lowering/mach/` and `lib/lowering/x64/` | `docs/elements/catalog.md:119` | a stale citation |
| G3 | ⚑ **exactly one gate script names any file of the code generator, and it belongs to another element.** `tools/test/mul-widen.sh` is Phase 32 under `E189`'s name. A grep for `op-bytes`, `x64/mach`, `mach.chiral`, `elf.chiral` and `emit-core` over `tools/test/*.sh` returns that one file | census over `tools/test/*.sh`, 2026-09-18 | absent |
| G3 | the executable format, built and on every path: `elf-file` wraps an emitted code batch in a 64-byte Ehdr plus one 56-byte PT_LOAD, `lib/lowering/compile-emit.chiral:18` imports it and `:144` calls it, so every ELF this tree emits is that function's output | `lib/lowering/x64/elf.chiral:79` | IMPLEMENTED |
| G3 | ⚑ **the element's own header contradicts its own code, and the code is the reasoned half.** `:6` says *"one 56-byte RX PT_LOAD"*; `:60` says *"RWX (PF_R|PF_W|PF_X = 7), not RX"* and gives the reason, the bump-pointer cells living in the same segment; `:70` writes `7`. `readelf -l bin/chirality-bin` reports one `RWE` LOAD, which agrees with the code | `lib/lowering/x64/elf.chiral:6` against `:60`, `:70` | a stale comment |
| G4 the blob and the path | import resolution, two providers pinned against each other and both live: the 434-line native resolver keyed on the root-relative path, and the shell provider the BUILD RULE uses. Extension order and the `(end-module "<key>")` marker are stated in both | `lib/module/resolve.chiral:13-20`, `bin/chirality-resolve.sh:248-257` | IMPLEMENTED |
| G4 | the multi-root search path, built: the resolver takes a list of roots spelled `-L <dir>` on `prog/resolve.prog`'s stdin (`:26`, parsed at `:53`), with no importer-directory leg at all, and a module's key is its root-relative path, which makes the basename-collision class unreachable rather than merely named | `lib/module/resolve.chiral:6-11`, `:30-38`, `prog/resolve.prog:53` | IMPLEMENTED |
| G4 | ⚑ **`E155`'s ledger row cites a line that says something else.** It quotes `tools/test/run-tests.sh:210` for the NOT PORTED notice; `:210` is a comment about `E157` and the Phase 11 line is at `:412` | `docs/elements/ledger.md:152` against `tools/test/run-tests.sh:412` | a stale citation |
| G4 | ⚑ **the flat label space still refuses two private names, reproduced 2026-09-18.** Two co-blobbed modules each defining one `helper` refuse at `duplicate label (an object def collides with the linked runtime): helper` with no ELF written. The refusal is `first-dup-go` and the message names a cause this probe does not have: the collision is object against object | `lib/lowering/compile-emit.chiral:304-305` | ENFORCED, with the wrong reason printed |
| G4 | the prefixed clones the defect forces, still in the tree: `lib/lowering/tal/check.chiral:52` defines `tck-ce-fns` against `lib/lowering/upper/lower.chiral:193`'s `ce-fns`, one of the eleven names prefixed `tck-` at `5b4fb71` | `lib/lowering/tal/check.chiral:22`, `:52` | a live workaround |
| G5 the instruments | the reference interpreter over the pure fragment, 109 lines, **zero importers**, outside the closure. ⚑ Its header at `:6` still reads *"runtime.py stays the oracle"* about a file that is gone | `lib/evidence/interp.chiral:6` | SEEDED |
| G5 | the target-side evaluator, 187 lines, zero importers, outside the closure. `enforcement/N13` places it with the interpreter above as the preserve-check's T1 pair | `lib/lowering/tal/eval.chiral` | SEEDED |
| G5 | ⚑ **the second conforming `Mach` has zero importers.** `lib/lowering/listing/mach.chiral` is 136 lines, emits a human-readable listing instead of bytes, and says in its own header that it *"exists to prove emit-core is genuinely target-independent"*. It is outside the closure and no file in `lib/`, `prog/` or `tools/` imports it, so the target-independence claim rests on an instance nothing runs | `lib/lowering/listing/mach.chiral:1-8` | SEEDED |
| G5 | the test floor, adopted: 1,023 lines, imported by `prog/test-runner.prog:28`, which Phase 2 rebuilds from source every run and gates by exit code. `docs/elements/ledger.md:154` records 854 lines at `f9441e4` | `lib/evidence/test-floor.chiral`, `tools/test/run-tests.sh:95-107` | IMPLEMENTED |
| G5 | ⚑ **eighteen fixtures sit on that floor and zero are dispatched.** Every file under `tools/test/samples/` importing `evidence/test-floor` counts eighteen, and no basename among them appears in any `tools/test/*.sh`. Phase 12 is the phase they were written for and `tools/test/run-tests.sh:413` prints it NOT PORTED over *"the phase SCRIPT and its mutant machinery"*, with the fixtures landed | census 2026-09-18; `tools/test/run-tests.sh:22`, `:413` | absent |
| G5 | Phase 2's manifest is six files: `exit42`, `exit7`, `multi-def`, `boxed-a`, `boxed-b` and `enum-tag`, against `prog/samples`' 69 files. `prog/test-runner.prog:23` records directory auto-discovery as `E170` W0.2 | `prog/test-runner.prog:40-45` | IMPLEMENTED as scoped |
| G6 the gate | the closure: 62 import targets resolve from `prog/compiler.prog` over `lib:prog` across the three extensions `MAP.md:20` names, carrying 17,674 lines against `lib/`'s 105 modules and 26,598. **27 of the 32 `lib/lowering/` targets are inside it** | measured 2026-09-18 | ENFORCED |
| G6 | the five outside, 944 lines: `tal/check` 312, `tal/eval` 187, `upper/eff-lower` 183, `listing/mach` 136, `tal/spec` 126. Three belong to elements this arc refuses and two are `G5`'s instruments | measured 2026-09-18 | SEEDED |
| G6 | ⚑ **the fixpoint compare runs, holds, and no phase performs it.** Run 2026-09-18: the blob regenerates in 1.193 s at 17,797 lines, generation one builds in 0.765 s at 1,220,984 B and is byte-identical to the committed `bin/chirality-bin`, generation two builds from generation one in 0.766 s, and `cmp` reports `C1 == C2`. **Under three seconds of wall clock, end to end.** `tools/test/run-tests.sh:412` gives Phase 11's blocker as *"no committed blob artifact to cmp against"* | `docs/definitions/working-discipline.md:26-33`, run here | absent |
| G6 | the root census, for the boundary rather than for a row: 103 roots carry `^(def compile-main` under `lib prog`, Phase 7's own selector, and **84 are named by no `tools/test/*.sh` at all**. Of the 84 the largest family is `prog/samples` at 50 | measured 2026-09-18 | absent |
| G7 the passes' own work | every name environment in the front and back halves is an association list scanned with a byte-wise `str-eq`: `in?` and `assoc` in the elaborator, `assoc-core` in closure conversion, `emap-get` at the peel, `lits-mem` in prune, `sig-assoc` in lowering. `.planning/LANGUAGE-PROFILE-2026-09.md` measured 2026-09-29 that this scan is 56% of a self-compile's self time, 0.81 s and 385 MB at HEAD `96f40ee`. An ordered `Map` is built (`lib/prelude/map.chiral:19`) and the emitter already keys its labels by `Map Str I64` (`lib/lowering/mach/asm-reloc.chiral:68`) | `lib/surface/surface.chiral:88-91`, `lib/lowering/upper/closconv.chiral:470-471`, `lib/lowering/compile-front.chiral:92-93`, `lib/lowering/compile-back.chiral:90-91`, `lib/lowering/upper/lower.chiral:163-164` | IMPLEMENTED |
| G7 | constructor tags found by name at every use: `ctor-tag` walks every data declaration and every constructor for each `i-con` (`:198`) and each case branch (`:254`), and `boxed-of` walks them again through `dname-of` (`:248`). `ctor-tag` is 13.8% inclusive and `boxed-of` 3.5%, measured 2026-09-29 | `lib/lowering/tal/erase.chiral:58-61`, `:64-65`, `:79-80` | IMPLEMENTED |
| G7 | every function erased twice. `filter-erasable` erases each `TFn` as a dry run and keeps the `TFn` where the erase succeeded, discarding the `NFn` (`:192`); `erase-list` erases the survivors again after prune. The second erase is 70 ms and 29.0 MB of a self-compile, measured 2026-09-29, and a scratch prototype that keeps the `NFn` produced output `cmp` equal on three roots | `lib/lowering/compile-back.chiral:184-193`, `:127-128`, `:255-257` | IMPLEMENTED |
| G7 | `lower-defs` appends each def's `TFn`s to the end of its accumulator, `(lapp-tfn acc ...)`, which copies the accumulator once per def: 28.0 MB of a self-compile, measured 2026-09-29 | `lib/lowering/compile-back.chiral:272` | IMPLEMENTED |
| G7 | a closed top-level constant lowers to a function that rebuilds its value at every reference. `crossing-wraps` is a `(List (Pair Str Str))` def, 8,881 B of code allocating each pair and cons cell per call, and `erase-instr-onto` calls `(cw-lookup crossing-wraps op)` once per `i-prim`. 0.7% self time measured, its allocation unmeasured | `lib/lowering/tal/crossing-wraps.chiral:13`, `lib/lowering/tal/erase.chiral:220` | IMPLEMENTED |
| G7 | no reachability prune. `prune-fix` drops a function only when a callee it names is missing, so every def in the blob that lowers is emitted whether or not the entry reaches it. `prog/prose-lint.prog:42`, `prog/paren-audit.prog:34` and `prog/shape-census.prog:55` import `lowering/compile-all` for `read-fd-all`, so each build lowers and emits the whole compiler: `prose-lint.prog` is 1,294,712 B, 0.846 s and 400 MB to build, measured 2026-09-29 | `lib/lowering/compile-back.chiral:213-219` | absent |

Four facts from that table govern the roster. **The emit path is built and inside
the closure**, so no row here writes a pass from nothing. **The verification of
it is landed and undispatched**: nine roots, six of them passing by hand, zero
named by a phase, plus eighteen fixtures on a floor whose phase is unported.
**The state claims have drifted**, six of them measurably and two into plain
falsehood. **The one instrument that would give the emitter a second reading has
zero importers**, and the C leg that was its third is parked with its code
deleted.

## What is missing, and its structure

| group | owns |
|---|---|
| G1 the upper pipeline | pure terms to tal: closure conversion, defunctionalization at both levels, quantities to the floor, the signature pre-scan, mutual recursion, capacity, and the blame chain when a def is dropped. Every part is built and inside the closure. What is absent is a phase over any of it, and two of its state cells are false |
| G2 the floor and its carriers | the erase peel, the three porttype carriers, and the primitive families the surface declares. All built, each with a landed root that passes. What is absent is the dispatch |
| G3 the machine and the file | instruction encoding, relocation, the target-independent core, and the ELF wrapper. All on the path of every compile. What is absent is any assertion that discriminates one encoder arm from another, and the one gate script that touches the encoder belongs to `E189` |
| G4 the blob and the path | the two resolvers, the multi-root search path, and the flat label space beneath them. The resolvers are built and pinned by prose. The label space refuses a legal program and prints the wrong reason for it |
| G5 the instruments | a second reading of what the emitter decided: the source-side interpreter, the target-side evaluator, the listing target, the second C seam, and the floor the corpus lands on. The floor is adopted. Every other instrument has zero importers |
| G6 the gate | a phase that runs one of this arc's roots and judges what comes back, and a phase that rebuilds the artifact and compares it with itself. Neither exists. The second is measured above at under three seconds |
| G7 the passes' own work | what a compile spends inside G1 to G4's passes: how a pass finds a name, whether a result is computed once, how an accumulator grows, how a closed constant is built, and which defs are lowered at all. Every pass works. About a quarter of a self-compile is the compile's own work, measured 2026-09-29, and the rest is lookup, recomputation and copying |

### The edges that run against the order

| edge | direction | what crosses |
|---|---|---|
| G6 to everything | against, and the loudest | G6 reads as last and is first. Nine roots already exist, six of them pass, and dispatching one is a `run_phase` line. Building further down the order adds parts to a pipeline whose existing verification is disconnected. `docs/definitions/bug-classes.md:171-173` names the class and this arc's own premise is that two state cells read the opposite of what a four-line probe returns |
| G4 to G1 | against | `E154`'s flat label space is why `lib/lowering/tal/check.chiral` carries eleven `tck-`-prefixed clones, and the module that needs them is `enforcement/N8`'s. So the cheapest-looking row in `G4` is the one that unblocks another arc, and reading `G1` before `G4` as a schedule leaves that arc's blocker standing |
| G5 to G3 | against | the listing target exists to hold `emit-core` to target independence and has zero importers, so the claim that `G3`'s core is target-independent has no instrument behind it. Reading `G3` as settled because it is built and reached inverts what reached means here: reached by the compiler, judged by nothing |
| G5 to G5 | out of this arc's reach | `LE23` is blocked on `LE22`'s Phase 12 and `LE21` is blocked on an author call. So the two instruments that would give the emit path a second independent reading cannot both be scheduled from here, and `LE20` half (a) is the one that can |
| G1 to G3 | out of this arc's reach | the preserve-check over what lowering produces is `enforcement/N6`, `N13` and `N14`, and `lib/lowering/tal/check.chiral` stays outside the closure by PRB-70's ruling. A session giving `ck-prog` a call site from here is building another arc's row |
| G7 to G6 | against | a G7 row that moves no emitted byte has the BUILD RULE as its whole check, and the phase that would run that check is `LE24`, unbuilt. Until it lands the check is the command block at `docs/definitions/working-discipline.md:26-33` run by hand per row |
| G7 to other arcs | out of this arc's reach | `LE29` changes what every program emits, so it enters as a checked rewrite under [[arcs/enforcement-arc]] requirement 7, whose rows `enforcement/N23` and `N24` are `designed` and unbuilt. The fixes in the same profile that change emitted code in general or sit in a library stay with the owners *What this arc does not take* names |

## REQUIREMENTS

Eight, each with the observation beside it, the first six measured 2026-09-18,
the seventh 2026-09-29 and the eighth 2026-10-07. `docs/arcs/README.md` asks for
six or fewer; [[arcs/enforcement-arc]] and [[arcs/emitted-speed-arc]] carry
seven, the seventh here serves a second goal the first six do not, and the
eighth a third, added by the author at `records/author-calls.md:708`. ⚑ *This
read "Seven" until the author's 2026-10-07 addition there.*

1. **Every root that verifies an element of this arc is dispatched by a phase.**
   Observed as the root's basename appearing in a `tools/test/*.sh` script some
   `run_phase` line names, which is goal condition 4(b)'s own observation. Today
   zero of nine: `e100_poly_ho`, `e145_be_peek_roundtrip`, `e147_nested_ho`,
   `e108_shift`, `e109_bput_u16_le` and `e123_porttype_carrier` were run by hand
   here and pass; `e170_conv_eta`, `e170_infer_arms` and `e170_qtt_semiring`
   re-found another arc's rules on this arc's floor. Eighteen fixtures importing
   `evidence/test-floor` are dispatched by none.

2. **Every module an element of this arc names sits inside the compiler's import
   closure, or the row says why not.** Observed by resolving `(import "...")`
   transitively from `prog/compiler.prog` over `lib:prog` across the three
   extensions `MAP.md:20` names, which is goal condition 4(a)'s own observation.
   Today 62 targets and 17,674 lines, with 27 of the 32 `lib/lowering/` targets
   inside and five outside at 944 lines, plus `lib/evidence/interp.chiral` at 109
   lines and zero importers.

3. **The emitted artifact's identity is re-derived by a phase.** Observed as a
   phase building two generations from one regenerated blob and comparing them,
   each artifact checked non-empty first. Today no phase does it and
   `tools/test/run-tests.sh:412` gives a blocker the compare does not have. Run
   by hand here: 1.193 s to regenerate the blob, 0.765 s and 0.766 s for the two
   generations, `C1 == C2` byte-identical at 1,220,984 B, and `C1` equal to the
   committed binary.

4. **Every state claim over one of this arc's elements names code that says what
   the claim says.** Observed by opening each cited span and reading it. Today six
   fail: `E69`'s catalog cell reads "not built" over a driver inside the closure,
   `E95`'s reads "Not built" against a probe that exits 42, `E19`'s names a module
   path that exists nowhere, `E155`'s ledger row cites a line about `E157`,
   `E34`'s own header says `RX` against the `RWX` its code writes, and `E97`'s
   cell puts its file at 79 lines against 122 and demands a resolution already
   discharged by deletion. This is the class [[records/findings]] FD-27 states and
   `E76` worked.

5. **A name a module defines for itself cannot be broken by another module
   defining the same name.** Observed by co-blobbing two modules that each define
   one private helper and compiling. Today the compile refuses at
   `lib/lowering/compile-emit.chiral:391-392` with `duplicate label (an object def
   collides with the linked runtime): helper`, fails closed with no ELF written,
   and names a cause the case does not have.

6. **What the emitter decided is read by a second instrument that a phase
   reaches.** Observed as an instrument outside `lib/lowering/x64/` consuming the
   same program and being imported from something a phase runs. Today the three
   candidates have zero importers: `lib/lowering/listing/mach.chiral` 136 lines,
   `lib/lowering/tal/eval.chiral` 187 lines, `lib/evidence/interp.chiral` 109
   lines. The fourth was the C leg, parked 2026-09-01 with its code deleted.

7. **A compile does each piece of its work once, finds a name without scanning
   a list, and lowers only what the entry reaches.** Observed in six limbs, each
   read off the code and confirmed by a sampled self-compile the way
   `.planning/LANGUAGE-PROFILE-2026-09.md` §Log ran one: every name environment
   that profile names is an ordered map; a constructor's tag and owning type are
   each found once per compile; each function is erased once; no accumulator is
   copied per element; a closed top-level constant is built once; and no def the
   entry cannot reach is lowered. Today none of the six holds: the scan is 56%
   of self time, `ctor-tag` 13.8% inclusive, the second erase 70 ms and 29.0 MB, the append accumulator
   28.0 MB, `crossing-wraps` is rebuilt per erased `i-prim`, and a tool that
   imports `lowering/compile-all` for one reader builds the whole compiler into
   its ELF. A self-compile is 0.81 s and 385 MB at HEAD `96f40ee`. Serves
   [[goals/emitted-speed]] condition 4 over `bin/chirality-bin`, short of that
   condition's gate: its budget is owed (`docs/goals/emitted-speed.md:99-102`),
   so this requirement states the work removed and the figure measured, and
   sets no bar.

8. **Every def that loads lowers, or the refusal names why.** ⚑ *2026-11-22: under the direction at the end of this file the refusal clause covers only a form with no meaning below the type check; every other skip is debt `LE79` to `LE88` pay (`records/lowering-and-emit.md` LE-33).* Observed by
   compiling a def the kernel accepts and reading either its emitted label or
   a refusal that names the type position or the application that does not
   lower. Today neither holds at two sites, re-run 2026-10-07: a def taking
   `(Tag t128)` over `(data TagLen () (t64) (t128))`, or `(Vec 16)` over an
   `I64` index, loads and fails `call target not lowered: need` (and `useV`),
   because `term->ntalty` sends a `t-tcon` argument that is a global, a literal
   or a constructor to `(_ (none))` at `lib/lowering/compile-front.chiral:72`
   and `peel-def` (`:211-223`) drops the def; and a callback held in a local
   applied at a type, `(cb I64 4)`, fails `call target not lowered` at its
   caller, because erased positions are looked up only when the head is a
   global (`:120-121`) and the application falls to `(_ (none))` at `:134`.
   Both are reported at `lib/lowering/upper/lower.chiral:281`, against the
   caller, naming the callee alone. The same def generic over `(0 t TagLen)`
   lowers and exits 4. Serves [[goals/enforcement]] condition 2, taken by the
   author at `records/author-calls.md:708`.

## Roster

Thirty-six rows. Twenty-three carry an element minted long before this file
and homed by no roster until now, `LE27` carries `E203`, minted at its build on
2026-09-29, and twelve are unminted: `LE24`; `LE25`, `LE26` and `LE28` to `LE30`,
drawn 2026-09-29 for requirement 7; `LE31` to `LE33`, drawn 2026-10-01 from
queue FE2 and [[arcs/enforcement-arc]]'s disposition of the same day; `LE34`
and `LE35`, drawn 2026-10-07 for requirement 8 by `records/author-calls.md:708`;
and `LE36`, drawn 2026-11-06 for requirement 5 from PRB-131.
⚑ *This line read "Thirty-three rows" and "nine are unminted" until the author's
2026-10-07 addition there homed GAP-29 and GAP-32.* ⚑ This
line read *"seven are unminted: `LE24`, and `LE25` to `LE30`"* after `LE27` took
`E203`. Ids spell `LE`. **This arc mints nothing and allocates no number.**

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `lowering-and-emit/LE1` | closure conversion and quantities-to-tal, built on the shipping path and stated unbuilt by its own catalog cell. `lib/lowering/upper/closconv.chiral` is 1,434 lines naming the element at `:1`, `closconv-driver.chiral:2` calls itself the stateful driver, and `lib/lowering/compile-front.chiral` imports it, so both are inside the closure; `dqty->i` at `closconv-driver.chiral:30` carries `q0`, `q1` and `qw` to the floor. `docs/elements/catalog.md:263` reads *"not built; 'later milestone' prose only until now"* while `docs/elements/ledger.md` was corrected to `built` on 2026-09-04. **Wanted**: the cell re-derived, and a phase that asserts a quantity reaching the floor. **Blocking condition**: none measured | G1 | law | bind | 1, 4 | built | `E69` |
| `lowering-and-emit/LE2` | poly-higher-order defunctionalization, whose erased type-kinded captures were the 2026-08-16 fix and whose root is dispatched by nothing. `field-erased?` drops a `q0` or `Type`-shaped capture at every materialization point in `closconv.chiral` and `closconv-driver.chiral`. `tools/test/samples/e100_poly_ho.prog` carries five cases and exits 0, run 2026-09-18; no `tools/test/*.sh` names it, and the file sits outside the `lib prog` tree Phase 7 selects over, so the suite does not even compile it. **Wanted**: that root under a phase. **Blocking condition**: none measured | G1 | law | bind | 1 | built | `E100` |
| `lowering-and-emit/LE3` | nested and higher-order defunctionalization, the second level, same shape and same silence. `arm-body` passes `(arm-rw-ctx fields)` so `rw` has the capture arrow types to dispatch on. `tools/test/samples/e147_nested_ho.prog` carries three cases and exits 0, run 2026-09-18, named by no script. `lower.chiral:280`'s `er-skip "higher-order application"` is the refusal this element retired and nothing asserts the retirement. **Wanted**: that root under a phase, with the pre-fix refusal as its control. **Blocking condition**: none measured | G1 | law | bind | 1 | built | `E147` |
| `lowering-and-emit/LE4` | the signature pre-scan, built and scoped narrower than its own title. `def-sigs` is declared at `lib/lowering/compile-back.chiral:77`, defined at `:78` and called at `:331` before the per-function loop; `ce-fns` is the `CEnv` accessor at `lib/lowering/upper/lower.chiral:193`. The catalog cell at `:387` cites *"line 74"* and *"`compile-back.chiral:211-226`"*, and `:211-226` is the prune pass. Measured 2026-09-18: a mutual `=>` pair with its `(declare ...)` removed fails at `load: unknown name is-odd`, so the pre-scan resolves the lowering forward reference and surface name resolution is untouched. **Wanted**: the two citations re-derived and the scope stated in the cell. **Blocking condition**: none measured | G1 | primitive | bind | 1, 4 | built | `E93` |
| `lowering-and-emit/LE5` | effectful mutual recursion, and its catalog cell is the plainest false claim on this roster. Measured 2026-09-18: `(def is-even (=> I64 I64) …)` and `(def is-odd (=> I64 I64) …)` calling each other, with one `(declare is-odd (=> I64 I64))`, compile and run to exit 42 through `bin/chirality-bin`. `docs/elements/catalog.md:419` reads *"Not built; scriba blob loads clean (E94 provides capacity) but `compile-main` label dropped during effectful mutual recursion"*. The ledger reads `built`. **Wanted**: the cell re-derived against the probe, and the probe committed as a root under a phase. **Blocking condition**: none measured | G1 | law | bind | 1, 4 | built | `E95` |
| `lowering-and-emit/LE6` | the form and type capacity limit, the one element of this roster with no measurement anywhere. The ledger reads `flight`, which the roster's closed vocabulary has no word for and which is written `building` here; `docs/elements/catalog.md:399` reads *"Not built; scriba compiles without linkage, fails with all 5 linkage files"*. Neither authority carries a count of forms or data types, nor names the constant that bounds them, so the element states a limit nobody has read off the code. `records/lenses/unspoken.md` UNS-34 admits it as unhomed and stands at `unreviewed`. **Wanted**: the limit located in `lib/surface/parse.chiral` or `lib/module/loader.chiral` and given a number, before anything is raised. **Blocking condition**: none measured. The five linkage files the cell blames are a scriba-tier claim this arc does not re-derive | G1 | primitive | bind | 4 | building | `E94` |
| `lowering-and-emit/LE7` | the skip chain, typed one level up and still a string where it starts. `lib/lowering/skip-diag.chiral` is 122 lines, names the element at `:1`, holds `SkReason`, `SkRec` and the blame formatter, and is imported by `lib/lowering/compile-back.chiral:20` and `lib/typing/diag.chiral:57`, which joins the chain into `r-skipped` rather than copying it. `ExprR`'s `er-skip` still carries `(reason Str)` at `lib/lowering/upper/lower.chiral:125` with three `str-cat` sites at `:239-246`. The `native-prim?` resolution the cell demands is discharged by deletion: a grep over `lib/` and `prog/` returns nothing. `docs/elements/catalog.md:424` puts the file at 79 lines. **Wanted**: the expression-level reason typed, the cell re-measured, and one blame chain asserted. **Blocking condition**: none measured | G1 | primitive | bind | 1, 4 | built | `E97` |
| `lowering-and-emit/LE8` | the word carrier for handle porttypes, built, with the `t-primty` mapping that stopped cap-crossings dropping to `(none)` at the peel. Its root passes and nothing runs it: `prog/samples/e123_porttype_carrier.prog` exits 42, run 2026-09-18, named by no script. `sys-face/SF14` cites this carrier in prose as the identity peel `E124` lowers through and rosters `E124` rather than this element. **Wanted**: that root under a phase. **Blocking condition**: none measured | G2 | primitive | bind | 1 | built | `E123` |
| `lowering-and-emit/LE9` | the non-word carrier, `Str` through the peel as `nt-str` with the tal-erase identity peel beside it, the `E123` residue taken separately. It is necessary and insufficient for `E137` by its own row, which names `E145` as the rest. No root exists for this half alone; the `E145` root exercises the pair. **Wanted**: a root that separates the `Str` carrier from the laundering peel, so a regression in one is distinguishable from the other. **Blocking condition**: none measured | G2 | primitive | bind | 1 | built | `E144` |
| `lowering-and-emit/LE10` | the `be-peek` laundering peel, a `ti-cona` duplicating a handle pointer into a `qw` base and a `q1` handle so a linear str-porttype threads without QTT scaling. `tools/test/samples/e145_be_peek_roundtrip.prog` exits 42, run 2026-09-18, named by no script. Its negative control is recorded in the ledger row and exists nowhere as a fixture: the plain `E144` form still failing `linear binder usage mismatch`. **Wanted**: the root under a phase with its negative control beside it. **Blocking condition**: none measured | G2 | primitive | bind | 1 | built | `E145` |
| `lowering-and-emit/LE11` | the bitwise family, four surface externs with encoder arms behind them and no assertion over either. `band`, `bor`, `bxor` and `shl` are externs at `lib/prelude/prelude.chiral:67-70` with `op-band`, `op-bor`, `op-bxor` and `op-shl` at `:38-39` and printer arms at `:50-51`. `records/homing-triage.md:163` proposes [[arcs/emitted-speed-arc]] and reads `clear`; **verified 2026-09-18 that that arc rosters no element at all** and names `E108` once, in its resume state at `:339`. **Wanted**: one assertion per operation against a known answer. **Blocking condition**: none measured | G2 | primitive | bind | 1 | built | `E96` |
| `lowering-and-emit/LE12` | the right shifts, `shr` logical and `sar` arithmetic, whose distinction is the whole content of the element and whose root states it: `prog/samples/e108_shift.prog:3` reads *"(shr -1 63) = 1 logical: the top bit shifts to the LSB, zero-filled"*. The root exits 42, run 2026-09-18, and no script names it. `records/homing-triage.md:174` proposes [[arcs/emitted-speed-arc]] on the same footing as `E96` and that arc rosters neither. **Wanted**: that root under a phase, which is the one assertion in the tree that would catch `sar` emitted where `shr` was written. **Blocking condition**: none measured | G2 | primitive | bind | 1 | built | `E108` |
| `lowering-and-emit/LE13` | the little-endian u16 writer, built at `lib/lowering/tal/bytes.chiral:628` under its own comment at `:621`, with the sharpest undispatched root on this roster: `prog/samples/e109_bput_u16_le.prog` asserts seven properties including byte order at a nonzero offset, length preservation and both untouched neighbours, and exits 42, run 2026-09-18. No script names it. `lib/protocol/inet.chiral:30` cites this writer as the precedent it deliberately declines, the `sockaddr_in` port being big-endian. **Wanted**: that root under a phase. **Blocking condition**: none measured | G2 | primitive | bind | 1 | built | `E109` |
| `lowering-and-emit/LE14` | the x86-64 code generator, 1,766 lines inside the closure, reached by every assertion in the suite and discriminated by one gate script that belongs to another element. `lib/lowering/x64/mach.chiral` inhabits the 37-field `Mach` seam at `lib/lowering/mach/mach.chiral` and drives the 573-line `emit-core` with `asm-reloc` behind it. A grep for `op-bytes`, `x64/mach`, `mach.chiral`, `elf.chiral` and `emit-core` over `tools/test/*.sh` returns `tools/test/mul-widen.sh` alone, Phase 32 under `E189`. `docs/elements/catalog.md:119` names `lib/emit-core/mach/mach-x64/asm-reloc` and `find lib -name 'mach-x64*'` returns nothing. **Wanted**: the cell re-derived, and one assertion per encoding family that fails when an arm is wrong rather than when the program stops running. **Blocking condition**: none measured. **The widening multiply and the rotate are `emitted-speed/X7` and `X8`** and this row takes neither | G3 | primitive | bind | 1, 4 | built | `E19` |
| `lowering-and-emit/LE15` | the executable format, built and universal: `elf-file` at `lib/lowering/x64/elf.chiral:79` wraps a code batch in a 64-byte Ehdr plus one 56-byte PT_LOAD, imported at `lib/lowering/compile-emit.chiral:18` and called at `:144`, so every ELF this tree emits including `bin/chirality-bin` is its output. Its header at `:6` says *"one 56-byte RX PT_LOAD"* and `:60` says *"RWX (PF_R|PF_W|PF_X = 7), not RX"* with the reason, the heap cells sharing the segment; `:70` writes `7` and `readelf -l bin/chirality-bin` reports one `RWE` LOAD. The code and the binary agree and the header line is stale prose. **Wanted**: `:6` corrected, one assertion that the emitted header is the header the layout constants describe, and the static-ELF segment split, a second `RW` `PT_LOAD` at the code-off page boundary, which the emitter names in its own comment at `lib/lowering/x64/elf.chiral:59-64` as *"the named W^X follow-on (needs code-off page alignment)"* against the `p_flags` `7` it writes at `:70`. **Blocking condition**: none measured. ⚑ **The split is `E34`'s, and stating it here mints nothing.** This row read *"The W^X question is `E132`'s, rostered by [[arcs/runtime-loading-arc]], and this row states the segment flags without asking them to change"*. `records/author-calls.md:100` ruled 2026-09-18 that the split is `E34`'s and is carried as a wanted on this row: this arc at `:197` and `docs/arcs/substrate-floor-arc.md:173` each declare their arc allocates no number, and a second RW `PT_LOAD` at the page boundary sits inside ELF / executable format as `E34` already defines it. The typed seal stays `E20`'s, `design` at `docs/elements/ledger.md:162`, and this row's state is unmoved: the element is built and the split is owed work stated on it | G3 | primitive | bind | 1, 4 | built | `E34` |
| `lowering-and-emit/LE16` | import resolution and the bundler, two providers pinned against each other by prose and by nothing mechanical. `lib/module/resolve.chiral` is 434 lines keyed on the root-relative path, imported by `prog/resolve.prog` and `lib/evidence/test-floor.chiral`; `bin/chirality-resolve.sh` is the one the BUILD RULE runs. Both state the extension order and the `(end-module "<key>")` marker, and `resolve.chiral:19-20` asks for them to be kept *"byte-for-byte in step"*. No check compares them, and the phase that would is Phase 11, unported. **Wanted**: the two providers made to agree by an instrument rather than by a comment, over one blob. **Blocking condition**: none measured. `records/homing-triage.md:154` proposes [[arcs/enforcement-arc]] and reads `clear`; **verified 2026-09-18 that that arc's element cells are `E16`, `E17`, `E18`, `E70`, `E184` through `E188` and `E198`, and hold no `E87`** | G4 | tool | bind | 1, 3 | built | `E87` |
| `lowering-and-emit/LE17` | the multi-root search path and the collision diagnosis, both built, and the phase that gated them is unported. The resolver takes a list of roots spelled `-L <dir>` on `prog/resolve.prog`'s stdin (`:26`, parsed at `:53`), an earlier root shadowing a later one, with no importer-directory leg; a module's key is its root-relative path (`resolve.chiral:30-38`), which makes the old basename-collision class unreachable rather than merely named, and two importable extensions under one path is a named error at `:40`. The deletion half landed with the 2026-08-31 migration. `docs/elements/ledger.md:152` cites `tools/test/run-tests.sh:210` for the NOT PORTED notice and `:210` is a comment about `E157`; the notice is at `:412`. **Wanted**: the resolver half of Phase 11 ported, and the citation repointed. **Blocking condition**: none measured. Phase 11's other half is `LE24`'s and the two share one phase slot | G4 | tool | bind | 1, 3, 4 | built | `E155` |
| `lowering-and-emit/LE18` | the per-module label namespace, `design`, and the defect is live at HEAD. Reproduced 2026-09-18: two co-blobbed modules each defining one private `helper` refuse at `duplicate label (an object def collides with the linked runtime): helper` from `first-dup-go` (`lib/lowering/compile-emit.chiral:304-305`), fail closed with no ELF written, and the message names a collision with the runtime that this case does not have. The workarounds are in the tree: `lib/lowering/tal/check.chiral:52` defines `tck-ce-fns` against `lower.chiral:193`'s `ce-fns`, one of eleven names prefixed `tck-` at `5b4fb71`. **`enforcement` collects instances of this problem and does not own the element**: verified 2026-09-18, `E154` appears in `docs/arcs/enforcement-arc.md` at lines 51, 262, 593 and 645 and in no element cell of it, and line 645 calls the eleven collisions *"E154's fifth instance"*. **Wanted**: labels mangled by owning module at emit with the surface name unchanged, and the refusal's message naming the case it fired on. **Blocking condition**: none measured. `docs/banks/module.md` §4 already refracts the namespace question and this row is the codegen-tier collision under it | G4 | primitive | new | 4, 5 | designed | `E154` |
| `lowering-and-emit/LE19` | the reference interpreter over the pure fragment, 109 lines, zero importers, outside the closure, with a false premise in its own header: `lib/evidence/interp.chiral:6` reads *"runtime.py stays the oracle"* about a file that is gone. It is half (a) of `LE20`'s instrument and the only source-side evaluator in the tree. `records/homing-triage.md:97` proposes [[arcs/enforcement-arc]] and reads `clear`, citing `docs/arcs/enforcement-arc.md:49`; **this run disagrees**: `:49` is inside that arc's requirement 2 about the typed-assembly floor, the element appears in no element cell there, and `enforcement/N13` names this file as one half of a pair it says in its own words it does not hold. **Wanted**: the header corrected, and the interpreter reached from something a phase runs. **Blocking condition**: none measured. ⚑ **Widened 2026-10-01: the interpreter made total, with a closed result.** The wanted read as above and named neither. `eval-step`, `eval`, `run` and `eval-args` are declared `=>` at `lib/evidence/interp.chiral:68-71`, and `list-nth`, `arm-body` and `run` answer a sentinel `-1` at `:52`, `:58` and `:105` where a result belongs. [[records/author-calls]] ruled at `records/author-calls.md:117` on 2026-09-29 that the value check also runs inside every compile, and that row states the group must become total before `opt-tfns`, declared `->` at `lib/lowering/compile-back.chiral:243`, can call it. `docs/arcs/parts/enforcement-N13.md:310` asks the same for the preserve-check's T1 rung, and `enforcement/N43` names it as a precondition. **Wanted, added**: fuel carried the way `lib/lowering/tal/eval.chiral:6-8` carries it, so the group is `->` and total, and a result sum naming out-of-fuel and stuck apart from a value. It reaches `docs/elements/specs/E15-reference-interpreter-SPEC.md` §3 decisions 1 and 4, which kept `step-stuck` as a sentinel and the group `=>`, and the design re-reads both. The extern face is `LE32`'s ⚑ 2026-11-18, `enforcement/N13` (`E348`) audit: the closed result names out-of-fuel and stuck but no halt; the source-side halt `E348`'s T1 needs is owed here. | G5 | tool | bind | 2, 4, 6 | built | `E15` |
| `lowering-and-emit/LE20` | behavioural coverage of lowering, the first instrument that would judge what `lower.chiral` produces by running it. Half (a) is buildable today: `lib/evidence/interp.chiral` (109 L) evaluates the upper term, `lib/lowering/tal/eval.chiral` (187 L) runs the lowered tal, same program, compare the results; both sit at zero importers. Half (b) is the certificate ladder over `preserve-check` and blocks on an absent toolchain. **`enforcement` does not roster it**, verified 2026-09-18: `docs/arcs/enforcement-arc.md:504-505` carries `E169` only inside `N13`'s cell, whose words are *"`docs/elements/catalog.md:484` E169 half (a) already describes this instrument … and no arc names it (UNS-45), so whether this row adopts E169 or mints is the design stage's"*. Under [[goals/README]] at `:27` and `:32` an element sits in every arc that claims it, so this row claims it here and `N13` adopting it too is no competition: that row's obligation is the preserve-check's T1 rung and this row's is the emitter's behaviour. **Wanted**: half (a), the two evaluators required to agree over one program. **Blocking condition**: half (b) needs `coqc` or `rocq`, absent; half (a) needs nothing | G5 | tool | connect | 1, 2, 6 | open | `E169` |
| `lowering-and-emit/LE21` | the second C seam, `tal-c`, emitting C one stage above the `Mach` branch so `emit-core` gets external provenance, which the parked `E166` leg could not give it. The bisection argument is the element's whole content: `tal→C` disagreeing while `Mach→C` agrees localizes `emit-core`; both disagreeing localizes `mach-x64`; neither leg alone localizes. Sized at roughly 200 to 400 lines covering 2,310, from `lib/lowering/tal/eval.chiral`'s 187 lines being enough to interpret tal. Its track reads `?` in both authorities and the 2026-09-10 parking does not settle it. **Wanted when the call lands**: the `tal` seam, sequenced after the cheaper leg's shared questions settle. **Blocking condition**: **the `?` track call**, carried verbatim under FLAGs. `records/lenses/unspoken.md` UNS-44 admits the element as unhomed | G5 | tool | new | 6 | open | `E167` |
| `lowering-and-emit/LE22` | the test floor, adopted and without its own phase. `lib/evidence/test-floor.chiral` is 1,023 lines (`docs/elements/ledger.md:154` records 854 at `f9441e4`), imported by `prog/test-runner.prog:28`, which Phase 2 rebuilds from source every run and gates by exit code, so the adoption is real. **Phase 12 is the element's own phase and it does not run**: `tools/test/run-tests.sh:22` and `:413` print it NOT PORTED over *"the phase SCRIPT and its mutant machinery"*, while eighteen fixtures importing the floor sit under `tools/test/samples/` and no script names one. So the element reads `built` with its gate absent, and the floor's central claim, that a `Gate` cannot be constructed without a `MutRun`, is exercised by nothing the suite runs. **Wanted**: the Phase 12 script and the mutant machinery, dispatching the eighteen. **Blocking condition**: none measured. ⚑ **Widened 2026-10-01: one `MutRun` per gate row.** The wanted read as above and left the floor's types alone. `Gate` carries one `(adequacy MutRun)` per gate at `lib/evidence/test-floor.chiral:534`, so the floor quantifies its adequacy over gates, and a script ported onto it loses the per-row mutant coverage the shell gates state. `docs/arcs/parts/enforcement-N11.md:314` found it, and `enforcement/N39` names it as the precondition of every gate port. **Wanted, added**: a `MutRun` per gate row, so the floor reads adequacy row by row ⚑ **BUILT 2026-11-07.** Phase 12 is `tools/test/test-floor.sh` over the judge `prog/gate-test-floor.chiral`, registered at `tools/test/run-tests.sh` after Phase 6. Measured on a clean copy of HEAD: `test-floor: 39 passed, 0 failed`, 15 run fixtures (13 green, `e170_fixed_digest` and `e170_port_zeros` carried KNOWN_RED with owners `enforcement/N46` and `LE23`, `records/lowering-and-emit.md` LE-06 and LE-07), 11 reject fixtures refused with their header diagnostic, 9 punch rejects KNOWN_ACCEPT by PRB id, 4 run mutants MX MR MN MK all killed. The row counted eighteen fixtures; the disk holds 15 run and 11 reject. | G5 | tool | bind | 1 | built | `E168` |
| `lowering-and-emit/LE23` | the corpus landing on the floor, blocked on the phase above. Lanes C, D and E are done and their artifacts are in the tree: `e170_conv_eta`, `e170_infer_arms`, `e170_qtt_semiring` and `e170_refine_top` re-found four checker rules, `e170_port_twin` and six `e170_reject_*` roots carry the per-port map, and every one of them is a Phase 12 row. Lane B, re-expressing Phases 1 and 3 to 11 as `Suite` values, is untouched. **Every artifact of the three finished lanes is undispatched for the same reason `LE22` is**, and `checker-core/CK7` through `CK10` name four of them as the roots their rules already have and cannot get run. **Wanted**: Lane B, after Phase 12 exists. **Blocking condition**: `LE22`. `records/lenses/unspoken.md` UNS-46 admits the element as unhomed | G5 | tool | connect | 1 | open | `E170` |
| `lowering-and-emit/LE24` | the fixpoint compare as a phase: build two generations from one regenerated blob, check each artifact non-empty, `cmp` them, and iterate when the first pair differs, because `docs/definitions/working-discipline.md:35-41` puts the first agreement at `C2 == C3` for a change that touched emission. **Measured 2026-09-18 and the cost objection does not survive it**: blob 1.193 s at 17,797 lines, generation one 0.765 s at 1,220,984 B and byte-identical to the committed binary, generation two 0.766 s, `C1 == C2`. Under three seconds against a suite that runs minutes. `tools/test/run-tests.sh:412` gives the blocker as *"no committed blob artifact to cmp against"* and the compare takes no committed blob: both its inputs are tracked, `bin/chirality-bin` and `bin/chirality-resolve.sh`'s `chirality_blob_file` at `:269`. **Wanted**: the phase, in Phase 11's slot beside `LE17`'s resolver half. **Blocking condition**: none measured. **The placement is an author call**, carried verbatim under FLAGs | G6 | tool | new | 1, 3 | open | `unminted` |
| `lowering-and-emit/LE25` | name lookup through an ordered map, in every pass `.planning/LANGUAGE-PROFILE-2026-09.md` measured scanning a list: `in?` and `assoc` in the elaborator (`lib/surface/surface.chiral:88-91`), `assoc-core` in closure conversion (`lib/lowering/upper/closconv.chiral:470-471`), `emap-get` at the peel (`lib/lowering/compile-front.chiral:92-93`), `lits-mem` in prune (`lib/lowering/compile-back.chiral:90-91`) and `sig-assoc` in lowering (`lib/lowering/upper/lower.chiral:163-164`), each comparing keys with a byte-wise `str-eq`. The scan is 56% of a self-compile's self time, measured 2026-09-29, and removing it is 0.35 to 0.45 s per large compile, estimated from the pass shares. The map is built (`lib/prelude/map.chiral:19`) and the emitter already keys its labels by `Map Str I64` (`lib/lowering/mach/asm-reloc.chiral:68`). **Proper and smaller, pass by pass**: one pass's environment becomes a map inside that pass and no type that crosses a pass boundary changes, so each pass's conversion stands complete and none is replaced later. The row is done when every scan listed is a map, and whether it divides into one row per pass is the design stage's. **Wanted**: the listed environments as ordered maps. **Check**: no emitted byte moves, so the BUILD RULE is the whole check: generations built from one regenerated blob, each checked non-empty before `cmp`, converging at `C1 == C2` because emission is untouched, then the suite on the new binary before it is promoted (`docs/definitions/working-discipline.md:19-33`). A sampled self-compile re-reads requirement 7's figure, as a measurement that gates nothing. **Blocking condition**: none measured ⚑ **2026-11-18, from `LE53`'s design:** `shape-find`, the E39 shapes table (`lib/surface/surface.chiral:116`), is 27.76% of the self-compile, the largest single scan, and this row's census predates E39's `shapes` field; a `revisit` of this row against that measurement is owed, with `LE53`'s map the candidate structure; and `E340`'s SPEC (step 3) adopts the map at every `LE25` site, which would leave this row's delta empty | G7 | primitive | connect | 7 | designed | `unminted` |
| `lowering-and-emit/LE26` | constructor tags and representations resolved once per compile: one map built from the data declarations before the erase, keyed by the data type's name `dn`, each entry holding that type's constructors with their tags, a tag being the constructor's index inside its own declaration, and whether every constructor is nullary. It is read in place of the walks `E294` leaves in erase: `find-ddata` over every loaded type (`lib/lowering/tal/erase.chiral:46-48`) at each `i-con` and each case, `dctor-index` inside the type found (`:51-54`) for each tag, and `all-nullary` (`:69-71`) for each boxedness (`docs/elements/specs/E294-constructor-resolved-through-own-data-SPEC.md:175-187`). A tag is read by the pair `(dn, cn)`. No map runs from a constructor name alone to a tag or to an owning type: every `i-con` carries its `dn` (`lib/lowering/tal/ssa.chiral:31`), `E294` gives `tt-case` the scrutinee's `dn` (its SPEC `:172`), and so no reader asks a constructor for its owner. `dn` names one declaration because the loader refuses a second data type of one name, `r-redeclared (subj-data dn)` (`lib/module/loader.chiral:746`, `:768`). A ruling at `records/author-calls.md:740` option (c) that let two modules each declare a type of one name would make this key carry the module path `MAP.md:54-65` makes a module's identity, the same trigger `docs/arcs/parts/lowering-and-emit-LE40.md` §5 question 1 names for `E294`'s field. The env `erase-fn` takes (`erase.chiral:195`) grows from the data list to a record holding it and the map. ⚑ *2026-11-08, `records/lowering-and-emit.md` LE-08: this row planned two maps keyed by constructor name alone, one to tag and one to owning type, read in place of `ctor-tag` and `dname-of`. Resolving a constructor by name is the live miscompile PRB-188 (`records/lenses/problems.md:2606`), `E294` deletes `ctor-tag`, `dname-of` and `boxed-of`, and a map keyed by constructor name would rebuild PRB-188 once per compile.* `ctor-tag` was 13.8% inclusive and `boxed-of` 3.5%, measured 2026-09-29 over functions `E294` deletes. The walk `E294` leaves runs over types and then over one type's constructors, so the share this row removes is re-measured on `E294`'s binary before this row's design, and the earlier estimate of about 70 ms remaining after `LE27` was taken against the deleted walk and does not carry. **Wanted**: every tag and boxedness lookup in the erase read from the map by `dn`. **Check**: no emitted byte moves, so the BUILD RULE is the whole check: generations built from one regenerated blob, each checked non-empty before `cmp`, converging at `C1 == C2` because emission is untouched, then the suite on the new binary before it is promoted (`docs/definitions/working-discipline.md:19-33`). A sampled self-compile re-reads requirement 7's figure, as a measurement that gates nothing. **Blocking condition**: `E294` built (`docs/elements/ledger.md:547`, `design` today), since the reads this row's map serves are the ones `E294` writes. Its gain is read after `LE27`, which removes the second erase's share of the same walk | G7 | primitive | new | 7 | open | `unminted` |
| `lowering-and-emit/LE27` | each function erased once. `filter-erasable` (`lib/lowering/compile-back.chiral:184-193`) erases every `TFn` as a dry run and at `:192` keeps the `TFn` and drops the `NFn` it produced; `erase-list` (`:127-128`, called at `:257`) erases the survivors of `prune-fix` again. The `NFn` is kept beside its `TFn` through `prune-fix` (`:213-219`) and the kept `NFn`s are recovered by a paired walk in place of the second erase. `erase-fn` is pure in its two arguments and `prune-fix` keeps an in-order subsequence, so the paired walk returns what the second erase returns. Measured 2026-09-29 by a scratch prototype carrying this row and `LE28`: a self-compile 0.816 s to 0.723 s and 385 MB to 331 MB peak, the erase pass 70 ms and 29.0 MB to 0.2 ms and nothing, output `cmp` equal to `bin/chirality-bin`'s on the compiler blob, `e170_infer_arms` and `e173_matcher`. **Wanted**: one erase per function. **Check**: no emitted byte moves, so the BUILD RULE is the whole check: generations built from one regenerated blob, each checked non-empty before `cmp`, converging at `C1 == C2` because emission is untouched, then the suite on the new binary before it is promoted (`docs/definitions/working-discipline.md:19-33`). A sampled self-compile re-reads requirement 7's figure, as a measurement that gates nothing. **Blocking condition**: none measured ⚑ **Built 2026-09-29 as `E203`.** `filter-erasable` keeps each `(pair TFn NFn)`, prune reads the `TFn` half, the `nil` arm emits the kept `NFn`s, and `erase-list` is deleted, so the line citations above describe the code before the build. `C1 == C2`; C2 compiling HEAD's blob reproduced the prior `bin/chirality-bin` byte for byte; the suite passed alone on C2 (441 assertions, 96 roots) and phases 29 and 30 passed with `CC` exported. Sampled self-compile, three runs each: 0.79 s and 358 MiB before, 0.73 s and 331 MiB after | G7 | law | connect | 7 | direct | `E203` |
| `lowering-and-emit/LE28` | `lower-defs` conses and reverses once. Each def's folded `TFn`s are appended to the end of the accumulator by `(lapp-tfn acc (opt-tfns (cons main extra)))` at `lib/lowering/compile-back.chiral:272`, which copies the accumulator once per def. They go onto a reversed accumulator instead and the `nil` arm (`:255`) reverses it once, so `filter-erasable` receives the same list in the same order. 28.0 MB and about 20 ms of a self-compile, measured 2026-09-29 in `LE27`'s prototype. `.planning/OPTIMIZATION-GAPS-2026-09.md` names it as item 7. **Wanted**: the accumulator built by `cons` and one reverse. **Check**: no emitted byte moves, so the BUILD RULE is the whole check: generations built from one regenerated blob, each checked non-empty before `cmp`, converging at `C1 == C2` because emission is untouched, then the suite on the new binary before it is promoted (`docs/definitions/working-discipline.md:19-33`). A sampled self-compile re-reads requirement 7's figure, as a measurement that gates nothing. **Blocking condition**: none measured. ⚑ **Built 2026-09-29.** `rev-tfn-onto` replaces `lapp-tfn`; `C1 == C2`; C2 compiling HEAD's blob reproduced the prior `bin/chirality-bin` byte for byte, so the change is speed alone; the suite passed on C2 (441 assertions, 96 roots) and phases 29 and 30 passed with `CC` exported to C2. Sampled self-compile, three runs each: 0.81 s and 385 MiB before, 0.79 s and 358 MiB after | G7 | primitive | new | 7 | direct | `unminted` |
| `lowering-and-emit/LE29` | a closed top-level constant built once. A def with no parameters whose body is a closed value lowers today to a function that rebuilds the value at every reference: `crossing-wraps` (`lib/lowering/tal/crossing-wraps.chiral:13`) is 8,881 B of code allocating each pair and cons cell per call, and `erase-instr-onto` calls `(cw-lookup crossing-wraps op)` once per `i-prim` (`lib/lowering/tal/erase.chiral:220`); `linux-syscalls` (`lib/lowering/tal/target-linux.manifest:20`) is 8,273 B of code and `prim-table` (`lib/lowering/compile-back.chiral:62`) 1,071 B. The value is built once, into the data section or on first use, and which one is the design's. A closed constant has no linear component, so the linear and region rules hold unchanged. ⚑ *2026-11-07, false for a constant of a linear type: `(def k Sp (sp 21))` read twice checks and runs (`memory-discipline/M3` §10, q5); built once, it would be freed twice by `E83`, once from the data section (PRB-161).* 0.7% self time measured 2026-09-29, its allocation unmeasured. **This row changes what every program emits**, so it enters as a checked rewrite under [[arcs/enforcement-arc]] requirement 7: `enforcement/N23`'s per-rewrite value check and `N24`'s rule table judge it, both `designed` and unbuilt, and the design owes how `N23`'s evaluator reads a value built into the data section. **Wanted**: each closed constant built once. **Check**: requirement 7's value check over this rewrite, then the BUILD RULE converging at `C2 == C3`, since the compiler's own blob holds constants the change reaches (`docs/definitions/working-discipline.md:35-41`), then the suite. **Blocking condition**: `enforcement/N23` ⚑ **2026-11-18, from `E340`'s SPEC audit:** the table this row builds once is a lookup on `cw-lookup`'s path, and `E340` excludes it pending this row, so this row adopts `E340`'s map for it | G7 | law | new | 7 | open | `unminted` |
| `lowering-and-emit/LE30` | a reachability prune before lowering: the defs the program's entry reaches, walked over the calls each def makes, and only those lowered, erased and emitted. `prune-fix` (`lib/lowering/compile-back.chiral:213-219`) walks `block-calls` (`:159-166`) to drop a function whose callee is missing, and nothing drops a function nothing calls. `prog/prose-lint.prog:42`, `prog/paren-audit.prog:34` and `prog/shape-census.prog:55` import `lowering/compile-all` for `read-fd-all` alone, so each build lowers and emits the whole compiler: `prose-lint.prog` builds in 0.846 s and 400 MB to a 1,294,712 B ELF, measured 2026-09-29. Back half and emit are 52% of a large compile, so about 0.4 s per such build and about 1 s per suite, estimated. The profile sized a walk over `block-calls` beside `prune-fix` at a day; that walk runs after lowering and saves erase and emit only, so the design owes the call graph over the front's output, which is what keeps an unreached def from being lowered. The walk removes whole functions and rewrites no kept one, so it falls outside the rewrites `opt-tfns` adopts, which are all [[arcs/enforcement-arc]] requirement 7 reaches. **Wanted**: no def the entry cannot reach is lowered. **Check**: emitted bytes move wherever a blob holds an unreached def, so the BUILD RULE converging at `C2 == C3` (`docs/definitions/working-discipline.md:35-41`), the suite, and `prose-lint.prog`'s ELF size read before and after. **Blocking condition**: none measured | G7 | law | new | 7 | open | `unminted` |
| `lowering-and-emit/LE31` | the closure assertion: a gate that computes the import closure of `prog/compiler.prog` and refuses, naming the module, when a module an element names sits outside it. `docs/definitions/bug-classes.md:218-224` measured that every closure scan in the suite asserts the other direction, a module staying outside: `encoding.sh` G5, `recording.sh` R6, `mul-widen.sh` G6, `render-doc.sh` G9, `matcher.sh` G8 and `tal-check.sh` G18. Requirement 2 is observed today by the census a person runs, recorded under §Resume state. The parts are built: `lib/module/resolve.chiral` holds `collect-imports` (`:74`), `parse-imports` (`:101`), `walk-imports` (`:171`) and `walk-list` (`:184`), and `lib/evidence/test-floor.chiral` holds `Suite` and `Expect`. **This row serves requirement 2 of this arc, of [[arcs/checker-core-arc]] and of [[arcs/substrate-floor-arc]]**, which state the same property and serve it with rows that move modules. Each arc supplies its own list of named modules and the exemptions its rows state, and those arcs' rows are left to their own revisits. **Wanted**: the gate under a phase. **Blocking condition**: none measured. The gate reads import keys through the resolver's own walk, so it moves with the resolver when the module-key call lands (`records/author-calls.md:59`, `unreviewed`; `docs/definitions/bug-classes.md:226-227`) | G6 | tool | connect | 2 | open | `unminted` |
| `lowering-and-emit/LE32` | the reference interpreter's pure extern face: globals found by lookup, prims answered by a pure dispatch, string literals, constructors by name, and a case default. `lib/evidence/interp.chiral:17-20` states the face deferred and `Term` at `:31-38` carries none of it, so the interpreter runs no program that calls a top-level def, a prim or a string. `docs/elements/specs/E15-reference-interpreter-SPEC.md` §3 decision 2 places the extern face in a separate module and names its owner as the bridge module and `E51`; `E51` is the sys path and these five pieces are pure, so whether they widen `E15`'s `Term` or form the module decision 2 names is the design's, and the work divides from `LE19` on that decision. `docs/arcs/parts/enforcement-N13.md:309` found it for the preserve-check's T1 rung, and `LE20` half (a) runs a compiled program only once it lands. **Wanted**: the five pieces, pure and under `LE19`'s fuel. **Blocking condition**: none measured. `LE19`'s fuel and closed result are the shape it extends ⚑ 2026-11-18, `enforcement/N13` (`E348`) audit: the pure dispatch names no halt and models no crossing, so an effectful definition stays `vacuous-crossing` even after `enforcement/N86` (which models only `tal-eval`); the source evaluator's crossing model is owed here. | G5 | tool | new | 6 | open | `unminted` |
| `lowering-and-emit/LE33` | one compiler entry that returns, from a single run, the shipped pre-erase program and the checked `Sig` beside the lowered program, so an instrument reads what the compiler ships and no copy of it. `compile-front` returns only the bridged `FR` and drops the checked `Sig` (`lib/lowering/compile-front.chiral:369-373`). The pre-erase program is built at `lower-defs`' `nil` arm, `filter-erasable` then `prune-fix` (`lib/lowering/compile-back.chiral:252-253`), and consumed there. `prog/optimizer-census.prog:153-163` copies `lower-defs`' per-def loop as `cen-defs` and leaves out both, so the census counts two TFns that never ship (`docs/arcs/parts/enforcement-N12.md:247`, its Reading 2). `docs/arcs/parts/enforcement-N13.md:311` asks for the `Sig` beside the program so a T1 driver reads both from one run, extending the same item. **Wanted**: one function that `back-program` (`:327`) and every census root call, with the checked `Sig` reachable from the same run. **Check**: no emitted byte moves, so the BUILD RULE is the whole check: generations built from one regenerated blob, each checked non-empty before `cmp`, converging at `C1 == C2`, then the suite on the new binary before it is promoted (`docs/definitions/working-discipline.md:19-33`). **Blocking condition**: none measured ⚑ 2026-11-18, `enforcement/N13` (`E348`) audit: widened to return the round's `ccout` `Sig` as well. | G1 | primitive | new | 6 | open | `unminted` |
| `lowering-and-emit/LE34` | lowering at a concrete type index: a def whose signature names a data-term index, an `I64` literal index or a constructor over an erased variable is lowered, not dropped. `records/lenses/gaps.md` GAP-29. `term->ntalty` (`lib/lowering/compile-front.chiral:60-72`) maps a `t-tcon`'s arguments through `term->ntalty-list`, and an argument that is a global (`t128`), a literal (`16`) or a constructor (`(x-tag t)`) falls to `(_ (none))` at `:72`; `peel-def` (`:211-223`) returns `none` for the def, `peel-globals` (`:226-233`) drops it, and its caller is reported at `lib/lowering/upper/lower.chiral:281` as `call target not lowered: <callee>`. Re-run 2026-10-07: a def `(=> (Tag t128) I64)` and a def `(=> (Vec 16) I64)` load and fail `call target not lowered: need` and `useV`; the same def generic over `(0 t TagLen)` lowers and exits 4. An index position is erased at runtime, as `(t-var i)` already is at `:69`, so the design owes what a concrete index lowers to and how a constructor over an erased variable reads. **Consumers**: `E212`'s strict sites (`crypto-primitives/K27`), each waiting on this row; the round count at `records/author-calls.md:671`; `E214`'s key-and-context index (`crypto-primitives/K36`); `crypto-primitives/K19`'s `x-seal` taking `TagLen` (`docs/arcs/parts/crypto-primitives-K19.md:223`, row 9). Rostered by `records/author-calls.md:708`, ruled 2026-10-06 and extended 2026-10-07, fourth in its dependency order after PRB-112, GAP-28 and PRB-113. **Wanted**: each of the three index forms lowered, under an assertion that runs a def at each beside the generic one, and a def that still does not lower refused with the type position named. **Blocking condition**: none measured | G1 | primitive | new | 8 | specced | `E243` |
| `lowering-and-emit/LE35` | ⚑ **2026-11-18: folded into `LE60`, which erases every position the kernel erases at any head; a type argument at a local head is one instance.** a type argument applied to a callback held in a local lowers. `records/lenses/gaps.md` GAP-32. `term->ncore`'s `t-app` arm (`lib/lowering/compile-front.chiral:116-127`) reads erased positions only when the spine's head is a `t-global` or a `t-prim` (`:120-121`); a local head gets `nil`, so its type argument is kept and converted, and a type term has no `ncore` form and falls to `(_ (none))` at `:134`. The def holding the call is dropped and its caller reported at `lib/lowering/upper/lower.chiral:281`. Re-run 2026-10-07: `(def go (=> (-> (0 a (type 0)) (-> a a)) I64) (lam (cb) (cb I64 4)))`, called with a global or an inline callback, fails `call target not lowered: go`. E214's callback generic over a `KeyIx` index lowers (`docs/arcs/parts/crypto-primitives-K44.md` §2), so the failing case is a callback generic in `(type 0)`. A separate site from `LE34`, under the same requirement. **Consumers**: the callback-scoped carriers, among them `crypto-primitives/K44`'s keyed snapshot held abstract by a callback (`records/author-calls.md:687` option (b), probes P1, P6, P8); `docs/arcs/parts/crypto-primitives-K55.md` Shape C, no longer chosen, since `records/author-calls.md:704` ruled (B) on 2026-10-06; and any type held abstract by a callback. A continuation that captures its context (`lambda stays upper`, K44 P7) is not this row's. Rostered by `records/author-calls.md:708`, extended 2026-10-07. **Wanted**: erased positions read from the local's own type, so the type argument is dropped, under an assertion that runs the probe above, and a callback application that still does not lower refused with the application named. **Blocking condition**: none measured | G1 | primitive | new | 8 | open | `unminted` |
| `lowering-and-emit/LE36` | a user def cannot take a label the runtime emits for its data. `records/lenses/problems.md` PRB-131. `first-dup-go` (`lib/lowering/compile-emit.chiral:178-184`), called at `:391`, folds over the image's `TIFn` names, and the allocator's cells are data labels outside that list: `emit-elf-m` looks up `"heapptr"` at `:399` and the allocator addresses it through `(a-rel 7 e-ldheap "heapptr")` at `lib/lowering/x64/mach.chiral:487`. Measured 2026-11-06 by the punch run: a root defining `(def heapptr ...)` compiles, prints nothing and exits 1, and the same root with the def renamed `hp-ctl` exits 20 (`tools/test/samples/punch/runs_def_named_heapptr.prog`, `control_def_renamed_heapptr.prog`). **Wanted**: the duplicate-label check run over every label the emitted image defines, data cells included, the first fixture refused and its control passing under an assertion. **Blocking condition**: none measured. Beside `LE18`, whose mangling covers object defs by module and names no runtime data label **Built 2026-11-08** as `E272`: the assembler's label table inserts with `m-insert-new` and `assemble` returns the duplicate label as a value, refused by `emit-elf-m` as `duplicate label (the emitter defines this label for itself): <l>` (`lib/lowering/mach/asm-reloc.chiral:72-81`, `:167-175`, `lib/lowering/compile-emit.chiral:395`). Measured: Phase 70 (`tools/test/duplicate-label.sh`) 15 passed, 0 failed; R1 to R8, a def named each of the six `x-fin` labels, `$lit0` and `$b0`, each refused with its own label; C1, the control, prints `alloc 42` and exits 20; C2 keeps `first-dup-go`'s message; mutants M1, M2, M3 red on R1 to R8, C2, and R1 to R8 with C1, as predicted; the promotion converged at `C1 == C2`, 2,048,376 bytes (`records/lowering-and-emit.md` LE-09). | G4 | law | connect | 5 | built | `E272` |

### Coverage

Run 2026-09-18 against the table above, re-run 2026-09-29 when `LE25` to
`LE30` and requirement 7 were drawn, re-run 2026-10-01 when `LE31` to `LE33`
were drawn, re-run 2026-10-07 when requirement 8, `LE34` and `LE35` were
drawn, and re-run 2026-11-06 when `LE36` was drawn.

- **Every requirement is served.** 1 by `LE1` through `LE5`, `LE7` through
  `LE17`, `LE20`, `LE22`, `LE23` and `LE24`; 2 by `LE19`, `LE20` and `LE31`; 3 by `LE16`,
  `LE17` and `LE24`; 4 by `LE1`, `LE4`, `LE5`, `LE6`, `LE7`, `LE14`, `LE15`,
  `LE17`, `LE18` and `LE19`; 5 by `LE18` and `LE36`; 6 by `LE19`, `LE20`, `LE21`, `LE32`
  and `LE33`; 7 by `LE25` through `LE30`; 8 by `LE34` and `LE35`. No requirement
  is unscheduled.
- **Every row serves a requirement.** All thirty-six name at least one. No row
  is out of scope. ⚑ *This read "All thirty-three" until `LE34` and `LE35` were
  drawn 2026-10-07.*
- **Eighteen rows are `built`, one is `building`, two are `designed` (`LE18`
  with `E154`, `LE25` unminted), two are `direct` (`LE27` with `E203`, `LE28`
  unminted), three are `open` with an element and nine are `open` and unminted,
  and the requirements they serve are unmet, which is this arc's premise.** ⚑
  *This read "seven are `open` and unminted" until `LE34` and `LE35` opened
  2026-10-07.* ⚑
  This bullet read *"four are `open` with an element and seven are `open` and
  unminted"*, and the state column reads `LE18` and `LE25` `designed` and `LE27`
  and `LE28` `direct`. The state column is the pipeline's authority for
  a row; the elements are built and what the rows carry is the residue. Goal
  condition 4 is exactly the requirement that a built part run on a path
  something asserts.
- **Every `origin` is defensible from the measurement.**
  - `LE18` and `LE21` are `new` because the deliverable exists nowhere: no label
    mangling at emit, and no `tal` to C seam in a tree whose C backend was
    deleted on 2026-09-01. `LE24` is `new` because no phase in
    `tools/test/run-tests.sh` performs the compare and the procedure it wraps
    lives only in a command block a person runs. `LE26`, `LE28`, `LE29` and
    `LE30` are `new` because §3's G7 rows measure each absent: no tag map, an
    appending accumulator, a constant rebuilt per reference, and a prune that
    drops only functions whose callee is missing. `LE32` is `new` because
    `interp.chiral`'s `Term` has no global, prim or string, and `LE33` because no
    function returns the pre-erase program or the checked `Sig`. `LE34` and
    `LE35` are `new` because the peel has no arm for either: `term->ntalty` has
    none for a concrete index argument (`lib/lowering/compile-front.chiral:72`),
    and `term->ncore` reads no erased position off a local head (`:120-121`).
  - `LE20` and `LE23` are `connect` because both halves exist and the join does
    not: two evaluators at zero importers that would have to be required to
    agree, and three finished corpus lanes whose artifacts wait on a phase
    script. `LE31` is `connect` because the resolver's walk and the floor's
    `Suite` are built and no gate joins them to a list of named modules. `LE25`
    is `connect` because the ordered map is built and five
    passes scan lists beside it, and `LE27` because the dry-run erase already
    produces the `NFn` the second erase recomputes. `LE36` is `connect`
    because the duplicate-label fold and the runtime's data labels both exist
    and the fold never reads the labels.
  - The other nineteen are `bind` because the code is built and what is absent is
    a surface onto it: a dispatch line for a root that already passes, or a state
    cell that matches the code. Each names the span measured. ⚑ This read *"The
    other eighteen"*, and nineteen rows carry `bind`: `LE1` to `LE17`, `LE19` and
    `LE22`.

## What this arc does not take

- **The typed-assembly floor and the preserve-check.** [[arcs/enforcement-arc]]
  owns `E16`, `E17`, `E18` and `E70` through `N6`, `N7`, `N8`, `N9`, `N13` and
  `N14`, and `lib/lowering/tal/check.chiral` stays outside the compiler's closure
  by `records/lenses/problems.md` PRB-70's ruling of 2026-09-08.
  `tools/test/tal-check.sh` is 493 lines, is dispatched by no `run_phase` line by
  its own decision, and belongs to that arc. **The boundary is the direction the
  two arcs read the emit path.** That arc asks whether what the emitter produced
  is well-typed and whether the compiler states its own work. This arc asks
  whether the emitter's parts are reached and judged at all. No row of that arc is
  edited by this run.
- **What emitted code costs.** [[arcs/emitted-speed-arc]] owns `X1` through `X9`:
  the transparent single-constructor product, multi-value return, the per-pass
  switch, the outside control, the residual instrument, the widening multiply,
  the rotate and the three-set agreement gate. `records/homing-triage.md:163` and
  `:174` propose that arc for `E96` and `E108` and both read `clear`. **This run
  disagrees, for a measured reason.** That arc rosters no element at all: its nine
  element cells are `unminted`, and `E108` appears once in the file, at `:339`, in
  its resume state as the precedent a future row would follow. Its requirement 6
  quantifies over operations the measured workload asks for and a bucket C
  disposition, and its requirement 5 is the agreement gate over the `Op` sum, the
  extern block and `op-bytes`. Neither counts a shipped bitwise operation's
  behaviour. `LE11` and `LE12` take the two elements where their roots already
  sit, and if the author prefers the speed seat both rows retire and the elements
  move with their ids intact.
  **The seam with requirement 7 is whose code changes.** `LE25` to `LE28` and
  `LE30` change the compiler's own passes and leave every other program's
  emitted bytes as they were, apart from `LE30` dropping defs nothing reaches;
  `LE29` changes how one lowering form is emitted and is taken because the form
  is this arc's. A change to the code emitted for programs in general stays
  there: in `.planning/LANGUAGE-PROFILE-2026-09.md` §"Ranked language fixes",
  item 5, word-wide byte compare and copy as a new operation, item 8,
  register-resident values (`B3` and the ratified `rd-packed`), and item 11,
  inlining (`emitted-speed/X10` to `X12`). Items 6 and 7 are library rewrites
  and 10 is a region reset, and they sit with `text-tools`,
  `memory-discipline/M4` and `memory-discipline/M2`.
- **The crossing surface.** [[arcs/sys-face-arc]] rosters nineteen crossing
  elements through `SF1` to `SF20` and owns the `.port` sheets, the linkage
  table, the carrier lifecycles and the module coordinate. `E123` is named in
  that arc's prose at `:191`, inside `SF14`'s cell, as the carrier the `adopt-fd`
  identity peel was predicted by; that row's element cell is `E124`. `LE8` takes
  the carrier and takes no crossing.
- **The reader and the type theory.** [[arcs/checker-core-arc]] rosters eighteen
  elements through `CK1` to `CK19` and owns the register of judgments the checker
  can reach. Four of the `e170_*` roots this arc's `LE23` counts are that arc's
  `CK7` through `CK10`, which name them and state that they cannot get them
  dispatched. This arc owns the phase they wait on and takes none of the four
  rules.
- **The W^X floor and the resident loader.** [[arcs/runtime-loading-arc]] rosters
  `E132` and owns a resident binary mapping a freshly compiled artifact with a
  load-time port fence, and the typed seal `MapRW` to `MapRX` is `E20`'s.
  ⚑ **The static-ELF segment split is not refused here.** This bullet read that
  `LE15` *"states the `RWE` segment as the emitter writes it and asks for no
  change to the flags"*; `records/author-calls.md:100` ruled 2026-09-18 that the
  split is `E34`'s, so `LE15` carries it as a wanted and
  `docs/arcs/runtime-loading-arc.md:208-212` refuses it on the other side.
- **The second opinion as a goal.** [[goals/independent-judgment]] holds
  `docs/decisions/decision-scope.md`'s consequence 1, three semantically distinct
  judgment cores that must agree, and [[arcs/independent-judgment-arc]] rosters
  `J1` to `J5`. `records/homing-triage.md:221` routes `E167` to that arc or to
  [[arcs/ownership-and-trust-arc]] as an open call, and
  `docs/arcs/independent-judgment-arc.md:147-149` records the trap a leg has to
  clear: a leg sharing a front end and differing at emit is one formulation
  emitting twice, which is the reading `E166` was dropped on. **`LE21` homes the
  element in the subject it emits from and claims no verdict on the judgment
  architecture**; if the author seats it under that goal, the row retires and the
  element moves with its id.
- **The golden-semantics restructure.** `E71` is `OT` by the 2026-09-15 ruling
  and rostered as `ownership-and-trust/O2`. It shares `lib/lowering/tal/spec.chiral` and
  `lib/evidence/interp.chiral` with `LE19`, and
  `docs/arcs/ownership-and-trust-arc.md:71-74` records that arc's requirement 3
  as served by no row, enumerated as `GAP-08`, over the reference semantics in
  `spec.chiral`. This arc takes `E15` and takes neither `E71` nor that gap.
- **The wider root census.** 84 of the 103 roots Phase 7's own selector returns
  are named by no gate script, the largest family being `prog/samples` at 50.
  [[arcs/checker-core-arc]] measured the same census at 81 unnamed and routed the
  residue here and to the unopened `substrate-floor`. **Of the 84, nine belong to
  elements of this roster** and requirement 1 schedules exactly those nine. The
  `prapanca` families are [[arcs/orchestration-engine-arc]]'s and the `scriba`
  families are [[arcs/scriba-arc]]'s. The difference between 81 and 84 is the
  matching rule: this run counted a root as named only when its full basename
  appears in a `tools/test/*.sh` file, and Phase 2's manifest of six lives in
  `prog/test-runner.prog` rather than in a script.
- **Repairing the catalog and the ledger.** Requirement 4 is what `LE1`, `LE4`,
  `LE5`, `LE6`, `LE7`, `LE14`, `LE15`, `LE17`, `LE18` and `LE19` buy, and this
  run edits neither file.

## FLAGs

⚑ **The compare's phase is argued here and its placement is the author's.**
`docs/goals/self-hosting.md:216-225` carries the call, and its words are:
*"**The compare's phase has no owner, and `enforcement` does not hold it.** Read
2026-09-17. [[goals/enforcement]]'s five conditions and [[arcs/enforcement-arc]]'s
six requirements reach ENFORCED ledger rows, the typed-assembly floor on the
shipping path, the check agreeing with the compiler it checks, the optimizer's
re-check, the tooling ratio, and a named mutant per gate row. None of the eleven
names the fixpoint, the blob, or the BUILD RULE. The nearest candidate in §Arcs is
the unopened `lowering-and-emit`, whose subject is whether the emitter's own parts
are reached and gated at all. ⚑ **FLAG, author tier: naming that arc the owner is
a placement call, and this goal does not take it.** The phase is owed and
unplaced."*

**The argument for this arc, from the subject.** The compare's two inputs are the
emitter's output and the blob the resolver builds, and both are this arc's:
`bin/chirality-bin` is `LE15`'s `elf-file` output and the blob is `LE16`'s and
`LE17`'s providers. The phase slot it would occupy is Phase 11, whose title is
*"resolver + build state"* and whose resolver half is `E155`, rostered here as
`LE17`, so the compare's phase and this arc's own element are one unported phase.
The observation it satisfies is goal condition 4(b)'s, a phase asserting a value
over a root rather than only compiling it, and the root is the compiler. No other
standing arc's requirements reach it: `enforcement`'s eleven do not, measured at
`7fc6eb0` and re-read here; `emitted-speed`'s six reach cost and the target ratio;
`checker-core`'s six reach the judgment register; `sys-face`'s six reach the
crossings. `LE24` is drawn while the call is out, following
[[arcs/sys-face-arc]]'s precedent for `SF20` and [[arcs/checker-core-arc]]'s for
`CK17`.

**What the row does not claim.** Conditions 1 to 3 of [[goals/self-hosting]] are
held by the BUILD RULE as a standing discipline and carry no arc by that goal's
own §Arcs, and `docs/goals/README.md:48` keeps `none open` until the phase exists.
`LE24` serves conditions 4 and 5 over this arc's subject. That the same phase
would move conditions 1 to 3 from IMPLEMENTED to ENFORCED is a consequence stated
here and not a claim on those conditions: claiming them would contradict the
standing-gate shape and raise three fresh check AF violations, which `26bf3be`
measured.

⚑ **`E167`'s track reads `?` and the author's call is open.**
`records/author-calls.md` carries it, and its words are: *"⚑ **The row stays
`unreviewed`, and E166 and E167 are what holds it open.** Their parking ruling of
2026-09-01 is recorded in `docs/elements/catalog.md` §UNSORTED and in
`docs/decisions/decision-scope.md:103-112` consequence 1. It settles whether the
work happens and names neither track token, and the cut it records was of external
judgment, a different axis from the SH and OT split. Both cells still read `?` in
`docs/elements/catalog.md` and `docs/elements/ledger.md`."* The same row states
the consequence for homing: *"Three of them, E77, E78 and E167, are unhomed
`design` orphans, so the track answer gates their homing: an `OT` element is
deferred and an `SH` one is queued"*, amended to *"E167 is the one named orphan
the call still gates."* `LE21` carries the `?` verbatim, homes the element, and
sorts nothing. Homing is planning under `docs/decisions/decision-scope.md` §What
"deferred" means here, exactly, and as of `7fc6eb0` a design and a SPEC for an
`OT` element are planning too, so the row stands whichever way the track lands.

⚑ **Two state cells read the opposite of what a four-line probe returns.**
`E95`: `docs/elements/catalog.md:419` reads *"Not built"* and two mutually
recursive `=>` functions compile and exit 42, run 2026-09-18. `E69`:
`docs/elements/catalog.md:263` reads *"not built"* and `closconv-driver.chiral` is
imported by `lib/lowering/compile-front.chiral`, inside the compiler's own
closure. `ledger-lint` check AB pairs the catalog's build column against the
ledger's state column and reports zero issues, so both drifted in the direction AB
cannot see. Four further citations are stale, listed under requirement 4. Neither
file is in this run's write scope. [[arcs/sys-face-arc]] found four of this class
on 2026-09-17, [[arcs/checker-core-arc]] four and [[arcs/substrate-floor-arc]] two
on 2026-09-18, which makes twelve in four arcs.

⚑ **`E94`'s two authorities disagree and neither carries a measurement.** The
ledger reads `flight` and the catalog reads *"Not built"*. No count of forms or
data types and no bounding constant appears in either, so the element asserts a
capacity limit nobody has read off `lib/surface/parse.chiral` or
`lib/module/loader.chiral`. `LE6` is drawn as `building`, the roster word for a
state the closed vocabulary has no name for, following
[[arcs/checker-core-arc]]'s handling of `part` and `flight`, and its first
deliverable is the number.

⚑ **DISCHARGED 2026-09-18 at `749ce10`. This arc was unanchored on
`arc -> goal done-condition` and is anchored now.** The FLAG read that
`docs/goals/self-hosting.md` conditions 4 and 5 each name `[[arcs/sys-face-arc]]`
and nothing else, so `lens.py chain` reported this file in that rung's uncovered
set beside [[arcs/checker-core-arc]] at 34 of 35. Every owed edit landed:
condition 4 at `docs/goals/self-hosting.md:62-64` names
`[[arcs/lowering-and-emit-arc]]`, the subject-arc table at `:102-107` carries
this arc's row opened with 23 elements, and the honest limit that read *"39 of
the compiler's own built elements hold no roster row"* is corrected at `:173`.
The rung reads **37 of 37** under `python3 tools/lens/lens.py chain`, measured
2026-09-18. The `⚑` at `docs/goals/self-hosting.md:124` stands undischarged:
`docs/goals/README.md:48` still reads *"none open, and see Rules"* for this
goal, true of conditions 1 to 3 and false of 4 and 5.

⚑ **`ledger-lint` check AH raises eight violations against this roster and every
one of them is real.** AH globs `f"{elem}-*-SPEC.md"` with the element cell's
literal text (`tools/ledger-lint/ledger-lint.py:2187-2189`), and its known
zero-padding misreport is that a single-digit element's SPEC is zero-padded on
disk while the cell is written bare. **This roster has no exposure to it**: its
lowest element is `E15`, every cell here carries two or three digits, and each is
spelled the same way in both places, which is why nine of the thirteen AH
violations [[arcs/checker-core-arc]] drew are padding artifacts and these eight
are none. Measured 2026-09-18: `LE3`, `LE10`, `LE14` and `LE17` each raise both
limbs, no SPEC existing for `E147`, `E145`, `E19` or `E155` and no
`docs/arcs/parts/lowering-and-emit-LE*.md` existing for any row, which is the
correct reading for an arc opened in one run. Sixteen of the twenty-three elements
hold a SPEC under `docs/elements/specs/`; `E154`, `E167` and `E169` hold none and
read `open`, a state AH does not read. The tool is outside this run's write
scope.

⚑ **`records/lenses/unspoken.md` UNS-34, UNS-44, UNS-45 and UNS-46 admit `E94`,
`E167`, `E169` and `E170` as unhomed, and all four stand at `unreviewed`.**
`LE6`, `LE21`, `LE20` and `LE23` give each a home, so all four rows are owed a
state change and a `checked:` date. That file is outside this run's write scope.
The four are also why the element homes owed count falls by nineteen and not by
twenty-three: check AE exempts an element an unspoken row admits, so those four
were never inside the owed 51.

## Resume state

⚑ **2026-10-07: AMEND. Requirement 8 is added, [[goals/enforcement]] is taken
for it, and GAP-29 and GAP-32 take `LE34` and `LE35`.** Trigger:
`records/author-calls.md:708`, `ruled` 2026-10-06, the author's addition of
2026-10-07: this arc gains an eighth requirement, every def that loads lowers or
the refusal names why, takes [[goals/enforcement]] for it, and homes GAP-29 as
`LE34`, with GAP-32 a separate site under the same requirement. Both rows serve
requirement 8, `open`, `unminted`; the goals field, the requirements count, the
roster count line and coverage are corrected in place. GAP-29's `about`, which
cited `lib/lowering/upper/lower.chiral:45-49` (`ttype`, no caller outside that
file's partition), is corrected to `lib/lowering/compile-front.chiral:60-72`.
[[records/lowering-and-emit]] LE-05 carries the run. **Next**: `element-design`
on `LE34`, after PRB-112's row on `enforcement`, GAP-28's after it and
`checker-core/CK31`; `LE35` waits on nothing.

**Rescoped 2026-10-01 against queue FE2 (`.planning/DISPATCH-QUEUE.md:114`) and
[[arcs/enforcement-arc]]'s disposition of the same day (`c150aa6`,
`docs/arcs/enforcement-arc.md:691-711`).** [[records/lowering-and-emit]] `LE-04`
records the move. Thirty-three rows, seven requirements, no requirement text
changed. Two rows widen in place and three are drawn:

| item | source | disposition | row |
|---|---|---|---|
| FE2, the closure assertion | `docs/definitions/bug-classes.md:218-224` | b | `LE31`, serving requirement 2 here, in [[arcs/checker-core-arc]] and in [[arcs/substrate-floor-arc]] |
| 22, `interp.chiral:68` made total | `records/author-calls.md:117`, `enforcement/N43` | a′ | `LE19` |
| 36, a `MutRun` per gate row | `docs/arcs/parts/enforcement-N11.md:314` | a′ | `LE22`, the precondition `enforcement/N39` names |
| 38, one function returning the pre-erase program | `docs/arcs/parts/enforcement-N12.md:247` | b | `LE33` |
| 40, the interpreter's extern face | `docs/arcs/parts/enforcement-N13.md:309` | b | `LE32`. `E15`'s SPEC §3 decision 2 places the face in a separate module, so it divides from `LE19` |
| 41, a closed result with fuel | `docs/arcs/parts/enforcement-N13.md:310` | a′ | `LE19`, one wanted with item 22 |
| 42, the checked `Sig` beside the lowered program | `docs/arcs/parts/enforcement-N13.md:311` | b | `LE33`, with item 38 |

No item went to `enforcement/N41` or `N43`: `N41` holds item 39, and `N43` holds
the in-compile check and names item 22 as its precondition here. **The first of
the new rows to design is `LE31`**: its parts are built, it waits on nothing, and
it turns requirement 2 into a gate for three arcs. `LE19`'s widening is second, because
`LE32`, `LE20` half (a) and `enforcement/N43` each wait on it.

Opened 2026-09-18 against [[goals/self-hosting]] condition 5, on the author's
approval of the four subject arcs when that goal was amended at `2d8dbac` and the
direction of 2026-09-17 to finish them. Twenty-four rows, six requirements,
nothing designed. Rows spell `LE`. Twenty-three of the twenty-four carry an
element minted before this file and this run mints nothing.

**The census.** `docs/elements/ledger.md` §CG holds 25 element rows. Five hold a
roster row already: `E16`, `E17` and `E18` in [[arcs/enforcement-arc]], `E71` in
[[arcs/ownership-and-trust-arc]], `E146` in [[arcs/file-types-arc]]. Twenty hold
none: `E15`, `E19`, `E87`, `E93`, `E94`, `E96`, `E97`, `E100`, `E108`, `E109`,
`E123`, `E144`, `E145`, `E147`, `E154`, `E155`, `E167`, `E168`, `E169` and `E170`.
Three more the goal's own cell names for this arc hold none either, and they sit
outside §CG: `E34` in §FMT, `E69` and `E95` in §EF. All twenty-three are rostered
above. Seventeen read `built`, `E168` reads `**built**` and is written `built`,
`E94` reads `flight` and is written `building`, and `E154`, `E167`, `E169` and
`E170` read `design`, which the roster's closed vocabulary has no word for and
which is written `open`. No element of §CG is `superseded`.

**Rescoped 2026-09-29 against `.planning/LANGUAGE-PROFILE-2026-09.md`
(`2131616`).** Requirement 7 and rows `LE25` to `LE30` hold the profile's
fixes to this arc's own passes, which had no owning row, and
[[records/lowering-and-emit]] `LE-03` records the move. Thirty rows, seven
requirements. **The first of them to design is `LE25`**, the profile's first
rank and 56% of a self-compile, and its design stage decides whether it divides
by pass. `LE27` and `LE28` are the two a scratch prototype already measured
together at 11%, and neither waits on another row. `LE29` waits on
`enforcement/N23`.

**The row to take up first is `LE24`.** Its whole procedure ran here in under
three seconds, both inputs are tracked, and it is the only row on this roster
that turns a goal condition from a discipline into a gate. `LE13` is the second:
its root asserts seven properties of a byte writer, exits 42 today, and needs one
`run_phase` line. `LE12` is the third for the same reason and catches the one
substitution a shift encoder can make. `LE18` is the fourth: its probe runs in
four lines and the refusal it produces names the wrong cause, which is a
diagnostic defect sitting on top of a design one.

**What was measured before any row's state was written.** The fixpoint compare is
re-runnable and is `docs/definitions/working-discipline.md:26-33` verbatim:
regenerate the blob with `chirality_blob_file "lib:prog" prog/compiler.prog`,
build `C1` with `bin/chirality-bin`, build `C2` with `C1`, `cmp` them. It returned
17,797 blob lines, 1.193 s, two generations at 0.765 s and 0.766 s, 1,220,984 B
each, `C1 == C2`, and `C1` equal to the committed binary. The closure census
resolves `(import "...")` transitively from `prog/compiler.prog` over `lib:prog`
across the three extensions `MAP.md:20` names and returns 62 targets and 17,674
lines against `lib/`'s 105 modules and 26,598, with 27 of the 32 `lib/lowering/`
targets inside. The root census greps `^(def compile-main` over `lib prog`, which
is Phase 7's own selector, and returns 103 roots of which 19 are named by some
gate script. The fixture census counts nine roots written for elements of this
roster and eighteen importing `evidence/test-floor`, and finds zero of either
named by a script. Six fixtures were run by hand and their exit codes are on
`LE2`, `LE3`, `LE8`, `LE10`, `LE12` and `LE13`. The two probes are four lines each
and are recorded in full on `LE5` and `LE18`.

## Roster, rows added 2026-11-07

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `lowering-and-emit/LE37` | lowering refuses a variable index past its frame: an `nc-var` whose index reaches beyond the def's binders reads whatever sits there today, so a mis-shifted term runs to a wrong value where the compile should stop. Found by `E258`'s mutant MS2, `records/memory-discipline.md` MD-11, `records/lenses/problems.md` PRB-141 | G1 | law | connect | 8 | specced | `E283` |
| `lowering-and-emit/LE38` | a root that `declare`s a function, defines it, and passes another function as a value compiles: today the kernel accepts it and emit fails with `duplicate label (an object def collides with the linked runtime)`, where the same root without the `declare` compiles. `records/lenses/problems.md` PRB-152; measured beside `LE36` | G3 | law | connect | 8 | open | `unminted` |
| `lowering-and-emit/LE39` | a data parameter's kind is evaluated in the parameters' environment at lowering, where `lib/lowering/compile-front.chiral:77` evaluates it in an empty one, so a kind refined on an earlier parameter reads as `unresolved` under `E279` and an erased index becomes a type argument. 0 of 887 declarations reach it today (probe k01 shows the route); the line is also the needle of mutants ME and M1 in `E243`'s Phase 46. `records/lenses/problems.md` PRB-162 | G1 | law | connect | 8 | open | `unminted` |
| `lowering-and-emit/LE40` | erase resolves a case's constructors through the scrutinee's data type, never by constructor name alone: today erase reads a case's tag and boxedness by name, so a checked program declaring `(data Sh () (sp-err (m I64)) (sp-ok (a I64)))` beside `ports/ports` runs the `sp-err` arm on a successful `socketpair`, exiting 1, or 139 when that arm reads `m` as a `Str` (PRB-188, measured by `E83`'s re-SPEC). A miscompile of a well-typed program that reaches memory; `E83`'s mark reads the same type (PRB-187), so the two share the resolution | erase | law | new | 1 | specced | `E294` |
| `lowering-and-emit/LE41` | a hand-written TAL builder's constructor tags are read from the declaration, never written as literals: 67 `ti-cona` instructions in `lib/lowering/tal/sys.chiral` and 1 in `bytes.chiral` write tags by number, and nothing checks them against the data declarations, so reordering the two constructors at `lib/ports/sock.port:38-40` leaves `sys.chiral:930` building `sp-ok` at tag 0 (PRB-190, found by `LE40`'s design). A wrong tag is a value of the wrong constructor, the PRB-188 confusion reached from the builder's side | erase | law | new | 1 | specced | `E300` |
| `lowering-and-emit/LE42` | Core's case carries its data type, so `closconv`'s arm typing (`lib/lowering/upper/closconv.chiral:873-888`) and `specialize-singleton`'s projector match (`:99-110`) resolve a constructor inside it: both look a constructor up by name alone over Core, whose case carries no type (found by `LE40`'s DESIGN audit). Unreachable today, since the loader refuses a program's data type checked against a library's of the same constructor (probe s1, `load: alloc checked against a different data type`); reachable if the ruling at `records/author-calls.md:740`(c) lets a library build a constructor a program also declares, which is this row's trigger ⚑ **2026-11-18, reachable: `LE60`'s DESIGN audit loaded two library types sharing a constructor name at different field counts (probe `s1`: `ports/ports` then `runtime/proc`, `sp-ok` with 2 fields in one and 1 in the other), so `arm-ctx` gives a case binder the wrong type today. `LE60` waits on this row.** | erase | law | new | 1 | built | `E322` |
| `lowering-and-emit/LE43` | an erase refusal reaches the user: `filter-erasable` (`lib/lowering/compile-back.chiral:191-195`) drops a def erase refuses and keeps no `xf-err` text, so a real compile loses that def with no message (PRB-191, found by `E294`'s SPEC audit, by reading the code). A def silently missing from an image is a program that does less than it says | erase | law | new | 1 | minted | `E303` |
| `lowering-and-emit/LE45` | one import provider on every path: `bin/chirality`, `tools/test/run-tests.sh` and every front end under `tools/test/` resolve a root's import closure through the native resolver (`lib/module/resolve.chiral`, 439 lines, built as E87; `prog/resolve.prog`, 104 lines, with no consumer today, `records/lenses/problems.md` PRB-59) instead of the shell provider `bin/chirality-resolve.sh`, which 39 files under `tools/` and `bin/` still call and which forks about seven processes per module per root: measured at 118.6 s of a 144.8 s compile phase, 82%, against 0.028 s for the same 53 files read without a fork (`docs/benchmarks/test-suite-wall-clock.md:63-78`); `LE16` pinned the two providers against each other and left both live. The author, 2026-11-08: the first resolver optimization took a run from five minutes to five seconds, and there is likely more. What this row owes: the native resolver as the one provider, the shell file reduced to a thin exec of it or deleted, the two-provider agreement gate of `LE16` retired with it, and a measured before and after on one fixture compile and on the suite's wall clock | G4 | tool | connect | 1 | specced | `E299` |
| `lowering-and-emit/LE44` | a lowering label no source name can spell: `$applyn1`, `$clo` and their kin are ordinary symbols, so `(def $applyn1 …)` beside a closure use is refused as "partial application" and `(data $clo () (zz))` as "branch not a ctor", neither naming the collision (PRB-196, measured by `E295`'s SPEC). `$lit0` and `$b0` are refused already by `E272`'s Phase 70; the fix gives every invented label `E295`'s unspellable form or refuses the reserved spellings at the reader with a message that names them | erase | law | new | 1 | built | `E310` |
| `lowering-and-emit/LE46` | the native resolver's `observe` output built linearly: `concat-mods` (`lib/module/resolve.chiral:352-361`) flattens the resolved modules by right-nested `str-cat`, each level copying the whole suffix, so the blob a caller asks to see as one value costs time and memory quadratic in the module count (0.3 to 0.8 s and 127 MB above the streamed emission on the compiler root, `docs/arcs/parts/lowering-and-emit-LE45.md` §2); `LE45` streams the blob with `put` and leaves `observe`'s one-value form on `concat-mods` (its §5 q12). This row moves that form onto the sized byte builder `E84` (`bld-put`, `bld-done`) once it lands, or onto a left fold over a byte buffer before then, so the one-value blob costs one copy; gate: the blob byte-identical to the streamed one on every root the suite compiles, with a run mutant. Opened 2026-11-08 by the LE45 DESIGN audit | G4 | tool | connect | 1, 3 | open | `unminted` |
| `lowering-and-emit/LE47` | the x64 encoder reads `Bool`'s tags from its declaration: `setne`/`setge` at `lib/lowering/x64/mach.chiral:371`, `:373` and the branch encodings at `:1227-1229` assume `true` at tag 0, and nothing reads `Bool`'s declaration (found by `LE41`'s design). Reordering `Bool`'s constructors would invert every compiled comparison; the encoder takes the tag from the declaration, as `LE41` does for hand TAL | erase | law | new | 1 | specced | `E309` |
| `lowering-and-emit/LE48` | a data type the front half drops reaches the user: `datas->n-k` (`lib/lowering/compile-front.chiral:390-397`) drops a data type it cannot size with no record and no message (PRB-205, probe `d2`, found by `LE43`'s design). Every def that names it then fails later under another cause, or the drop goes unseen; the drop is a refusal naming the type and the reason, through `E295`'s escaper ⚑ *2026-11-22: folded into `LE87` (`docs/arcs/parts/lowering-and-emit-LE87.md`), whose typed `LWhy` and on-every-run records carry this row's work* | erase | law | new | 1 | folded |  |

## Roster, rows added 2026-11-18

One row, from the author's direction of 2026-11-17 on traps (`records/author-calls.md:762`): a safety check is planned as a primitive, easy to produce, proved in one place, with safe handling of its failure; the guard set's emit half, beside `enforcement/N76`.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `lowering-and-emit/LE49` | a guard lowers one way: a compare and an out-of-line jump to the one fail routine of its alarm class, the form `docs/decisions/decision-bounds-trap-form.md` settled for the bounds class (`records/author-calls.md:741`), generalised to every class `enforcement/N76` names; a discharged guard emits nothing. Which guards were kept and which discharged is read back by a second instrument a phase dispatches. Today `wrap-halt-t` (`lib/lowering/tal/sys-linkage.chiral:72`) and the arena alarm (`lib/lowering/x64/mach.chiral:464`) are two hand-written failure paths. **Blocking condition**: `enforcement/N76` designed | emit | law | new | 6 | open | `unminted` |
| `lowering-and-emit/LE50` | `specialize-singletons` keeps every body the kernel accepted acceptable: after it runs, the loader's own check refuses `mach-gbnw` and `mach-galo` on linear binder usage and `alloc-growing` on a type mismatch, where the raw load accepts all 1,945 (`docs/arcs/parts/emitted-speed-X12.md` P4, PRB-215). The row finds whether each is a real double use or a binder renamed without its quantity, repairs the pass, and gates it with the loader's check run after the pass and a mutant that reddens. **Blocking condition**: `E310` (worker names are its `lbl-w` kind, PRB-220); `checker-core/CK62`, the check's refusal of a repeated name, is cited and not waited on | lowering | law | new | 8 | specced | `E316` |
| `lowering-and-emit/LE51` | the lower level's definition brought current: `docs/definitions/tal-spec.md` is a draft of 2026-08-02 whose ratification is owed and whose executors include a cut Python reference machine. It is restated as chirality's lowest altitude, inspired by typed assembly (`docs/definitions/axis-altitude.md:26`), named chirality lower (`records/author-calls.md:782`, ruled 2026-11-18), against the tree as built: its forms, its checker (`lib/lowering/tal/check.chiral`), its evaluator (`lib/lowering/tal/eval.chiral`) and what reaches the shipping path. From `records/author-calls.md:775`. The element sweeps `tal` to `lower` through code and live documents (design §8). **Blocking condition**: none | definition | law | new | 4 | specced | `E330` |
| `lowering-and-emit/LE52` | the checked continuation, a primitive of the lower level (`records/author-calls.md:775`): a binding that never escapes, is called only in tail position, is scoped lexically, and declares its entry type, register types and the linear values still unused. Each call is checked as a tail call against the declared type and the body once, so the checked program stays a tree and `ck-fn` stays one forward walk; the emitter lowers each call to a jump. Precedents pinned at FD-183 (GHC's join points, Kennedy's `letcont`, typed labels, one-pass validation by types declared at the merge); no pinned typed assembly scopes labels lexically. Its consumers: `emitted-speed/X18`, `X20`, `X22`, `enforcement/N76`'s failure path, `errors-as-values/EV21`. **Blocking condition**: `LE51` | form | primitive | new | 4 | specced | `E319` |
| `lowering-and-emit/LE53` | a hashed keyed map, the constant-time lookup the tree has none of: every name environment is an ordered map (`lib/prelude/map.chiral`, requirement 7) and the kernel's comparison memo takes the logarithm as a named limit because no hash table exists (`docs/arcs/parts/checker-core-CK54.md:222`). Its keys come from source nobody trusted, so the design owes the flooding attack class (a key set chosen to collide) researched inline before any shape is chosen, and a keyed hash or a tree fallback per bucket to hold it. ⚑ **Ordered 2026-11-18 at the author's word, after the call roots (`emitted-speed/X19`, `LE52`, `X22`, `X23`).** A keyed hash rests on the crypto line, which the author's phase-1 order (`:260`) puts after memory and speed: `E245`, `E247`, `E248`, `E205`'s five steps, `E206`'s SPEC and build (SHAKE256, unkeyed), and a keyed configuration of `crypto-primitives/K4` that no element holds yet. A tree fallback per bucket, JEP 180's form in Java's `HashMap`, needs none of it, so the design weighs the two. ⚑ **2026-11-18, `records/author-calls.md:773`'s direction: the hash is a seat with a keyed instance, so the crypto line's keyed hash replaces the plain one later with no change to the map.** From the author's question of 2026-11-18 on primitives that compensate for a costly baseline. **Blocking condition**: none | primitive | primitive | new | 7 | specced | `E340` |
| `lowering-and-emit/LE54` | a calling convention on a function's type: chirality's own, per known callee (`emitted-speed/X23`), a syscall's or a foreign ABI's, each a set of fixed-register constraints at the boundary the placement checker verifies, composed through calls (`records/author-calls.md:769`). Today one uniform convention, and syscalls are hand-written in `lib/lowering/tal/sys.chiral`. **Blocking condition**: `LE51` | form | primitive | new | 4 | specced | `E334` |
| `lowering-and-emit/LE55` | residency and zeroization as checked placement requirements: a value whose type marks it secret is placed only in registers, the compiler introduces no spill of it, a secret that does not fit fails the compile with its reason, and every register and slot that held it is zeroed at exit; the placement certificate's checker verifies all three (`records/author-calls.md:769`; Jasmin's form, MO203). It is the zeroing gap `PRINCIPLES.md` §5 names, register spills, closed at the floor. The certificate is `emitted-speed/X19`'s, another lane's, and this row adds its constraints. **Blocking condition**: `X19` designed, the secrecy label | form | law | new | 4 | specced | `E336` |
| `lowering-and-emit/LE56` | a user surface for checked lower-level blocks: a program writes a block at the lower level with its registers named, checked by the lower level's checker and joined to the code above through the lowering connector (`docs/definitions/joining-law.md:16-28`), so any placement a computer needs, a context switch or a syscall entry, is expressible and checked. Today only the compiler writes lower-level code (`lib/lowering/tal/sys.chiral`). **Blocking condition**: `LE51`, `LE52` ⚑ **Widened 2026-11-18 from `LE51`'s design: the 152 hand-written functions (158 at `c33b7022`, LE-21) in `lib/lowering/tal/sys.chiral` and `bytes.chiral`, today written in the erased form below the typed check, are the first such blocks; this row types and checks them, so the compiler's own lower-level code and a program's go through one surface.** ⚑ **2026-11-18, from `LE59`'s census: four hand-written functions change a register's type once typed (`nb-sys-winsz`, `nb-sys-tcgets` and `nb-sys-ptsno`, register 7 from a length to a new byte buffer; `nb-argv-fill`, register 12), so typing them renumbers those registers.** ⚑ **2026-11-18, from `LE56`'s design:** all twelve hand functions that change a register once typed renumber, since `E301`'s allocator forces it; the four above are the ones `LE59` counted under the checker alone ⚑ **2026-11-18, DESIGN audit: blocked on `records/author-calls.md:788`**, whether the typed hand library goes on the register allocator | form | primitive | new | 4 | designed | `unminted` |
| `lowering-and-emit/LE57` | a def whose body is not a lambda chain lowers: a global defined by a partial application or another non-lambda term passes the kernel and `specialize-singletons`, then `compile-fn` refuses it with "body is not a lambda chain" (`lib/lowering/upper/lower.chiral:473`), today's binary and `LE50`'s shape H alike (probe `fx7` under the session scratchpad's `le50/`). Requirement 8 holds through the named refusal; this row makes such a def lower, by eta-expansion at the def or a lowering rule for the term, and gates it with `fx7` exiting 42. Found by `LE50`'s third design pass. **Blocking condition**: E316 (the re-check refuses `mach-gbnw` on today's singleton-pass output, PRB-215) | lowering | law | new | 8 | specced | `E323` |
| `lowering-and-emit/LE58` | the program grain of `records/author-calls.md:769`: a profile states its placement requirement at the entry, such as secret values never resident in memory, and the composed type of the program is checked against it, beside the value grain `LE55`, the function grain `LE54` and the block grain `LE56`. Found missing by `LE51`'s DESIGN audit. **Blocking condition**: `LE54`, `LE55` designed ⚑ **2026-11-18, from `LE55`'s DESIGN audit:** the program grain owes the paths the value grain cannot see, a core dump writing registers and memory to a file and a debugger attaching (ptrace), each refused or declared at the entry ⚑ **2026-11-18, DESIGN audit: blocked on `records/author-calls.md:789` and `:790`** (a sealed program in a user namespace; a sealed program entered dumpable). Both settled: `:789` by `docs/decisions/decision-seal-user-namespace.md`, `:790` ruled (f) with (g) on 2026-11-19 ⚑ **2026-11-19, DESIGN re-audit: PASS** (`docs/arcs/parts/lowering-and-emit-LE58.md` §9): `LE66` and (g)'s set-group-id launcher folded in, 27 fixes | form | law | new | 4 | specced | `E360` |
| `lowering-and-emit/LE59` | ⚑ **CLOSED 2026-11-18 on its DESIGN audit (§7): no consumer reads one type per register, and the rule weakened the checker through PRB-74's wildcard (w2, d2, w3 accepted where today's `ck-fn` refuses); PRB-221 RETIRED. PRINCIPLES §6.** the lower level's checker refuses a register defined twice: `ck-instr` conses each destination with no lookup (`lib/lowering/tal/check.chiral:248-251`), so a register redefined at another type is accepted (PRB-221, `LE52`'s probe p1 and p2), and the single-assignment fact the one-pass check rests on is assumed. `ck-fn` refuses a redefinition of a register at another type, naming both sites, with a mutant that drops the lookup. A redefinition in place at the register's own type stays legal: `LE52`'s continuations carry a value past six parameters that way (`docs/arcs/parts/lowering-and-emit-LE52.md` §5 question 5), so this row's design keeps it or reopens that question. `LE52` does not wait on this row. **Blocking condition**: none | judgment | law | new | 4 | closed | `unminted` |
| `lowering-and-emit/LE60` | the peel erases every position the kernel erases: `term->ncore` drops erased arguments only at a global or prim head (`lib/lowering/compile-front.chiral:155-161`) and keeps every constructor argument (`:169`), so the lowered code calls a global the kernel grades `q0` in three places, measured by `emitted-speed/X12`'s re-audit (probes `x12rr/f2`, `f4`, `f6`): a saturated call at a `q=0` domain of a local head, the same at a lambda head, and a call in a `q=0` constructor field, the last outside `closconv-sig`'s dispatch map. A `q0` grade is then not a fact about the lowered code, so `X15` would drop a function still called and `enforcement/N84` would refuse programs that compile today. This row makes the peel erase at every head and every `q=0` field, takes `LE35`'s type-argument case, and gates it with the three probes and a mutant per site. **Blocking condition**: E322 built (`LE42`, the case's data type resolved from its arms, so the placeholder never reaches a closure that reads it, probe `s1`); it blocks `emitted-speed/X12`, `X15` and `enforcement/N84` | lowering | law | new | 8 | specced | `E325` |
| `lowering-and-emit/LE61` | ⚑ **2026-11-18: folded into `LE57`, whose eta-expansion produces this row's redex and binds it as a `let` (`docs/arcs/parts/lowering-and-emit-LE57.md`).** a call whose head is a lambda lowers: `((lam (x) …) a)` passes the kernel and is refused at `lib/lowering/upper/lower.chiral:336` (probe `f8`, `records/probes/session-5ac3cc62-le60.tar.xz`, found by `LE60`'s design). Requirement 8 holds through the named refusal; this row makes the call lower, by binding the argument as a `let` at the lambda's domain quantity or through the general apply, and gates it with `f8` and a mutant. **Blocking condition**: none | lowering | law | new | 8 | closed | `unminted` |
| `lowering-and-emit/LE62` | closure conversion's `ty-of` types every scrutinee and binder the kernel typed: today a nested case, a primitive application as scrutinee and an inner lambda's binder stay untyped (`docs/arcs/parts/lowering-and-emit-LE42.md`, its limits), so `LE42`'s tie-break and `LE60`'s placeholder both stop there and an applied binder is refused with generic text. No root reaches these today. **Blocking condition**: `LE42` | lowering | law | new | 8 | specced | `E327` |
| `lowering-and-emit/LE63` | withdrawn 2026-11-18, the day it opened: it renamed `upper` to `high`, and the author then settled the names as *"chirality upper, lower, and raw"* (`records/author-calls.md:782`), so upper keeps its name. No element, no design | definition | law | new | 4 | retired | |
| `lowering-and-emit/LE64` | a proof of each index a lower-level byte instruction reads or writes: today a block holding a byte access, a payload address, a raw address or a syscall is category B (`docs/definitions/axis-typeability.md:21-24`), so a `(cat A)` module holding one is refused. With a proof that every index lies inside its cell, carried on the instruction and checked by the lower level's checker, such a block can be category A (Shard 6 of `docs/banks/attack-position.md`). Found by `LE56`'s design (`docs/arcs/parts/lowering-and-emit-LE56.md` §5 question 7, §6). **Blocking condition**: `LE56` designed | form | law | new | 4 | specced | `E346` |
| `lowering-and-emit/LE65` | a user-level context switch at the block grain: a block that moves `rsp` and `rbp`, with a calling convention whose register universe holds them (`E334`'s records) and a checker rule for the switch, so a coroutine or scheduler switch is written as a checked block. Found by `LE56`'s DESIGN audit (`docs/arcs/parts/lowering-and-emit-LE56.md` §5 question 4, §7). **Blocking condition**: `LE56` minted | form | primitive | new | 4 | designed | `unminted` |
| `lowering-and-emit/LE66` | the sealed image's provenance: a program image owned by the user who runs it at mode 0111 enters undumpable and passes `LE58`'s step 0 (`docs/decisions/decision-seal-entry-window.md`), yet that user can rewrite it, so "root-owned install" is the common case and no rule. The row states what makes an image's bytes trustworthy at entry: the install owner, a staged and certified image (`docs/decisions/decision-reflective-floor.md`'s certified succession), or a measured hash checked by the seal, and adds the class to `LE58` §5f. Found by the reconcile of `records/author-calls.md:790` (FD-208). **Blocking condition**: `LE58` designed ⚑ **2026-11-18, designed (`docs/arcs/parts/lowering-and-emit-LE66.md`): folds into `LE58`'s element, nothing minted of its own.** Root-only install chain; under (g) the launcher checks the image on an `O_PATH` descriptor and runs that descriptor with `execveat`; a seal step 0b catches an honest misinstall under either answer to `records/author-calls.md:790`. Owed rows opened: `ownership-and-trust/O15` (the install step), `O16` (a measured or signed stage at rung 2) ⚑ **2026-11-19: closed, folded into `E360` with `LE58`'s re-audit, which carries this design's §6 text (Shape C in the launcher, step 0b, gate rows V1 to V7)** | form | law | new | 4 | closed | `E360` |
| `lowering-and-emit/LE67` | the lowering's register maps (`cenv-pop`, `cenv-del`) and `term-refs` on `E340`'s hashed map: `E340`'s SPEC excludes them from its adoption step (`docs/elements/specs/E340-hashed-keyed-map-with-seat-SPEC.md` §6), and no arc row held them. Each is measured on the self-compile and moved to the map, or kept with the measured reason; the register maps' keys are dense `I64`s, so `LE53`'s and `E340`'s residue weigh an `E259` array for them instead, and the design picks per site ([[banks/map-and-hash]] records the split). Under `records/author-calls.md:776`'s full scope. **Blocking condition**: none ⚑ **2026-11-19, designed (`docs/arcs/parts/lowering-and-emit-LE67.md`): R1 (a membership test before the filter, the maps stay lists) and T1 (one walk into an `E27` set, `term-refs` and `gs-refs` retired); nothing from `E340` is used, so `E340` built no longer blocks** ⚑ **2026-11-19, built as `E362`: peak 683 to 686 MB before, 595 to 597 MB after, emission unchanged (`records/lowering-and-emit.md` LE-26)** | form | primitive | new | 7 | built | `E362` |
| `lowering-and-emit/LE68` | upper refinements carried into lowered code: today the lowering writes every byte access open (`docs/arcs/parts/lowering-and-emit-LE64.md` §5 question 10), so an index the kernel proved in range at the upper level reaches chirality lower unproved and traps or sits at category B. Once `enforcement/N8` puts `ck-fn` on the shipping path, the lowering can emit a proved mark where the upper refinement (E9, E275, E279) already holds, checked by `ck-fn` like any other. Found by `LE64`'s design. **Blocking condition**: `LE64` minted, `enforcement/N8` built | form | law | new | 4 | specced | `E363` |
| `lowering-and-emit/LE69` | `E70`'s crossing routing table re-points onto the route primitive `shrednet/SN42` (`docs/arcs/parts/shrednet-SN42.md`, `lib/prelude/route.chiral`): the table answers a `(Maybe (Route S))` of two steps (the wrapper, then the floor crossing), and the wrapper erase finds (`lib/lowering/tal/erase.chiral:343`) is carried to emit instead of looked up again (`lib/lowering/compile-emit.chiral:235`). Opened 2026-11-19 from SN42's design. **Blocking condition**: `SN42` built ⚑ **2026-11-19, designed (`docs/arcs/parts/lowering-and-emit-LE69.md`): Shape A, `crossing-route` answers the two-step route, erase carries it in a new `n-cross` arm, `cw-lookup` and `cw-entry-of` deleted, no emitted byte moves; requirement 7** | form | law | new | 7 | specced | `E366` |
| `lowering-and-emit/LE70` | a refusal profile for `SkReason`, the lowering's skip reasons: each arm declared with the gate that owes it, so `E210`'s gate census reads the lowering's refusals as it reads the kernel's. `E210`'s residue names this row as owner of `sum.SkReason` (`docs/elements/specs/E210-gate-census-SPEC.md` §5); `TckR` is `errors-as-values/EV7`'s and `TotalR` `checker-core/CK21`'s. ⚑ *2026-11-22, reopened (`records/lowering-and-emit.md` LE-32) under the author's direction to make everything lower: `E367` becomes the skip ratchet, two shrink-only ledgers (skipped defs per root; skip-arm construction sites) owned by lowering-and-emit rows, deleted with `SkReason` when both are empty* | refusal | law | new | 1 | open | `E367` |
| `lowering-and-emit/LE71` | a carrier's element refinements carried into lowered code: `LE68` carries a signature's refinements and each carrier's capacity index into `E346`'s `tt-rng` and `tt-ix`, and leaves a refinement on a carrier's elements (a `Bytes` whose every byte is bounded, a list of in-range indices) uncarried, since `enforcement/N15`'s wildcard repair comes first. Opened 2026-11-19 from `docs/arcs/parts/lowering-and-emit-LE68.md`. **Blocking condition**: `LE68` minted (`E363`) for the mint; `E363` steps 1 to 4 for the build. ⚑ *2026-11-19, `LE71`'s DESIGN audit (R3): `enforcement/N15` read as a blocker here; it is neither a blocker nor an order, only the `i-cast` seam, since `tal-sub?` decides the element and `tt-ro` before it delegates* | form | law | new | 4 | specced | `E368` |
| `lowering-and-emit/LE72` | a proved `str-sub` or `bslice` call lowered to a library entry with no internal range check: once `LE68` proves the call in range above, the lowered call can enter a check-free entry, and the checked entry stays for unproven calls (`records/author-calls.md:796` decides what those do). Opened 2026-11-19 from `docs/arcs/parts/lowering-and-emit-LE68.md`. **Blocking condition**: `LE56`, `E176` and `E363` (`LE68`) built. ⚑ *2026-11-19, `LE72`'s design (R3): `enforcement/N18` dropped from the condition; the proven half needs no answer of its* | form | law | new | 4 | specced | `E369` |
| `lowering-and-emit/LE73` | the singleton prune keeps a global referenced only from a type seat: `sp-refd` (`lib/lowering/upper/specialize-singleton.chiral:211-226`, `E362`'s walk, built; `term-refs` before it) never reads `t-refine`, `t-row` or a `t-pi` seat's row, so a global named only there is pruned today, and `E362`'s T1 keeps that behaviour unchanged. The row decides whether such a reference must keep its global (and measures whether any program has one) or states why a type-seat reference never needs its definition at run time. Opened 2026-11-19 from `E362`'s DESIGN audit. **Blocking condition**: none ⚑ **2026-11-19, designed (`docs/arcs/parts/lowering-and-emit-LE73.md`): Shape K, the prune's walk reads every term in the signature it returns (seat rows, refinement operands, effect rows, each global's declared type, extern types, target requirements); 0 such references in `lib/` or `prog/`; builds after `E362` and re-aims its K3a `pf` row from pruned to kept** ⚑ **2026-11-19, built as `E364`: the walk reads seat rows, refinement bases and operands, row arguments and variables, declared types, extern types and target requirements; the compiler's prune answer unchanged, 46, 4 kept, 42 pruned (`records/lowering-and-emit.md` LE-27)** | form | law | new | 8 | built | `E364` |
| `lowering-and-emit/LE74` | the dead skip site and the stale skip comment: `st-pois-defunc` (`lib/lowering/upper/closconv.chiral:647-653`) has no caller and is deleted, its `sk-defunc` site leaving `E367`'s profile in the same commit; `skip-diag.chiral:11-14` names two `why`s no live code builds, while the live ones sit at `closconv-driver.chiral:192-193`, so the comment is corrected. The deletion moves the binary and rides a lowering build. Opened 2026-11-19 from `LE70`'s residue items 1 and 3 | cleanup | law | new | 1, 4 | minted | `E375` |
| `lowering-and-emit/LE75` | a data type's element refinement carried into lowered code (a list of in-range indices): needs type parameters in lowered data declarations, which `E185` decided against. Blocked on a `revisit` of `E185` with `LE71` as its trigger (`LE71` residue R1, the author question on lower-level type variables, Shape V). Opened 2026-11-19 from `LE71`'s residue R2 | form | law | new | 4 | open | `unminted` |
| `lowering-and-emit/LE76` | a `let`-bound cell's tie carried into an outlined block: a cell made in a `let` and then used inside a non-tail `case` crosses an outlined block untied, so its facts are lost there, `E368`'s element facts and `E363`'s capacities (T7) alike; its proved rows fall back to the fixture pattern and the let-bound fixtures land as demoted rows (`E368` SPEC D6). Opened 2026-11-19 from `E368`'s SPEC. **Blocking condition**: `E363` and `E368` specced | form | law | new | 4 | specced | `E372` |
| `lowering-and-emit/LE77` | a library block's constant-length result: `pack-u32` answers 4 bytes and `pack-u16` 2, yet `E346` refuses a `tt-len` result by design (`E346` SPEC `:212`), so the 70 slices of such cells demote with "no tie" in `LE72`'s census; the result length stated at the block so those slices can prove. Opened 2026-11-19 from `LE72`'s residue R4. **Blocking condition**: `E346` and `LE72` specced ⚑ *2026-11-19: designed to a fork, `records/author-calls.md:813` (a one-byte-cell primitive, Shape D, or a constant-length result, Shape A); the design shows stating the length alone lifts none of the 70 sites*  ⚑ *2026-11-22: ruled (a), Shape D (`records/author-calls.md:813`): closes with no element, its work moves to `LE94`* | form | law | new | 4 | closed | `none` |
| `lowering-and-emit/LE78` | two registers each tied to one subject's length are never equated: `E369`'s row D9 holds a call whose bounds rest on one tie while the walk proved them on another, so the call stays on the checked `nb-bslice` though both registers hold `len(l)`; the walk learns that two `tt-len` ties to one subject name one value. Opened 2026-11-19 from `docs/banks/bounds.md`'s gap 2. **Blocking condition**: `E369` specced | form | law | new | 4 | specced | `E377` |
| `lowering-and-emit/LE79` | higher-order application of an arrow-typed parameter in a program with no closure of that arrow lowers: `lib/lowering/upper/lower.chiral:336`'s `expr-app` default arm files it as `sk-extern` (`compile-back.chiral:273-274`) because a closure family exists only where `collect` finds a site, so there is no dispatcher. Cause C6a in the 2026-11-22 lowering inventory (`records/lowering-and-emit.md` LE-33, `records/probes/session-5ac3cc62-lowering-inventory.tar.xz`): 166 of 587 direct records, the leaf of 92 of 366 cascade records; no row owned it. Opened 2026-11-22 under the direction at the end of this file. | form | law | new | 8 ⚑ *2026-11-22: built (LE-42). Residue: C6b to `E395`, `voc-draw` and `dct-f` to `E390` and `E323`, the armless dispatcher's tail to `E371`, and `c9` to `E400` (`LE91`), found by `LE95`* | built | `E384` |
| `lowering-and-emit/LE80` | every porttype gets a runtime carrier: `Pty`, `Secret`, `Cap` and fixture porttypes fall outside the closed STOPGAP carrier list (`lib/lowering/compile-front.chiral:42-60`, default `:102`), so their defs peel (`:368`) and their externs and data types drop silently (`datas->n-k` `:396`, `prims->n` `:475`); `prog/compiler.prog` itself drops 3 externs and 2 data types. Cause C1 in the 2026-11-22 lowering inventory (`records/lowering-and-emit.md` LE-33, `records/probes/session-5ac3cc62-lowering-inventory.tar.xz`): 788 records in 156 roots. Counted today by `E332` (`enforcement/N14`), lowered by no row. Opened 2026-11-22 under the direction at the end of this file. | form | law | new | 8 | specced | `E383` |
| `lowering-and-emit/LE81` | a def whose lambda chain is shorter than its type lowers, and so does a partial application of a global outside the closure sum: eta-reduced defs and the `mach-*` function-record projectors (`closconv-driver.chiral:183-193`, `lower.chiral:473`), and `lower.chiral:315`'s partial application. Causes C5 and C9 in the 2026-11-22 lowering inventory (`records/lowering-and-emit.md` LE-33, `records/probes/session-5ac3cc62-lowering-inventory.tar.xz`): 95 of 241 direct records plus 30 of 31 cascade; takes over `enforcement/N65` (open, unminted, no design). Opened 2026-11-22 under the direction at the end of this file. ⚑ *2026-11-22, `LE81`'s DESIGN audit (BLOCKED, 14 fixes): `E323` (`LE57`, SPEC audited, unbuilt) already owns the depth-through-annotation and the eta-expansion with push through let and case, and expands every short def unconditionally, which probe a1 shows runs an effect at every call (`records/probes/session-5ac3cc62-le81-audit.tar.xz`); LE-33's verdict missed `E323`. Settled by the principle, not an author call: `E323` is revisited to expand only a cheap residual (this design's least-fixed-point test), and this row narrows to manifest arity and the over-application split, built after `E323`* ⚑ *2026-11-22, rescoped (`records/lowering-and-emit.md` LE-35): `E323` owns eta-expansion of a cheap residual and C9; this row lowers every def `E323` declines at its own lambda depth (36 projectors, `pj`'s `get-f`, L3, r1, q9's `ap2`, p7), splits over-application through `$applyn` with surplus non-atoms let-bound, and strips `voc-draw`'s annotation; built after `E323`, before `E387`* ⚑ *2026-11-22, second DESIGN audit PASS: built after `E384` as well as `E323`; R7 waits on `E387`* | form | law | new | 8 | specced | `E390` |
| `lowering-and-emit/LE82` | a lambda literal lowers wherever it type-checks: bare in a constructor field, stored, nested in a stored lambda, or a `cs-lam` site left unconverted (`lower.chiral:304`, `closconv-driver.chiral:200-202`). Cause C7 in the 2026-11-22 lowering inventory (`records/lowering-and-emit.md` LE-33, `records/probes/session-5ac3cc62-lowering-inventory.tar.xz`): 39 of 10 records; takes over `enforcement/N78` (open, unminted, no design). Opened 2026-11-22 under the direction at the end of this file. | form | law | new | 8 | specced | `E387` |
| `lowering-and-emit/LE83` | higher-order application of an arrow that arrived through a dispatcher lowers, and so does an application at more arguments than any closure in the program takes (`lower.chiral:336`, `compile-back.chiral:399`). Causes C6b and C6c in the 2026-11-22 lowering inventory (`records/lowering-and-emit.md` LE-33, `records/probes/session-5ac3cc62-lowering-inventory.tar.xz`): 7 records; takes over `enforcement/N64` and `N66` (open, unminted, no design). Opened 2026-11-22 under the direction at the end of this file. ⚑ *2026-11-22: C6c (an application above every closure's arity) clears under `LE79`'s design, whose M covers the largest applied arity; this row narrows to C6b and `enforcement/N66`'s cause goes with `LE79`* | form | law | new | 8 | built | `E395` |
| `lowering-and-emit/LE84` | every extern the tree uses has a native routine: `erase.chiral:282` refuses "prim not in native subset" for `time-mono`, `notify` and the others the inventory names. Cause C8 in the 2026-11-22 lowering inventory (`records/lowering-and-emit.md` LE-33, `records/probes/session-5ac3cc62-lowering-inventory.tar.xz`): 7 of 33 records. A fixture-only extern that nothing implements (C8x, `k` in e277) is fixed in its fixture, not refused. Opened 2026-11-22 under the direction at the end of this file. ⚑ *2026-11-22: `:816` ruled (d); element 3 RESCOPED (LE-41): `notify` deleted, element 3 keeps the non-blocking send `sock-try-send` and e278's fixtures, mints before `alarm-response/AR4`'s design and builds before its element; DESIGN re-audit PASS (5 fixes), element 3 minted `E406`, its SPEC audited (Phase 190, 7 fixes, M12 to M16 added), build after `E384` lands; `E392`'s SPEC audited (Phase 191, 11 fixes), building in parallel* | form | law | new | 8 | specced | `E392`, `E393`, `E406` |
| `lowering-and-emit/LE85` | type-level content erases where it should and type computation lowers: a type-valued term in a kept position of a body (`compile-front.chiral:147-174`, C4), a type computed by a type-level `case` (`:102`, C3), and an erased-kind type such as `Region` as a data type's argument (`:111-118`, C2). C2 and C4 are content meant to vanish, reported today as skips. Causes C2, C3 and C4 in the 2026-11-22 lowering inventory (`records/lowering-and-emit.md` LE-33, `records/probes/session-5ac3cc62-lowering-inventory.tar.xz`). Opened 2026-11-22 under the direction at the end of this file. | form | law | new | 8 | specced | `E389` |
| `lowering-and-emit/LE86` | `seal` lowers when it is not in redex form: `seal-erase.chiral:20-23` and `lower.chiral:303` refuse an unsaturated `seal` by design (`E258`). Cause C10 in the 2026-11-22 lowering inventory (`records/lowering-and-emit.md` LE-33, `records/probes/session-5ac3cc62-lowering-inventory.tar.xz`): 2 records. The design decides whether the redex refusal is a form with no meaning below the check, the only case requirement 8's refusal clause still covers. Opened 2026-11-22 under the direction at the end of this file. | form | law | new | 8 | minted | `E396` |
| `lowering-and-emit/LE87` | every skip is seen and every compiler fault is an error: `compile-all` prints skips only when emit fails (`lib/lowering/compile-all.chiral:58-64`), so 172 of 322 emitting roots carry skips nobody sees, and skip reasons that mean a compiler fault become internal errors. The inventory's probe becomes `E367`'s ledger-1 reader. Cascade classes in the 2026-11-22 lowering inventory (`records/lowering-and-emit.md` LE-33, `records/probes/session-5ac3cc62-lowering-inventory.tar.xz`): 158 of 289 distinct pairs. Opened 2026-11-22 under the direction at the end of this file. | form | law | new | 8 | specced | `E388` |
| `lowering-and-emit/LE88` | `SkReason` deleted: once `E367`'s two ledgers are empty, the skip sum, its sites and the ratchet itself go in one commit, and requirement 8's refusal clause covers only what `LE86` leaves. Opened with the 2026-11-22 lowering inventory (`records/lowering-and-emit.md` LE-33, `records/probes/session-5ac3cc62-lowering-inventory.tar.xz`). Opened 2026-11-22 under the direction at the end of this file. | form | law | new | 8 | open | `unminted` |
| `lowering-and-emit/LE89` | a case with a default and no constructor arm over a word-typed scrutinee lowers to its default: refused today as "case on non-data" (`lib/lowering/upper/lower.chiral:365`, `:414`; `LE87` audit probe `b5`), though the kernel accepts it and it means its default. Opened 2026-11-22 from `LE87`'s residue 8; `LE87`'s debt code names this row as owner. ⚑ *2026-11-22: SPEC audited (Phase 193, 7 fixes). The audit found `armless-dflt`'s kept refusal reached by an accepted program when `datas->n-k` drops an arm's data type (probes b1, x1): that gap is `LE80`/`LE85`'s (`E383`, `E389`), whose builds close it* | form | law | new | 8 | specced | `E398` |
| `lowering-and-emit/LE90` | a primitive used as a value lowers: `lib/lowering/upper/lower.chiral:303` refuses "prim stays upper" for any primitive passed or held as a value, `(ap +)` (`LE86`'s probes p1, p2 in `records/probes/session-5ac3cc62-le86.tar.xz`); `LE87`'s debt line naming C10 and `LE86` at that site is wrong, since `LE86` clears only `seal`'s case. Opened 2026-11-22 from `LE86`'s design | form | law | new | 8 | minted | `E399` |
| `lowering-and-emit/LE91` | a call whose head is a bare lambda lowers as a let: after `seal-erase` places a literal block, `c9` (`tools/test/samples/e39/mods/e39-c09.chiral:8`) is `((lam (x) ...) n)`, refused at lowering (`E323` audit probe q1, `records/probes/session-5ac3cc62-e323-audit2.tar.xz`); `E387`'s lifting leaves a literal in head position alone and `E323` now runs before `seal-erase` (LE-36), so neither reaches it. Opened 2026-11-22 from `E323`'s second SPEC audit | form | law | new | 8 | minted | `E400` |
| `lowering-and-emit/LE92` | an annotated primitive at an application's head lowers: `((the (-> I64 I64 I64) +) 3 4)` is refused as `higher-order application` (probe a1, `records/probes/session-5ac3cc62-le89-91-audit.tar.xz`); `E323`'s R4 drops that annotation only inside an R1 rewrite, and `LE90`'s wrapper renames only a primitive used as a value. Opened 2026-11-22 from the `LE89`-`LE91` DESIGN audit ⚑ *2026-11-22, designed as a fold into `E323`: its R4 widened to every annotated head with `t-prim` and nested annotations, by a `revisit` of `E323`'s SPEC; no element mints; `E384`'s strips stay, since `seal-erase` places annotated heads after `E323` (LE-38), and `E323` builds after `E384`* | form | law | new | 8 | folded | `E323` |
| `lowering-and-emit/LE93` | an annotated let or case at an application's head over a non-variable argument lowers: refused with or without the annotation (`LE92`'s probe k1, `records/probes/session-5ac3cc62-le92.tar.xz`). Opened 2026-11-22 from `LE92`'s design ⚑ *2026-11-22, designed as a fold into `E323` (R2 and R3 drop their every-argument-a-variable test; an annotation over a let or case head moves inward; the argument copied into each case arm, keeping the source's head-first order); `E323`'s SPEC owes a revisit after its current audit* | form | law | new | 8 | folded | `E323` |

## Direction, 2026-11-22: everything lowers

The author, in session, verbatim: *"Enforcement is half bug fixes half making everything actually lower. Make everything lower properly dont leave it for more enforcement work."*

This arc owns every def and form that fails to lower. A design or SPEC that finds one designs its lowering here. A skip profile, a refusal, a census residue or a named limit owned by another arc does not answer it. `E367` holds the count of skipped defs and skip sites to shrink only (`records/lowering-and-emit.md` LE-32), every entry owned by a row in this arc, until `SkReason` is deleted. Verification of what lowers, and bug fixes, stay with `enforcement`.

## Roster, row added 2026-11-22, after `records/author-calls.md:813`

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `lowering-and-emit/LE94` | the one-byte-cell primitive (`:813` ruled (a), Shape D of `docs/arcs/parts/lowering-and-emit-LE77.md` §4): an extern in the prelude beside `pack-u16` (`lib/prelude/prelude.chiral:101-104`), its library block on the `nb-pack16` pattern (`lib/lowering/tal/bytes.chiral:211-221`) and its table row (`erase.chiral:183-184`); every one-byte slice site rewritten onto it so no slice remains: the 66 one-byte sites of LE77 §2, the two `e200-quad` sites (`prog/samples/e200-coverage-composite.prog:99`, `:106`) and gate-shamir's hex-digit lookup (`prog/gate-shamir.chiral:141`), the 3 empty sites to `(str->bytes "")` and `b2` to `pack-u16` (`lib/lowering/x64/mach.chiral:29`), the 30 or so helper names folded onto the one primitive; Phase 116's census re-taken (`records/bounds-census.md`). Most edits sit in other lanes' files; `C1 != C2` at promotion. Bank line owed, LE77 R6. ⚑ *2026-11-22: designed, `docs/arcs/parts/lowering-and-emit-LE94.md` (`pack-u8`, 76 sites with the three further `gsh-nib` copies), DESIGN audit next* | form | primitive | new | 4 | designed | `unminted` |
| `lowering-and-emit/LE95` | the `c9` record `E384`'s census leaves in both P and M (`records/lowering-and-emit.md` LE-42, element line: "`c9` (a roster row owed)"): a def still skipped after `E384` lands, with no row owning its lowering. Its cause is read from LE-42's census logs (`records/probes/session-5ac3cc62-e384-build.tar.xz`) by this row's design, and the lowering designed here, per the Direction section. ⚑ *2026-11-22: designed and closed: the `c9` record is `LE91`'s redex, filed as C6a by the census's reason text; closed into `E400` (`docs/arcs/parts/lowering-and-emit-LE95.md`); `E400`'s gate owes the census check, a revisit of `LE91`* | form | law | new | 8 | closed | `E400` |
| `lowering-and-emit/LE96` | a checked byte conversion: an `I64` the checker cannot prove in `[0, 256)` is converted to a byte by a run-time check that traps through the bounds class's one fail routine (`E176`), per `records/author-calls.md:762`, the site counted in the census residue with its owning row; the residue form for `LE94`'s decision 11 sites the revisit cannot make provable (`docs/arcs/parts/lowering-and-emit-LE94.md`, the 2026-11-22 settlement). Callable from pure code, unlike `halt`; what marks a def that can reach it (the partiality mark or the guard class's row) is this row's design | form | primitive | new | 4 | open | `unminted` |
| `lowering-and-emit/LE97` | a program holding secret memory never writes it to a core: `E393`'s SPEC audit names the limit that a signal killing a program that holds a secret but is not sealed writes a core holding it, closed today only by `E360`'s dumpable 0 for sealed programs (`docs/elements/specs/E393-pty-secret-externs-reach-routines-SPEC.md`, the audit note). The secret routines' first acquisition makes the process non-dumpable or keeps the secret out of any dump, so the reset-to-safe direction (`records/author-calls.md:821`) holds for every program that holds a secret | form | law | new | 8 | open | `unminted` |
