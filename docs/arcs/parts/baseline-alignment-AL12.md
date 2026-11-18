---
row: baseline-alignment/AL12
arc: baseline-alignment
title: a def that cannot lower under any use is refused, in check and compile alike. Owns PRB-90
kind: law
origin: new
req: 1
status: draft
updated: 2026-11-18
---

# baseline-alignment/AL12: a def that cannot lower under any use is refused

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

**Provenance.** Element 2 of the joint design
[[arcs/parts/baseline-alignment-AL1]], split out 2026-11-18 because
`tools/pack/pack.py` mints one element per row. Its DESIGN audit
(`53898e2d`) BLOCKED it on Q12: refusing every root def that does not lower
refuses 82 of 867 roots and overrules E256's rule that a closure arm which does
not lower refuses only what uses it. This file settles Q12 by the session's
narrowing (§5), re-runs the census under it (§2b), and re-derives the gate.
The umbrella row `AL1` stays open. A second pass the same day settled Q13,
Q14 and PRB-217 from the live code and three more probes (§2c), which moved
the call from C2 to C4 (§4) and grew the repair list (§6).

## 1. The obligation

- **The row:** `chirality check` and `chirality compile` refuse a file one of
  whose own definitions cannot lower under any use. Today `check` answers OK
  over such a def, with or without an entry.
- **Serves:** requirement 1 of [[arcs/baseline-alignment-arc]], "No gate in the
  tree can pass by looking at nothing." `check` is a gate a person runs.
- **Goal:** [[goals/presentability]], condition 3, "They can run the tests and
  read the result, and a green suite means what it says. Observed by every gate
  row naming a mutant that is actually run."

## 2. What the tree holds

Measured 2026-11-18 at the working tree over `c95724d4`, the census re-run over
`53898e2d`.

- **Bank.** No bank holds this row's concept. Searched `docs/banks/INDEX.md`:
  [[banks/profile]] says the profile judgments run on `chirality check`'s path,
  "compiles and discards the ELF" (`docs/banks/profile.md:41-43`, `:200`), the
  claim PRB-90 tests. The defect is measured at cited lines, so no feature is
  being named; the missing bank is reported for the session (§5 Q10).

### 2b. What `check` lowers

| what exists | where | rung | reached by |
|---|---|---|---|
| the stub entry appended when the blob greps no `(def compile-main` | `bin/chirality:177-178`; the comment `:161-165` says "the loader has already checked every def by then" | IMPLEMENTED | every `chirality check` of an entry-less file |
| the front peels EVERY global; a def that does not peel leaves an `sk-peel` record | `peel-globals`, `lib/lowering/compile-front.chiral:357-370`; `FR` "carries the WHOLE program", `:440-442` | IMPLEMENTED (E243) | `bridge-sig`, `:481-491` |
| the back lowers every peeled def; one it cannot lower is skipped, "not fatal" | `lower-pool`, `lib/lowering/compile-back.chiral:259-276`; `prune-fix` drops defs whose callees went, `:218-223` | IMPLEMENTED | `back-program-x`, `:433-450` |
| a skip refuses only when the entry reaches it | `bridge-sig`'s entry test, `compile-front.chiral:487-488`; emit's `no emitted label for entry`, `lib/lowering/compile-emit.chiral:405-406`; the skip list joins the message at `lib/lowering/compile-all.chiral:60-64` | IMPLEMENTED | `compile-all`, `:65-69` |
| the skip reasons | `SkReason`: `sk-extern`, `sk-callee`, `sk-defunc`, `sk-peel`, `lib/lowering/skip-diag.chiral:15-16` | IMPLEMENTED | the blame chain |
| the declared module extents, the root's forms after the last marker | `lib/module/resolve.chiral:342`, `:385`; `lib/module/loader.chiral:122-140`; `bo-` reader of the same extents, `lib/evidence/blob-owner.chiral:15-25` | IMPLEMENTED | the loader's datasheets; E219's judge |
| the three failure classes on one exit code | `lib/lowering/compile-all.chiral` `fr-err`, `br-err`, `elf-err` each to `ca-err`; `prog/compiler.prog:16-20` exits 1 | IMPLEMENTED | PRB-02, roster row `AL2` |

**Correction to PRB-90's mechanism.** The row and the triage read "nothing in
the file is lowered". The code says otherwise: the front peels every global
and the back lowers every def it can (rows above), and emit runs its gates over
every lowered function (`emit-elf-m`, `compile-emit.chiral:381-395`). What the
check is blind to is the **skip**: a def that does not lower is dropped by
design, and the drop refuses only when the entry reaches it. So the stub
entry is one route to the hole and the hole is wider than the stub.

- P3, run 2026-11-18 under `tools/contain/contain.sh -m 1024 -t 600`: PRB-90's
  own probe body as `env-probe`, **beside a real `(def compile-main (=> I64 I64)
  (lam (n) 7))`**, `chirality check` prints OK, rc 0, peak 16 MB. A file that
  carries an entry passes over a def that cannot lower. Refusing entry-less
  files would leave this green.


**Who relies on today's behaviour.** Read 2026-11-18; the rows each predicate
of §4 turns red are counted in the census below.

| caller | what it checks or compiles | relies on |
|---|---|---|
| Phase 3, `tools/test/check-cli.sh:60-79` | 7 rows, every source entry-less | the stub; its 3 OK rows (`:60-65`) need it, the 4 refusals happen at load |
| Phase 4, `tools/test/profile-target.sh:74-173` | 34 `check` rows, one with a `compile-main` (`:93`) | the stub, for every OK row |
| Phase 15, `tools/test/row.sh:346-350` | `lib/protocol/apc.chiral`, `lib/protocol/render.chiral` as roots | the stub, as a library check |
| Phase 7, `tools/test/run-tests.sh:181-203` | every root under `lib/` and `prog/` with a `compile-main`, compiled by `$CC` | the skip silence, for a root def its entry never reaches |
| Phase 12 reject, punch and run rows | `*_reject_*.prog`, `punch/reject_*.prog`, `tools/test/samples/e170_port_twin.prog` | the run row: `pe-secret-out` (`:74`) is dropped at peel and never called |
| Phase 44, `prog/gate-user-refusal.chiral` | `tools/test/samples/e219-roots/r-sec.chiral`, which imports `crypto/e219-sec` | nothing: `sec-f` is imported, so its skip stays silent (Q5) |
| Phase 45, `prog/gate-linear-record.chiral:138-142` | A1, A3 compile `tools/test/samples/e242/A1.chiral`, `A3.chiral` with `compile-main` appended (`tools/test/linear-record.sh:74`) | the skip silence: `once` and `drain` case on data over a porttype |
| Phase 57, `prog/gate-closure-dispatch.chiral:186-211` | R15, R22, R24, R25, R26, R29 compile and run fixtures holding a def that does not lower | the skip silence, as E256's stated law: R15 reads "a closure whose arm does not lower refuses only what uses it" (`:186`) |
| Phase 58, `prog/gate-effect-row.chiral:234`, `:244`, `:257` | C9, C15b, C22b compile with exit 0 | the skip silence over `c9`, `c15`, `c22` |
| Phase 73, `prog/gate-let-escape.chiral:35-39` | A1 to A3, A5 compile `tools/test/samples/e276/a*.chiral` | nothing real: `lt-of`'s skip record is an artefact (P4) |
| Phase 74, `prog/gate-dep-seat.chiral:40-43` | A2, A3, P1 compile `tools/test/samples/e277/` fixtures | the skip silence over `fill`, `ok`, `f`, `g` |

