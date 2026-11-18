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
The umbrella row `AL1` stays open.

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
| a monomorphic user of an exempt def | E256 R15 `e256_unreached_arm`, R22 `e256_lam_names_refused`, R25 `e256_through_disp`, R26 `e256_shared` (`unused`, leaf an arm), R29 `e256_erased_unused` (`unused`, leaf `usep`, which has a type parameter) | the failure is the exempt def's, carried up its chain; refusing the user refuses what E256 keeps. **C1 too wide.** |
| a skip record for a def that lowers | Phase 73's `e276/a1`, `a2`, `a3`, `a5` (`lt-of`) | P4. **The skip list over-reports**, so any predicate must read emitted labels. |
| a real dead hole, Phase rows | Phase 7 `t7_pty_cap.prog`, `scriba-test-b1.prog`; Phase 12 `e170_port_twin.prog`; Phase 45 A1, A3; Phase 57 R24 (`sh`); Phase 58 C9, C15b, C22b; Phase 74 A2, A3, P1 | see the repair table under §6; C9 and C15b and the `fill` of A2 and A3 are real and C2 misses them (§5 Q13, Q14) |
| a real dead hole, no gate | `lib/capability/secret.chiral`, `session.chiral`, `lib/runtime/supervisor.chiral`, `prog/demo/headless`, `node-render`, `node-sensor`, `tomodachi`, `wl-client`, `passman-min`, `prog/scriba/puffer.chiral`, `tools/test/samples/e219/crypto/e219-sec.chiral` | an extern with no lowering (`env-open`, `poll2`, `sock-connect`, `port-close`, `time-mono`, `notify`, `secret-seal`), or a parameter type with no runtime carrier (`Secret`, `Pty`), or unknown data |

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

## 3. The delta

The compile pipeline drops a def that does not lower and refuses only when the
entry reaches it. Missing: a refusal, on every compile, for a def of the
checked root whose failure to lower no use could change, so `check` and
`compile` cannot answer OK over a definition that has no object code anywhere.
Missing too: a native gate that holds it with run mutants. A def that lowers
only where a use or the containing program specializes it stays under E256's
rule, refused only through what uses it.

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
  backend's tables. Leaves two known holes (§5 Q13, Q14).

#### Shape C3: C2, with closure-pass leaves refused in a root that has an entry
- **Form:** as C2, and in a root with its own `compile-main` a closure-pass
  leaf on a monomorphic def refuses too, since the program is whole.
- **Census:** 49 of the 82, 23 starting to refuse. Catches `c9` and `c15`
  (P5), and also refuses R22's `unused` and E277 A3's `ok`, whose `lambda stays
  upper` comes from an arm or a binder def the record does not name.
- **Forbids:** C2's set plus closure-pass failures in whole programs, at the
  price of two false refusals the records cannot tell apart. Rejected until
  the closure pass names its cause (Q13).

**Prior art.** No `FD` row pins the fork; `grep -n -i 'dead code\|unused function' records/findings.md` matched none on topic. Unpinned and owed to a `research` run: C compilers emit object code for every function of a translation unit whatever its reachability, while a C++ template body is instantiated only where used and errors that depend on the arguments surface only there (C1's and C2's per-instance exemption); `cargo check`, which stops before code generation and so misses errors raised only there (the blindness B2 closes).

## 5. The call

- **Where: Shape B2**, because P3 shows the stub is a route and the skip is the
  hole, and `bin/chirality:161-164` rules out B3's two answers.
- **Which: Shape C2.** The session's design call of 2026-11-18, open to the
  author's veto, settles Q12 by narrowing: a def that lowers only where a use
  specializes it keeps E256's rule, because its lowering is per instance and
  "does not lower" is a fact about a use. AL12 refuses only a def whose failure
  does not depend on its uses. Read off the signature alone (C1), the census
  refutes the narrowing's own test three times (§4 C1). C2 applies the same
  test at the blame leaf, where the failure is decided: a def refuses when the
  cause of its failure is one no use, and no containing program, could change.
  This is the session's narrowing carried by measurement, and it is this
  design's call within it, open to the same veto.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 4 | `check` with no entry: lower every def, or refuse? | RESOLVED: lower every def, and refuse a root def C2 names | B2; B1 leaves P3 green |
