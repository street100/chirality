---
element: E284
slug: op-roundtrip
title: **The operation sets agree, and a phase checks it**
design: arcs/parts/emitted-speed-X9.md
status: audited
updated: 2026-11-08
---

# E284 SPEC: **The operation sets agree, and a phase checks it**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X9.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** Phase 79 builds a probe from the `lib/` under test, runs it
  over a prelude-only subject through `compile-front`, and a native judge reads the
  probe's lines and holds R0 to R4: the probe builds and prints; the constructors
  of `Op` equal in number the externs `op-parse` accepts; each accepted extern
  round-trips through `op-name`; each takes two `I64` and returns `Bool` exactly
  when `op-cmp?` holds of its answer; every constructor is nullary. Eight mutants
  each turn the phase red on a pinned set. On today's tree the phase reads 16
  constructors, 16 accepted externs, 16 round trips, 13 `I64` and 3 `Bool` returns.
- **Chosen shape:** Shape B, the compiler's structures read by a probe that
  asserts nothing, beside a judge on `E208`'s floor that imports nothing from
  `lowering/` (design §5, "Chosen", `docs/arcs/parts/emitted-speed-X9.md:254-260`),
  with the gate of design §5 (`:262-290`) and the dispositions of its questions 1
  to 12 (`:291-304`).
- **Non-goals:** no `lib/` line moves, so `op-parse` stays sixteen hand pairs
  (Shape C is rejected, design §4); no row for `op-bytes` against `Op`, which the
  kernel's exhaustiveness check holds and MU4 pins (design question 3); the
  clobber table (`lib/lowering/x64/mach.chiral:1463-1484`, design question 7);
  `E247`'s fielded `op-bits` (design question 6); `tools/test/opt-census.sh`,
  which stays as it is (§5).

## 2. What the code forces