**Census at audit, 2026-11-18, over `d929df7e`.** A probe compiler built by the
promoted binary from `lib/lowering/compile-all.chiral`'s own pieces printed the
first round's skip list for every `.chiral` and `.prog` file under `lib/`,
`prog/` and `tools/test/samples/`, blobbed as `chirality check` blobs it: 867
files, 249 refused before the back, 618 reaching the back's skip list, **82**
carrying a skipped root def (12 `lib/`, 13 `prog/`, 57 samples), 371 skipped
root defs. A skip counts against the root when its name, or its prefix before
`$`, is a `def` of the root file.

**Census under the narrowed predicate, 2026-11-18, over `53898e2d`.** Each step
under `tools/contain/contain.sh -m 1024 -t 900`, one at a time.

- **Method.** A second probe, built by the promoted binary (peak 648 MB), runs
  `ca-round`'s rounds itself (`lib/lowering/compile-all.chiral:34-64`): the
  closure pass re-runs while emit refuses and the lowering names a new
  dispatcher arm. It prints emit's verdict, the excluded arms and the **final**
  round's skip list with each record's detail (`skwhy-detail`,
  `lib/lowering/skip-diag.chiral:40-41`). The audit's probe stopped at round
  one, and a program whose round one fails emit is decided by a later round.
  Run over the 618 roots that reach the back, peak 689 MB; then over the 81
  that carry a root skip, peak 350 MB.
- **Classification.** For each skipped root def: its own signature (type
  parameters, a `(0 X (type N))` binder; other erased or witness binders,
  `(0 s Region)`, `(w n I64)`; type-level codomain), whether it is a dispatch
  arm (a `defunc` record, or named by a `reference stays upper: X` record), and
  the leaf of its blame chain, followed through `callee`, `call target not
  lowered: X` and `reference stays upper: X` records the way `format-blame`
  walks them.

| measured | count |
|---|---|
| roots reaching the back | 618: emit accepts 571 (565 in round one, 5 in round two, 1 in round three), refuses 47 |
| roots carrying a skipped root def, final round | **81 of the 82**; `e256_exact_out.prog` drops out, its round-one skips clear in round two |
| skipped root defs, final round | 343: 288 monomorphic and no arm, 36 with type parameters, 9 arms, 7 with other erased or witness binders, 3 type-level |
| leaves of the 295 non-exempt defs | 150 closure pass (`higher-order application`, `lambda stays upper`, `partial application`), 79 a projector of a function record, 22 no runtime carrier (peel), 18 an extern with no lowering, 9 a binder def, 7 an arm, 5 unknown data, 3 a body other than a lambda chain, 2 a primitive used as a value |
| **under the session's predicate (§4 C1)** | **74 of the 82** still carry a refused def. 37 already refuse today (21 `_wip`, 8 E243 rejects, 5 E256 rejects, 2 E258, `e42_supervisor_accept.prog`), so 37 roots start refusing |
| exempt entirely under C1 | 7: `lib/prelude/list.chiral`, `map.chiral`, `maybe.chiral`, `alist.chiral`, `set.chiral`, `lib/typing/effect-row.chiral`, `prog/prapanca/fsm.chiral` |
| under C1 with every erased or witness binder read as a type parameter | 69 of the 82, 32 starting to refuse (the four E276 roots and `e277/a2_fill.chiral` leave) |
| **under the leaf predicate (§4 C2)** | **30 of the 82**, 11 already refusing, **19 starting to refuse**, each a cause no use can change (table below) |

**What the 37 that start refusing under C1 are.**

| class | roots | evidence |
|---|---|---|
| a function record's projector and the defs threading the record | `lib/lowering/mach/mach.chiral` (38), `lib/memory/alloc.chiral` (5), `lib/lowering/mach/emit-core.chiral` (17, each a callee chain to a `mach-*` projector) | `specialize-singletons` (`lib/lowering/upper/specialize-singleton.chiral:3-12`) rewrites these where the program builds exactly one record value; the compiler binary, which imports all three, lowers them. **C1 too wide.** |
| a monomorphic higher-order def and its callers | `prog/scriba/chiral-mode.chiral` (`render-with-view`, `:534`), `prog/scriba/command-loop.chiral` (113 defs, every chain ending at `render-with-view`) | P6: in `prog/scriba/scriba-main.prog` the final skip list holds `puffer-close` alone, so the whole chain lowers once the program builds closures of the renderer's type. **C1 too wide.** |
| a monomorphic user of an exempt def | E256 R15 `e256_unreached_arm`, R22 `e256_lam_names_refused`, R25 `e256_through_disp`, R26 `e256_shared` (`unused`, leaf an arm), R29 `e256_erased_unused` (`unused`, leaf `usep`, which has a type parameter) | the failure is the exempt def's, carried up its chain; refusing the user refuses what E256 keeps. **C1 too wide.** R29 excepted on the second pass: `usep` refuses under every use (§2c), so R29 joins the repairs of §6 |
| a skip record for a def that lowers | Phase 73's `e276/a1`, `a2`, `a3`, `a5` (`lt-of`) | P4. **The skip list over-reports**, so any predicate must read emitted labels; §2c traces the record to a shadowed global and §4 T1 repairs it |
| a real dead hole, Phase rows | Phase 7 `t7_pty_cap.prog`, `scriba-test-b1.prog`; Phase 12 `e170_port_twin.prog`; Phase 45 A1, A3; Phase 57 R24 (`sh`); Phase 58 C9, C15b, C22b; Phase 74 A2, A3, P1 | see the repair table under §6; C9 and C15b and the `fill` of A2 and A3 are real, C2 misses them and C4 catches them (§5 Q13, Q14) |
| a real dead hole, no gate | `lib/capability/secret.chiral`, `session.chiral`, `lib/runtime/supervisor.chiral`, `prog/demo/headless`, `node-render`, `node-sensor`, `tomodachi`, `wl-client`, `passman-min`, `prog/scriba/puffer.chiral`, `tools/test/samples/e219/crypto/e219-sec.chiral` | an extern with no lowering (`env-open`, `poll2`, `sock-connect`, `port-close`, `time-mono`, `notify`, `secret-seal`, as recorded; P7 corrects `env-open` to `env-close` and `sock-connect` to `sock-send-fd`), or a parameter type with no runtime carrier (`Secret`, `Pty`), or unknown data |

So of C1's 37, 14 are evidence C1 is still too wide (5 by `specialize-singletons`
and the closure pass, 5 by E256's chain, 4 by the artefact) and 23 are real dead
holes.

**Probes, run 2026-11-18, each under `tools/contain/contain.sh -m 1024 -t 600`.**

- P4, the artefact. `e276/a1.chiral` with `compile-main` calling `lt-of 1000 (+ n 4)`:
  the final skip list still names `lt-of` (`peel`, `body: (type 0)`), and the
  program compiles and exits 4. With the `(declare lt-of …)` line removed the
  record is gone. A monomorphic `dbl` declared and then defined with its
  signature repeated does the same: a false `peel` record, and the program
  runs. The declare leaves a second global whose body the peel reads as its
  type. No other root in the census carries the pattern.
- P5, direct uses of four real holes, each from `compile-main`: `c9` (leaf
  `higher-order application`), `c15` (`lambda stays upper`), `sh` (body not a
  lambda chain) and a copy of `test2-alist-get` (`prim stays upper`). Each
  compile refuses with `no emitted label for entry compile-main` and the leaf
  above. So a closure-pass leaf can be use-independent too.
