---
row: enforcement/N35
arc: enforcement
title: the reference interpreter's comparison arms: `eval-prim` computes `=i`, `<i` and `<=i` as `fold-cmp` does. Today it answers 0 for all three (`lib/lowering/tal/eval.chiral:86-95`). The first precondition `N23` names, and `N13`'s target needs it ⚑ **Widened 2026-10-01 to the evaluator's whole residue from `N23`** (`docs/arcs/parts/enforcement-N23.md:290-291`, [[records/enforcement-arc]] EN-40). `eval-prim` also defines the ops on `dead`'s failing path and answers `r-err` for an op it lacks, where `:88` and `:95` answer `(v-i64 0)`; and `tal-eval` carries the literal table, so a `(i-const d (tt-str) ix)` evaluates to its string where `:131` reads every `i-const` as `v-i64`. One function and one table in one module make one row. `docs/definitions/bug-classes.md:95` reads the repair as unrostered
kind: primitive
origin: new
req: 3
status: draft
updated: 2026-10-03
---

# enforcement/N35: the reference interpreter's op table and literal table

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** `tal-eval` gives every lowered TFn the value its definition
  gives it. `eval-prim` computes each of the 40 op names the lowering can emit,
  from the op's definition, with the arithmetic edges pinned; an op outside the
  40 or an ill-shaped operand list answers `r-err` naming the op; and `tal-eval`
  reads a `tt-str` constant through the literal table the lowering built. A gate
  checks every op against constants written from the definitions, and one mutant
  per op class reddens it.
- **Serves:** requirement 3 of [[arcs/enforcement-arc]]
  (`docs/arcs/enforcement-arc.md:126`), "The check agrees with the compiler it
  checks", whose second half is that agreement runs both ways. An evaluator that
  answers 0 for 35 ops makes agreement by fabrication. The row is also the first
  precondition of requirement 7's first half, `enforcement/N23`
  (`docs/arcs/parts/enforcement-N23.md:208-216`), and of
  `independent-judgment/J9` (`docs/arcs/independent-judgment-arc.md:113`).
- **Goal:** [[goals/enforcement]], condition 3
  (`docs/goals/enforcement.md:46-51`, ⚑ Audit 2026-10-04: was `:39-44`), observed in part "by the folder, the
  reference interpreter and native code computing one value".

## 2. What the tree holds

Measured 2026-10-03 at `47ac3a8`. The probes below were compiled in the session
scratchpad by `bin/chirality-bin`; nothing under the tree was written.

- **Bank:** [[banks/verification]]. Shard 7 (`docs/banks/verification.md:260-263`)
  ranks an expectation's source: external, independent in-house reference,
  meaning-of-the-form hand-derived, implementation-derived golden admitted only
  as a labelled regression net. The coverage map row for tal to `Mach` ops
  (`:485`) names "`tal-eval` vs a native run" as the in-house instrument, and
  `:643` ranks it rank 2, correlated. Shard 9 (`:468-477`) pairs `interp` with
  `tal-eval` (E169). No shard holds the evaluator's op coverage.
- **Settled and provisional texts.** `docs/definitions/tal-spec.md` is the
  provisional golden object (E71, `:12-17`): observables are a value, a halt or a
  crossing (`:43-46`), and `div` by zero is `obs-halt` (`:67-69`). Its admission
  rule, "a new tal instruction is a new spec entry first" (`:58-60`), is on the
  ownership track: E71 is `ownership-and-trust/O2`
  (`docs/arcs/ownership-and-trust-arc.md:55`), track `OT`, SPEC audit BLOCKED
  (`docs/elements/ledger.md:138`). The `I64` promise, two's-complement wrap and
  Euclidean division, is stated at `lib/lowering/upper/optimize.chiral:7-8` and
  gathered by [[records/findings]] FD-57 §1 (`records/findings.md:1595`).

