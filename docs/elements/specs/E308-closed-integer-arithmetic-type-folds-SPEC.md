---
element: E308
slug: closed-integer-arithmetic-type-folds
title: **Closed integer arithmetic in a type folds at evaluation**
design: arcs/parts/checker-core-CK37.md
status: audited
updated: 2026-11-09
---

# E308 SPEC: **Closed integer arithmetic in a type folds at evaluation**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK37.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `HEAD` `89697e03`, `bin/chirality-bin` the promoted binary. Probes are single
`bin/chirality check` or `run` calls under `tools/contain/contain.sh -m 1024 -t 60`, files in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck37/`
(the design's q, b, m and s probes, and this run's `s3.prog`).

## 1. Deliverable

- **After this runs:** `vapp`'s neutral arm (`lib/typing/kernel.chiral:771`) hands the snocced
  spine to `prim-fold`, which turns an `n-prim` head of one of 13 names at exactly two `v-lit-i`
  arguments into `v-lit-i` of the word the checker's own same-named primitive computes, so
  `(Ix (+ 0 1))` converts with `(Ix 1)`, `(step 0 x)` has type `(Ix 1)`, and
  `(need-lt (+ 3 1) 9)` reads `(< 4)` and refuses as `cannot prove refinement`. A zero divisor and a
  shift count outside 0 to 63 stay stuck. Phase 109 gates it, and `E279`'s Phase 77 row R3 is
  retargeted from `BIND` to `cannot prove refinement` in the same commit.
- **Chosen shape:** Shape A, the delta step in `vapp` (design §5). The table and its edges are
  design §5 questions 1 to 3; identification by name is question 5.
- **Non-goals:** comparisons `=i <i <=i` (design §5 question 4, `E278`); a closed sum checked
  against a refinement at term level, t1 (limit L2); open doubling, ob24 (limit L3); PRB-17's
  extreme bounds (`E09`); an extern declaring a table name at another type, x2 (`E204`). §5 carries
  each.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `vapp`, `lib/typing/kernel.chiral:767-772` | one arm, `((v-ne h sp) …)` at `:771`, computes nothing | `((v-ne h sp)    (v-ne h (snoc sp a)))` occurs once in the file (`grep -cF`, 1). `E278`'s SPEC names only the fallthrough `(_ stuck)` among `vapp`'s lines, citing it as `:762` (`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:73`); it sits at `:772` at `HEAD` | agrees; step 0 locates the arm by its text, since `E278` and `E279` land first and move line numbers |
| the head, `Neut` at `lib/typing/kernel.chiral:40-43` | `n-prim n` carries the name | `(n-prim (n Str))`. `E278` adds `n-kcase` and `n-unresolved`; `prim-fold`'s head wildcard leaves both stuck | agrees |
| the spine, `snoc` at `:577`, `:593-595` | a list of argument values | `(List Value)`, appended at the end, so `(+ 0 1)` reaches `prim-fold` twice: at a one-element spine (stuck) and at a two-element one (folds). A spine of three never folds | agrees |
| the operation, design Shape A | the checker's own primitive by name | `+` to `mulhu` are prelude externs (`lib/prelude/prelude.chiral:59-76`), and `kernel.chiral` imports `typing/qtt`, which brings the prelude (`:17`). `fold-prim` (`lib/lowering/upper/optimize.chiral:60-66`) is the `str-eq` dispatch form | agrees; the dispatch takes the name `kprim-op` and the count test `ksh-ok?`, both free in `lib` and `prog` (`grep`, 0) |
| the edges, design §5 question 3 | divisor and count tested before the primitive runs | a zero divisor reaches `ud2` (`lib/lowering/x64/mach.chiral:173-183`, the `ud2` at `:181`), so a fold that ran it would kill the checker. Counts outside 0 to 63 are masked by the machine: this run's `s3.prog` computes `shl 1 64`, `shl 1 -1`, `shr 1 64`, `sar -8 -1` over run-time counts and exits 0 at 1, `INT_MIN`, 1, -1 | constrains: the test precedes the call inside each guarded arm, and A24 carries the four masked words as rows so R4 and R9 to R11 are refused for being stuck, which MK5 and MK6 need |
| the consumers, design §3 item 1 | each sees the literal with no change of its own | `conv-struct`'s literal arm (`:800`), `fold-atoms`' literal arm (`:1599`), `operand-ok?` (`:1640-1644`), `quote-val` (`:881`); `eval-case` (`:712-718`) reduces a `v-con` scrutinee only | agrees |
| the bound rows A9 and A10, design §6 | a 5 s bound and a 64 MB bound | the judge's child runner `gj-run` takes a `Deadline` and a `Grace` (`lib/evidence/gate-judge.chiral:163-165`) and sets no memory limit: `proc-spawn`'s cgroup carries `cgroup.kill` alone (`lib/runtime/proc.chiral:73`, `:99`; `memory.max` occurs nowhere under `lib`, `grep -rl`, 0 files). `RLIMIT_AS` cannot carry one, since the entry stub reserves 64 GiB (`lib/lowering/compile-emit.chiral:50`): q2 under `ulimit -v 65536` prints `can't allocate arena`. `RLIMIT_DATA` does: under `ulimit -d 65536`, q2 checks `OK`, m22 exits 2 at 40 MB peak (646 MB uncapped, design §2.2), and `s3.prog` compiles and runs in 0.35 s at 16 MB peak | constrains: A9 and A10 compile through `/bin/sh -c 'ulimit -d 65536; "$0" <"$1" >"$2" && chmod +x "$2"'` under a 5000 ms deadline, so both bounds bind both rows, and a fold-off mutant ends in seconds inside the suite's cap (3072 MB, `tools/contain/contain.sh:24`) |
| the gate form, `records/author-calls.md:546` | Phase 72's shape | a native judge built by `judge_build`, a front end that resolves blobs and builds mutant compilers with `edit` and `mutant` (`tools/test/refine-bits.sh:43-51`, `:70-86`, `:98`) | agrees; 19 mutant compilers where Phase 72 builds 7, built serially |
| `E279`'s R3 (`docs/elements/specs/E279-refined-seats-fact-never-dropped-SPEC.md:332`) | retargeted in this commit, with `(need-lt (+ 3 1) 2)` admitted beside it (design §5 question 8) | R3's operand folds to 4 and `99999 < 4` fails, so R3 reads `load: cannot prove refinement`. Under `E279`'s MK1 (`:385`) the literal reaches `fold-atoms`' kept arm, so R3 leaves MK1's red set; under MK3 (`:387`) the syntactic rule still refuses `(+ 3 1)` as `BIND`, so R3 joins MK3's; MK4 (`:388`) reads `HB`'s `MM` first and keeps R3. MK2 (`:386`) leaves the literal arm alone, so R3 reads `CP` under it and stays out of its set. The admitted twin is this element's A8, same header and body | constrains: §3 step 1 edits Phase 77's judge and `E279`'s SPEC row. A8 lives once, in Phase 109, since a Phase 77 copy would restate it |
| the phase number | the next free after 108 | `grep` for `Phase 109`, `phase 109` and `run_phase 109` over `docs`, `tools/test` and `.planning` returns nothing; the last registration at `HEAD` is `run_phase 100` at `tools/test/run-tests.sh:425`, and another lane's uncommitted edit to that file moves it | constrains: Phase 109, re-checked at step 0 |