- P6, `prog/scriba/scriba-main.prog` through the final-round probe: emit
  accepts in round one and the skip list is `puffer-close extern port-close`
  alone.

### 2c. Where each skip's cause is decided (second pass, 2026-11-18)

Read at HEAD `0f48c961`. Probes P7 to P9 under `tools/contain/contain.sh -m
1024 -t 900`, one at a time, each probe compiler built by the promoted binary
(peak 645 MB and 648 MB); scratch in
`/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/al12q`
(`erase.prog`, `dwalk.prog`, `an5.py`, `decl81.txt`, `mis.chiral`,
`mis2.chiral`), owed archiving under `records/probes` beside `census2`.

**Who builds the skip record.** Four producers, each a fixed string or value:

| producer | record | where |
|---|---|---|
| the peel, every global of the Sig | `sk-peel name why` | `peel-globals`, `lib/lowering/compile-front.chiral:361-370` |
| the body compile | `sk-extern <lower's string>` | `lower-pool`, `lib/lowering/compile-back.chiral:259-276`; the strings at `lib/lowering/upper/lower.chiral:290`, `:297`, `:299`, `:303`, `:304`, `:319`, `:334`, `:336`, `:349`, `:351`, `:381`, `:408`, `:473` |
| erase | `sk-extern op`, op from `first-nonlowering-op`; **no record** when that finds none | `filter-erasable`, `compile-back.chiral:189-197` |
| the prune | `sk-callee name` | `prune-pass`, `compile-back.chiral:207-215` |
| the closure pass, per refused `cs-g` site | `sk-defunc g why` | `closconv.chiral:653`; `u-dsk-fam`, `lib/lowering/upper/closconv-driver.chiral:204-210` |

**The closure-pass strings are written by the lowering, and the closure pass
leaves no trace of why.** `lambda stays upper` (`lower.chiral:304`),
`partial application` (`:319`) and `higher-order application` (`:336`) are
what `compile-fn` says when a closure form reaches it unconverted. Collect
decides which forms convert, and declines silently: `reg-lam` returns the
state unchanged when the literal's lambda chain is shorter than its arrow,
when its body is not first-order (`fob`, a nested lambda or a variable-head
application), or when a capture is unknown or a function
(`lib/lowering/upper/closconv.chiral:701-713`); `lam-lit` registers nothing
for a literal with no arrow type at its position (`:718-727`), and
`cwalk-struct` walks past it (`:764`); `cwalk-app-head` ignores an application
whose head is not a variable or a global (`:791-811`). A registered literal
dropped later leaves no record either: "A cs-lam site has no owner name and
its literal stays upper, so its owner refuses by `lambda stays upper`"
(`closconv-driver.chiral:200-203`). Collect reads the def's own text and the
Sig's types and never reads `ex` (`closconv-driver.chiral:174`), so a decline
is a fact no use and no other program can change.

- **P8, the decline walk.** A probe mirroring `cwalk` (`closconv.chiral:745-869`)
  and reporting each form collect declines, per def, over the 81 roots.
  `c9`: `head: not a name` and `literal: no arrow type at its position`.
  `c15`: two literals with no arrow type, one with a capture unknown or a
  function. `ok` of `e277/a3_t8.chiral`: a bare literal handed to the extern
  `seal-bld2`, no arrow type. R22's `unused` and `render-with-view` of
  `prog/scriba/chiral-mode.chiral`: none, so their `lambda stays upper` and
  `higher-order application` come from a registered form the program dropped
  (R22's arm excluded in round 3; no family of the renderer's arity built).
  Over the 81 roots, 20 skipped root defs have a closure-pass leaf with a
  decline in the leaf def's own body and 162 have one without. The probe
  prints a bare multi-binder literal once per binder; the record keeps one
  line per literal.

**Erase's record names the wrong op, or nothing.** `filter-erasable` drops
erase's own reason (`compile-back.chiral:192`) and names the first `i-prim`
op that `lowerable-prim?` (`:290-298`) does not know. That test reads
`op-parse`, `prim2lib`, `bget`, `blen` and `str-len` only, and every crossing
routed by `crossing-wraps` is lowered at `lib/lowering/tal/erase.chiral:340`,
so a routed crossing reads as the culprit. Erase's own reason for a miss is
`prim not in native subset: <op>` (`erase.chiral:282`).

- **P7, erase's reason beside the record.** Each root def lowered alone and
  erased: `wl-init` of `prog/demo/wl-client.chiral` is recorded as
  `sock-connect`, which has a routing row (`crossing-wraps.chiral:40`), and
  erase refused `sock-send-fd`; `wl-path` and `headless.chiral`'s `main` are
  recorded as `env-open` and erase refused `env-close`. `fill` (`bld-put`),
  `f` and `g` of `e277/p1_chain.chiral` (`k`), `supervise-step`
  (`time-mono`), `fire-earliest` (`notify`), `puffer-close` (`port-close`)
  agree. The leaf class is right in all nine and the named extern wrong in
  three.
- P10, erase's silent arm, at audit (2026-11-18, over `28acdedd`). The P7
  probe run over the 618 roots that reach the back, one contained run, peak
  384 MB: 46 erase refusals, every one with an op that `first-nonlowering-op`
  finds, none taking `filter-erasable`'s no-record arm
  (`compile-back.chiral:193`). So the census, which reads records, misses no
  erase refusal, and T1's record for every erase failure adds no subject today.

**PRB-217 is a shadowed global.** `load-def`, the four-item `(def name ty
body)`, installs a new global with `sig-add-global` (`lib/module/loader.chiral:392-405`),
which conses it ahead of the list (`:79-80`). A `declare` of the same name
already installed one whose body is the placeholder `(t-type 0)`
(`load-declare`, `:414-421`). Every lookup takes the first entry: `glookup`
(`compile-front.chiral:227-229`), `sig-global-ty` (`lib/typing/kernel.chiral:398-399`).
`peel-globals` walks the whole list (`compile-front.chiral:361-370`), so it
peels the shadowed placeholder, fails, and writes `peel ... body: (type 0)`
under the live def's name. The placeholder is reached by no reference; the
record describes no global of the program as compiled. Tree-wide, 30 files
carry the pattern (`git ls-files lib prog tools/test/samples`, a declare and
a typed def of one name), among them `lib/typing/kernel.chiral` (`stuck`).
⚑ *2026-11-18: this also named `lib/lowering/tal/erase.chiral`'s
`prim2lib-table`, whose def is three-item and completes its declare
(`erase.chiral:157-158`); `checker-core/CK61` counts 27 restatement sources
at `a7abc7c8` (`docs/arcs/parts/checker-core-CK61.md` §2).* In the 81
roots the record lands on root defs only in Phase 73's four `e276` roots
(P4).

- **P9, the same hole without the false record.** `(declare f (-> I64
  I64))`, a `g` calling `(f x)`, then `(def f (-> Str I64) (lam (s) (str-len
  s)))` and `compile-main` calling `(g 5)`: `chirality check` OK, compile rc
  0, the ELF dies on SIGSEGV (rc 139). With `f`'s second type `(-> Str Str)`
  the ELF exits 5. A def whose type contradicts its own declare loads, and
  earlier bodies were checked against the declared type. This is a loader
  soundness defect outside AL12's subject, reported for a `problems` row
  (§5 Q18).

