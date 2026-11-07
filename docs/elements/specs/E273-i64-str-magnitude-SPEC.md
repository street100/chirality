---
element: E273
slug: i64-str-magnitude
title: **`i64->str` spells every `I64`, and `INT_MIN` stays inside its cell**
design: arcs/parts/substrate-floor-SU19.md
status: audited
updated: 2026-11-07
---

# E273 SPEC: **`i64->str` spells every `I64`, and `INT_MIN` stays inside its cell**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/substrate-floor-SU19.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Every `lib/` citation is at HEAD `3b67e4c8`. `lib/lowering/tal/bytes.chiral`,
`lib/lowering/tal/ir.chiral`, `lib/lowering/tal/erase.chiral`,
`lib/lowering/x64/mach.chiral` and `lib/prelude/prelude.chiral` carry no working-tree edit
in this run's opening status. `lib/lowering/tal/sys.chiral`, `tools/test/run-tests.sh`,
`records/lenses/problems.md` and `records/findings.md` do; FD-160 at `records/findings.md:5266`
and its `BLDJDKASB` pin are another lane's, uncommitted at this SPEC's audit.

## 1. Deliverable

- **After this runs:** `(i64->str -9223372036854775808)` returns the twenty bytes
  `-9223372036854775808` and every byte `nb-i64s` writes lands inside the cell it
  allocated, for every `I64`. Phase 71 asserts it at `INT_MIN` beside four controls and a
  ladder of powers of ten, and three mutants of the routine each redden it.
- **Chosen shape:** Shape C, the unsigned magnitude one digit per step (design §5,
  `docs/arcs/parts/substrate-floor-SU19.md:196-213`). `u` is `0 - n` for `n < 0`, else
  `n`. `q(u) = shr(mulhu(u, M), 3)` with `M = -3689348814741910323`, the word
  `0xCCCCCCCCCCCCCCCD`. `nb-digits` and `nb-fill` both end when `q(u) =i 0`. The zero arm
  folds into the general path.
- **Non-goals:**
  - Two digits per step, Shape D (design §5 question 2). Speed, and no emitted-speed row
    names the routine.
  - A run-time range trap on `nb-fill`'s write (design §5 question 3).
  - `str->i64` wrapping past the range, PRB-144 (`records/lenses/problems.md:2014`), and
    the reader's integer literal wrapping past the range, PRB-108 (`:1519`). Both feed
    this gate's inputs and neither is changed here (§2).
  - Any other `native-lib` routine.

## 2. What the code forces

### Prior art for the forks this SPEC takes

- **The routine.** FD-57 pins it: the magnitude of a negative read as an unsigned word,
  `LKK19:443`, divided by one `mulhu` and a shift under Granlund and Montgomery's Theorem
  4.2, `GM94:236` (`records/findings.md:1591`, `:1597`, `:1617`). The design's §5 took it.
- **A size pass, then a fill from the end.** The JDK appends a `long` exactly this way:
  `int spaceNeeded = count + Long.stringSize(l);` then `Long.getChars(l, spaceNeeded,
  value);` (`BLDJDKASB:857-860`, pinned under FD-160, `records/findings.md:5266`). That
  pair is the count and the fill this SPEC keeps on one quotient sequence. How
  `Long.stringSize` and `Long.getChars` themselves treat `Long.MIN_VALUE` is unpinned: a
  grep of `.planning/sources/` for `getChars`, `stringSize`, `MIN_VALUE`, `unsigned_abs`,
  `to_chars`, `FormatInt` and `AppendInt` finds only the `BLDJDKASB` call sites and
  `String.getChars`. That source stays owed research (design §6, audit residue R4). GM94
  settles exactness without it.