- **Constraints carried into §3:** the arm located by text; `kprim-op` and `ksh-ok?` named; the
  guard before the primitive; A9 and A10 under `RLIMIT_DATA` and a deadline; A24 carrying the four
  masked words; Phase 77's R3 and its red sets moved; Phase 109.
- **Refusals:** none.

### Prior art

`records/findings.md:5905`, FD-198. Lean 4 reduces `Nat` operations only when both arguments reach
literals, in `whnf` and in lazy delta on closed terms, and caps a computed numeral because GMP
numerals grow; Agda computes a bound built-in by its primitive on closed terms. Both leave a
non-literal argument stuck, which MK2 enforces here. A one-word result owes no cap, and A9 and A10
measure that. In tree, `fold-prim` (`lib/lowering/upper/optimize.chiral:65-66`) refuses a zero
divisor the same way.

## 3. Change plan (ordered, commit-sized)

### Step 0: re-check, write nothing under `lib/` or `prog/`

- `E278` and `E279` landed: `run_phase 75` and `run_phase 77` in `tools/test/run-tests.sh`,
  `prog/gate-refine-seat.chiral` present. Stop otherwise.
- Phase 109 free, as §2's grep. Take the next free number otherwise and say so.
- `grep -cF '((v-ne h sp)    (v-ne h (snoc sp a)))' lib/typing/kernel.chiral` is 1; each needle of
  §4 occurs 0 times before step 1 (13 `(some (<op> a b))`, `(<=i 0 k) (<=i k 63)`,
  `not a literal`); `kprim-op`, `ksh-ok?`, `prim-fold` free over `lib` and `prog`.