| what exists | where | rung | reached by |
|---|---|---|---|
| `tal-eval`: fuel-bounded, register file and byte store threaded | declared `lib/lowering/tal/eval.chiral:98`, defined `:111-112`, spine `:114-187` | SEEDED | zero importers: `grep -rn 'lowering/tal/eval' lib prog tools` finds none outside the file |
| `eval-prim`: `+ - * / %` over two `v-i64`; `(v-i64 0)` for a non-`I64` operand pair (`:88`) and for every other op name (`:95`); `/` and `%` unguarded (`:93-94`) | `eval.chiral:85-95` | SEEDED | `eval-instr`'s `i-prim` arm, `:132-134` |
| `i-const`: every constant reads as `(v-i64 v)` whatever its type | `eval.chiral:131` | SEEDED | `eval-instr` |
| the cell machinery: `i-bnew`, `i-bget`, `i-bput`, `i-blen` over `Store` | `eval.chiral:148-171` | SEEDED, unreached by lowered code: no file under `lib/lowering/upper/` constructs these four, and the byte routines that do are erased `ti-*` code (`lib/lowering/tal/bytes.chiral:54-57`) | nothing |
| `Val`: `v-i64`, `v-str`, `v-cell`, `v-con`; no `Bytes` value | `eval.chiral:24-28` | SEEDED | the spine |
| `RunR` and `ER`: ok, err, out-of-fuel; no halt | `eval.chiral:30-31` | SEEDED | the spine |
| the soundness cross-check the header names: no `ck-ok` program evaluates to `r-err` | `eval.chiral:10-11` | unrun | `independent-judgment/J9` |
| the lowerable op names: 16 parsed by `op-parse`, 24 rows of `prim2lib-table`, and `bget`, `blen`, `str-len` admitted again by name. 40 distinct | `lib/lowering/tal/erase.chiral:91-108`, `:112-143`; `lib/lowering/compile-back.chiral:275-284` | IMPLEMENTED | `first-nonlowering-instr`, `compile-back.chiral:287-294` |
| the op signatures | `lib/prelude/prelude.chiral:59-74` (I64), `:78-92` (Str), `:96-104` (Bytes), `:128-130` (`Cover`, `Pix`, `bover`); `Unit` `:17`, `Bool` `:18`; `lib/ports/fd.port:32` (`adopt-fd`); `prog/prapanca/backend.chiral:37-57` (`backend-open`, `be-base`, `backend-close`, `BePeekR`, `be-peek`) | IMPLEMENTED | the front |
| the native routines: Str and Bytes are one cell (`bytes.chiral:8-10`); `nb-id` (`:23`) for `str->bytes`, `bytes->str`, `adopt-fd`, `backend-open`, `be-base`; `nb-be-peek` (`:25-38`); `nb-be-close` (`:40-51`, ⚑ Audit 2026-10-04: were `:26-39`, `:41-51`); an inverted slice is empty and `j > len` faults (`:128-132`); pack is little-endian, domain non-negative (`:15-17`, `:188`); search answers -1 when absent (`:330`) | `lib/lowering/tal/bytes.chiral` | IMPLEMENTED | `native-lib` |
| fold's two rules: `fold-prim` with `/` and `%` refusing `b = 0`; `fold-cmp` rendering a host comparison through `bool->cn`; a folded comparison becomes `(i-con dst "Bool" cn nil ty)` | `optimize.chiral:60-67`, `:68-73`, `:59`, `:92` | IMPLEMENTED | `opt-tfns`, `compile-back.chiral:243-247` |
| the literal table: `CEnv`'s `lits (List Str)`; `lower-defs` threads `lits` and returns it in `br-ok`; a string literal lowers to `(i-const d (tt-str) ix)` | `lib/lowering/tal/ssa.chiral:50`; `compile-back.chiral:249-258`; `lib/lowering/upper/lower.chiral:241-244` | IMPLEMENTED | every compile |
| the other `i-const` types the lowering emits: `tt-i64` (`lower.chiral:240`, `:257`, `:339`) and the `tt-word` placeholder `0` (`:405`, EN-14 at `:386`). None is `tt-bytes` or `tt-data` | `lib/lowering/upper/lower.chiral` | IMPLEMENTED | `expr`, `tail` |
| the pinned-golden data form: `spec-div`, seven vectors with `INT_MIN / -1` and `/0 -> obs-halt` | `lib/lowering/tal/spec.chiral:86-109` | SEEDED, zero importers | nothing |
| `nb-i64s` on `I64` minimum: SIGSEGV | `records/lenses/problems.md:1094` PRB-78; `docs/arcs/parts/enforcement-N24.md` §2 reading 3 | open, no roster row | FD-57 §6 (`records/findings.md:1615-1617`) gives the unsigned-magnitude route |
| an out-of-range slice and index: `(blen (bslice (str->bytes "abc") 0 99))` is 99 and `(bget (str->bytes "abc") 999999999)` is SIGSEGV | `docs/arcs/enforcement-arc.md:120-122` (measured 2026-09-10) | open | `E176` holds the `nb-bslice` repair (`docs/elements/ledger.md:318`); `enforcement/N20` (E198) holds the census |
| the other evaluator: its `Term` carries neither a prim, a literal string nor a global | `lib/evidence/interp.chiral:17-20`, `Term` `:31-38` | SEEDED | `lowering-and-emit/LE19` (totality, fuel) and `LE32` (the pure extern face) |

