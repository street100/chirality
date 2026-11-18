---
element: E323
slug: every-def-lowers-at-types
title: "**Every def lowers at its type's arity and no call has a lambda at its head: eta-expansion at the def, a let at the redex, re-checked by …"
design: arcs/parts/lowering-and-emit-LE57.md
status: audited
updated: 2026-11-18
---

# E323 SPEC: **Every def lowers at its type's arity and no call has a lambda at its head: eta-expansion at the def, a let at the redex, re-checked by …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE57.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `front-load` hands the closure pass a `Sig` in which every def's body is
  at least as many lambdas deep, through annotations, as its type has Pi binders, and no
  application has an annotated lambda at its head; each global the pass expanded or whose body
  held a lambda-headed application has been re-checked by the loader's own `check` against the
  rewritten `Sig`, and a refusal fails the compile naming the def. `fx7`, `fx20`, `fx20b`, `pj`
  and `L1` to `L6` exit 42, `f8` and `f8c` exit 7, `e256_short_chain` exits 11,
  `e256_chain_blame` exits 9, and `e256_callee_fails` exits 3 with `hh`'s arm admitted. The
  compiler blob compiles in one `ca-round` with `mach-galo` and `mach-gbnw` expanded and lowered.
- **Chosen shape:** Shape A, eta at the def and a let at the redex as one Term pass after
  `specialize-singletons` and `seal-erase`, with `LE61` folded (design §5, `:358-386`), the
  change set widened as the DESIGN audit found (design `:199-204`, question 4 `:381`).
- **Non-goals:**
  - The prototype's measurement devices: `libPX/`'s hold-out of the two Mach projectors by name
    (`le57a/libPW/lowering/upper/eta-def.chiral:157`) and `libPN/`'s skip of a global whose
    input already refuses (`etd-ok?`, `etd-keep`, `:202-208`). Neither ships (design question 5
    `:382`, question 6 `:383`).
  - A def whose computed prefix is shared across calls (`LE29`).
  - An application whose head is a let or a case over a non-variable argument: it keeps today's
    `higher-order application` refusal (design Shape A, Forbids, `:328-332`). §4 makes it the
    surviving refusal the re-pointed gate rows read.
  - Removing the closure pass's short-chain cause (`closconv-driver.chiral:192`); §2 records
    that no program reaches it after this build, and §5 names its home.
  - A per-pass value check (`enforcement/N23`, cited by question 4).

## 2. What the code forces