- The census of design §2.4 re-run over `lib`, `prog`, `tools/test` with `E279`'s fixtures in:
  any closed arithmetic in a type position outside `E279`'s R3 is a mover to report before step 1.
- The joint `gate-check` baseline saved.
- Write the 34 new sources of §4 (R6 reuses its file) under `tools/test/samples/e308/` and check each on the base binary,
  recording each verdict as §4's baseline column predicts. A row that differs is reported with its
  cause before step 1.

### Step 1: the fold, Phase 109, the Phase 77 retarget

- **Target:** `lib/typing/kernel.chiral`, at `vapp` and the declare block.
  - Beside `vapp`'s declare (`:441`): `(declare prim-fold (-> Neut (List Value) Value))`.
  - Before `vapp`, three definitions, with a comment naming E308 and the design:

    ```
    (def ksh-ok? (-> I64 Bool) (lam (k) (and (<=i 0 k) (<=i k 63))))
    (def kprim-op (-> Str I64 I64 (Maybe I64))
      (lam (n a b)
        (case (str-eq n "+") (true (some (+ a b)))
        (false (case (str-eq n "-") (true (some (- a b)))
        (false (case (str-eq n "*") (true (some (* a b)))
        (false (case (str-eq n "/") (true (case (=i b 0) (true none) (false (some (/ a b)))))
        (false (case (str-eq n "%") (true (case (=i b 0) (true none) (false (some (% a b)))))
        (false (case (str-eq n "band") (true (some (band a b)))
        (false (case (str-eq n "bor") (true (some (bor a b)))
        (false (case (str-eq n "bxor") (true (some (bxor a b)))
        (false (case (str-eq n "shl") (true (case (ksh-ok? b) (true (some (shl a b))) (false none)))
        (false (case (str-eq n "shr") (true (case (ksh-ok? b) (true (some (shr a b))) (false none)))
        (false (case (str-eq n "sar") (true (case (ksh-ok? b) (true (some (sar a b))) (false none)))
        (false (case (str-eq n "mulhi") (true (some (mulhi a b)))
        (false (case (str-eq n "mulhu") (true (some (mulhu a b)))
        (false none)
        ;; then the closers that balance the 13 cases, 12 falses, the lam and the def
    (def prim-fold
      (lam (h sp)
        (case h
          ((n-prim n)
            (case sp
              ((cons x r1)
                (case r1
                  ((cons y r2)
                    (case r2
                      (nil
                        (case x
                          ((v-lit-i a)
                            (case y
                              ((v-lit-i b)
                                (case (kprim-op n a b) ((some k) (v-lit-i k)) (none (v-ne h sp))))
                              (_ (v-ne h sp))))  ; E308: second argument not a literal
                          (_ (v-ne h sp))))      ; E308: first argument not a literal
                      (_ (v-ne h sp))))
                  (_ (v-ne h sp))))
              (_ (v-ne h sp))))
          (_ (v-ne h sp)))))
    ```

    Each `kprim-op` line keeps its own `(some (<op> a b))` text on one line, since §4's needles
    are those texts. The `/` and `%` arms keep the guard and the call on one line each.
  - `vapp`'s arm: `((v-ne h sp)    (v-ne h (snoc sp a)))` becomes
    `((v-ne h sp)    (prim-fold h (snoc sp a)))`.
  - **Size:** about 40 lines. S.