**Four readings taken this run.**

1. **`tal-eval` ran for the first time, and every defect the row names
   reproduces.** A scratch probe importing `lowering/tal/ssa` and
   `lowering/tal/eval` built in 0.19 s and printed, for one-instruction TFns over
   `(v-i64 3) (v-i64 3)`:

   | TFn | answer |
   |---|---|
   | `(i-prim 2 "=i" (0 1))` | `r-ok v-i64 0` |
   | `(i-prim 2 "band" (0 1))` | `r-ok v-i64 0` |
   | `(i-prim 2 "nosuchop" (0 1))` | `r-ok v-i64 0` |
   | `=i` feeding a `tt-case` on `true`/`false` | `r-err case: scrutinee is not a constructor` |
   | `(i-const 0 (tt-str) 7)` | `r-ok v-i64 7` |

2. **The evaluator dies on a zero divisor.** `(i-prim 2 "/" (0 1))` over
   `3, 0` killed the probe process with SIGILL, exit 132: `eval.chiral:93` runs
   the host `/`, which the compiler emits through the guarded sequence that traps
   (`lib/lowering/x64/mach.chiral:259`, per FD-57 §1). A reference that traps is
   no reference for the trap.
3. **Native edges, measured by a second scratch probe** with each operand passed
   through `(bor (band n 0) x)` so no pass folds it (`prog/e189-widening-multiply.prog:38-42`):

   | expression | native answer |
   |---|---|
   | `(shl 1 64)`, `(shl 1 -1)` | 1, `8000000000000000` (count taken mod 64) |
   | `(sar -8 1)`, `(shr -1 60)` | -4, 15 |
   | `(% INT_MIN -1)`, `(% -7 2)`, `(% -7 -2)` | 0, 1, 1 (Euclidean) |
   | `(pack-u32 -1)`: length, byte 3; `(unpack-u32 (pack-u32 -1) 0)` | 4, 255, `00000000ffffffff` |
   | `(unpack-u16 (pack-u16 65537) 0)` | 1 (low 16 bits) |
   | `(str-find "abc" "")`, `(str-find "abc" "z")` | 0, -1 |
   | `(str-find-from "abc" "c" 5)`, `(str-find-from "abc" "a" -1)` | -1, 0 |
   | `(brepeat "ab" 0)` length, `(str-sub "abcdef" 4 2)` length | 0, 0 |
   | `(i64->str -42)`, `(i64->str INT_MAX)` | `-42`, `9223372036854775807` |

4. **`eval.chiral` is outside the compiler's import closure.** No file imports
   it, and `chirality_blob_file "lib:prog" prog/compiler.prog` assembles 857,342
   bytes holding 0 occurrences of `def eval-prim` or `def tal-eval` and 1 of
   `def fold-cmp`. The BUILD RULE does not apply to an edit of it.

**Op census.** The 40 names, by class, with the definition each arm answers to.
"Host" means the evaluator calls the prelude extern of the same name, which the
compiler lowers to the routine in the last column.