Read against `HEAD` at `ab81cf74` (`lib/` unchanged through `d38d3e98`). The prototype was re-measured on `HEAD`'s `lib/` this run:
`lib/` copied to scratch with `libPW/`'s `eta-def.chiral` added and its `compile-front.chiral`
hunk applied (the tracked file is clean against `HEAD`), C1 built by `bin/chirality-bin` under
`tools/contain/contain.sh -m 1024 -t 900`: rc 0, 2,113,912 B, peak 657 MB, the size the audit
measured on `libPW/`.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the seat, `lib/lowering/compile-front.chiral:518` | the pass runs on `seal-erase`'s result in `front-load` | `((tot-proven) (fl-ok (seal-erase (specialize-singletons sig))))`; `FL` already has `fl-err` (`:510`). `E316` step 1 rewrites this same arm to case on `sp-run`'s result, `spr-ok s2` becoming `(fl-ok (seal-erase s2))` (E316 SPEC `:132-135`) | constrains: E323 edits `E316`'s `spr-ok` arm, so the build starts from `E316`'s promoted tree, and never from `HEAD`'s line |
| the import, `compile-front.chiral:20-22` | a new module beside `seal-erase` | `seal-erase` is imported at `:22`; `compile-front` cannot import `lower` (`:11-12`), and the prototype imports only `module/loader` | agrees: one import after `:22` |
| the arity, `compile-front.chiral:199-210`, `closconv.chiral:445` | the pass counts Pi binders the way the lowering and the closure pass do | `ty-kept-doms`, `ty-erased` and `arity` (`peel-pi-doms`) each walk the syntactic `t-pi` spine, kept and erased binders together; the prototype's `etd-pis` (`eta-def.chiral:127`) walks the same constructor | agrees |
| the lambda count, `closconv.chiral:360-364`, `lower.chiral:217-218` | through annotations | `peel-lams` skips annotations (`skip-ann`), as does `strip-lams`; `etd-peel` counts through `t-ann` | agrees |
| the short-chain cause, `closconv-driver.chiral:181-192` | `u-site-ok` stops refusing the five defs | after eta every body meets `peel-lams` at `arity`, so `u-site-why` never answers `lambda chain shorter than its type`; the line stays reachable by Phase 123's M1 alone | constrains: no gate row may assert that cause after this build (`working-discipline.md:98`), so Phase 27 R4 and Phase 57 R17 lose it (§3 step 3) |
| the loader's check, `lib/module/loader.chiral:402` | one call over a global, by its type | `(check s2 (ctx-nil) seat-none bodyt (eval-term nil tyt))`; the prototype's `etd-recheck` makes the same call over the rewritten `Sig` (`eta-def.chiral:195-201`) | agrees |
| names | `etd-*`, `eta-defs`, `EtdArg` free | no match in `lib/` or `prog/` | agrees |
| the refusal string | "naming the def" | the prototype prints `LE57 eta-defs broke a checked def: <def>: <msg>`; `E316` sets the house form `specialize-singletons broke a checked def:\n<msg>` | constrains: the message is `eta-expansion broke a checked def: <def>: <msg>` |
| Phase 27, `tools/test/defunc-blame.sh` | R1 to R5 need a new breaker; R6 does not move (design `:112-119`) | one breaker, `BREAKER` at `:132`, judged once in `measure` (`:199-238`); R6 runs `BASE_CC` (pinned `1a1734eb`, `:152`) over the same blob and expects `D_BASE`, `add2: family arity disagrees with the global's` (`:148`), which only `e256_short_chain` produces on that binary. M2 and M5 (`:330-360`) edit the short-chain path, which the new breaker never reaches | constrains: R1 to R5 read the new breaker; R6 keeps `e256_short_chain` as its own blob, judged as today; M2 and M5 are re-aimed at the arm cause; R5's `SYMPTOM` (`:146`) and R4's discriminant (`:147`) move with the breaker |
| Phase 57, `prog/gate-closure-dispatch.chiral:190`, `:200`, `:208`, fixtures `tools/test/closure-dispatch.sh:97-102` | R17, R24, R28 re-pointed at refusals that survive | each row is `(gcd-row id fixture status needle note)`; fixtures resolve from `tools/test/samples/<name>.prog` by the loop at `:97-102`; the mutant red sets naming R17, R24, R28 are `M6`, `M7`, `M9`, `M10`, `M12`, `M14` (`:370-378`; `M9` at `:373` names R24) | constrains: three new fixtures appended to the loop, three rows rewritten, those six red sets re-pinned from the run |
| R24's subject, `prog/samples/e315/e256-callee-sh.chiral` | an arm calling a def that does not lower | `E315` step a4 moved `sh` there so the root's own extent holds no unlowerable def; `E315`'s refusal (step c, E315 SPEC `:200-245`) refuses a root def at `higher-order application` when the closure pass declined a form in its body | constrains: the re-pointed R24 fixture keeps its non-lowering def in a module under `prog/samples/e323/`, on `E315`'s precedent; `e256_callee_fails` and its module stay as they are and become an admission row |
| `E315` step c, item 6 (E315 SPEC `:235-236`) | not named by the design | `body is not a lambda chain` refuses a non-projector root def; after this build no def reaches `lower.chiral:473` short | constrains: whichever of `E315` c and this element lands second states item 6 as having no reachable subject; no Phase 114 row (E315 SPEC `:330-348`) names it, so no row moves |
| `E316` Phase 117 R14 | moves to exit 42 here (design question 9 `:386`) | Phase 117 is unbuilt at `HEAD`; its R14 reads `fx7` refused by the lowerer (`docs/elements/ledger.md:569`) | constrains: step 3 flips R14 in `E316`'s judge once it exists |

**The surviving refusals, measured this run.** Three fixtures, each a let-headed call over a
non-variable argument at the bottom of the shape a moved row read, compiled under
`bin/chirality-bin` and under the scratch C1 above, 24 MB peak each:

| fixture (scratch name) | `bin/chirality-bin` | the prototype on `HEAD` |
|---|---|---|
| `g2`: `sh` at `(-> I64 I64 I64)`, body `((let (w a) (the (-> I64 I64) (lam (y) (+ y w)))) (+ b 1))`, passed bare to `ground` and used | refused, `defunctionalization refused: sh: its arm does not lower: higher-order application` | the same, byte for byte |
| `g1`: `g2`'s `sh` under `mid`, `hh`, used, `e256_chain_blame`'s route | refused, `defunctionalization refused: hh: its arm calls mid <- sh: extern does not lower: higher-order application` | the same |
| `g3`: `g2`'s `sh` called from an unused arm `hh`, `e256_callee_fails`'s shape | exit 3 | exit 3 |

The symptom clause of `g2` reads `skip chain for compile-main: compile-main: extern does not
lower: reference stays upper: sh` under both.

- **Constraints carried into §3:** the build starts on `E316`'s promoted tree and edits its
  `spr-ok` arm; the refusal string above; the two measurement devices dropped; R6 split from
  the breaker; the re-pointed R24 def in a module; six Phase 57 red sets re-pinned; `E316`'s R14
  flipped; Phase 123.
- **Refusals:** none. The code admits Shape A as designed.

## 3. Change plan (ordered, commit-sized)

### Step 0: preconditions and the build condition, no commit
- `E316` is built and promoted: `docs/elements/ledger.md:569` reads `built` and Phase 117 is in
  `tools/test/run-tests.sh`. Otherwise stop; the row waits (design §6, blocking condition).