- **Target:** Phase 109, new.
  - `prog/gate-prim-fold.chiral`: a raw entry module, entry `gate-prim-fold-main`, Phase 72's judge
    form (`prog/gate-refine-bits.chiral:1-40`), stdin lines `cc`, `tmp`, `fx <row> <blob>`,
    `mode full`, `mut <label> <compiler> <base-src> <mut-src>`. Its import closure holds no
    `typing/` module. Each compile is a child through `gj-run-argv` with
    `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"'`, A9 and A10 with `ulimit -d 65536; ` leading
    the command string and a 5000 ms deadline. A24's ELF runs through `gj-run`. Every row pinned as
    §4, every mutant source asserted to differ from the base and every mutant compiler from `cc`,
    each red set pinned whole. About 220 lines. M.
  - `tools/test/prim-fold.sh`: the front end in `refine-bits.sh`'s shape, `MOD=typing/kernel.chiral`,
    the fx loop over §4's 35 rows, the 19 `mutant` calls of §4 in order, the judge built and run
    last. Before the judge it asserts the A24 tie of §4. Mode `100755`. About 130 lines. M.
  - `tools/test/samples/e308/`: §4's sources, each under 10 lines except A24. A9 and A10 are 4 lines each,
    the design's b30 and m30 with `T` as §4 spells it.
  - `tools/test/run-tests.sh`: one line after the last `run_phase` line (`:425` at `HEAD`),
    `run_phase 109 "closed integer arithmetic in a type folds at evaluation (E308)" prim-fold.sh`.
- **Target:** Phase 77, `E279`'s gate.
  - `prog/gate-refine-seat.chiral`: R3's pinned verdict `BIND` becomes
    `load: cannot prove refinement` (a `CP` pin beside `BIND` and `MM` where the judge holds none);
    MK1's pinned set drops R3; MK3's gains R3. The source `tools/test/samples/e279/r03.chiral` is
    unchanged.
  - `docs/elements/specs/E279-refined-seats-fact-never-dropped-SPEC.md:332`: R3's verdict cell
    reads `cannot prove refinement`, with `E308` named as the cause; MK1's and MK3's predicted sets
    at `:385`, `:387` follow. In place, so no line below moves.
- **Build rule:** `lib/typing/kernel.chiral` is compiler source, so [[working-discipline]]'s recipe
  applies whole: `build-new`, generations from one blob, a non-empty check before each `cmp`, a
  stop at `C4`. Emission is untouched and no compiler source holds closed arithmetic in a type
  (step 0 census), so the first agreement expected is `C1 == C2`. Phase 109, Phase 77 and Phase 75
  green under the candidate, then under the promoted binary.
- **Commit:** one land commit naming `E308` and the `E279` retarget, pathspecs: the kernel,
  the two Phase 109 files, `tools/test/samples/e308/`, `run-tests.sh`'s one line,
  `prog/gate-refine-seat.chiral`, `E279`'s SPEC, the roster row and the ledger row.

## 4. Conformance gate

- **Named phase:** 109,
  `run_phase 109 "closed integer arithmetic in a type folds at evaluation (E308)" prim-fold.sh`.
- **The sources.** Each is `; E308 <row>: <claim>`, `(import "prelude/prelude")`,
  `(data Ix ((n I64)))`, the row's definitions, then `(def compile-main (=> I64 I64) (lam (n) 0))`.
  A row reading `X at Y` is `(def f (-> (Ix Y) (Ix X)) (lam (x) x))`. `HN` is
  `(def need-lt (-> (w n I64) (refine I64 (< n)) I64) (lam (n v) v))`; `HS` is
  `(def step (-> (w c I64) (Ix c) (Ix (+ c 1))) (lam (c x) x))`. `MM` is `load: type mismatch`;
  `CP` is `load: cannot prove refinement`. A refused row is exit 1, no output, its first `load:`
  line as pinned; an admitted row is exit 0 and a non-empty output. `INT_MIN` and `MAX` stand for
  the literals `-9223372036854775808` and `9223372036854775807`. `T` in A9 and A10 is 31 nested lets on
  one line, `(let (a0 (+ 1 1)) (let (a1 (+ a0 a0)) … (let (a30 (+ a29 a29)) a30)…)`, each doubling the
  last: the design's b30 and m30 (§2.2), 1556 and 843 bytes. Folded, `T` is `2147483648`.

