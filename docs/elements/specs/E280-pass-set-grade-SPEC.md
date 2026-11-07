---
element: E280
slug: pass-set-grade
title: **The pass set as a value, and a grade that builds a compiler from it**
design: arcs/parts/emitted-speed-X4.md
status: draft
updated: 2026-11-07
---

# E280 SPEC: **The pass set as a value, and a grade that builds a compiler from it**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X4.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Code read on the working tree at `810d537e`, with other lanes' uncommitted hunks in
`lib/evidence/*`, `lib/lowering/tal/sys.chiral`, `lib/runtime/proc.chiral`,
`lib/protocol/render.chiral` and `tools/test/run-tests.sh`. None of those hunks touches
a file this element edits except `run-tests.sh`, which step 3 edits by one appended
line staged alone. Every step re-reads its targets before editing, and a cited line
that moved is re-pinned in the commit, not re-decided.

**Order.** Before `E264`, `X10` and `X11`, each of which wires behind the switch
(design §6). Serial, one at a time and never beside, with every element that edits
`compile-back.chiral`, `compile-all.chiral`, `compile-emit.chiral` or
`x64/emit.chiral`: at this run `E259` and `E82` (`compile-back.chiral`, design §6),
`E263` and `E266` (`compile-emit.chiral`'s `emit-elf-m`; `E266`'s SPEC cites
`x64/emit.chiral:8-15` as unchanged, and that citation re-pins after this element
lands), `E262` (`compile-emit.chiral`, as `E266`'s SPEC header lists it).

## 1. Deliverable

- **After this runs:** the pipeline takes its pass set as a value. `compile-all-p ps src
  entry` compiles under the list `ps` of `Pass` constructors, and `compile-all` is
  `compile-all-p shipping-passes`, `shipping-passes` being `(p-fold p-peep)`, so the
  shipping compile reads its blob and nothing else and emits the bytes it emits today.
  `tools/test/pass-set.sh --grade '<names>'` writes a scratch root naming a set as
  constructors, builds it with the promoted compiler to `G4`, and prints three
  readings computed by a native judge: the generation of first agreement, `N passed,
  M failed` per named phase under that compiler beside the phases that cannot see the
  set, and the sample roots whose output differs from the shipping root's agreed
  generation's build. Phase 76 gates the switch and the grade.
- **Chosen shape:** Shape B, the set a value the grading root supplies (design §5,
  `docs/arcs/parts/emitted-speed-X4.md:259-268`), with the twelve dispositions of its
  table (`:270-283`) as written. The control row compares against the shipping root's
  agreed generation built from the same tree (question 4, `:275`), and the judge
  computes every reading while the shell builds and runs (question 6, `:277`;
  `records/author-calls.md:546`).
- **Non-goals:** a pool seat function (question 11); any repair of `dead` (question
  12, `E17`'s); a `(passes …)` or `(regs …)` profile clause (question 1); a run-time
  read of the set by the shipping binary (Shape A); an ordering knob, since each seat
  fixes its order (question 2); merging `emit-with-peep` and `emit-with-param` in
  `emit-core.chiral`, which `E266`'s SPEC re-signs on its own terms. Each is homed in §5.

## 2. What the code forces

### Prior art for the forks this SPEC takes

The design's fork, how the pipeline takes a pass set, has no pinned source: GCC's
`-fdisable-<pass>`, LLVM's `-passes=` and `-opt-bisect-limit`, GHC's `-fno-*` and
GCC's staged bootstrap comparison stay owed research (design `:144-153`), and no
claim below rests on them. This run searched `records/findings.md` for `bootstrap`,
`stage 2`, `stage 3`, `opt-bisect`, `fdisable`, `PassManager` and `-passes`: the
matches are FD rows on location records, attestation and a region-based self-host
(`:257`, `:2752`, `:4748`) and the tree's own fixpoint measurement (`:107`), none on
pass selection or staged comparison. This SPEC takes three smaller forks, each
internal to the tree: whether the front end stops at the first agreement or always
builds to `G4`, where the grading root's set is spliced, and which compiler compiles
the sweep's reference. The first is forced by the judge floor (row below); the other
two follow from the design's question 4. No outside source bears on them.

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the per-TFn seat, `lib/lowering/compile-back.chiral:250-254` | `opt-tfns` maps `(fold t)`, hard-coded | as assumed; its header `:225-249` records the single-pass grades and the `chk-ok` ruling | constrains: the census (row below) needs the seat per TFn, so a per-TFn `opt-tfn ps t` is added, running `fold` when `p-fold` is in `ps` and then `dead` when `p-dead` is, `optimize`'s order (`lib/lowering/upper/optimize.chiral:269`). `opt-tfns ps` maps it. The header is restated, since the seat no longer names `fold` alone |
| the threading, `compile-back.chiral` and `lib/lowering/compile-all.chiral` | 17 call sites and 7 definitions (design `:223-227`) | recounted at this run, 17 call sites: `opt-tfns` 3 (`compile-back.chiral:254`, `:275`, `:394`), `lower-pool` 4 (`:273`, `:275`, `:279`, `:432`), `lower-defs` 1 (`:343`), `probe-arms` 2 (`:391`, `:406`), `probe-disps` 4 (`:402`, `:404`, `:406`, `:438`), `back-program-x` 1 (`compile-all.chiral:39`), `ca-round` 2 (`compile-all.chiral:61`, `:69`); 7 definitions. `lower-pool` already takes 7 arguments and `probe-arms` 10, so both recurse past the six-register tail budget today, and an eighth or eleventh argument changes no call's class | agrees |
| `back-program`, `compile-back.chiral:341-345` | keeps its signature | its one caller outside the file is `prog/e259-region-buffer.prog:150` | agrees: it passes `shipping-passes` to `lower-defs` |
| the emit seat, `lib/lowering/compile-emit.chiral:394` | `emit-elf-m`'s `emit` call takes the set | `emit-elf-m` (`:376`) is called by `ca-round` (`compile-all.chiral:51`) and `emit-elf` (`:415-416`) only; `emit-elf` has no caller in `lib/`, `prog/`, `tools/` or `bin/` | constrains: `emit-elf-m` takes `ps` first, `emit-elf` passes `shipping-passes`, and the call reads `(emit-opt (pass-on? ps (p-peep)) (pass-on? ps (p-param)) image (strs->bytes lits))` |
| the emit entries, `lib/lowering/x64/emit.chiral:6-15` | `emit-truthful` and `emit-param` retire into one entry; `emit` stays (question 10) | `emit-truthful` is `emit-with-peep … rd-truthful`, `emit` is `emit-with-peep … x64-peep`, `emit-param` is `emit-with-param … x64-peep`; `emit-with-peep` and `emit-with-param` (`lib/lowering/mach/emit-core.chiral:570-579`) differ only in `emit-program`'s last argument. `emit`'s other caller is `prog/zero-subject.chiral:99` | constrains: `emit-opt peep rp` is four arms, each a call of `emit-with-peep` or `emit-with-param` with `x64-peep` or `rd-truthful` written as the argument, the forms the file already holds, so no case returns a function value. `emit` is `(emit-opt true false fns lits)`, the same call it makes today. `rd-truthful` stays as the off position |
| the shipping entry, `prog/compiler.prog:15-20` | keeps its call | `(compile-all src "compile-main")` at `:18`, once in the file; `prog/wield.prog:42` and `lib/evidence/test-floor.chiral:144` call `compile-all` | agrees. The grade's root is this file with that one needle replaced, counted and refused unless it occurs once, so the grading root cannot drift from the shipping root by more than the set |
| the set in a root | constructors visible to a root that imports `lowering/compile-all` | `compile-all.chiral:13-15` imports its three modules and roots see their names through it (`prog/wield.prog:12`'s comment) | constrains: `compile-all.chiral` also imports `lowering/passes`, on a line of its own after `:15`, so `registration.sh:80`'s needle `(import "lowering/compile-front")` keeps its one occurrence |
| the census, `prog/optimizer-census.prog:133-141` | calls the per-TFn seat at `shipping-passes` (question 9) | `cen-one` checks `(fold t)` at `:137` and names it again at `:140`; the header `:30-37` explains why it does not call `opt-tfns` and why it excludes `dead`; it imports `optimize` at `:52` for `fold` | constrains: `cen-one` binds `(opt-tfn oc-passes t)` once and checks it; `(def oc-passes (List Pass) shipping-passes)` stands on its own line, the needle the grade replaces in a scratch census root. The header is restated; `diag.sh:250`'s needle `(chk-err (msg Str))` (`:76`) is kept |
| the judge floor | the judge computes the three readings (question 6) | the judge reads files (`gj-read-path`, `lib/evidence/gate-judge.chiral:88`) and runs a built ELF whose stdin is the judge's own, already at EOF (`gj-run`, `:137-167`); it cannot pipe a blob into a child. Byte equality and the fixpoint compare exist as `bytes=?` and `fixpoint=?` (`lib/evidence/ddc.chiral:54`, `:62`), a module importing only `prelude/prelude` | constrains: every build (a generation compiling a blob on stdin) is the front end's, so the front end cannot stop at the first agreement without comparing; it builds every series to `G4`, each generation from the one before, a non-empty check before the next. The judge reads all four, computes the first `k` with `G(k) == G(k+1)`, and reads the sweep and fixture ELFs, which it runs itself with stdin closed |
| the suite under a chosen compiler | phases see `CHIRALITY_COMPILE` (question 7) | `run-tests.sh:48-50` takes it; every phase script reads it into `CC` or compiles through `bin/chirality` (`bin/chirality:21-23`, `:55-59`). `run-tests.sh` selects no phase, so a named phase runs as its script with the variable set | agrees. The default grade runs `run-tests.sh` whole |
| question 8: phases that do not see the graded pipeline | a count, this SPEC's first measurement | read here from every script `run-tests.sh` dispatches (39 `run_phase` lines plus inline Phases 1, 2 and 7), no phase run. **Rows that compile with something other than `CHIRALITY_COMPILE`:** Phase 2 whole, whose test-runner embeds `compile-all` through `evidence/test-floor` (`prog/test-runner.prog:29`, `lib/evidence/test-floor.chiral:38`, `:144`) and so compiles its samples in-process at `shipping-passes`; Phase 24's G5 and G6, which run a compiler built from `prog/compiler.prog` over the `lib/` under test (`tools/test/arity.sh:318-323`, `:332`); Phase 57's R20, compiled by the judge with the promoted binary (`tools/test/closure-dispatch.sh:15-18`). **Rows fixed to another binary by design:** the base-revision compilers of Phases 25, 27, 28 and 57 (`apply-word.sh:146-155` and its twins, `closure-dispatch.sh:89`), and every mutant compiler in the suite, each built from the shipping root over a scratch `lib/`. Every other row compiles through the variable | constrains: three phases have rows that grade nothing about a set, one of them whole. Step 1 re-reads this at its commit and writes it to a data file the grade prints beside its tally, by phase and row |
| the sweep's roots | 24 roots under `prog/samples/*.prog` that need no network, pty or child (design `:101-104`) | 59 files; the design names the criterion and not the list | constrains: step 1 freezes the list by measurement, each root kept when the agreed shipping generation's build runs to an exit twice under 10 s with stdin closed and the two hashes of stdout, stderr and exit agree. `t1_child_ctty.prog` must be in it |
| other gates' needles in these files | not named | `closure-dispatch.sh:144` M6 `(case (=i (exn-count ex2) (exn-count ex))` (`compile-all.chiral:60`); `:149`, `:150`, `:152` M11, M12, M14 (`compile-back.chiral:439`, `:421`, `:425`); `extern-honesty.sh:224-226` m2 (`compile-emit.chiral:380`); `region-buffer.sh:143` MB12 (`compile-emit.chiral:370`); `registration.sh:80` (`compile-all.chiral:13`) | constrains: each of the seven needles stays byte-identical and occurs once after step 2. `ca-round`'s recursion and `back-program-x`'s `probe-disps` call change on lines that hold none of them |
| a root outside `prog/` | the grade writes a scratch root | `chirality_blob_file` resolves a file in no root by its imports (`bin/chirality-resolve.sh:293-294`) | agrees |
| names | `Pass`, `p-fold`, `p-dead`, `p-peep`, `p-param`, `shipping-passes`, `compile-all-p` | none is defined under `lib/` or `prog/`; nor `opt-tfn`, `emit-opt`, `pass-on?`, `pass-tag` | agrees |

- **Constraints carried into §3:** a per-TFn `opt-tfn` beside `opt-tfns`; `emit-elf-m`
  re-signed with `ps` first and `emit-elf` passing `shipping-passes`; `emit-opt` as
  four direct arms; the new import in `compile-all.chiral` on its own line; the census
  on `opt-tfn` through `oc-passes`; the front end builds every series to `G4` and the
  judge computes agreement; the grading root and the scratch census root are each one
  counted needle replaced; the seven foreign needles kept; three phases listed as
  unable to see a set.
- **Refusals:** none. The code admits Shape B.

## 3. Change plan (ordered, commit-sized)

### Step 1: the measurements, before any source changes

- **Target:** new `tools/test/samples/e280/sweep.txt`, new
  `tools/test/samples/e280/ungraded.txt`; a row appended at the end of
  `records/emitted-speed-arc.md`.
- **Change:**
  - The baseline fixpoint: resolve `prog/compiler.prog` under `lib:prog`, build `C1`
    with `bin/chirality-bin` and `C2` to `C4` each from the one before, under `ulimit
    -s unlimited`, a non-empty check before every `cmp`. Record the blob's size and
    sha256 prefix, each generation's, the first agreement, and whether the promoted
    binary is byte-identical to the agreed generation. The blob and the agreed
    generation are kept in the run's scratch for step 2.
  - `sweep.txt`: every `prog/samples/*.prog` compiled by the agreed generation through
    `bin/chirality` with `CHIRALITY_COMPILE` set to it, run twice with stdin from
    `/dev/null` under `timeout 10`, kept when both runs exit and the sha256 of stdout,
    stderr and exit code agree. One repo-relative path per line, sorted. If
    `prog/samples/t1_child_ctty.prog` is not kept, the run stops and reports: the
    calibration subject of design reading 1 (`:122-133`) would be absent.
  - `ungraded.txt`: §2's question-8 reading re-taken at this commit, one line per row
    set, `<phase> <rows> <why>`, the base-revision and mutant rows on lines of their
    own marked `fixed`.
- **Size:** two data files and one record row. S.
- **Build:** no compiler source changes. Step 1 resolves `prog/compiler.prog` before
  and after, checks both blobs non-empty and `cmp`s them equal.

### Step 2: the pass set and its seats

- **Target:** new `lib/lowering/passes.chiral`; `lib/lowering/compile-back.chiral`;
  `lib/lowering/compile-all.chiral`; `lib/lowering/compile-emit.chiral`;
  `lib/lowering/x64/emit.chiral`; `prog/optimizer-census.prog`.
- **Change:**
  - `passes.chiral`, importing `prelude/prelude`: a header naming each constructor's
    seat and that a fifth pass is a fifth constructor; `(data Pass () (p-fold)
    (p-dead) (p-peep) (p-param))`; `pass-tag : Pass -> I64`, exhaustive with no `_`,
    so a new constructor is refused there until it is given a tag; `pass-on? : (List
    Pass) Pass -> Bool` by tag; `shipping-passes : (List Pass)`, `(cons (p-fold) (cons
    (p-peep) nil))`.
  - `compile-back.chiral`: import `lowering/passes`; `opt-tfn : (List Pass) TFn ->
    TFn` as §2 states; `opt-tfns` takes `ps` first and maps `(opt-tfn ps t)`, the text
    `(opt-tfn ps t)` occurring once in the file, which mutant MT needs; `lower-pool`,
    `lower-defs`, `probe-arms`, `probe-disps` and `back-program-x` take `ps` first,
    `declare`s with them; `back-program` passes `shipping-passes`. The header at
    `:225-249` restated: the seat runs what the set names, in `optimize`'s order;
    `shipping-passes` holds `fold` alone at this seat because `dead` failed its grade;
    the single-pass figures were taken by edited builds and are re-taken by
    `tools/test/pass-set.sh --grade`, whose readings `records/emitted-speed-arc.md`
    holds under `E280`; the `chk-ok` paragraph kept whole.
  - `compile-all.chiral`: `(import "lowering/passes")` after `:15`; `ca-round` takes
    `ps` first and passes it to `back-program-x`, to `emit-elf-m` and to its own
    recursion; `compile-all-p : (=> (List Pass) Str Str CAllR)`, `compile-all`'s
    present body with `ps`; `compile-all` is `(compile-all-p shipping-passes src
    entry)`.
  - `compile-emit.chiral`: import `lowering/passes`; `emit-elf-m` takes `ps` first and
    its `emit` call becomes §2's `emit-opt` call, the text `(pass-on? ps (p-peep))`
    occurring once in the file, which mutant MP needs; its comment names the set;
    `emit-elf` passes `shipping-passes`.
  - `x64/emit.chiral`: `emit-truthful` and `emit-param` removed; `emit-opt : (=> Bool
    Bool (List TIFn) (List Bytes) (Pair Bytes (List (Pair Str I64))))`, the peephole
    then residency, four arms; `emit` is `(emit-opt true false fns lits)`; a comment
    naming `rd-truthful` as the peephole's off position and `emit` as the shipping
    wrapper `prog/zero-subject.chiral:99` calls.
  - `optimizer-census.prog`: `oc-passes` as §2 states; `cen-one` binds `ft` to
    `(opt-tfn oc-passes t)` and checks `ft` where it checked `(fold t)` twice; the
    `optimize` import at `:52` dropped if `fold` has no other use in the file; the two
    header paragraphs at `:30-37` restated: it calls the per-TFn seat at
    `oc-passes`, which is `shipping-passes` here and the graded set in a grade's
    scratch copy, and it still keeps both halves of the check itself.
- **Size:** about 110 lines: `passes.chiral` 25, `compile-back` 40 with the header,
  `compile-all` 12, `compile-emit` 8, `x64/emit` 12, the census 10. M. One commit: the
  seats, the set and the census's shared seat are sound only together (design §6).
- **Build:** the BUILD RULE in full ([[working-discipline]]). Emission at
  `shipping-passes` is unchanged, so the first agreement is `C1 == C2` when step 1
  found the promoted binary equal to the tree's agreed generation. When step 1 found
  it behind, the tree's other hunks put the first agreement at `C2 == C3` for that
  reason alone (`docs/definitions/working-discipline.md:36-41`), and the run states
  which case held.
- **Checks before promote, each by `cmp` after a non-empty check:**
  - emission unchanged: step 1's saved blob compiled by step 1's agreed generation and
    by this step's agreed generation, byte-identical; the same for every root in
    `sweep.txt`.
  - the census unchanged: the census root before this step and after, each compiled
    by the promoted binary and run over step 1's saved blob, print identical bytes.
  - each of the seven foreign needles of §2 counted once in its file.
  - the suite beside the saved baseline, every phase as it was.
  Any check that fails stops the run unpromoted with the first differing char and the
  sizes: a change to shipping emission is a defect in this step, not a cost.

### Step 3: Phase 76, the gate and the grade

- **Target:** new `tools/test/pass-set.sh` (the front end, both modes); new
  `prog/gate-pass-set.chiral` (the judge); new
  `tools/test/samples/e280/discard.prog`, `fold.prog`, `peep.prog`, `suite-log.txt`;
  one line of `tools/test/run-tests.sh`; the ledger row (`docs/elements/ledger.md:533`)
  and the roster row (`docs/arcs/emitted-speed-arc.md:330`).
- **Change:**
  - The fixtures: `discard.prog` writes one marker byte through `write-fd` bound to
    `_` and returns 7, the shape of `prog/samples/t1_child_ctty.prog:24`, with no
    device opened; `fold.prog` returns `(- (* 6 8) 6)` through one helper, so the
    folder has two constant operands to fold; `peep.prog` returns 41 through a let
    chain of three bindings. `suite-log.txt` is three phases of a `run-tests.sh` log,
    Phases 1, 24 and 57, cut from the saved suite baseline, their tallies pinned in
    the judge.
  - The front end. A set is named by its constructors, `p-` names only, each checked
    against `^p-[a-z]+$` before it is spliced, and written as nested `cons` cells;
    the empty name list is `nil`. `series <set> <lib>` writes the grading root
    (`prog/compiler.prog` with `(compile-all src "compile-main")` replaced by
    `(compile-all-p <list> src "compile-main")`, refused unless the needle occurs
    once), resolves it over `<lib>:<repo>/prog`, and builds `G1` with the promoted
    binary and `G2` to `G4` each from the one before, under `ulimit -s unlimited`,
    each non-empty before the next; the shipping series is the same over the
    unchanged root. `fx <compiler> <root>` compiles one root through `bin/chirality`
    with `CHIRALITY_COMPILE` set to the compiler, the one line mutant MC edits. It
    compares nothing and runs no subject: each verdict is the judge's
    (`records/author-calls.md:546`), and every deadline is the judge's, through
    `gj-run` (`:547`).
  - **Gate mode** (no argument, the phase): five base series, `C` the shipping root and
    `S`, `D`, `N`, `F` the grading root at `shipping-passes`, `(p-dead)`, `nil` and
    `(p-fold)`; `S4` and `F4` each compiling `prog/compiler.prog`'s blob once; the
    three fixtures through `C4`, `S4`, `D4`, `N4` and `F4`; every `sweep.txt` root
    through `C4`, `S4` and `D4`; then the mutants of §4, each over its own scratch
    copy with one edit refused unless its needle occurs once, as
    `tools/test/linear-record.sh`'s `edit` does. The judge last, built by `judge_build`
    (`tools/test/judge.sh:54`), its inputs as lines on stdin.
  - **Grade mode** (`--grade '<names>' [<phase> …]`): the shipping series and the
    set's series; every `sweep.txt` root through both `G4`s; the named phases, each its
    script from its `run_phase` line run with `CHIRALITY_COMPILE` set to the set's
    `G4`, or `run-tests.sh` whole when none is named, each log kept; the census root
    with `(def oc-passes (List Pass) shipping-passes)` replaced by the set, compiled
    by `C4` and run over the compiler blob, its output kept; then the judge in grade
    mode. A misspelt constructor stops at `G1`'s build, and the grade prints the
    compiler's refusal.
  - The judge imports `prelude/prelude`, `prelude/string`, `ports/stdio`,
    `evidence/gate-judge` and `evidence/ddc`, and no `lowering/` module, so its closure
    holds nothing it judges (`records/author-calls.md:545-546`). In gate mode it reads
    the rows of §4 and each mutant's predicted red set, as Phase 61's judge does. In
    grade mode it prints `agreement G<k>` or `agreement none by G4` for each series;
    one `phase <n>: N passed, M failed` line per phase section of each log, read off
    its `=== Phase` header and the last tally line before the next; every
    `ungraded.txt` line verbatim; `differs <root>` for each sweep root whose stdout,
    stderr or exit under the set's `G4` build differs from the shipping `C4` build's,
    each run through `gj-run` under a 10 s deadline; and the census output verbatim.
    Grade mode exits 0 with its readings, 1 on a missing input, and 99 for a host stop.
  - `run_phase 76 "the pass set and its grade (E280)"   pass-set.sh` after the last
    `run_phase` line, staged by itself, as the working tree holds other edits to that
    file. Ledger and roster rows to `built`, the phase named.
- **Size:** front end about 170 lines, judge about 220, fixtures and the log 40. M.
- **Build:** no compiler source changes. The step checks that none of its files is in
  `prog/compiler.prog`'s closure by resolving the blob before and after and `cmp`ing
  the two, and leaves step 2's promoted binary in place.
- **Measurement:** the phase's wall time, best of two, written to
  `records/emitted-speed-arc.md` beside step 1's row. The design costs a series at 9
  to 14 s to `G3` (`:114-118`); this phase builds 27 compiler generations and about
  120 small compiles, about 2.5 to 3.5 min at that rate, which MO54's per-phase suite
  measurement weighs before the line registers (design §6 order). If MO54 has not
  read when this step lands, the line is staged and the step reports the time.

### Step 4: the header's grades, re-taken by the tool

- **Target:** rows appended at the end of `records/emitted-speed-arc.md`.
- **Change:** `tools/test/pass-set.sh --grade 'p-fold'` and `--grade 'p-dead'`, each
  over the whole suite, one at a time; each reading recorded beside the header's
  figures it replaces (`compile-back.chiral:229-236` as it stood before step 2),
  with the commit, the host and the wall time. A `p-dead` reading whose sweep does not
  name `t1_child_ctty` contradicts design reading 1 and is reported as a revisit
  trigger on the design.
- **Size:** two record rows. S.
- **Build:** nothing under `lib/` or `prog/` changes.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only
> edit counts.

## 4. Conformance gate

- **Baseline:** Phase 76 does not exist; no SPEC, arc, record or queue entry names 76
  at this run (`grep` over `docs/`, `records/`, `.planning/`, `tools/test/`).
  `run-tests.sh` registers up to 61 (`:416`); 62 to 75 are claimed by the SPECs of
  `E262`, `E82`, `E260`, `E263`, `E266`, `E269` to `E278`. The header's grades were
  taken by editing the pipeline (`compile-back.chiral:229-236`,
  `docs/arcs/emitted-speed-arc.md:140`), and design probe `d1` measured `dead` alone
  at `G2 == G3 == G4`, 2,023,800 B, with `t1_child_ctty` writing nothing where the
  shipping build writes `X` (design `:352-361`).
- **Expected:** Phase 76 green, every row `ok`, each mutant reading its predicted red
  set.
  - **R1, the control:** `C` and `S` each agree by `G4`, and `S4` compiling
    `prog/compiler.prog`'s blob writes bytes identical to `C4`, both non-empty. This is
    design question 4's row, against the shipping root's agreed generation from the
    same tree and never `bin/chirality-bin`.
  - **R2, `dead` convicted on a fixture:** `discard.prog` built by `C4` writes its
    marker and exits 7; built by `D4` it writes nothing and exits 7.
  - **R3, the per-TFn seat follows the set:** `fold.prog`'s ELF from `N4` differs from
    `F4`'s, and both exit 42.
  - **R4, the emit seat follows the set:** `peep.prog`'s ELF from `F4` differs from
    `S4`'s, and both exit 41.
  - **R5, the grade's readings on `dead`:** `D` agrees by `G4`, and the sweep under
    `D4` names `prog/samples/t1_child_ctty.prog` among the roots that differ from
    `C4`'s builds. Design reading 1 as a row: the fixpoint passes and the sweep
    convicts.
  - **R6, the sweep's negative control:** the sweep under `S4` names no root.
  - **R7, the tally reading:** `suite-log.txt` read in grade mode gives the three
    pinned `N passed, M failed` lines, one per phase.
- **Named phase:** Phase 76, `tools/test/pass-set.sh`, judged by
  `prog/gate-pass-set.chiral`. The fresh scaffolds of `E279`, `E281` and `E282` name no
  phase yet; a session that registers one of them first moves this number to the next
  free one by the rule at `run-tests.sh:357-359`.
- **Mutants, each run:**
  - MT, `opt-tfns`'s `(opt-tfn ps t)` made `(opt-tfn shipping-passes t)`, the per-TFn
    seat ignoring the set: `D` and `N` rebuilt over its scratch `lib/` to `G1`, which
    already runs the mutant's pipeline; the fixtures and the sweep through them. Red
    {R2, R3, R5}.
  - MP, `emit-elf-m`'s `(pass-on? ps (p-peep))` made `(pass-on? shipping-passes
    (p-peep))`, the emit seat ignoring `p-peep`: `F` rebuilt to `G1`. Red {R4}.
  - MC, the front end's `fx` with `CHIRALITY_COMPILE` set empty, in a scratch copy of
    `pass-set.sh`: the fixtures compiled again through it, every one by
    `bin/chirality-bin`. Red {R2, R3, R4}. The design named R2 alone (`:306`); R3 and
    R4 read through the same seam.
  - MR, R1 read with `F4`'s compile of the compiler blob in place of `S4`'s, the
    grading root built at a set other than the one it is compared as. Red {R1}.
  - ML, `suite-log.txt` in a scratch copy with Phase 24's tally line moved under Phase
    57's header. Red {R7}.
  - MJ, the judge rebuilt over a scratch `prog/` with its sweep comparison negated.
    Red {R5, R6}.
  - Each red set is predicted in the judge and compared.
- **Beside the phase:** every other phase green beside the saved baseline.
- **Done when:** Phase 76 is green with MT, MP, MC, MR, ML and MJ each reading its
  predicted red set, step 2's promoted binary came out of a build that reached its
  stated first agreement with every check of step 2 passing, and steps 1, 3 and 4's
  rows are in `records/emitted-speed-arc.md`.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The pool seat function; the first pool pass to build writes it, `E264` first
    (design question 11).
  - `dead`'s repair, `E17`'s remaining work (question 12).
  - A `(passes …)` or `(regs …)` profile clause; the `(regs …)` decision stays the
    author's (`docs/benchmarks/OPTIMIZATIONS-TODO.md:90`, `:96-97`), and a ruled clause
    would be a second producer of the same `Pass` list (question 1).
  - `emit-with-peep` and `emit-with-param` stay two definitions in `emit-core.chiral`;
    `E266`'s SPEC re-signs both.
  - `tools/test/opt-census.sh` pins census figures against the live compiler blob,
    which every compiler change moves; its re-pin stays with that unregistered gate.
    The census root now reads the shared seat, and the grade re-runs it at a set.
  - `ungraded.txt` is data step 1 measured, and no row witnesses that it stays true
    when a phase script changes; the verification bank's next revisit owns the shard
    (design §2 bank note).
  - Phase 2, Phase 24's G5 and G6 and Phase 57's R20 grade nothing about a set; each is
    listed by the grade and left as it is.
  - The owed research of design §2 (`:148-153`), a `research` run for the queue.
- **Follow-on:** `E264` (`emitted-speed/X3`), `emitted-speed/X10` and
  `emitted-speed/X11`, each graded through this switch before it joins
  `shipping-passes`.
- **Related:** [[arcs/parts/emitted-speed-X4]], [[arcs/parts/emitted-speed-X3]],
  [[arcs/parts/emitted-speed-X10]], [[arcs/parts/emitted-speed-X11]],
  [[banks/verification]], `docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md`,
  `records/findings.md` FD-55; `E17`, `E82`, `E259`, `E263`, `E264`, `E266`.