- **A mutant of a hand-written TAL library routine, run without a compiler build.**
  In-tree precedent, no outside source: Phase 56 builds a generator over a scratch `lib/`
  holding one edit to `lib/lowering/tal/sys.chiral` and runs the ELF it emits
  (`tools/test/zero-contract.sh:100-102`, M-UNROUND). Phase 71 does the same for
  `bytes.chiral`.

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `nb-digits`, `lib/lowering/tal/bytes.chiral:258-272` | rewritten to count `q(u)` steps | a one-parameter `ti-fn` whose base case is a signed compare against 10 (`:261-264`). The arm tagged 0 is the true arm, since `(data Bool () (true) (false))` (`lib/prelude/prelude.chiral:18`) | constrains: the new test `q =i 0` keeps its true arm at tag 0, as `nb-fill`'s exit at `:283-284` already does |
| `nb-fill`, `:274-292` | rewritten to write `u - 10·q(u) + 48` and end on `q =i 0` | three parameters, cell, value, position; `ti-bput 0 2 6` writes at the position (`:278`); the exit test is already `=i 0` on the quotient (`:281-284`) | agrees |
| `nb-i64s`, `:294-328` | the zero arm folded; the negative arm allocates `k + 1` and fills from `k` | a zero arm (`:299-304`), a negative arm (`:308-317`) and a positive arm (`:318-324`). `q(0)` is 0, so `nb-digits(0)` is 1 and the positive path writes `'0'` at index 0, which is what the zero arm wrote | agrees |
| registration, `:813-825` | registered once, linked whole into every image | `nb-digits-t`, `nb-fill-t`, `nb-i64s-t` sit mid-chain at `:818`, ahead of eleven routines. `native-lib` is linked whole (`lib/lowering/compile-emit.chiral:345`, `:379`) | constrains: a size change shifts every later routine's address in every image, so every image's bytes move. The build reaches its fixpoint at `C2 == C3` (§3) and Phase 25's byte pin moves (below) |
| `op-mulhu`, `op-shr` | in the `Op` sum and emitted | parsed at `lib/lowering/tal/erase.chiral:101`, `:103`; emitted at `lib/lowering/x64/mach.chiral:379`, `:383`; an immediate `b` folded at `:1051` (mulhu) and `:1003` (shr, `0 ≤ imm ≤ 63`); `shr` is logical (`lib/prelude/prelude.chiral:71`), `mulhu` unsigned (`:74`) | agrees. After the first step `q ≤ 1844674407370955161 < 2^63`, and `mulhu(u, M) < 2^63` for every `u ≤ 2^63`, so the shift's sign handling never matters |
| `M` as a hand-TAL constant | `ti-const` carries the full word | `(ti-const (dst I64) (val I64))` (`lib/lowering/tal/ir.chiral:21`); negative constants in hand TAL already exist (`lib/lowering/tal/sys.chiral:33`, `:158`); `x-mov-rcx-imm` moves 64 bits (`mach.chiral:881`, design audit §7) | agrees |
| `ti-bput`, `ir.chiral:29` | an initialization write with no range check | as assumed | agrees: the index derives from the count over the same sequence (design §5 question 3) |
| the `native-lib` closure check, `compile-emit.chiral:292-337` | none | a `native-lib` routine may call only `native-lib` | agrees: the three call only `nb-digits` and `nb-fill` |
| callers, `erase.chiral:118`; `sys.chiral:1775`, `:1847` (working tree) | every caller sees the same spelling for every input but `INT_MIN` | `nb-rb-cg` calls `nb-i64s` twice in the working tree's uncommitted `sys.chiral` | agrees: no caller's output moves except at `INT_MIN`, where today's process dies |
| the fixture, `tools/test/samples/punch/runs_i64str_int_min_segv.prog:1-3` | moved under the gate (design §5 question 5) | three lines, no comment header. **No phase reads it.** Phase 12's run group is `tools/test/samples/e168_*.prog` and `e170_*.prog` (`tools/test/test-floor.sh:41`), its reject group `*_reject_*` (`:43`), its punch group `punch/reject_*.prog` (`:44`). `gtf-known-red` (`prog/gate-test-floor.chiral:211`) and `gtf-known-accept` (`:228-237`) list no `runs_*` file | constrains: the move is a rename into Phase 71's subjects. Phase 12 needs no edit and there is no `gtf-ka` row to remove (§3 step 1) |
| the fixture's input, the literal `-9223372036854775808` | `INT_MIN` | the reader forms it as `(- 0 (digits->i64 …))` (`lib/surface/sexp.chiral:172-175`), and `digits->i64` (`:129-133`) folds `9223372036854775808` with no bound to `INT_MIN`, whose negation is `INT_MIN`. `is-i64-lit` (`:117-124`) checks no range, against the comment at `:128`. PRB-108 holds it, owner `surface-syntax/SY6` | constrains: R1 reaches `INT_MIN` through PRB-108's wrap, which lands on the right word here. The subject rows build `INT_MIN` as `shl 1 63` and the edge fixture builds `INT_MIN + 1` by subtraction, so only R1 rides the reader's wrap. `SY6`'s fix must keep `-9223372036854775808` admitted (§5) |
| R6's input, `(str->i64 "9223372036854775808")` | spelled `-9223372036854775808` | `s2i-fold` wraps the decimal to `INT_MIN` (`lib/prelude/prelude.chiral:139-147`), PRB-144 | constrains: R6 reads PRB-144's present behaviour. PRB-144's fix will redden R6 by design, and that fix rewrites R6 to its own refusal. The judge labels R6 with PRB-144 |
| Phase 25's R6, `tools/test/apply-word.sh:147`, `:206-214` | none | a byte-for-byte pin of one fixture's ELF against `E185_BASE_REV`, default `e8607b9a`. Five earlier `native-lib` changes moved it, E200 and E241's three steps (`:55-92`) and `memory-discipline/M11` (`:336-344`), whose note sits below the last command "because the lines above it are cited by number" (`:343-344`); `:147` alone is cited seven times under `docs/` and `records/` | constrains: red at step 1 for this change alone; step 2 moves the default to step 1's commit with a sixth ⚑ paragraph appended at the file's end, after E256's note (`:346-361`), so no cited line moves. No other `*_BASE_REV` gate pins bytes: Phases 27, 28 and 57 compare behaviour (`tools/test/defunc-blame.sh:220-232`, `apply-spine.sh:217-226`, `closure-dispatch.sh:14-22`) |
| the generator-over-`lib/` pattern | a native judge built by `judge_build` (design question 7) | `judge_blob` honours `JB_LIB` (`tools/test/judge.sh:37-48`); `zero-contract.sh`'s `edit` refuses a needle that does not occur exactly once (`:50-58`) and `subject` builds a generator over a `lib/` and runs it to emit an ELF (`:61-69`); `prog/zero-subject.chiral:97-102` emits hand TAL with `native-lib` and `link-lib`; `link-lib` holds `wrap-print` (`lib/lowering/tal/sys-linkage.chiral:39-50`, `:98-99`) | agrees, and the needles constrain the routine's text (below) |
| the phase number | 71 | `run-tests.sh` registers up to Phase 61 (`:413`). 67, 68 and 69 are named by `E269`, `E270` and `E271`'s SPECs, 70 by `E272`'s and 72 by `E274`'s; a grep of `docs/elements/specs/` and `tools/test/` for Phase 71 finds this SPEC alone | agrees, unless a lane registers 71 first (§3 step 0) |