| class | ops | definition | native routine | edges |
|---|---|---|---|---|
| C1 wrap arithmetic | `+ - *` | two's-complement wrap (`optimize.chiral:7-8`) | one ALU instruction (FD-57 §1) | `INT_MAX + 1 = INT_MIN`, `INT_MIN * -1 = INT_MIN` |
| C2 division | `/ %` | Euclidean, `0 <= r < abs(b)` (`tal-spec.md:70-72`) | `x-div-guarded`, `x-mod-guarded`, `x-div-imm`, `x-mod-imm` (`mach.chiral:299`, `:305`, `:911`, `:931`) | `b = 0` halts (`tal-spec.md:67-69`); `INT_MIN / -1 = INT_MIN` (`spec.chiral:107`); `INT_MIN % -1 = 0` (reading 3) |
| C3 comparison | `=i <i <=i` | signed order, answered as a `Bool` constructor (`fold-cmp`, `optimize.chiral:68-73`, `:59`) | `cmp` and `setcc` (FD-57 §1) | `INT_MIN < INT_MAX`; equal operands |
| C4 high multiply | `mulhi mulhu` | the high 64 bits of the signed and the unsigned 128-bit product (`prelude.chiral:73-74`) | E189's encodings | `tools/test/mul-widen.sh` rows R1 to R6 |
| C5 shift | `shl shr sar` | count taken mod 64 (`docs/examples/E96-bitwise-ops.md:213`); `shr` zero-fills, `sar` sign-fills (`prelude.chiral:70-72`) | one instruction each (FD-57 §3) | counts 0, 63, 64, -1 (reading 3) |
| C6 bitwise | `band bor bxor` | bitwise over the 64-bit word | one instruction each | -1 and `INT_MIN` |
| C7 length and index | `str-len blen bget` | byte length; the byte at `i` as 0 to 255 | `nb-blen`, `nb-bget` (`bytes.chiral:54-57`) | `bget` outside `0 <= i < len` has no meaning (§5 decision 4) |
| C8 build | `str-sub bslice str-cat bcat brepeat` | `[i, j)` slice, empty when `j < i` (`bytes.chiral:128-132`); concatenation; `n` copies | `nb-bslice`, `nb-bcat`, `nb-brepeat` | `j > len` or `i < 0` has no meaning; `n = 0` |
| C9 search and equality | `str-eq str-find str-find-from` | bytewise equality as `Bool`; first offset at or after `start`, else -1 (`bytes.chiral:330`) | `nb-beq`, `nb-bfind`, `nb-bfind-from` | empty needle answers 0; `start > len` answers -1 (reading 3) |
| C10 conversion | `i64->str str->bytes bytes->str` | decimal with a leading `-`; identity between the two types (`bytes.chiral:8-10`, `:23`) | `nb-i64s`, `nb-id` | `INT_MIN` is `-9223372036854775808` (FD-57 §6); native SIGSEGV (PRB-78) |
| C11 pack | `pack-u32 unpack-u32 pack-u16 unpack-u16` | little-endian low 32 or 16 bits; unpack reads unsigned at an offset (`bytes.chiral:188`) | `nb-pack32`, `nb-unpack32`, `nb-pack16`, `nb-unpack16` | -1 packs to four `ff` and unpacks to `0xffffffff` (reading 3); the routine's comment states the non-negative domain only (`:15-17`) |
| C12 peels | `adopt-fd backend-open be-base backend-close be-peek` | identity for the first three; `Unit` for `backend-close`; `(be-peek-r base b)` with both fields the handle | `nb-id`, `nb-be-close`, `nb-be-peek` (`bytes.chiral:23-51`) | none |
| C13 composite | `bover` | source-over of one premultiplied pixel per coverage byte, `n = min(blen cover, blen dst / 4)` (`prelude.chiral:106-127`, FD-33) | `nb-bover` (`bytes.chiral:778`) | `tools/test/span-over.sh` G4 |

Of the 40, `eval-prim` computes five today, so 35 answer `(v-i64 0)`, and three
of the 35 (C3) should answer a constructor where they answer an integer.

## 3. The delta

1. **35 op arms**, C1 to C13 less the five built, each answering from the
   definition in the census.
2. **A guarded division**: `b = 0` answers a halt for `/` and `%`, so the
   evaluator survives the program's trap (reading 2).
3. **A halt in the result sums**, `RunR` and `ER`, distinct from `r-err`, because
   a well-typed program that divides by zero has a meaning (`tal-spec.md:44-45`)
   and `J9`'s property is stated over `r-err`.
4. **A `Bytes` value** in `Val`, since C7, C8, C10, C11 and C13 return or take
   one and `Val` has none.
5. **`r-err` naming the op** for a name outside the 40 and for an ill-shaped
   operand list, where `:88` and `:95` answer 0.
6. **Range guards** on C7 and C8 and on `str-find-from`'s start, answering
   `r-err`: the native routine reads outside the cell there, so the program has
   no meaning, and the evaluator must not read outside its own buffer either.
7. **`i64->str` written in the evaluator** over the unsigned magnitude, since the
   host routine is the one PRB-78 convicts.
8. **The literal table**: `tal-eval` takes the `(List Str)` the lowering
   built, and `i-const` answers by its type: `tt-i64` and `tt-word` to `v-i64`,
   `tt-str` to the `v-str` at the index or `r-err` past the end, any other type
   `r-err`.
9. **A gate**: a vector per op from the definition, a row tying the op list to
   the lowerable set, unknown-op and literal rows, a fold agreement row for the
   eight ops `fold` rewrites, and one mutant per op class. ⚑ Audit 2026-10-04: its judgment half is a native judge on E208's floor, no shell gate (`records/author-calls.md:546`, `docs/arcs/parts/enforcement-N10.md:279-284`).

Nothing in the compiler's closure changes. `N23`'s verdict, corpus and placement
stay `N23`'s; `N13`'s pairing stays `N13`'s; the native routines' own defects
stay with `E176`, `N20` and PRB-78. ⚑ Audit 2026-10-04, the seam: `r-halt` and `v-bytes` are new to what `N23`'s verdict (its §3 item 2) and `N13`'s relation read from `tal-eval`, and both are unbuilt; each SPEC owes an arm for the two, and `tal-spec.md:43-46` already keeps a halt apart from a value.