Read 2026-11-08 against the working tree. `lib/prelude/prelude.chiral`,
`lib/lowering/tal/erase.chiral`, `lib/lowering/x64/mach.chiral`,
`lib/lowering/compile-front.chiral` and `lib/lowering/lowspec.chiral` carry no
working-tree edit (the session's `git status` at start); `tools/test/run-tests.sh`
and `lib/evidence/gate-judge.chiral` carry other lanes' working-tree edits, and
their line numbers below are the working tree's. `bin/chirality-bin` is the
binary design §7 names, sha256 prefix `17a6769dc042`.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| what the probe reads, `FR`, `lib/lowering/compile-front.chiral:456-458`; `compile-front` at `:521` | `fr-ok defs datas prims ports dsk`, `NData` and `NPrim` (design §2) | `(fr-ok (defs (List NDef)) (datas (List NData)) (prims (List NPrim)) (ports (Maybe (List Str))) (dsk (List SkRec)))` and `(fr-err (msg Str))`; `compile-front` is `(-> Str Str FR)`, the second argument the entry name | agrees. The probe prints `front-error <msg>` on `fr-err`, and R0 reads its absence |
| the extern list, `prim->n` and `prims->n`, `:463-474` | an extern whose type does not lower is dropped | a prim whose parameter or return type does not lower is skipped by `prims->n` (`:472-474`) | agrees. A dropped `I64` extern lowers R1's right side, so R1 convicts it |
| the types, `NTalTy`, `lib/lowering/lowspec.chiral:30-33`; `NPrim` `:67`; `NDCtor`, `NData` `:69-70` | `nt-i64` told from `nt-data "Bool"` | five arms: `nt-i64`, `nt-str`, `nt-bytes`, `nt-word`, `(nt-data (dn Str) (targs (List NTalTy)))`; `(nprim (name Str) (params (List NTalTy)) (ret NTalTy))`; `(ndctor (cn Str) (ftys (List NTalTy)))` | constrains: the probe's type printer is exhaustive over the five arms, so a sixth fails the probe's build and reddens R0 at the base, closed |
| the round trip's two halves, `op-parse` at `lib/lowering/tal/erase.chiral:90-108`, `op-name` at `lib/prelude/prelude.chiral:44-51`, `op-cmp?` at `:54-55` | callable from the probe | all three are top-level defs; `op-parse` answers `(Maybe Op)` | agrees: the probe imports `lowering/tal/erase` |
| MU4's purpose, design §3 item 1 (`:168-172`) and question 3 (`:295`) | MU4, `(op-rotl)` in the sum alone, pins `op-bytes`'s exhaustiveness, "so a wildcard arm added later to `op-bytes` changes that mutant's red set" | the prelude loads first, and `op-name` (`prelude.chiral:47-51`) has no wildcard, so the sum-only edit is refused at `op-name` whatever `op-bytes` holds. Measured below (W4): the sum-only edit with a wildcard arm added to `op-bytes` is still refused, `load: non-exhaustive case`. `op-bytes` (`mach.chiral:355`) loads before `bini-body` (`:987`) | constrains: MU4's edit arms `(op-rotl)` in `op-name` and `bini-body` and leaves `op-bytes` without one, so the refusal it pins is `op-bytes`'s. Measured (N4): refused, `load: non-exhaustive case`; with a wildcard added to `op-bytes` (N4W) it builds and reads R1 red, 17 against 16. Its red set stays R0 |
| `op-bytes` in the probe's closure | probe b imports `lowering/x64/mach` and prints `op-bytes`' length (design §2, `:125-131`) | the kernel judges `op-bytes` and `bini-body` only when `lowering/x64/mach` is in the probe's blob | constrains: the probe imports `lowering/x64/mach` and keeps probe b's `bytes` column, which the judge does not read |
| R4's mutant | design §5's seven mutants (`:283-289`) | MU1 to MU7 redden R0 to R3 and none reddens R4 (design §7, `:368-377`). The run-the-mutant rule, [[banks/verification]] Shard 7 (`docs/banks/verification.md:260`), leaves a row no mutant turns red unmeasured | constrains: MU8, a fielded `(op-bits (w I64))` wired through every place a nullary constructor is (the sum, `op-name`, `op-bytes`, `bini-body`, an `op-parse` arm answering `(op-bits 0)`, and an extern `bits`). Measured below: R4 alone red, 17 constructors against 17 accepted externs. The design's audit measured the unwired `(op-bits (w I64))` at R1 and R4 (`:377`); MU8 shows R4 convicts what R1, R2 and R3 pass. The catalog's "seven mutants" reads eight at step 3 |
| the probe's input, `lib/evidence/gate-judge.chiral:137-139` | the probe reads the subject on stdin (probe b) | a `gj-run` child "inherits the judge's stdin, already read to EOF" | constrains: the probe runs as `/bin/sh -c 'exec "$0" <"$1"' <elf> <subject-blob>`, so its exit, stdout and stderr are its own (`prog/gate-linear-record.chiral:18-20`'s form) |
| the probe's build | built by `$CC` from the `lib/` under test (design §4 Shape B) | `prog/gate-closure-dispatch.chiral:16-27` compiles a probe resolved over a scratch `lib/` with `cc`, as `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"' <cc> <blob> <out>` (`:101-104`), the exit and stderr the compiler's | agrees: the judge compiles each leg's probe blob with `cc`; no mutant compiler is built, since every mutant edits sources the probe's blob carries |
| the subject | a prelude-only subject (design §5) | the externs the probe judges come from the subject's prelude, and `op-parse`, `op-name` and `op-cmp?` from the probe's own blob | constrains: each leg resolves the probe and the subject over the same `lib/`, so MU1 and MU5 reach both |
| the gate's form, `records/author-calls.md:546`, `:545`, `:698` | native judge, a raw entry module, closure free of what it judges (design questions 1 and 4) | the floor imports `prelude/prelude` (`lib/evidence/gate-judge.chiral:28`), which defines `Op`, `op-name` and `op-cmp?` | constrains: the judge's source names none of `op-name`, `op-parse`, `op-cmp?` or `op-bytes` outside comments, and imports no `lowering/` module; step 2 checks both by grep |
| the dispatch witness, `prog/gate-registration.chiral:25-47` | none | G2 wants every `tools/test/*.sh` dispatched or declared out; G7 wants every judge named by a `judge_build` call in a run-set script; G9 lists every non-front-end script in the census; C2 bounds the judge's closure to `prelude/*` and `ports/*` where it meets the compiler's | agrees: `op-agree.sh` is dispatched and calls `judge_build` on the judge, so it is a judge front end and needs no census entry; the probe imports no floor module, and `tools/test/samples/e284/` holds no top-level `prog/*.prog` |
| the probe's location, Phase 44's live set, `tools/test/user-refusal.sh:62` | `tools/test/samples/e<NN>/` (design §6 ledger row) | Phase 44 globs `tools/test/samples/*.prog` and `*.chiral` at depth one; Phase 12's reject group selects `*_reject_*` | agrees: `tools/test/samples/e284/op-probe.prog` and `subject.prog` are read by neither, as `tools/test/samples/e259/`'s roots are not |
| the phase number, `tools/test/run-tests.sh:357-359`, `:416` | the first free at SPEC time (design question 2) | `run_phase` lines reach 61 (`:416`). SPECs under `docs/elements/specs/` claim every number from 62 to 78, 77 by `E279` and 78 by `E283` (`E283-closed-frame-SPEC.md:27`), and 80 by `E84` and `E07`; no SPEC but this one claims 79 (audit re-read, 2026-11-08) | constrains: Phase 79, the first number that collides with nothing; step 0 re-takes the number |
| the mutant needles | design §5's edits | each needle below occurs once in its file (`grep -cF`, 2026-11-08), and the design audit's scratch copies differ from the live files by exactly those edits (`diff`) | agrees |
| `E247` step 2 | DEFERRED, the second to land owes the extension (design question 6, `:298`) | `E247` is at `design` in the ledger (`docs/elements/ledger.md:500`), its SPEC audited and unbuilt; its step 2 appends `((op-bits o w) …)` to `op-name` and a final arm to `op-parse` (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:153-177`), which moves the `Op` and `op-name` needles of MU3, MU4 and MU8 | constrains: step 0 stops if `op-bits` is in the sum, since the extension question 6 gives this element in that case is not specified here |

**Probes, run 2026-11-08** from scratch copies of the live `lib/` outside the tree, one edit set each, with the design audit's probe
(probe b plus an `op-cmp?` column, design §7 `:360-366`) built by
`bin/chirality-bin` and its lines read by the audit's awk transcription of R0 to
R4, which tests the rows' arithmetic and not a judge.

| label | edit | build | read |
|---|---|---|---|
| base | none | exit 0, 827,768 B | 16 ctors, 35 externs, 16 parsed, 13 `I64`, 3 `Bool`; red none |
| W4 | design's MU4, plus `(_ x-shl-cl)` after `op-bytes`' last arm | exit 1, `load: non-exhaustive case` | refused at `op-name` |
| N4 | MU4 as specced below | exit 1, `load: non-exhaustive case` | R0 |
| N4W | N4 plus `(_ x-shl-cl)` after `op-bytes`' last arm | exit 0, 827,768 B | 17 ctors, 16 parsed; R1 |
| MU8 | as specced below | exit 0, 831,864 B | 17 ctors, 36 externs, 17 parsed, 14 `I64`, 3 `Bool`; R4 |

- **Constraints carried into §3:** the probe imports `lowering/x64/mach`; its type
  printer is exhaustive over `NTalTy`; it prints `front-error` on `fr-err`; it
  reads the subject on stdin through a `/bin/sh` child; the probe and the subject
  resolve over the same `lib/`; MU4's edit arms `op-name` and `bini-body`; MU8
  is added for R4; the judge names no `Op` function and imports no `lowering/`
  module; Phase 79; step 0 stops on a landed `op-bits`.
- **Refusals:** none. Every target admits Shape B.

### Prior art

FD-24 (`records/findings.md:296`) pins how published compilers keep an opcode
enumeration and its names agreeing, and the design's grep missed it, searching
for `TableGen`, `X-macro` and `.def file` (design §4, `:240-247`). Its item 4(a)
(`:307`): LLVM's `Instruction.def` is one table, and both directions of the C
API's opcode mapping include it, LLVMCOREC:1796 "#define HANDLE_INST(num, opc, clas) case num: return LLVM##opc;",
so a new row fails to compile at the mapping. GCC's `tree.def`, pinned by FD-24 for another
claim (item 5, `:312`), holds a code and its spelling in one row, GCCTREEDEF:41 "DEFTREECODE (ERROR_MARK, "error_mark", tcc_exceptional, 0)".
LLVM keeps the enum and the string side in agreement by generating each from one
table; that GCC expands the same rows into its enum and its name table is read
off the row's shape, and the expanding sites are not pinned. This tree has no build-time generation step (design §4, `:240-243`), and
Shape C, its runtime stand-in, was rejected. FD-24 item 9 (`:320`) sorts mirrors
three ways: inside one module, checked by exhaustiveness; across a boundary with
one table read from both sides, checked by generation; otherwise unchecked. `Op`
against `op-name`, `op-bytes` and `bini-body` is the first kind, held by the
kernel. `op-parse`'s literals against `op-name`'s are the third, and this gate
checks that pair by running both over the compiler's own values. FD-24 item 7
(`:316`) finds no surveyed system checking a mirror by a separate run; LLVM
checks the mapping by construction. Queries run: `grep -nE 'TableGen|X-macro|\.def file|opcode|Instruction\.def'`
over `records/findings.md`, which found FD-24 and the pins `LLVMINSTDEF`,
`LLVMCOREC` and `GCCTREEDEF` under `.planning/sources/`. **Pinned since at FD-171**
(`records/findings.md:5484`): LLVM's TableGen expands the enum and the name table
from one `.td` list and fails the build on a missing `Inst` field or a decoder
conflict, while a missing encoding is a run-time fatal error; GCC's `tree.def` and
`rtl.def` rows expand into every table with one shared name table. Neither checks a
constructor that is defined and never encoded, which is this gate's row R4; the
generated-table question (design question 10) stays the later form for this tree.

## 3. Change plan (ordered, commit-sized)

> No step touches the compiler. `prog/gate-op-agree.chiral` sits under `prog/`
> but outside `prog/compiler.prog`'s import closure, which is what the compiler's
> blob holds, so it is "not the compiler" and has no ceremony
> (`docs/definitions/working-discipline.md:72`). Step 0 and step 2 each resolve
> the compiler's blob and `cmp` the two, a non-empty check first, which proves no
> compiler line moved; `bin/chirality-bin` is not rebuilt.

### Step 0: the preconditions and the baseline
- **Target:** none in the tree.
- **Check:**
  - Re-take §2's sites: `FR` and `compile-front` (`compile-front.chiral:456-458`,
    `:521`), `NTalTy`'s five arms, `op-parse`, `op-name` and `op-cmp?`; each
    mutant needle of §4 occurring once in its file.
  - If `op-bits` (or any fielded constructor) is in `Op`, stop and report: `E247`
    has landed first and design question 6 hands this SPEC an extension it does
    not specify, a `revisit` of this SPEC with that landing as the trigger.
  - Re-take the phase: `run_phase` lines in `run-tests.sh` and `grep -rnE '[Pp]hase 79'`
    over `docs`, `records`, `tools` and `.planning`. If another element has
    registered or claimed 79, take the next number free in all four and use it
    wherever this file says 79.
  - Save the `gate-check` baseline at the base commit.
  - Resolve the compiler's blob,
    `chirality_blob_file "lib:prog" prog/compiler.prog`, into the scratchpad.
- **Size:** 0 lines.

### Step 1: the probe and its subject
- **Targets and change:**
  - `tools/test/samples/e284/op-probe.prog`, about 70 lines: a header stating that
    it asserts nothing (`prog/optimizer-census.prog:24-28`'s rule) and naming its
    judge; imports `prelude/prelude`, `lowering/lowspec`, `lowering/compile-front`,
    `lowering/tal/erase`, `lowering/x64/mach`, `ports/stdio`, `ports/fd`; reads
    stdin to EOF, calls `(compile-front src "compile-main")`, and prints, one line
    each:
    ```
    ctor <cn> <field-count>                 for each NDCtor of the NData named Op
    extern <name> none                      for each NPrim op-parse refuses
    extern <name> parse <op-name> cmp <0|1> args <t,...> ret <t> bytes <n>
                                            for each NPrim op-parse accepts
    front-error <msg>                       on fr-err, and nothing else
    ```
    A type prints as `i64`, `str`, `bytes`, `word` or its data name, by a `case`
    over all five `NTalTy` arms with no wildcard; `args` joins with commas and
    prints `-` for none; `bytes` is `(blen (op-bytes o))`. It exits 0 in every
    branch. The design audit's probe (design §7, `:360-366`, kept outside the tree)
    is the measured ancestor; this one drops its trailing comma in the signature
    and splits `sig` into `args` and `ret`.
  - `tools/test/samples/e284/subject.prog`, two lines:
    `(import "prelude/prelude")` and `(def compile-main (=> I64 I64) (lam (n) 0))`.
- **Builds:** none in the tree.
- **Check:** resolve both over `lib:prog`, build the probe with `bin/chirality-bin`
  under `ulimit -s unlimited`, run it on the subject's blob: exit 0, 16 `ctor`
  lines each at 0 fields, 35 `extern` lines, 16 with `parse` and each with its
  `op-name` equal to its name, the three `cmp 1` lines `=i`, `<i`, `<=i` at
  `args i64,i64 ret Bool`, the other thirteen at `args i64,i64 ret i64`.
- **Size:** S, about 72 lines over 2 files. Commit 1.

### Step 2: Phase 79
- **Targets and change:**
  - `tools/test/op-agree.sh`, the front end, about 110 lines, after
    `tools/test/zero-contract.sh`: a header saying it builds and judges nothing;
    `CC` from `CHIRALITY_COMPILE` or `bin/chirality-bin`; `. judge.sh`;
    `export CHIRALITY_NO_CACHE=1` (`zero-contract.sh:38`); the `edit` function of
    `zero-contract.sh:50-58`, which refuses a needle matched other than once or an
    edit that changed nothing and marks the file refused. For the base and for each
    mutant of §4: a scratch copy of `lib/` (`cp -a`), the mutant's edits, the probe
    and the subject each resolved over that copy with
    `chirality_blob_file "<lib>:$REPO/prog"`, a failed resolve leaving an empty
    blob. For a mutant it writes the base copies of the files it edited,
    concatenated in the order of §4, to `<label>.base`, the edited copies to
    `<label>.src`, and empties `<label>.src` if any edit was refused. It writes the
    judge's lines, builds the judge with
    `judge_build "$REPO/prog/gate-op-agree.chiral" gate-op-agree-main "$S/judge"`,
    and runs it last under `ulimit -s unlimited`. No `timeout` and no stderr file:
    every deadline is the judge's.
    ```
    cc <path>                                   the compiler under test
    tmp <dir>                                   where each probe ELF is written
    leg base <probe-blob> <subject-blob>
    mut <label> <base-src> <mut-src> <probe-blob> <subject-blob>   MU1 to MU8, in order
    ```
  - `prog/gate-op-agree.chiral`, the judge, about 230 lines, entry
    `gate-op-agree-main`, a raw entry module (`records/author-calls.md:698`)
    importing `prelude/prelude`, `prelude/list`, `prelude/string`, `ports/ports`,
    `runtime/proc`, `evidence/expect` and `evidence/gate-judge`, declaring no
    extern and no porttype, and naming no `Op` function outside comments. Per leg
    it compiles the probe blob with `cc` as a child (§2's closure-dispatch form,
    deadline 120,000 ms), runs the ELF on the subject blob as a child (§2's
    `exec` form, deadline 20,000 ms), splits stdout into lines and evaluates R0
    to R4 of §4 from them alone. When R0 is red, R1 to R4 are not evaluated. MU4's
    pin is R0 with the probe build's stderr holding `non-exhaustive case`, and
    the judge checks both, so a build refused for another cause misses the pin. The
    base leg prints each row in the suite's form; each mutant prints one line with
    its red set against its pin, and a mutant whose set misses its pin prints each
    red row's observation beneath it (`prog/gate-closure-dispatch.chiral:43-46`).
    It ends with `gj-tally "op-agree"`.
  - `tools/test/run-tests.sh`: after the last `run_phase` line numbered below 79,
    `run_phase 79 "the operation sets agree (E284)" op-agree.sh`.
- **Builds:** the judge by the promoted binary through `judge_build`; nine probe
  builds by `$CC` (base, MU1 to MU8, MU4 refused at load). No compiler build.
- **Check:** Phase 79 green, `op-agree: 14 passed, 0 failed`, every mutant's red
  set as §4 pins it or reported with each red row's observation before it is
  pinned; the registration witness green; `grep -nE 'op-name|op-parse|op-cmp\?|op-bytes|lowering/'`
  over the judge's non-comment lines finds nothing; the compiler's blob resolved
  again and byte-identical to step 0's, both non-empty; the suite matches step 0's
  baseline elsewhere.
- **Size:** M, about 340 lines over 2 new files and 1 dispatch line. Commit 2.

### Step 3: the tree reads the change
- **Target:** `docs/elements/ledger.md:537` to `built`, its `e<NN>` read `e284`,
  its check naming eight mutants, MU8 at R4 alone; the roster row
  `emitted-speed/X9` (`docs/arcs/emitted-speed-arc.md:335`) to `built`; the
  catalog row (`docs/elements/catalog.md:715`) "seven mutants" to "eight"; a row
  appended at the end of `records/emitted-speed-arc.md` with Phase 79's counts,
  the probe's build time and ELF size, and the phase's wall time, which design §7
  left unmeasured (`:403-405`).
- **Size:** S, docs only. Commit 3.

**Totals:** three commits, no promotion. About 415 lines over 5 new files and 1
dispatch line, against design §6's five files and 400 lines; MU8 is the growth.

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved at step 0. `tools/test/op-agree.sh`,
  `prog/gate-op-agree.chiral` and `tools/test/samples/e284/` absent; no phase 79.
- **Expected:** Phase 79 green on one line, `op-agree: 14 passed, 0 failed`: the
  five rows on the base leg, M0, and MU1 to MU8 each on its pinned set. Every other
  phase as the baseline, and the registration witness green.
- **Named phase:** 79, `run_phase 79 "the operation sets agree (E284)" op-agree.sh`.
- **Form:** every verdict is a row of `prog/gate-op-agree.chiral`, built by the
  promoted binary and run as the front end's last command
  (`records/author-calls.md:546`). Every expected value is read off the probe's
  lines, so no list of operations appears in the judge (design §5, `:264-265`).

| row | holds when | base |
|---|---|---|
| R0 | the probe blob compiles with `cc` at exit 0 to a non-empty ELF, the ELF runs on the subject blob at exit 0, and its stdout holds at least one `ctor` line, at least one `extern` line and no `front-error` line | holds |
| R1 | the `ctor` lines equal in number the `extern … parse` lines | 16 and 16 |
| R2 | on every `extern … parse` line, the `op-name` field equals the extern's name | 16 of 16 |
| R3 | on every `extern … parse` line, `args` is `i64,i64`, and `ret` is `Bool` when `cmp` is 1 and `i64` when it is 0 | 13 `i64`, 3 `Bool` |
| R4 | every `ctor` line reads 0 fields; a fielded one fails naming the constructor and `E247` | 16 of 16 |
| M0 | the eight mutant labels are each handed in once, in order, each with a non-empty source differing from its base | eight |

R1 with R2 is exact while R4 holds (design §5, `:275-279`): R2 makes the accepted
externs map one to one into `Op`, R1 makes the map onto by count, and R4 keeps
every value of `Op` a constructor.

**The mutants.** Each is a scratch `lib/` with the edits below, each needle
matched once (`grep -cF`, 2026-11-08). The probe and subject resolve over it and
the judge runs every row. A mutant's red set is the set of rows red on its leg,
pinned whole; an empty set fails.

| mutant | what it breaks | edits, needle to replacement | pinned red set | measured |
|---|---|---|---|---|
| MU1 | an `I64` extern missing | `prelude.chiral`: `(extern mulhu (-> I64 I64 I64))` to nothing | R1 (16 against 15) | audit, design §7 |
| MU2 | a crossed `op-parse` arm | `erase.chiral`: `(true (some (op-bor)))` to `(true (some (op-bxor)))` | R2 | audit |
| MU3 | a constructor no surface name reaches, the defect `E189` closed | `prelude.chiral`: `(op-bor) (op-bxor) (op-shl))` to `(op-bor) (op-bxor) (op-shl) (op-rotl))`; `((op-shl) "shl"))))` to `((op-shl) "shl") ((op-rotl) "rotl"))))`. `mach.chiral`: `((op-shl)   x-shl-cl))))` to `((op-shl)   x-shl-cl) ((op-rotl) x-shl-cl))))`; `((op-mulhi) (bcat (x-mov-rcx-imm imm) (op-bytes op))))))` to `((op-mulhi) (bcat (x-mov-rcx-imm imm) (op-bytes op))) ((op-rotl) (bcat (x-mov-rcx-imm imm) (op-bytes op))))))` | R1 (17 against 16) | audit |
| MU4 | `op-bytes`' exhaustiveness, the kernel's check (design question 3) | MU3's two `prelude.chiral` edits and its `bini-body` edit; `op-bytes` untouched | R0, the build's stderr holding `non-exhaustive case` | this run, N4; N4W shows a wildcard in `op-bytes` moving it to R1 |
| MU5 | a non-compare extern returning `Bool` | `prelude.chiral`: `(extern mulhu (-> I64 I64 I64))` to `(extern mulhu (-> I64 I64 Bool))` | R3 | audit |
| MU6 | `op-name`'s spelling apart from `op-parse`'s | `prelude.chiral`: `((op-bxor) "bxor")` to `((op-bxor) "bxr")` | R2 | audit |
| MU7 | `op-cmp?` losing a compare | `prelude.chiral`: `((op-lei) true) ` (one trailing space) to nothing | R3 | audit |
| MU8 | a fielded constructor wired as a nullary one | `prelude.chiral`: MU3's sum edit with `(op-bits (w I64))` for `(op-rotl)`; `((op-shl) "shl"))))` to `((op-shl) "shl") ((op-bits w) "bits"))))`; `(extern mulhu (-> I64 I64 I64))` to `(extern mulhu (-> I64 I64 I64)) (extern bits (-> I64 I64 I64))`. `erase.chiral`: `(true (some (op-shl)))` to `(true (some (op-shl))) (false (case (str-eq op "bits") (true (some (op-bits 0)))`, and the last line of `op-parse` (`erase.chiral:108`, `(false (none` and 35 `)`) gains two `)`. `mach.chiral`: MU3's two edits with `((op-bits w) …)` for `((op-rotl) …)` | R4 | this run |

MU1 to MU3 and MU5 to MU7 were measured by the design audit under the awk
stand-in (design §7, `:368-377`), MU4 and MU8 by this run under the same
stand-in. No mutant has met the judge; step 2's first green run is the first.

- **Done when:** Phase 79 reads `op-agree: 14 passed, 0 failed` with MU1 to MU8 on
  the sets above, the registration witness is green, the judge's source names no
  `Op` function and imports no `lowering/` module, the compiler's blob is
  byte-identical across the change, and the suite matches step 0's baseline
  elsewhere.

## 5. Residue and links

- **Deliberately unbuilt:**
  - `E247`'s `op-bits` (design question 6). Landing after this element, its step 2
    turns Phase 79 red at R1 and R4 (design §7, `:377`), fail-closed, and owes
    the extension: the names `bits-name` gives over `bits-op-all` and
    `bits-w-all`, each round-tripping through `op-parse`. Its audited SPEC does
    not know this element, and its step 2 moves the `Op` and `op-name` needles MU3,
    MU4 and MU8 edit. The `revisit` of
    `docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md` against
    `E284` is the session's.
  - The clobber table, a fourth place keyed by `op-name`'s strings with the
    default `clb-rcx` (`lib/lowering/x64/mach.chiral:1463-1484`); a roster row is
    owed, opened by the session (design question 7).
  - `tools/test/opt-census.sh` stays unregistered and unedited. Design §3 item 3
    (`:178-182`) finds its reason for staying out spent and its shell verdict
    closed to a new gate; the census holds it declared out with owner
    `gate-reach-n39` (`tools/test/census/gate-reach.chiral:57`), so its port is
    `enforcement/N39`'s under `records/author-calls.md:546`. Its stale header
    (`tools/test/opt-census.sh:5-7`) is PRB-93's.
- **Owed outside this SPEC:** a bank for the operation set (design question 11);
  the arc text design question 12 finds spent and the session has not yet
  edited: the extern-block cite `:59-72` and "binds fourteen"
  (`docs/arcs/emitted-speed-arc.md:76`, `:283`), the row title (`:335`), and
  `:141` and `:498` on `opt-census.sh` taking no phase number (the requirement's
  "fails today" at `:286-287` and the goal's at `docs/goals/emitted-speed.md:139-140`
  already carry the 2026-11-07 correction); TableGen as prior art (§2). Once step 1
  lands, design §2's "no row under `tools/` names `op-parse` or `op-name`"
  (`:94-97`, the one unrelated hit being a comment word at
  `prog/scriba/flook.chiral:241`) no longer holds, since the probe names both.
- **Follow-on:** `E247` step 2's extension, as above.
- **Related:** [[arcs/parts/emitted-speed-X9]], [[arcs/emitted-speed-arc]]
  requirement 5, [[goals/emitted-speed]] condition 6, [[records/findings]] FD-24,
  [[records/author-calls]] `:545`, `:546`, `:698`, [[banks/verification]] Shards 3
  and 7, `E189`, `E208`, `E247`, `E255`, `E256`, [[working-discipline]].

## 6. SPEC audit, 2026-11-08

Read against the bundle (`tools/pack/pack.py E284 --audit spec`) and the working tree.
`lib/prelude/prelude.chiral`, `lib/lowering/tal/erase.chiral`,
`lib/lowering/x64/mach.chiral`, `lib/lowering/compile-front.chiral` and
`lib/lowering/lowspec.chiral` carry no working-tree edit. `bin/chirality-bin` hashes
`17a6769dc042`, the binary §2 names.

**Verdict: PASS.** No FLAG.

- **Citation truth.** Every `file:line` was opened: `compile-front.chiral:456-458`,
  `:463-474`, `:521`; `lowspec.chiral:30-33`, `:67`, `:69-70`; `erase.chiral:90-108`, the
  last line 35 `)`; `prelude.chiral:36-39`, `:44-51`, `:54-55`; `mach.chiral:355`, `:391`,
  `:987`, `:1053`, `:1463-1484`; `gate-judge.chiral:28`, `:137-139`;
  `gate-linear-record.chiral:18-20`; `gate-closure-dispatch.chiral:16-27`, `:43-46`,
  `:101-104`; `gate-registration.chiral:25-47`; `user-refusal.sh:62`;
  `optimizer-census.prog:24-28`; `zero-contract.sh:38`, `:50-58`; `verification.md:260`;
  `ledger.md:500`, `:537`; `catalog.md:715`; the `E247` SPEC's `:153-177`; the arc's `:76`,
  `:141`, `:283`, `:286-287`, `:335`, `:498`; the goal's `:139-140`;
  `gate-reach.chiral:57`; `opt-census.sh:5-7`; `flook.chiral:241`;
  `working-discipline.md:72`; `author-calls.md:545`, `:546`, `:698`; FD-24's `:296`,
  `:307`, `:316`, `:320`; the pins LLVMCOREC:1796 and GCCTREEDEF:41; every design cite. Each
  §4 needle matches once (`grep -cF`). FIXes: the phase ruling is `run-tests.sh:357-359`,
  not `:356-358`; the phase row's claim list was stale, since `E283` took 78 after this
  SPEC was written and `E84` and `E07` claim 80, and it cited `.planning/`, a tier
  violation, now dropped; GCC's row is pinned in FD-24 for another claim (item 5, `:312`),
  FD-24 does not say GCC generates its enum and names from `tree.def`, so the sentence now
  says so and the expanding sites join the owed research; two pointers into the session
  scratchpad, which no reader can open, now say the probes are kept outside the tree.
- **Code-forces honesty.** Every target in §2 was opened. MU4's re-aim is reported as a
  constraint with its measurement, and it keeps design question 3's purpose: `Op` is
  matched exhaustively in four places only (`op-name`, `op-cmp?` with a wildcard,
  `op-bytes`, `bini-body`), so with `op-name` and `bini-body` armed the refusal can only be
  `op-bytes`'s. MU8 holds by reading: the arm in `op-parse` and the extern `bits` keep R1 at
  17 and 17, `op-name (op-bits 0)` is `"bits"` for R2, `bits` is `I64 I64 -> I64` with
  `op-cmp?` false for R3, and its one field reddens R4. Re-run here over the archived
  patches: base 16/35/16/13/3 red none; N4 exit 1, `load: non-exhaustive case`; N4W R1, 17
  against 16; MU8 R4 alone at 17/36/17/14/3.
- **Plan sizing.** Three commits, none touching the compiler's closure; `cmp` of the
  compiler's blob at step 0 and step 2 is the witness that no compiler line moved, so no
  promotion is owed and the judge is built by the promoted binary. Phase 79 is free: 62 to
  78 are claimed by SPECs and 79 by this one alone.
- **Gate soundness.** Fourteen rows: R0 to R4, M0, MU1 to MU8, each red set derivable
  from the needles. FIX: MU4's stderr clause was in the table and not in step 2, so a probe
  build refused for any cause would have passed MU4; step 2 now has the judge check
  `non-exhaustive case` in that build's stderr. The judge follows `author-calls.md:546`:
  native, a raw entry module on `E208`'s floor, the shell front end judging nothing.
- **Residue.** `E189`, `E208`, `E247`, `E255` and `E256` are minted. The `E247` SPEC
  revisit is named as the session's and not performed; FIX: its step 2 moves the `Op`
  needle as well as `op-name`'s. `opt-census.sh` stays unregistered and unedited, declared
  out in the census with `enforcement/N39` as owner.

**Not verified here.** The judge, which is unwritten; MU1 to MU3 and MU5 to MU7 under this
SPEC's probe format, measured by the design audit on the older one; the phase's wall time.

**Next step.** The session runs `python3 tools/pack/pack.py E284 --mark audited`, then the
`E247` SPEC revisit against this element.