- **Constraints carried into §3:**
  1. Each `ti-const` loading `M` and each loading the shift 3 is a line of text that occurs
     once in `bytes.chiral`, so a mutant's needle matches once. `(ti-const 3 3)` already
     occurs twice in the file, so the shift's constant shares its line with the `op-shr`
     that reads it.
  2. The block from `(def nb-digits-t TIFn` to the line before `; substring search: match
     at each offset from start, else -1` (`:330`) holds the three routines and nothing
     else, so mutant MA replaces it whole.
  3. Every image's bytes move: `C2 == C3`, and Phase 25's pin moves in step 2.
  4. The judge builds every golden from digit strings, never by calling `i64->str`. The
     judge is built by the promoted binary, whose `i64->str` is the code under test.
  5. No new text in `bytes.chiral`, the comment at `:257` included, spells `(mulhu `.
     `bytes.chiral` is in `prog/compiler.prog`'s blob, which is the source text unstripped,
     and Phase 32's G6 counts that needle in the blob and reads any hit red
     (`tools/test/mul-widen.sh:278-283`, `:294`). The routine names `(op-mulhu)`, which
     the needle does not match, and the comment writes `mulhu(u, M)`.
  6. The three new top-level fixtures join Phase 44's live run set, which globs
     `tools/test/samples/*.prog` (`tools/test/user-refusal.sh:62`). They import only
     `prelude/prelude` and `ports/stdio`, so Phase 44's T0 count moves by three and its
     L1 stays at 0 refusals. The registration witness reads the new script, judge and
     generator (`tools/test/registration.sh:76-77`).