**Verdict:** a real delta.

## 4. The shapes

Five axes differ in the tree.

### Axis 1: how a non-value is reported

**Shape H1, `r-err` for everything.**
- **Costs:** least: `eval-prim` returns a two-way sum and `RunR` is untouched.
- **Forbids:** `J9`'s statement holding over any program that divides by zero,
  though such a program has a defined observable. `N23` would read a trap as an
  evaluation failure.

**Shape H2, a halt constructor beside `r-err`.** `RunR` and `ER` gain a halt;
`eval-prim` returns a three-way sum: a value, a halt, or an error naming the op.
- **Costs:** two constructors and one arm in each consumer of `RunR` and `ER`
  inside `eval.chiral` (`:116-118`, `:124-127`, `:141-144`). The names are fresh:
  `r-halt`, `e-halt` and `v-bytes` occur 0 times in the compiler blob, while
  `p-ok` and `p-err` occur 135 and 159 times, so the SPEC names the prim sum's
  constructors with that in view.
- **Forbids:** conflating a defined trap with no meaning. That is what
  `tal-spec.md`'s observables already separate.

### Axis 2: the `Bytes` value

**Shape V1, `v-str` for both**, as the floor's one cell does (`bytes.chiral:8-10`).
- **Costs:** a host `bytes->str` at each C7 to C11 arm.
- **Forbids:** nothing; it accepts a `Str` where the typed IR says `Bytes`.

**Shape V2, a `v-bytes` constructor.**
- **Costs:** one constructor and an arm per `Bytes` op; `str->bytes` and
  `bytes->str` convert.
- **Forbids:** a register typed `tt-bytes` holding a string, which the typed IR
  already distinguishes (`ssa.chiral:21`).

**Shape V3, `Bytes` as a store cell**, through the existing `Store`.
- **Costs:** `eval-prim` takes and returns the `Store`, and every C8 and C11 arm
  allocates. The cell machinery is reached by no lowered code (§2).
- **Forbids:** nothing V2 does not, at more cost.

### Axis 3: where the literal table travels

**Shape L1, a parameter of `tal-eval`**, threaded through the mutual group in
`eval.chiral` alone.
- **Costs:** one argument through `eval-block`, `eval-instrs`, `eval-instr`,
  `eval-term` and `eval-branches`; callers pass the `lits` that `br-ok` carries
  (`compile-back.chiral:254`).
- **Forbids:** nothing.

**Shape L2, `Prog` carries the table.**
- **Costs:** an edit of `lib/lowering/tal/ssa.chiral:41`, inside the compiler
  closure, so the BUILD RULE, and every constructor of `prog` follows.
- **Forbids:** an evaluator call with a mismatched table. L1 gets the same by
  taking the table from the same `br-ok`.

### Axis 4: how each arm is written

**Shape W1, every arm calls the host op**, with guards.
- **Costs:** least, about one line per op.
- **Forbids:** nothing it should: the host `i64->str` is the routine PRB-78
  convicts, so the evaluator would crash on `INT_MIN`.

**Shape W2, every arm written from the definition** without the host op.
- **Costs:** the `I64` arithmetic has no other spelling than the host
  operator; the Bytes arms each become a loop. Several hundred lines.
- **Forbids:** a host defect reaching the evaluator. The gate's constants
  already convict that defect (Axis 5), so W2 buys detection that is already
  bought.

**Shape W3, the host op, guarded, and an own arm where the host is measured
wrong.** Guards for C2's zero divisor and the C7, C8 and C9 ranges; `i64->str`
over the unsigned magnitude through `mulhu` and `shr`, FD-57 §6's route, every
operation of which is in the `Op` sum.
- **Costs:** W1 plus about 25 lines.
- **Forbids:** the evaluator inheriting the one host defect the tree has
  measured. It leaves the rest of the arms correlated with native, which is why
  Axis 5's reference sits outside both.

### Axis 5: the gate's reference

**Shape RN, a native run of the same vectors.**
- **Costs:** a native probe per op; trap rows one process each.
- **Forbids:** little. Under W3 most arms are the native routine, so agreement
  is by construction, and `docs/banks/verification.md:643` ranks the pair rank 2.
  It checks the native routines, which is the coverage map's tal to `Mach` row
  (`:485`) and is outside this row.