**Census under C4 (§4), 2026-11-18, over the same 81 roots.** `an5.py` over
`census2/out81` and `decl81.txt`: the leaf walk runs through `callee`, `call
target not lowered` and `reference stays upper` records, skips a record of a
shadowed global, and stops at the classes of §4 C4.

| measured | count |
|---|---|
| skipped root defs classified | 339 (343 less the four false `lt-of` records): 162 closure-pass leaf with no own decline, 79 a function record's projector, 26 no runtime carrier, 21 an extern with no lowering, 20 a closure form declined in the leaf def's own body, 11 the root def an arm, 7 a leaf arm, 5 unknown data, 3 type-level, 3 a body other than a lambda chain, 2 a primitive used as a value |
| roots carrying a refused def | **47 of the 81**: 23 already refuse at emit and keep their message, **24 start refusing** |
| gated roots that start refusing | 13, one row each (§6): Phase 7 `t7_pty_cap.prog`, `scriba-test-b1.prog`; Phase 12 `e170_port_twin.prog`; Phase 45 A1, A3; Phase 57 R24 `e256_callee_fails.prog`, R29 `e256_erased_unused.prog`; Phase 58 C9, C15b, C22b; Phase 74 A2, A3, P1 |
| ungated roots that start refusing | 11: `lib/capability/secret.chiral`, `session.chiral`, `lib/runtime/supervisor.chiral`, `prog/demo/headless`, `node-render`, `node-sensor`, `tomodachi`, `wl-client`, `passman-min`, `prog/scriba/puffer.chiral`, `tools/test/samples/e219/crypto/e219-sec.chiral` |
| Phase 73's `e276` roots | none refuse: the `lt-of` record is a shadowed global's |
| against C2 | five more roots: `e277/a2_fill`, `a3_t8` (Q14), `e39/c09`, `c15` (Q13), `e256_erased_unused` (R29, `usep` with a peel record and an erased binder inside its parameter's type, refused under every use: R19's `e256_erased_arg.prog` uses it and refuses naming `usep`, `prog/gate-closure-dispatch.chiral:194`) |

## 3. The delta

The compile pipeline drops a def that does not lower and refuses only when the
entry reaches it. Missing: a refusal, on every compile, for a def of the
checked root whose failure to lower no use could change, so `check` and
`compile` cannot answer OK over a definition that has no object code anywhere.
Missing too: a native gate that holds it with run mutants. A def that lowers
only where a use or the containing program specializes it stays under E256's
rule, refused only through what uses it.

Missing under the refusal, because it reads skip records and three of them
are untrue or absent today (§2c): collect's declines leave no record, so a
closure-pass leaf cannot say whether its cause is the def's own; erase's
record names the first op a narrower table misses, or nothing; a declared and
retyped def leaves a record for a global no reference reaches.

**Verdict:** a real delta.

## 4. The shapes

### Where the refusal sits

#### Shape B1: refuse a check with no entry
- **Form:** `check` on a file with no `compile-main` exits with a stated reason.
- **Costs:** the front door alone, plus Phases 3, 4 and 15 rewritten.
- **Forbids:** checking a library module. Leaves P3 green: a file with an
  entry still passes over a def that does not lower. Rejected on that.

#### Shape B2: the refusal inside `compile-all`, on every compile
- **Form:** when emit accepts, `compile-all` refuses if a def of the root extent
  (the forms after the last `(end-module …)`, the whole blob when there is no
  marker) has no emitted label and the predicate below holds for it. The
  message names each such def and its blame leaf. A program emit already
  refuses keeps its own message, byte for byte, so every reject row stands.
  The stub entry stays and stops hiding anything.
- **Costs:** `lib/lowering/compile-all.chiral`, a root-extent name set from the
  front, the classifier, a promotion with the fixpoint.
- **Forbids:** a root carrying a definition with runtime presence that has no
  object code under any use. Wanted: such a def is dead or broken, and AL6
  says each deliberate dead one carries a limit row.

#### Shape B3: a check mode that refuses root skips, `compile` unchanged
- **Form:** as B2 inside `check` only.
- **Costs:** a mode signal into a compiler that reads stdin only
  (`prog/compiler.prog:16-20`): an argv flag or a second binary.
- **Forbids:** what B2 forbids, for `check` alone. It makes `check` and
  `compile` two answers, against `bin/chirality:161-164`, "the same front end,
  no second implementation to drift".

### Which defs refuse

#### Shape C0: every root def that does not lower
- **Form:** the joint design's B2 as audited: every skipped root def except a
  type-level one.
- **Census:** 82 roots at the audit's round one; refuses `lib/prelude/list.chiral`
  and 11 other `lib/` roots and turns 7 Phase 57 rows red. Overrules E256.
  Rejected at audit (Q12).

#### Shape C1: the session's narrowing, read off the def's own signature
- **Form:** refuse a root def with no type parameters that is not a dispatch
  arm and that erase or lowering refuses. A def with type parameters, or an
  arm reached through dispatch, lowers per instance, so "does not lower" is a
  fact about a use and E256's rule keeps it.
- **Census:** 74 of the 82; 37 roots start refusing, 21 Phase rows red
  (Phase 7 two, 12 one, 45 two, 57 six, 58 three, 73 four, 74 three).
- **Forbids:** what C0 forbids, less per-instance defs. Too wide by
  measurement in three ways and blind in one: (1) the containing program
  specializes more than type parameters, through `specialize-singletons` and
  the closure pass's dispatcher families, so 5 roots refuse defs a program
  lowers; (2) a monomorphic def whose only fault is calling or naming an
  exempt def refuses, which is E256's rule broken one step up, 5 Phase 57 rows;
  (3) the skip list holds a false record (P4), 4 Phase 73 rows. Rejected on the
  measurement; its reason stands and C2 carries it further.

#### Shape C2: C1 carried down the blame chain
- **Form:** refuse a root def that has no emitted label, has no type parameter
  and no erased or witness binder, is not a dispatch arm, and whose blame leaf
  is a cause no use or program can change: an extern with no lowering, a
  parameter or codomain type with no runtime carrier (a `peel` record, a
  type-level def exempt), a case or constructor on unknown data, a primitive
  used as a value, a body other than a lambda chain on a def other than a
  function record's projector. Exempt: a leaf that is a def with type
  parameters or binders, an arm or a `$applyn` dispatcher, a closure-pass
  leaf (`higher-order application`, `lambda stays upper`, `partial
  application`), or a function record's projector.
- **Census:** 30 of the 82; 19 roots start refusing, 8 Phase rows red, each a
  real dead hole with a repair (§6).
- **Forbids:** every root def whose failure is decided by its own text and the
  backend's tables. Leaves two known holes (§5 Q13, Q14), and its signature
  exemption is refuted by §2c. Rejected for C4.

#### Shape C3: C2, with closure-pass leaves refused in a root that has an entry
- **Form:** as C2, and in a root with its own `compile-main` a closure-pass
  leaf on a monomorphic def refuses too, since the program is whole.
- **Census:** 49 of the 82, 23 starting to refuse. Catches `c9` and `c15`
  (P5), and also refuses R22's `unused` and E277 A3's `ok`, whose `lambda stays
  upper` comes from an arm or a binder def the record does not name.
- **Forbids:** C2's set plus closure-pass failures in whole programs, at the
  price of two false refusals the records cannot tell apart. Rejected until
  the closure pass names its cause (Q13).