- **Refusals:** none.

## 3. Change plan (ordered, commit-sized)

Two commits and one promotion. Step 1 is compiler source. Step 2 touches no file in
`prog/compiler.prog`'s import closure.

### Step 0: baseline (no commit)

- Save the `gate-check` baseline. Read Phase 25 green with R6 `ok`, so step 1's red there
  is this change's alone.
- Re-read `tools/test/run-tests.sh`: no `run_phase 71`, and no SPEC, arc or record newly
  naming 71. If one does, take the next free number and say so in step 1's commit.
- Re-run P0 from the design (`(ulimit -s unlimited; bin/chirality run
  tools/test/samples/punch/runs_i64str_int_min_segv.prog)`): `before`, then exit 139.
- `git diff 3b67e4c8 -- lib/lowering/tal/bytes.chiral` is empty.

### Step 1: the routine, Phase 71, the fixture's move, the promotion

- **Target:** `lib/lowering/tal/bytes.chiral` at `nb-digits-t`, `nb-fill-t`,
  `nb-i64s-t` (`:257-328`); new `prog/e273-i64str-subject.chiral` (the subject
  generator); new `prog/gate-i64-str.chiral` (the judge); new `tools/test/i64-str.sh` (the
  front end); `tools/test/samples/punch/runs_i64str_int_min_segv.prog` renamed; new
  `tools/test/samples/e273_i64str_edges.prog`, `tools/test/samples/e273_i64str_parse_wrap.prog`,
  `tools/test/samples/e273/nb-i64s-today.chiral`; one line of `tools/test/run-tests.sh`;
  `bin/chirality-bin`.
- **Change, the routine.** Registers as below, so the needles in constraint 1 hold.
  - `nb-digits` (1 parameter, 11 registers): `r1 := M`; `r2 := mulhu r0 r1`; on one line
    `(t-seq (ti-const 3 3) (t-seq (ti-prim 4 (op-shr) 2 3)`; `r5 := 0`;
    `r6 := r4 =i r5`; tag 0 returns `1`; tag 1 returns `1 + nb-digits(r4)`.
  - `nb-fill` (3 parameters, 17 registers): `r3 := M`; `r4 := mulhu r1 r3`; on one line
    `(t-seq (ti-const 5 3) (t-seq (ti-prim 6 (op-shr) 4 5)`; `r8 := r6 * 10`;
    `r9 := r1 - r8`; `r11 := r9 + 48`; `ti-bput 0 2 11`; `r13 := r6 =i 0`; tag 0 returns
    `r0`; tag 1 returns `nb-fill(r0, r6, r2 - 1)`.
  - `nb-i64s` (1 parameter, 15 registers): `r1 := 0`; `r2 := r0 <i r1`; tag 0 (negative):
    `r3 := r1 - r0`, `r4 := nb-digits(r3)`, a cell of `r4 + 1`, `'-'` (45) at index `r1`,
    return `nb-fill(cell, r3, r4)`; tag 1: `r10 := nb-digits(r0)`, a cell of `r10`, return
    `nb-fill(cell, r0, r10 - 1)`. The zero arm is gone.
  - The comment at `:257` states the routine: the magnitude as an unsigned word, the
    quotient by `mulhu` and `shr` (GM94 Theorem 4.2), both helpers walking one sequence to
    `q = 0`, closing PRB-78. The registration at `:818` is unchanged.