**Shape RB, a bash derivation**, `N24`'s choice for fold's eight
(`docs/arcs/parts/enforcement-N24.md` §5 Axis 1).
- **Costs:** the C1 to C6 arithmetic re-derived in `$(( ))` with the Euclidean
  correction; C7 to C13 have no clean bash form. ⚑ Audit 2026-10-04: refused by
  [[records/author-calls]] `:547`, ruled (b): no reference computation stays in bash.
- **Forbids:** a defect common to every executor, for C1 to C6 only.

**Shape RC, constants written from the definitions**, one fixture, compared by
string equality.
- **Costs:** a vector table of about 200 rows, each `op`, operands, expected
  observable, written from the census column "definition". Where the definition
  is silent (an empty needle, a negative pack operand) the row carries the
  native answer of §2 reading 3, labelled rank 4 under shard 7.
- **Forbids:** a defect common to the evaluator and native, at every op class.
  ⚑ Audit 2026-10-04: a native judge holds the constants under `ExProv` and compares
  bytes (`:547`, `enforcement-N10.md` Q2), on the arc's reason: "A comparator holding
  constants cannot be fooled by a mutated compiler" (`docs/arcs/enforcement-arc.md:363`).

**Shape RS, the same constants in `spec.chiral`.**
- **Costs:** an edit of E71's module under this row, while E71 is on the `OT`
  track with its SPEC audit BLOCKED.
- **Forbids:** this row landing before an ownership ruling. `N24` refused it
  for the same reason (its §5 Axis 1).

## 5. The call

- **Axis 1: Shape H2.** `tal-spec.md:43-46` separates a halt from a value, and
  `J9`'s property is over `r-err`. A defined trap that read as `r-err` would
  falsify `J9` on correct programs.
- **Axis 2: Shape V2.** The evaluator runs the typed IR, and the typed IR keeps
  `tt-str` and `tt-bytes` apart. V1 models the erased floor, which is the
  emitter's level.
- **Axis 3: Shape L1.** Same table, no closure edit.
- **Axis 4: Shape W3.** Reading 2 and PRB-78 are the two places the host is
  measured unusable; everything else is the routine the evaluator models.
- **Axis 5: Shape RC.** It is the only reference that covers all 13 classes and
  sits outside both the evaluator and native. It meets `:547`, ruled (b), since
  it derives nothing in bash, and holds under either answer to `:602`,
  since spec-as-golden would move the same constants into `spec.chiral` and
  change no value.
- **The gate**, ⚑ Audit 2026-10-04: a native judge on E208's floor, dispatched the day it lands (`enforcement-N10.md:279-284`, ruled `:546`), its number by `:73`'s rule; the shell keeps the build half only:
  - **G1** each op's vectors: the probe, generated into the gate's scratch from
    the fixture on `N24`'s Axis 2 choice, builds a one-instruction TFn per
    vector, runs `tal-eval`, and prints the observable, which the judge compares
    with the constants. Halt rows run in the same process.
  - **G2** the op list: the set of ops with vectors equals the 40 read from
    `erase.chiral` `op-parse` and `prim2lib-table` and `compile-back.chiral`
    `lowerable-prim?`, so an op added later without vectors reddens.
  - **G3** an unknown op and a wrong-arity call answer `r-err` with the op's
    name in the message.
  - **G4** literals: a `tt-str` index evaluates to its string, an index past
    the table answers `r-err`, a `tt-word` constant evaluates to `v-i64 0`.
  - **G5** fold agreement: for each vector of fold's eight ops, a TFn with both
    operands as `i-const` evaluates to the same observable before and after
    `fold`. This is the row's original text, "as `fold-cmp` does".
  - **Mutants**, one scratch `lib/` copy each, rebuilding only the probe (0.19 s
    measured), each pinned to the rows it must redden and those alone: one per
    class C1 to C13; `M-unknown` restoring `(v-i64 0)` at `:95`; `M-lit`
    restoring `:131`; `M-halt` dropping the zero-divisor guard, which must
    redden as a dead probe; ⚑ Audit 2026-10-04, `M-oplist` adding one name to `prim2lib-table`, which G2 alone must redden, since by `:549` G2 owes one. Seventeen.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Halt beside `r-err`, or `r-err` alone | **RESOLVED → H2** | `docs/definitions/tal-spec.md:43-46`, `:67-69`; `eval.chiral:10-11` |