| 5 | Which skipped defs refuse? | RESOLVED: Shape C2. Imported modules' skips stay silent; each library is checked as its own root (Phase 15's form) | §4 C2; the census of §2b. The leaf classes are matched today on `SkReason` and its detail strings; the SPEC fixes them as a closed list |
| 6 | `compile` too, or `check` alone? | RESOLVED: both | `bin/chirality:161-164` |
| 7 | Exit code of the new refusal | DEFERRED(`baseline-alignment/AL2`) | raised as a lowering-class value (`br-err`'s class) so AL2's split lands it without a second edit |
| 10 | No bank for "a gate reaches its subject" | reported | the session decides whether a bank is owed |
| 11 | Imported non-lowering defs, e.g. the env family | DEFERRED(`sys-face/SF4`) | PRB-89's owner. AL12 refuses a root def calling one (the demos, `puffer.chiral`, `supervisor.chiral`) and leaves the imported def silent |
| 12 | The predicate against E256's rule | RESOLVED by the session's design call, 2026-11-18, narrowing; open to the author's veto | §5 above; C2 is the narrowing at the blame leaf. 74 roots under the signature reading, 30 under C2 |
| 13 | A closure-pass leaf can be use-independent (`c9`, `c15`, P5) and C2 exempts it | DEFERRED(SPEC) | the `lambda stays upper` and `higher-order application` records do not say whether the cause is the def's own or an arm's. Until the closure pass names it, C3's two false refusals (R22, E277 A3) stand against catching these two. Phase 58 C9 and C15b stay green over real holes, recorded as residue |
| 14 | A def with binders whose leaf is an extern with no lowering (`fill`, `e277/a2_fill.chiral`, `a3_t8.chiral`) is exempt under C2 | DEFERRED(SPEC) | `bld-put` has no lowering under any instance. The SPEC decides whether the binder exemption applies only when the leaf is itself per-instance |
| 15 | The skip list's false `peel` record after a `declare` (P4) | RESOLVED for AL12: the refusal reads emitted labels. The record itself is a defect owed a `problems` row | P4; the session registers it |
| 16 | The form of each fixture repair | RESOLVED in principle: a deliberately non-lowering def moves into a fixture module the root imports, Q5's scope; the SPEC's census names each | the rows' subjects are load-time judgments (E242, E39, E277) or E256's arm law, which hold across an import |

No NEEDS-AUTHOR. Two calls ride on the author's veto: Q12's narrowing, and C2
as its reading.

**Position sweep.** Not applicable: the element designs no primitive that
builds, formats, parses, frees, indexes or crosses. B2 adds a refusal over the
compiler's own skip list and emitted labels.

## 6. The mint packet

- **Elements: one.** A compiler change that lands under the serialized-promotion
  rule.
- **Band:** `UNASSIGNED`. The arc holds none; it mints the next free number
  tree-wide (`docs/decisions/decision-lane-split.md:48`, `:60`).

### Element: a root definition that cannot lower under any use is refused

- **Shape:** B2 with C2. **Pipeline:** SPEC next (`design-to-spec`), after the
  DESIGN audit of this file. The leaf classes (Q5), Q13 and Q14 need the live
  code read.
- **Phase:** **114**, the next free: `run_phase 113` is claimed by
  `docs/elements/specs/E311-pi-slot-reads-resolved-over-SPEC.md`, and no
  `Phase 114` or `run_phase 114` appears in `tools/test/run-tests.sh`,
  `docs/elements/specs/`, `docs/arcs/` or `.planning/` outside the AL1 design
  (grep 2026-11-18).
- **Gate, Phase 114:** a native judge, `prog/gate-root-lowers.chiral`, front end
  `tools/test/root-lowers.sh`, fixtures under `tools/test/samples/e<NN>/`, the
  compiler under test handed as a `cc` line and as `CHIRALITY_COMPILE` in the
  child's command (AL11's form).
  - R1: an entry-less root holding PRB-90's `env-probe` body: `check` refuses,
    naming `env-probe` and its leaf, `env-open`.
  - R2: P3's file, the same def beside a real `compile-main`: `check` refuses
    the same way, and `compile` refuses with the same line.
  - R3: an entry-less root whose defs all lower: `check` OK.
  - R4: a root with a type-level def: `check` OK.
  - R5: a root importing a module whose own def does not lower: `check` OK,
    Q5's scope.
  - R6: a root holding an unused def with a type parameter whose generic body
    does not lower (`map-list`'s shape): `check` OK.
  - R7: E256 R15's shape inside the root: an arm that does not lower and a
    monomorphic def naming it, neither reached: `check` OK.
  - R8: an entry-less root holding a function record's projector with no
    record value built (`mach-pro`'s shape) and a monomorphic higher-order def
    with no closure of its argument type built (`render-with-view`'s shape):
    `check` OK.
  - R9: a def whose parameter has no runtime carrier (`pe-secret-out`'s shape,
    `Secret`): `check` refuses, naming the def and the peel's reason.
  - R10: a def declared and then defined with its signature repeated (P4's
    `dbl`), unreached: `check` OK.
  - R11: a program whose entry reaches a def that does not lower: the refusal
    is today's line, byte for byte.
  - R0: on the promoted base, R1, R2 and R9 read OK; the phase can see the
    defect it gates.
  - Mutants, run. M1, the refusal unwired in `compile-all`: R1, R2, R9 red.
    M7, the refusal run ahead of emit's own: R11 red. Each builds a mutant
    compiler over a scratch `lib/` (the form at `tools/test/open-ro.sh:122`).
    M2, the ownership filter widened to every skip: R5 red. M3, the type-level
    exemption dropped: R4 red. M4, the binder exemption dropped: R6 red. M5,
    the leaf walk stopped at the def itself (C1): R7 and R8 red. M6, skip
    records read in place of emitted labels: R10 red. M2 to M6 run over a small
    subject importing the classifier alone, built over a scratch `lib/`, Phase
    71's `mut` form, so two mutants build a compiler.
  - The census beside it, re-run on the candidate before promotion: Phases 3,
    4, 7, 12, 15, 44, 45, 57, 58, 73 and 74. Under C2 the measured repairs are
    the eight rows below; each is repaired, or recorded with its def and leaf,
    before promotion.

| caller | row | def | leaf | repair |
|---|---|---|---|---|
| Phase 7 | `prog/scriba/samples/t7_pty_cap.prog` | `acquire-then-read`, `one-vec` | case on unknown data | into an imported fixture module; the header (`:5-9`) already keeps them unreachable on purpose |
| Phase 7 | `prog/scriba/scriba-test-b1.prog` | `test2-alist-get` (`:12-14`) | `str-eq` passed as a value | wrap the primitive in a lambda, or drop the dead test; P5 shows a use refuses today |
| Phase 12 | run row, `tools/test/samples/e170_port_twin.prog` | `pe-secret-out` (`:74`) | `Secret` has no runtime carrier | into an imported fixture module; its reject twin keeps the subject |
| Phase 45 | A1, A3 | `once`, `drain` | case on data over porttype `Cap` | into an imported fixture module |
| Phase 57 | R24, `e256_callee_fails.prog` | `sh` | body not a lambda chain, an alias of `add2` | into an imported fixture module; R24's subject, an arm calling a def that does not lower, holds across the import |
| Phase 58 | C22b, `c22_written.prog` | `c22` | `Region` as a type argument has no carrier | into an imported fixture module |
| Phase 74 | P1, `p1_chain.chiral` | `f`, `g` | extern `k` has no lowering | into an imported fixture module; the deadline still covers their check |

  Roots no gate reaches that `check` refuses after promotion, each owed a fix
  or a limit row (AL6): `lib/capability/secret.chiral` (`send-revealed`),
  `lib/capability/session.chiral` (`open-pty-cap`, `pv-push`, `read-once`),
  `lib/runtime/supervisor.chiral` (three defs), the six `prog/demo/` roots
  above, `prog/scriba/puffer.chiral` (`puffer-close`), and
  `tools/test/samples/e219/crypto/e219-sec.chiral` (`sec-f`, silent where
  Phase 44 imports it). The extern family among them is SF4's (Q11).
- **Catalog row:**
  `| E<NN> | **A root definition that cannot lower under any use is refused**: when emit accepts, compile-all refuses a def of the root extent with no emitted label, no type parameter or binder, no arm, whose blame leaf no use can change (an extern with no lowering, a type with no carrier, unknown data, a primitive as a value, a non-lambda body off a record projector); per-instance and program-specialized leaves keep E256's rule; check and compile agree; Phase 114 | law | C compilers emit every function of a translation unit; C++ template bodies checked per instantiation; cargo check's stop before codegen (pinning owed) | internal | PRB-90: a def that does not lower is skipped and refuses only when the entry reaches it (lib/lowering/compile-back.chiral:259-276), so chirality check answers OK over it with or without an entry (P3, 2026-11-18); census of docs/arcs/parts/baseline-alignment-AL12.md §2b | SH |`
- **Ledger row:**
  `| E<NN> | compile-all | design | A root definition that cannot lower under any use is refused, on check and compile alike; Phase 114, rows R0 to R11, mutants M1 to M7 | baseline-alignment/AL12, PRB-90, AL2 | SH |`
- **Size:** about 30 files, 650 to 800 lines. `lib/lowering/compile-all.chiral`
  +30 (the refusal inside `ca-round`, `:34-64`, after `elf-ok`), the root-extent
  name set, the label set and the leaf classifier +90 (the front or
  `lib/lowering/skip-diag.chiral`), the judge +300 (basis:
  `prog/gate-linear-record.chiral`, 253 lines for fewer rows), the front end
  +130 (basis: `tools/test/linear-record.sh`, 116), eleven fixtures +80, the
  eight repairs about +60 over 14 files, `tools/test/run-tests.sh` +1,
  `bin/chirality:161-165` and the help text reworded,
  `docs/banks/profile.md:41-43` and `:200` reworded to what `check` then does.
  Plus one promotion at the fixpoint and the census. PRB-90 closes FIXED on
  Phase 114 green with M1 to M7 at their pins.

- **Related:** [[arcs/baseline-alignment-arc]] rows `AL1`, `AL2`, `AL6`,
  `AL11`; [[records/lenses/problems]] PRB-90, PRB-02, PRB-89;
  `docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md:590` (R15);
  `records/author-calls.md:546` (no new gate in shell), `:548` (mutant
  witnesses native).

Every `E#` named here is already minted. The follow-ons are roster rows that
exist: `AL2`, `AL6`, `sys-face/SF4`.