- **Change, the fixture's move.** `git mv tools/test/samples/punch/runs_i64str_int_min_segv.prog
  tools/test/samples/e273_i64str_int_min.prog`. The new name drops `runs_` and `_segv`,
  which the punch README defines as "compiles and misbehaves at run time"
  (`tools/test/samples/punch/README.md:4-6`). It lands outside all three of Phase 12's
  globs (`tools/test/test-floor.sh:41-44`), so Phase 12 does not read it; Phase 44 does,
  as constraint 6 says. The body at
  `:3` is kept byte for byte. A comment header goes above `:1`, naming E273 and PRB-78,
  and the line `; exit 9 = before, the twenty bytes -9223372036854775808, after, on
  stdout`, in the form Phase 12's run group reads (`prog/gate-test-floor.chiral:22-24`,
  `gtf-exit-at` at `:113-123`), which Phase 71's judge reads too. No `gtf-ka` or
  `gtf-known-red` row exists for it, so `prog/gate-test-floor.chiral` is not edited. The
  punch README lists no file by name and is not edited.
- **Change, the other fixtures.**
  - `e273_i64str_edges.prog`: prints one spelling per line, in this order: `INT_MIN + 1`
    as `(- 0 9223372036854775807)`; `INT_MAX`; `0`; `-1`; `1`; then for `k` from 1 to 18,
    `10^k - 1`, `10^k`, `-(10^k - 1)`, `-10^k`, each power built by multiplying by 10.
    77 lines. Header `; exit 0 = …`.
  - `e273_i64str_parse_wrap.prog`: `(put (i64->str (str->i64 "9223372036854775808")))`,
    P3's route. Header `; exit 0 = …` and a line naming PRB-144 as the owner of its input.
  - `e273/nb-i64s-today.chiral`: lines `:258-328` of `bytes.chiral` at `3b67e4c8`,
    verbatim, under a header saying it is mutant MA's overlay and is spliced, never
    compiled on its own.
- **Change, the subject generator.** `prog/e273-i64str-subject.chiral`, a raw entry module
  on `prog/zero-subject.chiral`'s shape, importing `lowering/compile-emit` and
  `ports/stdio`, one entry `e273-i64str-subject`. It emits one ELF of hand TAL whose entry
  `ti-const`s each value, calls `nb-i64s`, then `wrap-print`, and returns 0. Values in the
  edges fixture's order, then `INT_MIN` built as `shl 1 63` last, so mutant MA's crash
  loses no other line: 78 lines. It links whatever `native-lib` the `lib/` it was built
  over holds (`zs-elf`, `prog/zero-subject.chiral:97-102`).
- **Change, the front end.** `tools/test/i64-str.sh`, on `tools/test/zero-contract.sh`'s
  shape: `CC` is `CHIRALITY_COMPILE` or the promoted binary; `CHIRALITY_NO_CACHE=1`;
  `edit` and `subject` as there. It builds the subject over `lib/`, then over three scratch
  `lib/` copies, one per mutant (§4), and hands the judge its lines: `chirality`,
  `scratch`, `fixture R1|EDGES|R6 <path>`, `subject base <elf>`, `mut <name> <tracked file>
  <mutated copy> <elf>`, `mode full`. MA's splice is an awk span replace between the two
  anchors of constraint 2, refused unless each anchor occurs once, and a refused edit
  empties the copy as `edit` does. The judge is built by `judge_build` and run last. No
  `timeout` and no stderr file: every deadline is the judge's, through `gj-run`
  (`records/author-calls.md:546`, `:547`).
- **Change, the judge.** `prog/gate-i64-str.chiral`, entry `gate-i64-str-main`, importing
  `evidence/gate-judge`, `evidence/expect`, `runtime/proc` and the preludes, nothing it
  judges (as `prog/gate-zero-contract.chiral:38-44`). Rows and mutants as §4, listed in its
  header.
- **Change, the phase.** `run_phase 71 "i64->str over the unsigned magnitude (E273)"
  i64-str.sh` after `:413`, staged by itself: the working tree holds other uncommitted
  edits to `run-tests.sh`.
- **Order inside the step.** Write the gate first and run it with the routine untouched:
  R1 exits 139, MA's red set equals the base subject's, and the controls read green. Keep
  that output for the commit message. Then edit the routine and build.
- **Build.** The build rule (`docs/definitions/working-discipline.md:19-48`) from the blob
  of `prog/compiler.prog`, each artifact checked non-empty before every `cmp`, under
  `(ulimit -s unlimited; …)`. `C1` carries the new routines in its emitted `native-lib`
  but runs the old ones, linked by the old binary, so `C1 != C2` reports a correct build.
  `C2` and `C3` carry and run the new ones: **the fixpoint is `C2 == C3`, and `C2` is
  promoted in this step.** If `C2 != C3`, build `C4` and stop there with the sizes and
  the first differing byte. Run Phase 71 and the full suite with `CHIRALITY_COMPILE=C2`
  before promoting. Phase 25's R6 reads `bad` for this change alone. Phase 32's G6 stays
  `ok` (constraint 5). The registration witness is green; if its reach census moves,
  record the move with `registration.sh --record`, as `E270`'s step 1 does. Every other
  phase matches step 0's baseline.
- **Size:** about 440 lines. Compiler source about 60, the three routines at about 71
  today. Generator about 90, judge about 210, front end about 90, fixtures about 30, the
  overlay 71 copied lines. L.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only
> edit counts.

### Step 2: Phase 25's pin, the ledger, the roster, PRB-78

- **Target:** `tools/test/apply-word.sh:147`, the default's history at `:40-45`, and a
  paragraph appended after the file's last line (`:361`);
  `docs/elements/ledger.md:526`; the `SU19` row at `docs/arcs/substrate-floor-arc.md:203`;
  PRB-78 at `records/lenses/problems.md:1094`.
- **Change:** `BASE_REV`'s default moves from `e8607b9a` to step 1's commit, which holds
  the promoted binary. The history at `:40-45` gains `e8607b9a` "until E273 moved them",
  rewrapped inside its six lines so `:147` and every line below it keep their numbers. A
  sixth ⚑ paragraph in the form of `:336-344`, appended at the end, states that the
  three routines shifted every later `native-lib` routine, the fixture's size under both
  binaries, the first differing byte, and that R6 was green up to step 1 and red only for
  it. The ledger row to `built`, Phase 71 named, its check rewritten to §4's rows and
  mutants. The roster row to `built`. PRB-78's state to closed, citing step 1's commit
  and Phase 71, the row appended to and never reflowed (citations by line into
  `problems.md` hold).
- **Size:** about 25 lines. S.
- **Build:** no compiler source. The step checks none of its files is in
  `prog/compiler.prog`'s closure.

## 4. Conformance gate

- **Baseline:** Phase 71 does not exist. P0 exits 139 at `INT_MIN`. The four controls
  print correctly today: `INT_MIN + 1` (P1, design §2), `INT_MAX` (P2), `0` (design audit
  §7) and `-1` (PRB-78's control, `records/lenses/problems.md:1102`). No phase spells
  `INT_MIN` in decimal: a grep of `tools/test/*.sh` for `9223372036854775808` is empty
  (design §2).
- **Expected:** Phase 71 green on one line, every row `ok`, each mutant's red set equal to
  its prediction. The rows:
  - **Front door**, each fixture built by `chirality compile` (the compiler under test,
    `CHIRALITY_COMPILE` honoured) and run under the judge's deadline:
    - **R1** `e273_i64str_int_min.prog`: exit 9 from its header, stdout exactly
      `before\n-9223372036854775808\nafter\n`.
    - **R2 to R5** `e273_i64str_edges.prog`: exit 0, 77 lines, each byte-equal to its
      golden. R2 `-9223372036854775807`; R3 `9223372036854775807`; R4 `0`, `-1`, `1`;
      R5 `±(10^k - 1)` and `±10^k` for `k` from 1 to 18, goldens built as `k` nines and as
      `1` then `k` zeros, signed by prefix.
    - **R6** `e273_i64str_parse_wrap.prog`: exit 0, stdout `-9223372036854775808`. Labeled
      PRB-144.
  - **Subject**, the generator's ELF over `lib/`: **S** exit 0, the 78 lines byte-equal to
    the goldens, `INT_MIN` last.
  - **The controls beside `INT_MIN`.** `INT_MIN + 1`, `-1`, `0` and `INT_MAX` are green
    before step 1 and after it, in both lanes. Before step 1 `INT_MIN` alone is red, which
    proves the gate does not fail everything. Under MM and MS, `-1`, `0` and `1` stay green
    while `INT_MIN`, `INT_MIN + 1` and `INT_MAX` go red, which proves each mutant's red set
    is the routine's arithmetic.
- **Named phase:** Phase 71, `tools/test/i64-str.sh`, judged by `prog/gate-i64-str.chiral`.
- **Mutants, each run.** Each is the subject generator rebuilt over a scratch `lib/` with
  one edit to `lowering/tal/bytes.chiral`. No mutant needs a compiler build. Each is killed
  only when the base subject is green and the mutant's red set equals its prediction; any
  other set is red with the set printed, as Phases 56 and 61 compare (Phase 65 is `E263`'s, specced and unbuilt). Predictions from this
  run's model (64-bit wrap, `mulhu`, logical `shr`, a byte write keeping the low eight
  bits) over the 78 subject values, matching the design audit's 82-edge model (§7):
  - **MM**, the multiplier minus one, `-3689348814741910324`, in both `ti-const` lines of
    constraint 1 (two needles, each once): 39 red, `INT_MIN`, `INT_MIN + 1`, `INT_MAX` and
    the 36 lines `±10^k`. Exit 0.
  - **MS**, the shift 4 for 3, in both shift lines of constraint 1: 73 red, `INT_MIN`,
    `INT_MIN + 1`, `INT_MAX` and every R5 line but `±9`. Exit 0.
  - **MA**, today's three routines spliced back from `e273/nb-i64s-today.chiral`: the
    `INT_MIN` line absent, the other 77 green, exit 139 as P0 measured. Which fault comes
    first in the subject's arena is unmeasured (design audit residue R4). Step 1 measures
    MA's exit and pins what it measures.
  - The multiplier plus one passes all 78 and is an equivalent mutant (design §2), so it is
    not run.
- **Done when:** Phase 71 is green with MM, MS and MA each reading its predicted red set,
  the build promoted at `C2 == C3`, Phase 25 green on its moved pin after step 2, and
  every other phase matching step 0's baseline.

## 5. Residue and links

- **Deliberately unbuilt:**
  - Two digits per step: a row in [[arcs/emitted-speed-arc]], by its own revisit (design
    §6, *Needed and unrostered*).
  - A range trap at internal-index writes in the byte library: the owners
    `docs/definitions/bug-classes.md:54` names.
  - `str->i64` refusing a decimal past the range: PRB-144, unowned, a roster row owed. Its
    fix rewrites R6.
  - The reader admitting `-9223372036854775808` on purpose: PRB-108, owner
    `surface-syntax/SY6`. A range check in `is-i64-lit` must admit a magnitude of `2^63`
    behind a `-`, or R1 stops compiling.
  - CWE 124 and 835 in [[banks/attack-position]] Shard 1's list: a `doc-audit` of that bank.
  - Pinned sources for `Long.getChars`, Rust's `core::fmt` and C++ `to_chars` at the
    minimum: a `research` run, an `FD` row.
- **Follow-on:** none minted. `enforcement/N35` designs the evaluator's arm over the same
  unsigned magnitude (`docs/arcs/parts/enforcement-N35.md:157-158`).
- **Related:** [[arcs/parts/substrate-floor-SU19]], [[arcs/substrate-floor-arc]],
  [[goals/self-hosting]], [[banks/attack-position]], [[working-discipline]],
  [[records/findings]] FD-57, FD-160, `records/lenses/problems.md` PRB-78, PRB-108,
  PRB-144, `E24`, `E25`, `E168`, `E255`.