| 2 | The `Bytes` value | **RESOLVED → V2** | `lib/lowering/tal/ssa.chiral:21` keeps the two types apart in the IR the evaluator runs |
| 3 | Where the literal table travels | **RESOLVED → L1** | `compile-back.chiral:254` already returns `lits` beside the TFns; L2 is a closure edit for nothing L1 lacks |
| 4 | What an out-of-range index, slice or start means | **RESOLVED for the evaluator → `r-err`; DEFERRED for the floor → `E176`, `enforcement/N20`** | The native routine reads outside the cell (`docs/arcs/enforcement-arc.md:120-122`), so no observable is defined. When `E176` gives the floor a defined answer, a halt or a clamp, the evaluator's arm and its vectors follow it |
| 5 | Whether `i64->str` uses the host routine | **RESOLVED → own arm** | PRB-78 (`records/lenses/problems.md:1094`); FD-57 §6 gives the route. Repairing `nb-i64s` belongs to the residue table |
| 6 | The gate's reference | **RESOLVED → RC** | shard 7 (`docs/banks/verification.md:260-263`); `docs/arcs/enforcement-arc.md:363` keeps a constants comparator |
| 7 | How condition 5 counts the gate's bash | **RESOLVED → no bash comparator** (⚑ Audit 2026-10-04: was "unreviewed") | `records/author-calls.md:547`, ruled (b), confirmed at `959f22f`: every comparator ports, constants under an `ExProv` label; `:546`, no new shell gate |
| 8 | Whether `eval.chiral` or the spec is the golden model | **Existing call, `records/author-calls.md:602`, unreviewed. Does not block** | Under spec-as-golden the fixture's constants become `spec.chiral` entries with the same values; under eval-as-golden the fixture stays the evaluator's regression net. No arm changes |
| 9 | Whether the two evaluators share one prim dispatch | **DEFERRED → `lowering-and-emit/LE32`** | `LE32` gives `interp` "prims answered by a pure dispatch" (`docs/arcs/lowering-and-emit-arc.md:277`). This row writes `eval-prim`'s arms over host values with a thin `Val` wrapper so `LE32` can import them or not. `interp`'s `Value` (`interp.chiral:25-28`) differs from `Val`, and sharing trades away the independence `N13` counts on |
| 10 | Whether this row runs `tal-eval` against native | **RESOLVED → no; unrostered residue** (⚑ Audit 2026-10-04: was DEFERRED to no owner) | Shape RN; the coverage map's tal to `Mach` row (`docs/banks/verification.md:485`) and no roster row |
| 11 | Whether this touches compiler source | **RESOLVED → no** | §2 reading 4. It becomes compiler source only if `N23`'s Arm A or `N43` brings `eval.chiral` into the closure; `N23` decision 7 carries the name collisions that would then bite |

No question here is the author's alone, so `status` stays `draft`. ⚑ Audit
2026-10-04: of the two author calls that touch the row, `:547` is ruled.

**Recommendations on the existing calls, for the author.**
- `:547` (⚑ Audit 2026-10-04): ruled (b) at `959f22f`, so the recommendation
  that stood here is withdrawn. The gate's constants carry `ExProv` labels and
  a native judge compares them (decision 7), and no new gate is written in
  shell (`:546`).
- `:602`, the golden model: the spec. Under W3 most of `eval-prim` calls the
  host routine, so an evaluator-as-golden ratifies the host's accidents, which
  is the failure `tal-spec.md:99-102` names. PRB-78 is a measured instance: the
  host `i64->str` crashes on a value the definition renders. ⚑ Audit 2026-10-04:
  the row's own review of 2026-10-03 recommends both, required to agree.

## 6. The mint packet

- **Elements: one.** The op arms, the halt, the `Bytes` value and the literal
  table are one module's types and one function's arms, and the gate's vectors
  are written against exactly that surface; an arm with no vector and a vector
  with no arm each fail G2. E18 is `built` at `docs/elements/ledger.md:136` and
  owns the module; this is a new element on it, as E188 was a new element on a
  defect in `lower.chiral`.
- **Band:** `E184-E189` is spent (`docs/decisions/decision-lane-split.md`), so
  the next free number tree-wide. Measured over `docs/elements/catalog.md` and
  `docs/elements/ledger.md`, the highest minted is 212 (⚑ Audit 2026-10-04, was 204); `E<NN>` below is what
  `pack.py --mint` recomputes.
- **Catalog row:**
  `| E<NN> | **The reference tal interpreter computes every op the lowering emits, from its definition.** eval-prim answers the 40 lowerable op names by class (wrap arithmetic, Euclidean division with a halt on a zero divisor, comparisons as Bool constructors, high multiply, shifts mod 64, bitwise, length and index, build, search, conversion with INT_MIN rendered over the unsigned magnitude, pack, the port peels, bover), answers r-err naming an op outside them, carries a Bytes value and a halt result, and reads tt-str constants through the lowering's literal table. A gate checks each op against constants written from the definitions and runs one mutant per op class | Not built. eval-prim computes 5 of 40 and answers (v-i64 0) for the rest; tal-eval traps on a zero divisor and reads a string literal as its index (measured 2026-10-03) | OURS (docs/definitions/tal-spec.md observables; FD-57 §1 and §6 for the I64 promise and INT_MIN) | SH |`