- **Question 6, the build condition.** On `E316`'s promoted tree, copy `lib/` to scratch, add
  `libPW/`'s `eta-def.chiral` **without** the hold-out (`etd-def ty b1` at `:157`, as `libPNt/`
  has it) and the `front-load` call in `E316`'s `spr-ok` arm as step 1 writes it, with no
  `etd-keep` (a kept skip would pass a global the build refuses), plus `libPNt/`'s stage marks in
  `compile-all.chiral` (`LE57-FRONTLOAD-DONE`, `LE57-ROUND`, `LE57-EXCL`). Build C1 with the
  promoted binary, then run C1 over the compiler blob with `le57a/trace.sh`, one compile, under
  `tools/contain/contain.sh -m 1024 -t 900`. Probes: `records/probes/session-5ac3cc62-le57.tar.xz`,
  `le57a/` (`trace.sh`, `libPNt/`, `libPW/`). The trace's ELF is C2 of the marked tree: its
  size and a `cmp` against C1 are recorded, and they set where step 1 expects its first
  agreement.
  - **Build:** exactly one `LE57-ROUND`, no `LE57-EXCL` line, rc 0, and the trace's `pj`-shaped
    reading holds for the projectors: no dispatcher arm of `mach-galo` or `mach-gbnw` refuses.
  - **Stop:** anything short of the build line: a second `LE57-ROUND`, any `LE57-EXCL` naming a dispatcher arm built for
    `mach-galo` or `mach-gbnw` (today `$p1_5_3`, `$p0_10_2`, `branch not a ctor` at
    `lower.chiral:420`; the names follow `E310`'s labels after it lands), or the 1,024 MB cap.
    Then this SPEC goes to `status: blocked` and the row to `revisit` against the design, the
    trigger this measurement, naming the owner of the arm refusal: the closure pass's arm
    builder (`closconv.chiral`) or the lowering's `tail-branches` (`lower.chiral:420`). Nothing
    is built.
- `run-tests.sh` holds no `run_phase 123`, and no SPEC or part names Phase 123 besides this one.
  117 to 121 are claimed by `E316` to `E321`, and 122 by `E322` (E322 SPEC `:67`, `bf673427`).
  `E325`'s SPEC was a scaffold while this one was written; if it or any later SPEC lands
  first holding 123, this element takes the next free number.
- The suite's baseline saved on the promoted binary, by the one agent holding the gate.

### Step 1: the pass, the re-check, `front-load`
- **Target:** `lib/lowering/upper/eta-def.chiral` (new); `lib/lowering/compile-front.chiral`,
  the import after `:22` and `front-load`'s `spr-ok` arm.
- **Change:**
  - The module from `libPW/` less its measurement devices: `EtdArg`; the shift `etd-sh` and its
    list, entry, atom, arm and `Maybe` walkers, exhaustive over `Term` with no default arm and
    `seal-erase`'s cutoffs; the normaliser `etd-app` with R1, R1', R2, R3, R4 and `etd-arms`;
    `etd-rw`, R1 in every body; `etd-pis`, `etd-peel`, `etd-lams`, `etd-vars`, `etd-def`;
    `etd-globals` calling `etd-def ty b1` with no name test; `eta-defs`; the change set
    `etd-changed` as `libPW/` widened it (`etd-redex?`, `etd-head-lam?`, every global expanded
    or holding a lambda-headed application); `etd-recheck` over that set against the rewritten
    `Sig`. `etd-ok?` and `etd-keep` are not carried. A header in `seal-erase`'s form states the
    four rules, the seat, the cutoffs and the change set, citing the design.
  - `front-load`: `spr-ok s2` becomes `(let (s3 (seal-erase s2)) (let (s4 (eta-defs s3)) (case
    (etd-recheck s4 (etd-changed (sig-globals s3))) ((some w) (fl-err (str-cat "eta-expansion
    broke a checked def: " w))) ((none) (fl-ok s4)))))`. The E256 comment above `FL` (`:504-509`)
    gains one line naming the pass.
- **Build rule:** build-new from the promoted binary, test, promote. Generations from the same
  blob until two consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. The
  two Mach projectors now expand, so the compiler's own emission moves (design `:250-260`,
  4,096 B on today's singleton pass) and the first agreement is expected at `C2 == C3`, or at
  `C1 == C2` where step 0's `cmp` found the trace's ELF equal to C1.
- **Size:** M, about 175 lines new, about 8 in `compile-front`.

### Step 2: Phase 123 and its fixtures
- **Target:** `tools/test/samples/e323/` (new); `tools/test/eta-def.sh` (new);
  `prog/gate-eta-def.chiral` (new judge); `tools/test/run-tests.sh`.
- **Change:**
  - Fixtures from the archive, each with a header naming its row: `fx7`, `fx20`, `fx20b`, `pj`,
    `f8`, `f8c` (`le57/`), `L1` to `L8` (`le57a/`, importing `prog/prapanca/backend`), each with
    a `compile-main`, so under `tools/test/samples/` (`e256_short_chain.prog:17-19`).
  - Rows: R1 to R4 `fx7`, `fx20`, `fx20b`, `pj` exit 42; R5 to R10 `L1` to `L6` exit 42; R11,
    R12 `f8`, `f8c` exit 7 under a 5 s timeout; R13, R14 `L7`, `L8` refused at load, `linear
    binder usage mismatch`; R15 `e256_short_chain` exit 11; R16 `e256_callee_fails` exit 3;
    R17 `e256_chain_blame` exit 9; R18 the compiler blob compiled by the candidate in one round,
    ELF non-empty, the trace's single `ca-round` read from a marked mutant-style build of the
    candidate (step 0's marks), with `mach-galo` and `mach-gbnw` absent from every exclusion.
  - Mutants, each a compiler built from the candidate's `lib/` with one edit, under the 1,024 MB
    cap, one at a time: **M1** `etd-def` answers `none`: R1 to R4, R15, R17 refused with
    today's messages, R11 and R12 still exit 7. **M2** every redex let at ω: R8 (`L4`) refused
    by the re-check naming `compile-main`, `let binds a linear value at quantity omega`; R11
    (`f8`) exit 124. **M3** the inner term unshifted: R4 (`pj`) and R15 refused by the re-check
    naming `get-f` and `pick`. M2's `L4` pin is the falsifier of the widened change set: on the
    prototype's narrower set `L4` compiled under M2 (design `:234-238`).
  - `run-tests.sh`: `run_phase 123 "every def lowers at its type's arity, re-checked (E323)"
    eta-def.sh`.
- **Build rule:** `prog/gate-eta-def.chiral` is outside `prog/compiler.prog`'s import closure;
  the compiler blob's sha256 before and after the step is the check that it is byte-identical.
- **Size:** M, fourteen fixtures of 3 to 10 lines, about 100 lines of shell, about 120 of judge.

### Step 3: the moved rows
- **Target:** `tools/test/defunc-blame.sh`; `prog/gate-closure-dispatch.chiral`;
  `tools/test/closure-dispatch.sh`; `tools/test/samples/e323_arm_refused.prog`,
  `e323_chain_blame.prog`, `e323_callee_fails.prog` (new); `prog/samples/e323/e323-callee-let.chiral`
  (new); `tools/test/samples/e256_short_chain.prog` (header); `E316`'s Phase 117 judge,
  `prog/gate-singleton-pass.chiral` (E316 SPEC step 2).
- **Change:**
  - New fixtures: `e323_arm_refused` is §2's `g2`, `e323_chain_blame` is `g1`, and
    `e323_callee_fails` is `g3` with `sh` imported from `prog/samples/e323/e323-callee-let.chiral`.
  - Phase 27: `BREAKER` (`:132`) is `e323_arm_refused.prog`. R3 reads `sh` in the cause segment;
    R4 reads `its arm does not lower` in it and `lambda chain shorter than its type` absent;
    `SYMPTOM` is `skip chain for compile-main: compile-main: extern does not lower: reference
    stays upper: sh`. R6 keeps `e256_short_chain.prog` as its own blob: `BASE_CC` over it must
    read `D_BASE` and the candidate over it must not, which an emitting compile satisfies. M2
    re-aimed: the arm cause spelled as the short-chain's, R4's falsifier. M5 re-aimed: the
    refused arm admitted to the sum. M1, M3, M4 keep their edits. Every expected line re-pinned
    from the run; the header's account of which rows nothing reddens (`:96-108`) re-measured.
  - Phase 57: R17 reads `e323_arm_refused`, status 1, needle `sh: its arm does not lower:
    higher-order application`; R24 reads `e323_callee_fails`, `exit 3`; R28 reads
    `e323_chain_blame`, status 1, `hh: its arm calls mid <- sh: extern does not lower:
    higher-order application`. The three fixtures appended to `closure-dispatch.sh:97-102`.
    The red sets of M6, M7, M9, M10, M12 and M14 re-pinned from the run, with one condition: a
    mutant that reddened R17, R24 or R28 before reddens its re-pointed row, or the row has lost
    its falsifier and the step stops.
  - `e256_short_chain.prog:1-15`: the header states that the fixture emits since E323 and is
    Phase 123's R15, R6's control blob in Phase 27, and no longer Phase 57's.
  - `E316`'s Phase 117 R14 reads `fx7` exit 42 (design question 9).
- **Build rule:** the three `prog/` files are outside `prog/compiler.prog`'s closure; the blob's
  sha256 checked unchanged.
- **Size:** M, three fixtures and one module of 3 to 10 lines, about 30 lines across the two
  gates and the judge.

### Step 4: records
- **Target:** `docs/elements/ledger.md:576`; `docs/elements/catalog.md` E323 row; the arc's
  `LE57` roster row; `docs/definitions/status-ledger.md`.
- **Change:** `E323` to `built` with the commit, the counts and Phase 123; the catalog row's
  `PAPER` advanced by the status ledger's rule; `LE57` to `built`. `LE61` stays `closed`, folded.
  The `[[banks/erasure]]` shard is owed to a `doc-audit` and is not written here.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** on `bin/chirality-bin` at `HEAD`, `fx7`, `fx20b`, `L1`, `L2`, `L3`, `L5`, `L6`
  refused at lowering `body is not a lambda chain`; `fx20` and `pj` `lambda chain shorter than
  its type`; `f8`, `f8c`, `L4` `higher-order application`; `e256_short_chain` and
  `e256_chain_blame` refused; Phase 27 and Phase 57 green on the refusals they assert. No Phase
  123.
- **Expected:** Phase 123 green with M1, M2 and M3 red at exactly their pins; Phase 27 green on
  the new breaker with R6 on its control blob; Phase 57 green with R17, R24, R28 on the `e323_`
  fixtures; Phase 117 green with R14 at exit 42; every other phase equal to the step 0 baseline
  row for row.
- **Named phase:** Phase 123, `tools/test/eta-def.sh`, judged by `prog/gate-eta-def.chiral`.
- **Mutant:** M1 (no eta) reddens R1 to R4, R15, R17; M2 (redex let at ω) reddens R8 by the
  re-check and R11 by the run; M3 (no shift) reddens R4 and R15 by the re-check. Each is built
  and run, never inferred.
- **Done when:** the promoted binary passes Phases 123, 117, 57 and 27 with each mutant red at
  its pinned rows, the compiler blob compiles in one round with both Mach projectors lowered, and
  the suite equals the baseline elsewhere.

## 5. Residue and links

- **Prior art.** No new fork at this stage: the seat, the rules and the change set are the
  design's. FD-200 (Linear Core) pins eta, beta and let-app validated by re-typing the output,
  the warrant the re-check follows; FD-149 pins the generic apply the design declines. Queried
  `records/findings.md` for `CorePrep` and `cheap`: no row. GHC's eta-expansion to manifest
  arity in CorePrep and its cheapness rule stay unpinned, owed to a `research` run; question 3
  rests on the tree's own semantics for a global and does not wait on it.
- **Deliberately unbuilt:**
  - The short-chain cause at `closconv-driver.chiral:181-192`, reachable after this build only
    by Phase 123's M1: kept as the closure pass's own guard. Whether to remove it is a `revisit`
    on `E256` with this build as trigger, opened by the session holding the queue.
  - `E315` step c's item 6, `body is not a lambda chain`, left with no reachable subject; stated
    by whichever of `E315` c and this element lands second.
  - Sharing a def's computed prefix: `LE29`.
  - A let- or case-headed application over a non-variable argument: today's refusal, the
    subject of the re-pointed rows.
  - The `[[banks/erasure]]` shard on the lowering's arity reader: a `doc-audit`.
- **Follow-on:** `E316` (blocks this build); `E315`; `E310` (labels in step 0's arm names);
  `E322` (Phase 122).
- **Related:** [[arcs/parts/lowering-and-emit-LE57]], [[arcs/lowering-and-emit-arc]],
  [[goals/enforcement]], [[banks/erasure]], `E256`, `E187`, `E188`, `LE61`, `LE60`.

## 6. SPEC audit, 2026-11-18

Verdict PASS. Read against `HEAD` `d38d3e98`, `lib/` unchanged since `ab81cf74`, and the
archive `records/probes/session-5ac3cc62-le57.tar.xz`, `le57a/`.

- **Fixed.** Every design citation sat 12 lines low and now resolves (`:358-386`,
  `:199-204`, `:381` to `:383`, `:386`, `:328-332`, `:112-119`, `:250-260`, `:234-238`). E315's
  Phase 114 rows are `:330-348`. `M9` (`gate-closure-dispatch.chiral:373`) names R24, so six
  Phase 57 red sets are re-pinned. Step 0 runs step 1's `front-load` call with no `etd-keep`, and
  its trace ELF, which is C2, is compared with C1 to set step 1's agreement point. Step 3 names
  `E316`'s judge, so it touches three `prog/` files.
- **The re-check set.** `etd-rw-spine` calls the normaliser only under an annotated lambda head,
  so R2, R3 and R4 fire only inside an R1 rewrite or `etd-def`'s output. `etd-redex?` walks every
  position `etd-rw` rewrites (`t-app`, `t-lam`, `t-let`, `t-ann`'s term, `t-con`, `t-case`), and
  `etd-changed` reads the pass's input. Every global the pass changes is in the set, `L4` among
  them; M2 on `L4` is its falsifier.
- **Self-compile.** C1 is 2,113,912 B with the projectors held out, converged at C1 == C2 == C3.
  With them expanded the compiler's own code is expected to move. Step 0 now measures that
  before step 1 builds, and the build rule stops at C4.
- **Moved rows.** R3, R4 and R17, R24, R28 each read a let-headed refusal that a change
  admitting that form reddens. Phase 27 R1 and R5 stay reddened by no mutant, the shortfall
  `defunc-blame.sh:96-108` already states; step 3 re-measures that header.
- **Phase 123** is free: no `run_phase` above 100 in `run-tests.sh`, and no SPEC or part but
  this one names it; `E325`'s SPEC names no phase yet.