| row | definitions | after | base (step 0) |
|---|---|---|---|
| A1 | `(+ 0 1)` at `1` | compiled | `MM` (q1) |
| A2 | `(+ 0 1)` at `(+ 1 0)` | compiled | `MM` (q4) |
| A3 | `(* 3 5)` at `15` | compiled | `MM` |
| A4 | `(+ MAX 1)` at `INT_MIN` | compiled | `MM` (q9) |
| A5 | `HS`, `(def two (-> (Ix 0) (Ix 1)) (lam (x) (step 0 x)))` | compiled | `MM` (q13) |
| A6 | `HS`, `(def two (-> (Ix 0) (Ix 2)) (lam (x) (step 1 (step 0 x))))` | compiled | `MM` (q14) |
| A7 | `(band 7 3)` at `3` | compiled | `MM` (q19) |
| A8 | `HN`, `(def u1 (-> I64 I64) (lam (u) (need-lt (+ 3 1) 2)))` | compiled | `BIND` (`E279`) |
| A9 | `(def f (-> (Ix T) (Ix T)) (lam (x) x))`, `T` as below; 64 MB data, 5 s | compiled | timed out (137 s uncapped, design §2.2) |
| A10 | `(def f (-> (Ix T) (Ix 0)) (lam (x) x))`; 64 MB data, 5 s | `MM` | exit 2 under the data limit (m22's measure) |
| A11 | `(def g (refine I64 (< (+ 3 1))) 2)` | compiled | the operand-form refusal (q5) |
| A12 | `(- INT_MIN 1)` at `MAX` | compiled | `MM` |
| A13 | `(/ -7 2)` at `-4` | compiled | `MM` |
| A14 | `(% -7 2)` at `1` | compiled | `MM` |
| A15 | `(/ INT_MIN -1)` at `INT_MIN` | compiled | `MM` |
| A16 | `(% INT_MIN -1)` at `0` | compiled | `MM` |
| A17 | `(bor 6 3)` at `7` | compiled | `MM` |
| A18 | `(bxor 6 3)` at `5` | compiled | `MM` |
| A19 | `(shl 1 63)` at `INT_MIN` | compiled | `MM` |
| A20 | `(shr -8 1)` at `9223372036854775804` | compiled | `MM` |
| A21 | `(sar -8 1)` at `-4` | compiled | `MM` |
| A22 | `(mulhi -1 2)` at `-1` | compiled | `MM` |
| A23 | `(mulhu -1 2)` at `1` | compiled | `MM` |
| A24 | s1's form: `(let (z (- n n)) …)` and one `chk` per line below; the ELF is run | exit 0 | exit 0 |
| R1 | `HN`, `(def u1 (-> I64 I64) (lam (u) (need-lt (+ 3 1) 9)))` | `CP` | `BIND` (`E279`) |
| R2 | `(def f (-> (w n I64) (Ix (+ n 0)) (Ix n)) (lam (n x) x))` | `MM` | `MM` (q12) |
| R3 | `(/ 1 0)` at `0` | `MM`, no signal | `MM` |
| R4 | `(shl 1 64)` at `1` | `MM` | `MM` |
| R5 | `(def k I64 1)`, `k` at `1` | `MM` | `MM` |
| R6 | `tools/test/samples/e259/b4_negative.prog`, resolved in place | `CP` | `CP` (measured at `HEAD`) |
| R7 | `(def g (refine I64 (< (+ 3 1))) 9)` | `CP` | the operand-form refusal (q5) |
| R8 | `(% 1 0)` at `0` | `MM`, no signal | `MM` |
| R9 | `(shl 1 -1)` at `INT_MIN` | `MM` | `MM` |
| R10 | `(shr 1 64)` at `1` | `MM` | `MM` |
| R11 | `(sar -8 -1)` at `-1` | `MM` | `MM` |

- **A24 and its tie.** `a24.chiral` is s1's form (design §2.2): it defines
  `(def chk (-> I64 I64 I64 I64 I64) (lam (i got want rest) (case (=i got want) (true rest) (false i))))`,
  and `compile-main` is `(let (z (- n n))` over one `chk` per line, flush left and left open, then
  `0` and the closers. The comment of each row in A1 to A8 and A11 to A23 reads
  `; E308 A<i>: (<op> <a> <b>) = <w>`; A2, A5, A6, A8 and A11 name `(+ 1 0) = 1`, `(+ 0 1) = 1`,
  `(+ 1 1) = 2`, `(+ 3 1) = 4`, `(+ 3 1) = 4`. Each such row owns two lines of `a24.chiral`:
  `(chk <i> (<op> (+ z <a>) <b>) <w>` with the second operand a literal, the immediate path, and
  `(chk <200+i> (<op> (+ z <a>) (+ z <b>)) <w>` with both at run time, the register path the
  checker's own primitive runs. R4 and R9 to R11 read `; E308 R<i>: (<op> <a> <b>) masks to <w>` and
  own `(chk <100+i> (<op> (+ z <a>) (+ z <b>)) <w>`, the count at run time. The front end builds each
  line from its comment and requires `grep -cxF` to count it once, a whole-line match, so a `<w>` of
  `1` never matches a line ending `10`. A miss fails the phase. Every admitted literal and every
  masked word is then one the run computes on both paths. A24 exits at the first failing row's number,
  at most 223.
- **Mutants.** Each is one literal patch to `typing/kernel.chiral` in a scratch `lib/`, refused
  unless its needle occurs on one line and the file changed (`refine-bits.sh:43-51`).

| mutant | needle → replacement | breaks | predicted red set |
|---|---|---|---|
| M0 | none, `cc` | nothing | empty |
| MK1 | `(prim-fold h (snoc sp a))` → `(v-ne h (snoc sp a))` | the fold off | A1 to A23, R1, R7 |
| MK2 | `(_ (v-ne h sp))))      ; E308: first argument not a literal` → `(_ (case (str-eq n "+") (true (case y ((v-lit-i b) (case (=i b 0) (true x) (false (v-ne h sp)))) (_ (v-ne h sp)))) (false (v-ne h sp))))))      ; E308: first argument not a literal` | the fold fires at a non-literal argument, as the identity `(+ x 0) = x` | R2 |
| MK3 | `(true (case (=i b 0) (true none) (false (some (/ a b)))))` → `(true (some (/ a b)))` | divisor 0 computed for `/`: the checker reaches `ud2` | R3, signaled |
| MK4 | `(true (case (=i b 0) (true none) (false (some (% a b)))))` → `(true (some (% a b)))` | divisor 0 computed for `%` | R8, signaled |
| MK5 | `(and (<=i 0 k) (<=i k 63))` → `(<=i 0 k)` | the count's upper bound | R4, R10 |
| MK6 | `(and (<=i 0 k) (<=i k 63))` → `(<=i k 63)` | the count's lower bound | R9, R11 |
| MT1 | `(some (+ a b))` → `(some (- a b))` | `+` as `-` | A1, A2, A4, A5, A6, A8, A10, A11 |
| MT2 | `(some (- a b))` → `(some (+ a b))` | `-` as `+` | A12 |
| MT3 | `(some (* a b))` → `(some (+ a b))` | `*` as `+` | A3 |
| MT4 | `(some (/ a b))` → `(some (% a b))` | `/` as `%` | A13, A15 |
| MT5 | `(some (% a b))` → `(some (/ a b))` | `%` as `/` | A14, A16 |
| MT6 | `(some (band a b))` → `(some (bor a b))` | `band` as `bor` | A7 |
| MT7 | `(some (bor a b))` → `(some (bxor a b))` | `bor` as `bxor` | A17 |
| MT8 | `(some (bxor a b))` → `(some (bor a b))` | `bxor` as `bor` | A18 |
| MT9 | `(some (shl a b))` → `(some (shr a b))` | `shl` as `shr` | A19 |
| MT10 | `(some (shr a b))` → `(some (sar a b))` | `shr` as `sar` | A20 |
| MT11 | `(some (sar a b))` → `(some (shr a b))` | `sar` as `shr` | A21 |
| MT12 | `(some (mulhi a b))` → `(some (mulhu a b))` | `mulhi` as `mulhu` | A22 |
| MT13 | `(some (mulhu a b))` → `(some (mulhi a b))` | `mulhu` as `mulhi` | A23 |

  MK1's set is the base column's movers, since the base binary is MK1's semantics; A9 reads timed
  out and A10 exit 2 under it. MT1's set is wide because `+` carries A1 to A6 and the doubling:
  under it A10's lets all read 0, so `(Ix 0)` is admitted, while A9's two sides stay equal. A24 is
  in no set: it runs native code the checker never touches. R5 and R6 move under no mutant. They
  hold the fold away from a global and from the term-level `check-against` path as built. The sets are reasoned
  from §3's code and are unrun; the first green run records each, and a set that differs is
  reported with each row's cause before it is pinned. A mutant whose set is empty fails the phase.
- **Baseline:** the step 0 `gate-check` baseline with `E278` and `E279` in; Phase 109 absent; the
  sources reading §4's base column.
- **Expected:** Phase 109 green on one line, every row `ok`, M0 empty, 19 sets pinned; Phase 77 green
  with R3 at `CP`; every other phase as the baseline.
- **Done when:** Phase 109 is green with M0 empty and MK1 to MK6 and MT1 to MT13 pinned, each as
  predicted or reported, Phase 77 green with R3 retargeted, and the suite otherwise matching the
  step 0 baseline, under the candidate and again under the promoted binary.

## 5. Residue and links

- **Deliberately unbuilt:**
  - Comparisons `=i <i <=i`: limit L1, `E278` settles the stuck case first (design §5 question 4).
  - A closed sum checked against a refinement at term level (t1): limit L2. `check-against` reads
    the term (`lib/typing/kernel.chiral:1678-1690`). GAP-23's owner line records t1 under `E41`
    (`records/lenses/gaps.md:324`); the arc holds no row for it.
  - Open doubling (ob24): limit L3, `checker-core/CK54`.
  - PRB-17's extreme bounds, now also spelled `(< (+ MAX 1))`: `E09`.
  - An extern declaring a table name at another type (x2): `E204`, extern honesty.
- **Holes found, for the session to row:**
  - L2 has no roster row in [[arcs/checker-core-arc]]; design §6 reports it to the arc and none
    exists at `HEAD`. GAP-23 holds it as a gap (`records/lenses/gaps.md:324`).
- **Phase 109's cost, measured 2026-11-09 at `HEAD` `d1ac94ee`.** One mutant compiler built as
  `refine-bits.sh:70-86` builds it (a scratch `lib/` with one kernel edit, `prog/compiler.prog`
  resolved, then compiled by `bin/chirality-bin` under `ulimit -s unlimited`), alone under
  `tools/contain/contain.sh -m 1024 -t 900`: 3.66 s wall end to end, peaks 632 MB and 634 MB over two
  runs, a 1,060,321-byte blob to a 2,060,664-byte compiler. One prelude-only row compiles in 23 to
  27 ms at 17 MB (q2, q15, q16), and q1's refusal in 8 ms. The builds run serially and each scratch
  `lib/` is removed before the next, so Phase 109's peak is one build's, about 634 MB, under the
  suite's 3072 MB cap (`tools/contain/contain.sh:24`). Its wall time is about 70 s of builds for 19
  mutants, then about 700 row compiles (35 rows under `cc` and 19 mutants) at under 0.1 s each, and
  MK1's A9 at its 5 s deadline: about 100 s in all. The suite declares no time budget
  (`contain.sh -t` defaults to none). No cut is owed.
- **Follow-on:** `E286` lands after this element (design §5 question 8).
- **Related:** [[arcs/parts/checker-core-CK37]], [[arcs/parts/checker-core-CK43]],
  [[arcs/parts/memory-discipline-M4]], [[banks/attack-position]],
  `docs/elements/specs/E279-refined-seats-fact-never-dropped-SPEC.md`, `records/findings.md` FD-198.

## 6. SPEC audit, 2026-11-09

Read at `HEAD` `d1ac94ee`. `lib/`, `bin/`, `prog/` and `tools/` are unchanged from `89697e03`
(`git diff --quiet`), and `bin/chirality-bin` is sha256 `c455d4ad46b4…`. Probes ran under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/mb/`, each alone
under `tools/contain/contain.sh -m 1024`: one mutant compiler build, four resolved row compiles, and
q2, m22, m30 and s3 compiled under `ulimit -d 65536`, where q2 and s3 compile in under 50 ms and m22
and m30 exit 2 in under 52 ms, which is A10's MK1 verdict and A9's and A10's bound as §2 states.

| # | check | result |
|---|---|---|
| 1 | Citation truth | every `lib/typing/kernel.chiral` span of §2 and §5 read off the file (`:40-43`, `:441`, `:577`, `:593-595`, `:712-718`, `:767-772`, `:800`, `:881`, `:1599`, `:1640-1644`, `:1678-1690`), and `prelude.chiral:59-76`, `optimize.chiral:60-66`, `gate-judge.chiral:163-165`, `compile-emit.chiral:50`, `contain.sh:24`, `refine-bits.sh:43-51`, `:70-86`, `:98`, `author-calls.md:546`, `findings.md:5905` and `E279`'s `:332`, `:385`, `:387`, `:388` hold. FIX: `mach.chiral:172-178` stopped before the `ud2` line, now `:173-183`; `E278`'s SPEC cites `vapp`'s fallthrough as `:762`, which §2 had reported as `:772`; `run-tests.sh:425` is the last registration at `HEAD` and the working tree's other lane moves it, so step 1 places the line after the last `run_phase`; the no-memory-limit claim now carries its grep |
| 2 | Code-forces honesty | each target opened; no shape re-decided. The `E279` retarget re-derived against that SPEC's needles: R3's literal reaches `fold-atoms`' literal arm under MK1 and MK2 (out of both sets), meets the syntactic rule under MK3 (joins), and reads `HB`'s `MM` under MK4 (stays). FIX: MK2 named. No other `E278` or `E279` row holds closed arithmetic (`grep`, one row and one prose line) |
| 3 | Plan sizing | step 0 writes nothing under `lib/` or `prog/`; step 1 is one land commit with the build rule whole and `C1 == C2` argued. FIX: the samples line no longer leans on scratchpad files for A9 and A10 |
| 4 | Gate soundness | 19 mutants. Every needle is absent from the live kernel and from `E278`'s and `E279`'s SPECs (`grep -cF`, 0 each) and occurs once in §3's planned text, which `refine-bits.sh:43-51`'s `edit` requires. MK2's replacement balances against the four closers it displaces. Each predicted set re-derived row by row: MK1 is the base column's movers; MK5 and MK6 split R4, R10 from R9, R11 by which bound admits the masked count; MT1's eight rows follow from `+` reading as `-` in A10's doubling and in A8's and A11's bound; MT2 to MT13 each move one name's rows. The Euclidean words of A13, A14 and the masked words of R4, R9 to R11 match s1 and s3. FIX: MK4's needle spelled out; A9's and A10's `T` written into §4; `chk` and A24's layout written into §4; the tie made a whole-line `grep -cxF` count of one, since an unanchored `grep -F` would pass a `<w>` of `1` on a line ending `10`; A24 gains a register-path line per A row beside the immediate-path one, restoring the design's "operands offset by a run-time zero" and covering the instruction the checker's own fold runs; A2's tie named |
| 5 | Residue | `E09` (the tree's padded spelling of `E9`), `E204`, `E278`, `E279`, `E286` minted. FIX: L2's line names GAP-23's owner line, which records t1 under `E41`; the cost hole closed by measurement (§5) |

Prior art: FD-198 (`records/findings.md:5905`) carries Lean 4 and Agda, and the SPEC cites it at §2.
Phase 109's measured cost is in §5: about 634 MB peak and about 100 s, inside the suite's cap with
no cut.

**Verdict: PASS.** No author-tier FLAG. Next: implement `E308` once `E278` and `E279` land.