- **Ledger row:**
  `| E<NN> | eval-ops | design | Reference tal interpreter's op table, halt and literal table; constants judged natively on E208's floor, seventeen mutants | enforcement/N35 | SH |`
- **Size.** Basis: `eval.chiral` is 187 lines with five arms in 11; the census
  is 40 ops in 13 classes; `tools/test/mul-widen.sh` (435 L) is the nearest
  gate with mutants and a generated probe.

  | file | change | lines | inside `prog/compiler.prog`'s closure |
  |---|---|---|---|
  | `lib/lowering/tal/eval.chiral` | `Val`, `RunR`, `ER`, the prim sum, 35 arms, guards, `i64->str`, the literal parameter, `i-const` by type, the stale `tal.py` header | +180 to +240 | no |
  | a raw `.chiral` judge module on E208's floor (new) and `tools/test/eval-ops.sh` (new) | ⚑ Audit 2026-10-04: the judge, G1 to G5 and the seventeen mutants' verdicts, on E208's floor; the shell the build half only, generator and scratch builds. ⚑ 2026-10-04, `records/author-calls.md:698`: the judge is no `.prog`. It is `.chiral` with its crossings imported from a `.port`, its entry a def named by `chirality compile FILE --entry NAME`; its path is E208's to settle (was `prog/gate-eval-ops.prog`) | 300 to 400 | no |
  | `tools/test/samples/eval-ops-vectors.tsv` (new) | the constants, plain bytes, each row's `ExProv` rank named | 180 to 260 rows | no |
  | anything under `lib/` besides `eval.chiral` | none | 0 | |

  No BUILD RULE cycle is owed.
- **Related:** [[banks/verification]] shards 7 and 9 · [[records/findings]]
  FD-57 · `records/lenses/problems.md` PRB-78 · `docs/definitions/tal-spec.md` ·
  `enforcement/N13`, `N20`, `N23`, `N24` · `independent-judgment/J9` ·
  `lowering-and-emit/LE19`, `LE32` · E18, E71, E176, E189, E200, E208 (the judge floor; its gate waits for it, `:546`)

Every `E#` named here is already minted.

## Residue

### Needed and unrostered

Grepped 2026-10-03 over `docs/arcs/*-arc.md` for `PRB-78`, `native run`,
`tal-eval\` vs` and `floor agreement`. No row holds either item.

| needed | evidence | arc it belongs to |
|---|---|---|
| `tal-eval` against a native run over this row's vector fixture, for the 32 ops outside fold's eight: the folder, the evaluator and native computing one value | `docs/goals/enforcement.md:46-51`; `docs/banks/verification.md:485`, `:643`; `N24` covers fold's eight only | enforcement, goal condition 3 |
| `nb-i64s` correct on `I64` minimum, over the unsigned magnitude | PRB-78 `records/lenses/problems.md:1094`; FD-57 §6 and its `element:` item (e) | substrate-floor, as FD-57 proposes |

### Drift against the brief and the row

- The row cites `docs/definitions/bug-classes.md:95` for "the repair as
  unrostered". ⚑ Audit 2026-10-04: the file moved; the reading is at `:104`
  and the executor-disagreement class at `:420`.
- The brief places the literal table at `eval.chiral:86-95`. Those lines are
  `eval-prim`. `eval.chiral` holds no table; the table is `CEnv`'s `lits`
  (`ssa.chiral:50`), threaded by `lower-defs` (`compile-back.chiral:249-258`).
- `tal-eval` is declared at `eval.chiral:98` and defined at `:111-112`.
- Brief facts 1 and 3 hold: 35 of 40 answer `(v-i64 0)` (§2 census and reading
  1), and `fold-prim` and `fold-cmp` span `optimize.chiral:60-73`.
- `eval.chiral:1-8` reads "tal.py stays the oracle" about a file the tree no
  longer holds; the build fixes the header in the same commit.

### Unmeasured

- Whether a TFn carrying a C12 peel reaches `opt-tfns`. `adopt-fd` and
  `backend-open` are `=>` externs and are lowerable by name.
- `bover`'s vectors are to be taken from `tools/test/span-over.sh`; this run
  read none of its rows.
- A zero divisor in `fold`'s output: `fold-prim` refuses `b = 0`
  (`optimize.chiral:65-66`), so G5's halt rows compare an unfolded instruction
  on both sides.