#### Shape C4: the leaf decides, with the closure pass's declines recorded
- **Form:** refuse a root def that has no emitted label, is not type-level and
  not itself an arm, and whose blame leaf, walked through `callee`, `call
  target not lowered` and `reference stays upper`, falls in a refusing class
  of the closed list below. The def's own type parameters and binders exempt
  nothing: the compiler lowers each def once per program, one `compile-fn`
  per peeled def with its erased positions passed to drop
  (`compile-back.chiral:259-276`), so a signature is no evidence of a per-use lowering (§2c census:
  the signature exemption was what kept `fill` and `usep`, each refused under
  every use).
- **The closed list the SPEC fixes.** Refusing, each a cause fixed by the
  leaf def's own text or the backend's tables:
  1. an extern with no lowering: erase's `prim not in native subset: X`
     (`erase.chiral:282`), carried by the repaired record, or the body
     compile's `extern does not lower: X` (`lower.chiral:331`);
  2. erase refusing for any other of its fixed reasons (operand counts, a
     data-typed constant, no result register, unknown constructor, a
     transparent constructor, no declared data, a register defined twice;
     `erase.chiral:271-320`, `:515`); none measured in the census (P10);
  3. no runtime carrier: an `sk-peel` record of a global a name resolves to;
  4. unknown data: `con: unknown data`, `con: unknown ctor`, `outline: unknown
     data`, `case on unknown data` (`lower.chiral:349`, `:351`, `:381`, `:408`);
  5. a primitive used as a value: `prim stays upper` (`:303`);
  6. `body is not a lambda chain` (`:473`) on a def that is not a function
     record's projector;
  7. a closure form collect declined in the leaf def's own body, read from the
     new decline record: a literal whose chain is shorter than its arrow,
     whose body is not first-order, with a capture unknown or a function, or
     with no arrow type at its position; an application head that is not a
     name, a variable of unknown or non-arrow type, or over-applied; a partial
     application with no arrow type. A decline counts only where the walk
     is in the def's own body, outside every literal collect registered: a
     decline inside a registered literal's body stays in that literal's arm
     and fails the arm, while the def builds its closure and lowers wherever
     the arm is kept. That makes it an arm's cause and exempt. `fob`
     (`closconv.chiral:387-399`) admits no nested lambda and no variable
     head into a registered body, so only a head that is not a name and a
     partial application with no arrow type can decline there; D1 records
     whether the walk is inside a registered literal;
  8. the body compile's remaining fixed strings, none measured in the census
     (`an5.py`'s catch-all printed no other string): `unbound var`, `string
     literal not in the literal table`, `call returns several words: no
     one-word lowering`, `over-application`, `case on non-data`, `branch not
     a ctor` (`:290`, `:293`, `:299` and `:339`, `:321`, `:365` and `:414`,
     `:420`).

  Exempt, each a cause a use or the program decides (E256's rule): a leaf that
  is an arm, an excluded site or a `$applyn` dispatcher (an `sk-defunc`
  record); a closure-pass leaf whose def has no decline record (a registered
  form the program dropped: no family of that arity, a poisoned family, an
  excluded arm); a function record's projector (`specialize-singletons`);
  a type-level def; a walk that ends at a def with an emitted label or no
  record (none measured). One exemption is E256's law kept whole and not a use
  that can change the outcome: a root def that is itself an arm is exempt
  whatever its leaf, so an arm whose own body calls an extern with no lowering
  stays silent (R15's law, "a closure whose arm does not lower refuses only
  what uses it", `prog/gate-closure-dispatch.chiral:186`). The census did not
  walk the leaves of its 11 arm root defs. This is under-refusal, the safe
  direction, and a named limit of the row.
- **Census:** 47 of the 81, 24 starting to refuse, 13 Phase rows red, each a
  real dead hole with a repair (§6); 11 ungated roots, each a fix or a limit
  row (§6).
- **Forbids:** every root def whose failure its own text and the backend's
  tables decide. Catches `c9`, `c15`, `fill` and E277 A3's `ok`; leaves R22's
  `unused` and `render-with-view` to E256's rule.
- **Costs:** a decline record from collect and two record repairs (below), on
  top of C2's classifier.

### How the decline reaches the refusal (Q13)

#### Shape D1: the closure pass records each decline
- **Form:** collect writes one record per declined form, naming the def it
  walks and the reason from the closed list item 7; the driver carries the
  list out beside `dsk` (`CCOut`, `closconv-driver.chiral:148`) to the
  refusal. It rides a list of its own, so `find-skip`, `blame-chain`,
  `format-blame` and `format-causes` never see it and every message today's
  compiler prints stays byte-identical, the property E187 R5 gates
  (`lib/lowering/skip-diag.chiral:33-39`).
- **Costs:** the def name threaded to `reg-lam`, `cwalk-struct` and
  `cwalk-app-head`, one record type, one more field through the front.
- **Forbids:** a closure-pass leaf classified by anything but the walk that
  decided it.

#### Shape D2: the refusal recomputes the decline
- **Form:** at refusal time the classifier re-walks the leaf def's Core with
  collect's predicates (`lam-lit`, `peel-lams`, `fob`, `captys-ok`).
- **Costs:** a second traversal beside `cwalk` that must track its contexts
  (`rev-onto-some`, `arm-ctx`, `callee-doms`) exactly; P8 is that traversal
  and needed 80 lines to mirror the walk.
- **Forbids:** nothing D1 does not, and drifts when `cwalk` changes, because
  two walks state one decision.

### How the record becomes true (PRB-217, erase)

#### Shape T1: repair each record where it is built
- **Form:** `peel-globals` peels only the first entry of each name, the one
  `glookup` and `sig-global-ty` resolve; `filter-erasable` records the op
  erase's own reason names, and writes a record for every erase failure,
  erase's reason as its detail when no op is named.
- **Costs:** about ten lines each in `compile-front.chiral:361-370` and
  `compile-back.chiral:189-197`; today's messages move only where the old
  record was untrue (`wl-init`, `wl-path`, `main` of the demos), counted by
  the SPEC's census.
- **Forbids:** a skip record about a global no reference reaches, and a record
  naming an op the backend lowers.

#### Shape T2: the refusal reads around the records
- **Form:** emitted labels decide the subject; a `peel` record whose detail is
  `body: (type 0)` on a declared name is skipped; erase's op is re-derived.
- **Costs:** a pattern on a rendered string, and a second reading of erase's
  table.
- **Forbids:** less than T1: a def that truly fails beside its own shadowed
  placeholder gets two records, and a classifier reading the placeholder's
  first refuses an exempt def under the carrier class.

#### Shape T3: the loader keeps one global per name
- **Form:** `load-def` over a declared name compares the stated type to the
  declared one and finishes the existing entry, refusing on a mismatch.
- **Costs:** a load-time law in `lib/module/loader.chiral` with its own
  refusal text and rows.
- **Forbids:** P9's contradicting retype as well, which is a checking law and
  no part of a lowering refusal. It is the proper fix for P9 and owed there
  (§5 Q18); T1 stays true after it lands, since a Sig with one entry per name
  peels the same.

**Prior art.** No `FD` row pins the fork; `grep -n -i 'dead code\|unused function' records/findings.md` matched none on topic. Unpinned and owed to a `research` run: C compilers emit object code for every function of a translation unit whatever its reachability, while a C++ template body is instantiated only where used and errors that depend on the arguments surface only there (C1's and C2's per-instance exemption, which C4 drops because this compiler lowers each def once per program); `cargo check`, which stops before code generation and so misses errors raised only there (the blindness B2 closes).

## 5. The call

- **Where: Shape B2**, because P3 shows the stub is a route and the skip is the
  hole, and `bin/chirality:161-164` rules out B3's two answers.
- **Which: Shape C4.** The session's design call of 2026-11-18, open to the
  author's veto, settles Q12 by narrowing: a def that lowers only where a use
  or the containing program decides it keeps E256's rule, and AL12 refuses
  only a def whose failure no use and no program could change. Read off the
  signature alone (C1), the census refutes the narrowing's own test three
  times (§4 C1). C2 moved the test to the blame leaf and kept a signature
  exemption that §2c measures as wrong twice (`fill`, `usep`) and blind to two
  own-text closure failures (`c9`, `c15`). C4 is the same test with the leaf
  deciding alone and the closure pass's own declines recorded. This is the
  session's narrowing carried by measurement, and C4 is this design's reading
  of it, open to the same veto.
- **Mechanism: D1**, because the closure pass is the one place the decline is
  decided, and the tree's settled form is that the site that knows a cause
  records it as a value (E187, `lib/lowering/skip-diag.chiral:10-14`, `:33-39`;
  E243's `sk-peel`, `compile-front.chiral:359`). D2 states one decision in two
  walks.
- **Records: T1**, because each record is untrue at its builder and the
  repair there is local and small; T2 leaves a false refusal (§4); T3 is a
  checking law owed by P9 and stays compatible with T1.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 4 | `check` with no entry: lower every def, or refuse? | RESOLVED: lower every def, and refuse a root def C4 names | B2; B1 leaves P3 green |
| 5 | Which skipped defs refuse? | RESOLVED: Shape C4 and its closed list (§4). Imported modules' skips stay silent; each library is checked as its own root (Phase 15's form) | §4 C4; the census of §2c |
| 6 | `compile` too, or `check` alone? | RESOLVED: both | `bin/chirality:161-164` |
| 7 | Exit code of the new refusal | DEFERRED(`baseline-alignment/AL2`) | raised as a lowering-class value (`br-err`'s class) so AL2's split lands it without a second edit |
| 10 | No bank for "a gate reaches its subject" | reported | the session decides whether a bank is owed |
| 11 | Imported non-lowering defs, e.g. the env family | RESOLVED: silent where imported, refused in their own root | Q5's scope. The crossings without a routing row lift when their owners land them: `native-window/W5` (`E199`, `sock-send-fd`), `sys-face/SF3` (`poll2`), `SF4` (`env-open`, `env-close`, `time-mono`); AL12 needs no change then |
| 12 | The predicate against E256's rule | RESOLVED by the session's design call, 2026-11-18, narrowing; open to the author's veto | §5 above; C4 is the narrowing at the blame leaf. 74 roots under the signature reading, 30 under C2, 47 under C4 (24 newly refusing) |
| 13 | Does a closure-pass leaf's cause lie in the def's own body or in an arm or a callee? | RESOLVED: D1. Collect records each declined form with its def and reason (closed list item 7); a closure-pass leaf refuses when its def holds one, and is exempt otherwise | §2c P8: `c9`, `c15` and E277 A3's `ok` hold declines; R22's `unused` and `render-with-view` hold none. The record rides its own list, so every message stays byte-identical |
| 14 | Is an extern with no lowering a refusing leaf, and does E274 or E262 cover it? | RESOLVED: refusing, whatever binders the def or the leaf def carries; in AL12's scope | an extern's lowering is a row in the backend's tables (`erase.chiral:340`, `:282`) and no instance reaches a missing row. E262 (`docs/elements/ledger.md:515`, state `design`) compares a declaration of a compiler-known name to its row at load; E274 (`:527`, `design`) refuses a pure declaration of a tree crossing, `kf-unwired` rows included. Both judge a declaration's type, so a `=>` declaration at a port's text and a fixture extern no row names (`bld-put`, `k`) load under both, and a def calling either has no object code. A program E274 refuses never reaches AL12; the two are disjoint. When `SF1`, `SF3` or `SF4` routes a crossing, every refusal on it lifts. The gate's extern rows use a fixture-local name no table can hold, so they do not flip when a routing row lands |
| 15 | The false `peel` record after a `declare` (PRB-217) | RESOLVED: AL12 repairs the record, T1 in `peel-globals`; the refusal also reads emitted labels for its subject | §2c: the record is a shadowed placeholder's. PRB-217 closes FIXED on Phase 114's R15 with M10 at its pin |
| 16 | The form of each fixture repair | RESOLVED: a deliberately non-lowering def moves into a fixture module the root imports, Q5's scope; §6 names each | the rows' subjects are load-time judgments (E242, E39, E277), E256's arm law, or collect's walk over every def of the blob, each holding across an import |
| 17 | Erase's record names an op the backend lowers, or no record at all | RESOLVED: AL12 repairs it, T1 in `filter-erasable` | §2c P7. Registered as PRB-219, owner AL12 (`records/lenses/problems.md:2897`) |
| 18 | A def whose type contradicts its own declare loads and runs (P9) | reported, out of scope | a loader soundness defect (T3's subject), registered as PRB-218, owner `checker-core/CK61` (`records/lenses/problems.md:2883`). AL12's T1 stays true after its fix |

No NEEDS-AUTHOR. Two calls ride on the author's veto: Q12's narrowing, and C4
as its reading.

**Position sweep.** Not applicable: the element designs no primitive that
builds, formats, parses, frees, indexes or crosses. B2 adds a refusal over the
compiler's own skip list and emitted labels.

## 6. The mint packet

- **Elements: one.** A compiler change that lands under the serialized-promotion
  rule. The decline record and the two record repairs (D1, T1) are inside it:
  the refusal is false without them, and each part constrains the others.
- **Band:** `UNASSIGNED`. The arc holds none; it mints the next free number
  tree-wide (`docs/decisions/decision-lane-split.md:48`, `:60`).

### Element: a root definition that cannot lower under any use is refused

- **Shape:** B2 with C4, D1 and T1. **Pipeline:** SPEC next (`design-to-spec`),
  after the DESIGN audit of this file. The SPEC fixes the closed list of §4 C4
  as code, the decline record's type and its path through `CCOut` and the
  front, and the refusal's message text.
- **Phase:** **114**, still free on 2026-11-18: `grep` for `Phase 114` and
  `run_phase 114` over `tools/test/run-tests.sh` (highest `run_phase` line
  100, working tree included), `docs/elements/specs/` (E311 claims 113,
  `docs/elements/specs/E311-pi-slot-reads-resolved-over-SPEC.md:210`),
  `docs/arcs/parts/` and `.planning/` finds only this design and the AL1
  design.
- **Gate, Phase 114:** a native judge, `prog/gate-root-lowers.chiral`, front end
  `tools/test/root-lowers.sh`, fixtures under `tools/test/samples/e<NN>/`, the
  compiler under test handed as a `cc` line and as `CHIRALITY_COMPILE` in the
  child's command (AL11's form). Native per `records/author-calls.md:546`;
  every comparator native per `:547`; mutant witnesses native and run per
  `:548`.
  - R1: an entry-less root holding a monomorphic def that calls an extern the
    fixture declares and no table names (`al12-nowhere`): `check` refuses,
    naming the def and `al12-nowhere`. PRB-90's own `env-probe` stays out of
    the rows, since `sys-face/SF4`'s routing row would flip it; the SPEC's
    census runs it.
  - R2: R1's def beside a real `compile-main`: `check` refuses the same way,
    and `compile` refuses with the same line.
  - R3: an entry-less root whose defs all lower: `check` OK.
  - R4: a root with a type-level def: `check` OK.
  - R5: a root importing a module whose own def does not lower: `check` OK,
    Q5's scope.
  - R6: an unused def with a type parameter whose body applies its function
    parameter, no closure of that arity built (`map-list`'s shape): `check` OK.
  - R7: E256 R15's shape inside the root: an arm that does not lower and a
    monomorphic def naming it, neither reached: `check` OK.
  - R8: a function record's projector with no record value built
    (`mach-pro`'s shape) and a monomorphic higher-order def with no closure of
    its argument type built (`render-with-view`'s shape): `check` OK.
  - R9: a def whose parameter has no runtime carrier (`pe-secret-out`'s shape,
    `Secret`, no `0` or `w` binder): `check` refuses, naming the def and the
    peel's reason.
  - R10: a def declared and then defined with its signature repeated (P4's
    `dbl`), unreached, which lowers: `check` OK.
  - R11: a program whose entry reaches a def that does not lower: the refusal
    is today's line, byte for byte.
  - R12 (Q13): a monomorphic def that hands a lambda literal to a
    type-parametric `id` (`c15`'s shape): `check` refuses, naming the def and
    the decline's reason.
  - R13 (Q13): R22's shape, a monomorphic def whose literal's arm is excluded,
    unreached: `check` OK.
  - R14 (Q14): a def with a `(0 s Region)` and `w` binders whose body calls a
    fixture extern with no lowering (`fill`'s shape): `check` refuses, naming
    the extern.
  - R15 (PRB-217): R8's `render-with-view` shape declared and then defined
    with its signature repeated, unreached: `check` OK.
  - R16 (Q17): a def calling a routed crossing (`sock-connect`) and then a
    fixture extern with no lowering: the refusal names the fixture extern.
  - R0: on the promoted base, R1, R2, R9, R12, R14 and R16 read OK; the phase
    can see the defect it gates.
  - **Mutants, run, each with its whole red set pinned.** Five build a mutant
    compiler over a scratch `lib/` (the form at `tools/test/open-ro.sh:122`),
    one at a time under `tools/contain/contain.sh`, about 650 MB each (§2c):
    M1, the refusal unwired in `compile-all`: R1 R2 R9 R12 R14 R16.
    M7, the refusal run ahead of emit's own: R11.
    M8, collect records no decline: R12.
    M10, `peel-globals` peels every entry again: R15 (a false carrier record
    read ahead of the true exempt one).
    M11, `filter-erasable` names `first-nonlowering-op`'s op again: R16.
    Six run over a small subject importing the classifier alone, built over a
    scratch `lib/`, Phase 71's `mut` form, fed records, labels and declines as
    input:
    M2, the ownership filter widened to every skip: R5.
    M3, the type-level exemption dropped: R4.
    M4, a `0` or `w` binder in the def's own signature exempts it (C2's
    reading): R14.
    M5, the leaf walk stopped at the def itself (C1): R7 R8 R13 R15.
    M6, skip records read in place of emitted labels: R10's classifier form,
    a record naming a def that has a label.
    M9, every closure-pass leaf refused, declines ignored (C3's reading): R6
    R8 R13 R15.
    M12, a scratch copy of `bin/chirality` with the stub entry of `:177-178`
    dropped (B1's reading), handed to the judge in place of the front door:
    R3, and every other row that reads OK on a fixture with no `compile-main`.
    The SPEC pins that set when it writes the fixtures. Without M12, R3 has no
    witness.
  - **The census beside it**, re-run on the candidate before promotion over
    every root of `lib/`, `prog/` and `tools/test/samples/`: the 23 roots that
    refuse at emit keep their message byte for byte, the 24 of §2c start
    refusing and no other root does, and Phases 3, 4, 7, 12, 15, 44, 45, 57,
    58, 73 and 74 are green after the repairs below. Messages that move under
    T1 (the three wrong erase ops of P7) are listed with old and new text.
  - **The build rule** (`docs/definitions/working-discipline.md:20-50`). The
    change edits what the compiler refuses, so the compiler's own compile
    must refuse nothing. Census at audit: `prog/compiler.prog`'s root extent
    is `compile-main` alone, which lowers. Its closure leaves six skips, all
    imported and so silent (`mach-galo` and `mach-gbnw`, projectors, each
    with its `defunc` record; `x64`, a closure-pass leaf; `alloc-growing`,
    through `mach-galo`). Checked as their own roots, no module of the closure
    is among the 47 of §2c: `mach.chiral`, `alloc.chiral` and `emit-core.chiral`
    are exempt as projectors. Emission is untouched: the refusal runs after
    `elf-ok`, the decline record rides beside `dsk` and changes no family,
    a shadowed placeholder never peels (its body is `(t-type 0)`, P4), and
    `filter-erasable` changes records only. The expected first agreement is
    therefore `C1 == C2`, and a `C1`/`C2` difference is a defect to report.

**Repairs inside the build, gated rows (13).** Each moves the dead def into a
fixture module the root imports; the row's subject holds across the import
(Q16). A fixture module under `tools/test/samples/` resolves only on a root
the front end names, and today's front ends resolve over `lib` and `prog`
alone (`tools/test/dep-seat.sh:55`, `tools/test/closure-dispatch.sh:78`,
`tools/test/linear-record.sh:73`). Each repaired phase adds its fixture
directory to its roots, Phase 44's form (`tools/test/user-refusal.sh:15`,
resolved under `tools/test/samples/e219:lib:prog`). Phase 7's
`t7_pty_cap.prog` keeps its module under `prog/scriba/samples/`, where
`prog` resolves it, and the module defines no `compile-main`, so Phase 7's
root list (`tools/test/run-tests.sh:184`) does not take it.

| caller | row | def | leaf | repair |
|---|---|---|---|---|
| Phase 7 | `prog/scriba/samples/t7_pty_cap.prog` | `acquire-then-read`, `one-vec` | case on unknown data | into an imported fixture module; the header (`:5-9`) already keeps them unreachable on purpose |
| Phase 7 | `prog/scriba/scriba-test-b1.prog` | `test2-alist-get` (`:12-14`) | `str-eq` passed as a value | wrap the primitive in a lambda; P5 shows a use refuses today |
| Phase 12 | run row, `tools/test/samples/e170_port_twin.prog` | `pe-secret-out` (`:74`) | `Secret` has no runtime carrier | into an imported fixture module; its reject twin keeps the subject |
| Phase 45 | A1, `prog/gate-linear-record.chiral:138` | `once` | case on data over porttype `Cap` | into an imported fixture module |
| Phase 45 | A3, `:142` | `drain` | the same | into an imported fixture module |
| Phase 57 | R24, `prog/gate-closure-dispatch.chiral:200` | `sh` | body not a lambda chain, an alias of `add2` | into an imported fixture module; an arm calling a def that does not lower holds across the import |
| Phase 57 | R29, `:211` | `usep`, `unused` | `usep`'s body applies a type argument, no carrier (`body: I64`) | into an imported fixture module; collect walks every def of the blob, so `idp`'s site and its erased stored domain stay in the program |
| Phase 58 | C9, `prog/gate-effect-row.chiral:234` | `c9` | declined: head not a name, literal with no arrow type | into an imported fixture module; the effect-row judgment runs at load |
| Phase 58 | C15b, `:244` | `c15` | declined: literal with no arrow type | into an imported fixture module; mutant MC's red set (`:482`) keeps C15b, a load-time refusal |
| Phase 58 | C22b, `:257` | `c22` | `Region` as a type argument has no carrier | into an imported fixture module |
| Phase 74 | A2, `prog/gate-dep-seat.chiral:262` | `fill` | extern `bld-put` has no lowering | into an imported fixture module; the dependent-seat judgment at `fill`'s recursive call runs at load, so MK2 still reddens A2 |
| Phase 74 | A3, `:264` | `fill`, `ok` | `bld-put`; `ok` declined: a literal handed to `seal-bld2` with no arrow type | into an imported fixture module |
| Phase 74 | P1, `:268` | `f`, `g` | extern `k` has no lowering | into an imported fixture module; the load still checks them inside the deadline |

**Ungated roots that refuse after promotion (11).** None is a gate's subject,
so none turns a row red; each gets its fix or a limit row in
`records/lenses/limits.md`, appended at the end, under `AL6`'s rule that each
deliberate non-lowering def carries one:

| root | defs | leaf | disposition |
|---|---|---|---|
| `lib/capability/secret.chiral`, `tools/test/samples/e219/crypto/e219-sec.chiral` | `send-revealed`; `sec-f` | `Secret` has no runtime carrier | one limit row, owner `custody-executes/CU2`. Reword the header comment `:47-52`, which says the def "compiles". `e219-sec` is a fixture module that Phase 44 imports through `r-sec.chiral`, where its skip stays silent; its deliberate dead def still carries the row under AL6 |
| `lib/capability/session.chiral` | `open-pty-cap`, `pv-push`, `read-once` | `Pty` has no carrier; `PtyAcqR` dropped with it, so `con: unknown data` | limit row. Owner: the carrier row that `lowering-and-emit/LE48` defers (`docs/arcs/parts/lowering-and-emit-LE48.md:192`, S3, "`Pty` and `Secret` on neither list"), not yet opened and owed to the session's registration. `sys-face/SF11` (`E107`, built) and `terminal/TM1` own `pty-close`, which is not this leaf |
| `lib/runtime/supervisor.chiral` | `supervise-step`, `supervise`, `fire-earliest` | `time-mono`; `notify` | limit row: the header `:20-24` states the stub; owners `clock/TI2` (`time-mono`) and `tool-authority/TA15` (`notify`, a crossing outside `lib/ports/`) |
| `prog/demo/headless`, `node-render`, `node-sensor`, `tomodachi`, `wl-client` | `main`, `init`, `loop`, `rloop`, `wl-init`, `wl-path`, `node-main` | `env-close` (erase's own reason, P7), `poll2`, `sock-send-fd` | one limit row for the five demos, owners `sys-face/SF4` (`env-close`), `SF3` (`poll2`), `native-window/W5` (`E199`, `sock-send-fd`) |
| `prog/demo/passman-min.chiral` | `unlock-and-send` | `secret-seal` has no lowering | limit row, owners `custody-executes/CU5` and `CU6` (CU6 grows this file into a root) |
| `prog/scriba/puffer.chiral` | `puffer-close` | `port-close`, a stub extern at `:20` | limit row, owner `tool-authority/TA15`; P6 shows `scriba-main.prog` compiles with it unreached |

So the build carries 13 gated repairs, six limit rows, one comment reword,
and the two record repairs of T1.

- **Catalog row:**
  `| E<NN> | **A root definition that cannot lower under any use is refused**: when emit accepts, compile-all refuses a def of the root extent with no emitted label, not type-level and not an arm, whose blame leaf is a cause no use or program can change (an extern with no lowering, an erase refusal, a type with no carrier, unknown data, a primitive as a value, a non-lambda body off a record projector, a closure form the closure pass declined in the def's own body); the closure pass records each decline, the peel reads only the global a name resolves to, and erase's record names the op erase refused; program-decided leaves keep E256's rule; check and compile agree; Phase 114 | law | C compilers emit every function of a translation unit; C++ template bodies checked per instantiation; cargo check's stop before codegen (pinning owed) | internal | PRB-90: a def that does not lower is skipped and refuses only when the entry reaches it (lib/lowering/compile-back.chiral:259-276), so chirality check answers OK over it with or without an entry (P3, 2026-11-18); PRB-217; PRB-219; census of docs/arcs/parts/baseline-alignment-AL12.md §2c | SH |`
- **Ledger row:**
  `| E<NN> | compile-all | design | A root definition that cannot lower under any use is refused, on check and compile alike, over true skip records (closure declines recorded, shadowed globals unpeeled, erase's op named); Phase 114, rows R0 to R16, mutants M1 to M12 | baseline-alignment/AL12, PRB-90, PRB-217, PRB-219, AL2 | SH |`
- **Size:** about 70 files, 1,150 to 1,350 lines. Compiler: `lib/lowering/compile-all.chiral`
  +30 (the refusal inside `ca-round`, `:34-64`, after `elf-ok`); the root-extent
  name set, the label set and the classifier over the closed list +120
  (`lib/lowering/skip-diag.chiral` or a module of its own, importable alone
  for the classifier mutants); collect's decline record +50
  (`closconv.chiral:701-869`, the def name threaded); `CCOut` and the front
  carrying it +25 (`closconv-driver.chiral:148`, `:316-331`;
  `compile-front.chiral:456`, `:489`); `peel-globals` +10; `filter-erasable`
  +15. Gate: the judge +380 (basis: `prog/gate-linear-record.chiral`, 253
  lines for fewer rows), the front end +140 (basis:
  `tools/test/linear-record.sh`, 116), seventeen row fixtures +130. Repairs:
  13 rows, about 13 new fixture modules and 13 edited sources, +150 and -90;
  the fixture roots added to six front ends (Phases 7 and 12 where needed,
  45, 57, 58, 74) +10; six limit rows +60; `lib/capability/secret.chiral:47-52` reworded;
  `tools/test/run-tests.sh` +1; `bin/chirality:161-165` and the help text
  reworded; `docs/banks/profile.md:41-43` and `:200` reworded to what `check`
  then does. Plus one promotion at the fixpoint and the census. PRB-90,
  PRB-217 and PRB-219 close FIXED on Phase 114 green with M1 to M12 at their pins.

- **Related:** [[arcs/baseline-alignment-arc]] rows `AL1`, `AL2`, `AL6`,
  `AL11`; [[records/lenses/problems]] PRB-90, PRB-217, PRB-219, PRB-218, PRB-02, PRB-89;
  `docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md:590` (R15);
  `records/author-calls.md:546` (no new gate in shell), `:548` (mutant
  witnesses native); E262 and E274 (Q14).

Every `E#` named here is already minted. The follow-ons are roster rows that
exist: `AL2`, `AL6`, `sys-face/SF3`, `SF4`, `native-window/W5`,
`custody-executes/CU2`, `CU5`, `CU6`, `clock/TI2`, `tool-authority/TA15`.
The two `problems` rows are registered: PRB-219 (erase's record, owner AL12)
and PRB-218 (P9's loader hole, owner `checker-core/CK61`). One follow-on is
owed to the session's registration: the `Pty` carrier row LE48's §5 Q4
defers, which owns the `session.chiral` limit row.
